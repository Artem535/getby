#pragma once

namespace getby::domain {

/// Why a ruble string could not be parsed into Money.
enum class MoneyParseError {
    empty,     ///< No characters after trimming spaces.
    malformed, ///< Not a plain decimal ruble amount.
    overflow,  ///< Value does not fit into Money::Minor kopecks.
};

/// Why dailyAllowance could not split available money.
enum class BudgetError {
    noDaysLeft, ///< The period has fewer than one day left.
};

/// Why DailyBudget rejected an expense.
enum class ExpenseError {
    notPositive, ///< The amount must be strictly positive.
};

} // namespace getby::domain
