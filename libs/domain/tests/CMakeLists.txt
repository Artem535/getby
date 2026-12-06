add_executable(getby_domain_tests
    main.cpp
    daily_budget_test.cpp
    money_test.cpp
    transaction_test.cpp
)

target_link_libraries(getby_domain_tests PRIVATE getby_domain)

target_include_directories(getby_domain_tests PRIVATE
    ${CMAKE_SOURCE_DIR}/third_party
)

add_test(NAME getby_domain_tests COMMAND getby_domain_tests)
