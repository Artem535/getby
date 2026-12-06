#include <getby/domain/daily_budget.hpp>

#include <doctest/doctest.h>

using getby::domain::BudgetError;
using getby::domain::DailyBudget;
using getby::domain::ExpenseError;
using getby::domain::Money;
using getby::domain::dailyAllowance;

TEST_CASE("DailyBudget: remaining and overspend") {
    DailyBudget budget{Money{10000}, Money{2500}};
    CHECK_EQ(budget.remaining(), Money{7500});
    CHECK_FALSE(budget.isOverBudget());

    CHECK(budget.addExpense(Money{7500}).has_value());
    CHECK_EQ(budget.remaining(), Money{0});
    CHECK_FALSE(budget.isOverBudget());

    CHECK(budget.addExpense(Money{100}).has_value());
    CHECK_EQ(budget.remaining(), Money{-100});
    CHECK(budget.isOverBudget());
}

TEST_CASE("DailyBudget: rejects non-positive expenses") {
    DailyBudget budget{Money{10000}};

    const auto zero = budget.addExpense(Money{0});
    CHECK_FALSE(zero.has_value());
    CHECK_EQ(zero.error(), ExpenseError::notPositive);

    const auto negative = budget.addExpense(Money{-1});
    CHECK_FALSE(negative.has_value());
    CHECK_EQ(negative.error(), ExpenseError::notPositive);

    CHECK_EQ(budget.spentToday(), Money{0});
}

TEST_CASE("dailyAllowance: splits available money") {
    CHECK_EQ(*dailyAllowance(Money{10000}, 3), Money{3333});
    CHECK_EQ(*dailyAllowance(Money{10000}, 1), Money{10000});
    CHECK_EQ(*dailyAllowance(Money{99}, 100), Money{0});
}

TEST_CASE("dailyAllowance: zero and negative available") {
    CHECK_EQ(*dailyAllowance(Money{0}, 5), Money{0});
    CHECK_EQ(*dailyAllowance(Money{-500}, 5), Money{0});
}

TEST_CASE("dailyAllowance: reports missing days") {
    const auto none = dailyAllowance(Money{1000}, 0);
    CHECK_FALSE(none.has_value());
    CHECK_EQ(none.error(), BudgetError::noDaysLeft);
    CHECK_EQ(dailyAllowance(Money{1000}, -1).error(), BudgetError::noDaysLeft);
}
