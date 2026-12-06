#include <getby/domain/money.hpp>

#include <doctest/doctest.h>

#include <limits>
#include <stdexcept>

using getby::domain::Money;
using getby::domain::MoneyParseError;

TEST_CASE("Money: default is zero") {
    const Money money;
    CHECK(money.isZero());
    CHECK_FALSE(money.isPositive());
    CHECK_FALSE(money.isNegative());
    CHECK_EQ(money.kopecks(), 0);
}

TEST_CASE("Money: parses rubles") {
    CHECK_EQ(*Money::fromRubles("123"), Money{12300});
    CHECK_EQ(*Money::fromRubles("123,4"), Money{12340});
    CHECK_EQ(*Money::fromRubles("123.45"), Money{12345});
    CHECK_EQ(*Money::fromRubles(" 0,05 "), Money{5});
    CHECK_EQ(*Money::fromRubles("-0,01"), Money{-1});
    CHECK_EQ(*Money::fromRubles("+7"), Money{700});
    CHECK_EQ(*Money::fromRubles("0001,00"), Money{100});
}

TEST_CASE("Money: rejects malformed input") {
    CHECK_FALSE(Money::fromRubles(""));
    CHECK_FALSE(Money::fromRubles("   "));
    CHECK_FALSE(Money::fromRubles("abc"));
    CHECK_FALSE(Money::fromRubles("-"));
    CHECK_FALSE(Money::fromRubles("+"));
    CHECK_FALSE(Money::fromRubles(","));
    CHECK_FALSE(Money::fromRubles(".5"));
    CHECK_FALSE(Money::fromRubles("1,"));
    CHECK_FALSE(Money::fromRubles("1,234"));
    CHECK_FALSE(Money::fromRubles("1,2,3"));
    CHECK_FALSE(Money::fromRubles("1 234"));
}

TEST_CASE("Money: reports why parsing failed") {
    CHECK_EQ(Money::fromRubles("").error(), MoneyParseError::empty);
    CHECK_EQ(Money::fromRubles("   ").error(), MoneyParseError::empty);
    CHECK_EQ(Money::fromRubles("abc").error(), MoneyParseError::malformed);
    CHECK_EQ(Money::fromRubles("-").error(), MoneyParseError::malformed);
    CHECK_EQ(Money::fromRubles(".5").error(), MoneyParseError::malformed);
    CHECK_EQ(Money::fromRubles("1,234").error(), MoneyParseError::malformed);
    CHECK_EQ(Money::fromRubles("92233720368547759").error(), MoneyParseError::overflow);
    CHECK_EQ(Money::fromRubles("99999999999999999999").error(),
             MoneyParseError::overflow);
}

TEST_CASE("Money: formats rubles") {
    CHECK_EQ(Money{0}.toRubles(), "0,00");
    CHECK_EQ(Money{5}.toRubles(), "0,05");
    CHECK_EQ(Money{12345}.toRubles(), "123,45");
    CHECK_EQ(Money{-1}.toRubles(), "-0,01");
    CHECK_EQ(Money{12300}.toRubles(), "123,00");
}

TEST_CASE("Money: arithmetic") {
    const Money a{1000};
    const Money b{250};

    CHECK_EQ(a + b, Money{1250});
    CHECK_EQ(a - b, Money{750});
    CHECK_EQ(-a, Money{-1000});
    CHECK_EQ(+a, a);
    CHECK_EQ(a + b - b, a);

    Money sum{100};
    sum += Money{50};
    CHECK_EQ(sum, Money{150});
    sum -= Money{30};
    CHECK_EQ(sum, Money{120});
}

TEST_CASE("Money: overflow is rejected") {
    constexpr auto max = std::numeric_limits<Money::Minor>::max();
    constexpr auto min = std::numeric_limits<Money::Minor>::min();

    CHECK_THROWS_AS(static_cast<void>(Money{max} + Money{1}), std::overflow_error);
    CHECK_THROWS_AS(static_cast<void>(Money{min} - Money{1}), std::overflow_error);
    CHECK_THROWS_AS(static_cast<void>(-Money{min}), std::overflow_error);
}
