#include <getby/domain/daily_budget.hpp>

namespace getby::domain {

DailyBudget::DailyBudget(Money dailyLimit, Money spentToday)
    : dailyLimit_{dailyLimit}, spentToday_{spentToday} {}

Money DailyBudget::remaining() const {
    return dailyLimit_ - spentToday_;
}

bool DailyBudget::isOverBudget() const {
    return spentToday_ > dailyLimit_;
}

std::expected<void, ExpenseError> DailyBudget::addExpense(Money amount) {
    if (!amount.isPositive()) {
        return std::unexpected{ExpenseError::notPositive};
    }
    spentToday_ += amount;
    return {};
}

std::expected<Money, BudgetError> dailyAllowance(Money available, int daysLeft) {
    if (daysLeft < 1) {
        return std::unexpected{BudgetError::noDaysLeft};
    }
    if (!available.isPositive()) {
        return Money{};
    }
    return Money::fromKopecks(available.kopecks() / daysLeft);
}

} // namespace getby::domain
