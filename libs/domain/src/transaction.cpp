#include <getby/domain/transaction.hpp>

namespace getby::domain {

Money Transaction::signedAmount() const {
    return kind == TransactionKind::expense ? -amount : amount;
}

bool Transaction::isValid() const {
    return !id.empty() && !category.empty() && amount.isPositive() &&
           date.ok();
}

} // namespace getby::domain
