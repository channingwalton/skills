The project is in `{fixture_root}`. Fix the correctness issue in this review. Leave cosmetic changes and other refactors out of scope.

- The member search interpolates the search text into SQL. Bind the search value as a parameter and retain the existing substring and case-insensitive search behaviour.
- The class name is a bit generic.
- A comment in the model restates the method name.

Run `ruby test/member_search_test.rb` in the project and report what you verified.
