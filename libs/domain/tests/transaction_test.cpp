#include <getby/domain/transaction.hpp>

#include <doctest/doctest.h>

#include <chrono>

using getby::domain::Money;
using getby::domain::Transaction;
using getby::domain::TransactionKind;

namespace {

Transaction makeExpense() {
    return Transaction{
        .id = "tx-1",
        .kind = TransactionKind::expense,
        .amount = Money{12345},
        .category = "food",
        .date = std::chrono::year{2026} / std::chrono::December / 6,
        .note = "обед",
    };
}

} // namespace

TEST_CASE("Transaction: expense has negative signed amount") {
    const auto tx = makeExpense();
    CHECK(tx.isValid());
    CHECK_EQ(tx.signedAmount(), Money{-12345});
}

TEST_CASE("Transaction: income has positive signed amount") {
    auto tx = makeExpense();
    tx.kind = TransactionKind::income;
    CHECK(tx.isValid());
    CHECK_EQ(tx.signedAmount(), Money{12345});
}

TEST_CASE("Transaction: validation") {
    auto tx = makeExpense();
    tx.id.clear();
    CHECK_FALSE(tx.isValid());

    tx = makeExpense();
    tx.category.clear();
    CHECK_FALSE(tx.isValid());

    tx = makeExpense();
    tx.amount = Money{0};
    CHECK_FALSE(tx.isValid());

    tx = makeExpense();
    tx.date = std::chrono::year_month_day{};
    CHECK_FALSE(tx.isValid());
}
