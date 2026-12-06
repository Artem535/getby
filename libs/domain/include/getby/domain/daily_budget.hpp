#pragma once

#include <getby/domain/money.hpp>

#include <expected>

namespace getby::domain {

/// Daily limit and today's spending.
/// The limit is already computed for one day; the remainder may go negative.
class DailyBudget {
public:
    DailyBudget() = default;
    explicit DailyBudget(Money dailyLimit, Money spentToday = Money{});

    [[nodiscard]] Money dailyLimit() const noexcept { return dailyLimit_; }
    [[nodiscard]] Money spentToday() const noexcept { return spentToday_; }
    [[nodiscard]] Money remaining() const;
    [[nodiscard]] bool isOverBudget() const;

    /// Adds an expense. Returns ExpenseError::notPositive when the amount is
    /// zero or negative.
    [[nodiscard]] std::expected<void, ExpenseError> addExpense(Money amount);

private:
    Money dailyLimit_{};
    Money spentToday_{};
};

/// Splits available money across the remaining days. The division remainder is
/// not redistributed. If available is zero or negative, the limit is 0.
/// Returns BudgetError::noDaysLeft when fewer than one day remains.
[[nodiscard]] std::expected<Money, BudgetError> dailyAllowance(Money available,
                                                             int daysLeft);

} // namespace getby::domain
