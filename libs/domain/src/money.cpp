#include <getby/domain/money.hpp>

#include <limits>
#include <stdexcept>
#include <string>

namespace getby::domain {
namespace {

constexpr bool isSpace(char c) noexcept {
    return c == ' ' || c == '\t' || c == '\n' || c == '\r';
}

void checkAdd(Money::Minor lhs, Money::Minor rhs) {
    if (rhs > 0 && lhs > std::numeric_limits<Money::Minor>::max() - rhs) {
        throw std::overflow_error{"Money addition overflow"};
    }
    if (rhs < 0 && lhs < std::numeric_limits<Money::Minor>::min() - rhs) {
        throw std::overflow_error{"Money addition overflow"};
    }
}

} // namespace

std::expected<Money, MoneyParseError> Money::fromRubles(std::string_view text) {
    while (!text.empty() && isSpace(text.front())) {
        text.remove_prefix(1);
    }
    while (!text.empty() && isSpace(text.back())) {
        text.remove_suffix(1);
    }
    if (text.empty()) {
        return std::unexpected{MoneyParseError::empty};
    }

    bool negative = false;
    if (text.front() == '+' || text.front() == '-') {
        negative = text.front() == '-';
        text.remove_prefix(1);
    }
    if (text.empty()) {
        return std::unexpected{MoneyParseError::malformed};
    }

    std::int64_t whole = 0;
    std::int64_t fraction = 0;
    int fractionDigits = 0;
    bool seenSeparator = false;
    bool seenWholeDigit = false;

    for (char c : text) {
        if (c >= '0' && c <= '9') {
            const int digit = c - '0';
            if (!seenSeparator) {
                seenWholeDigit = true;
                if (whole > (std::numeric_limits<std::int64_t>::max() - digit) / 10) {
                    return std::unexpected{MoneyParseError::overflow};
                }
                whole = whole * 10 + digit;
            } else {
                if (fractionDigits >= 2) {
                    return std::unexpected{MoneyParseError::malformed};
                }
                fraction = fraction * 10 + digit;
                ++fractionDigits;
            }
            continue;
        }

        if ((c == ',' || c == '.') && !seenSeparator && seenWholeDigit) {
            seenSeparator = true;
            continue;
        }

        return std::unexpected{MoneyParseError::malformed};
    }

    if (!seenWholeDigit || (seenSeparator && fractionDigits == 0)) {
        return std::unexpected{MoneyParseError::malformed};
    }

    if (fractionDigits == 1) {
        fraction *= 10;
    }

    constexpr std::int64_t max = std::numeric_limits<std::int64_t>::max();
    if (whole > max / 100) {
        return std::unexpected{MoneyParseError::overflow};
    }
    const std::int64_t kopecks = whole * 100 + fraction;
    return Money{negative ? -kopecks : kopecks};
}

Money Money::operator-() const {
    if (kopecks_ == std::numeric_limits<Minor>::min()) {
        throw std::overflow_error{"Money negation overflow"};
    }
    return Money{-kopecks_};
}

Money& Money::operator+=(Money other) {
    checkAdd(kopecks_, other.kopecks_);
    kopecks_ += other.kopecks_;
    return *this;
}

Money& Money::operator-=(Money other) {
    if (other.kopecks_ > 0 &&
        kopecks_ < std::numeric_limits<Minor>::min() + other.kopecks_) {
        throw std::overflow_error{"Money subtraction overflow"};
    }
    if (other.kopecks_ < 0 &&
        kopecks_ > std::numeric_limits<Minor>::max() + other.kopecks_) {
        throw std::overflow_error{"Money subtraction overflow"};
    }
    kopecks_ -= other.kopecks_;
    return *this;
}

Money operator+(Money lhs, Money rhs) {
    lhs += rhs;
    return lhs;
}

Money operator-(Money lhs, Money rhs) {
    lhs -= rhs;
    return lhs;
}

std::string Money::toRubles() const {
    const bool negative = kopecks_ < 0;
    const std::uint64_t absolute = negative
        ? static_cast<std::uint64_t>(-(kopecks_ + 1)) + 1
        : static_cast<std::uint64_t>(kopecks_);

    const std::uint64_t whole = absolute / 100;
    const unsigned fraction = static_cast<unsigned>(absolute % 100);

    std::string result;
    if (negative) {
        result.push_back('-');
    }
    result += std::to_string(whole);
    result.push_back(',');
    result.push_back(static_cast<char>('0' + fraction / 10));
    result.push_back(static_cast<char>('0' + fraction % 10));
    return result;
}

} // namespace getby::domain
