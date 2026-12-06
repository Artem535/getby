add_library(getby_domain STATIC
    src/daily_budget.cpp
    src/money.cpp
    src/transaction.cpp
)

target_include_directories(getby_domain
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/include
)

target_compile_features(getby_domain PUBLIC cxx_std_23)

add_subdirectory(tests)
