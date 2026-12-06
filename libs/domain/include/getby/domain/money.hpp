#pragma once

#include <getby/domain/errors.hpp>

#include <compare>
#include <cstdint>
#include <expected>
#include <string>
#include <string_view>

namespace getby::domain {

/// Monetary amount in kopecks. Never use float or double for money.
class Money {
public:
    using Minor = std::int64_t;

    constexpr Money() noexcept = default;
    explicit constexpr Money(Minor kopecks) noexcept : kopecks_{kopecks} {}

    [[nodiscard]] static constexpr Money fromKopecks(Minor kopecks) noexcept {
        return Money{kopecks};
    }

    /// Parses a ruble amount: "123", "123,45", "123.45", "-0,01".
    /// Leading/trailing spaces are allowed; thousands separators are not.
    /// Returns the reason in MoneyParseError when parsing fails.
    [[nodiscard]] static std::expected<Money, MoneyParseError>
    fromRubles(std::string_view text);

    [[nodiscard]] constexpr Minor kopecks() const noexcept { return kopecks_; }
    [[nodiscard]] constexpr bool isZero() const noexcept { return kopecks_ == 0; }
    [[nodiscard]] constexpr bool isNegative() const noexcept { return kopecks_ < 0; }
    [[nodiscard]] constexpr bool isPositive() const noexcept { return kopecks_ > 0; }

    [[nodiscard]] constexpr Money operator+() const noexcept { return *this; }
    [[nodiscard]] Money operator-() const;

    Money& operator+=(Money other);
    Money& operator-=(Money other);

    friend constexpr bool operator==(Money, Money) noexcept = default;
    friend constexpr auto operator<=>(Money, Money) noexcept = default;

    /// "123,45" — no currency symbol or thousands separators.
    [[nodiscard]] std::string toRubles() const;

private:
    Minor kopecks_{0};
};

[[nodiscard]] Money operator+(Money lhs, Money rhs);
[[nodiscard]] Money operator-(Money lhs, Money rhs);

} // namespace getby::domain
