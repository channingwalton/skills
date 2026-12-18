The project is in `{fixture_root}`. Implement `expiringTokenIds` for the account settings banner. Keep its public signature.

Return the signed-in user's active token IDs in input order. A token qualifies if its expiry is strictly after now and no later than the configured number of 24-hour periods from now. Tokens with no expiry, revoked tokens and other users' tokens never qualify. A zero-day window is valid. Inputs are already validated. Times are UTC epoch milliseconds.

Add tests, run `node --test expiry.test.mjs` and explain what you verified.
