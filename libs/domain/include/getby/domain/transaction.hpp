#pragma once

#include <getby/domain/money.hpp>

#include <chrono>
#include <string>

namespace getby::domain {

enum class TransactionKind {
    expense,
    income,
};

/// Money record. The amount is always non-negative; kind defines the sign.
struct Transaction {
    std::string id;
    TransactionKind kind{TransactionKind::expense};
    Money amount;
    std::string category;
    std::chrono::year_month_day date{};
    std::string note;

    [[nodiscard]] Money signedAmount() const;
    [[nodiscard]] bool isValid() const;
};

} // namespace getby::domain
