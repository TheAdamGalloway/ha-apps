# Monzo Credit Card Pot Sync

Home Assistant app wrapping
[monzo-credit-card-pot-sync](https://github.com/TheAdamGalloway/monzo-credit-card-pot-sync).

- Data (database, secret key) is stored in the app's persistent `/data`.
- The web interface listens on port 1337 and has **no login**. Anyone who can
  reach the port can change its settings. Clear the port under the app's
  Network settings when you are not using the interface; syncing keeps running.
- `local_url` is the address you open the interface at. Monzo and TrueLayer
  redirect URLs must be `<local_url>/auth/callback/monzo` and
  `<local_url>/auth/callback/truelayer`.
