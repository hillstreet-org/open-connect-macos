# Open Connect for macOS (Clerk Swift SDK, SwiftPM scaffold)

Manual SwiftPM integration of the Clerk iOS/macOS SDK (`ClerkKit` 1.8.0,
https://github.com/clerk/clerk-ios) into a macOS SwiftUI app, following
https://clerk.com/docs/ios/getting-started/quickstart.md?manual=1.
Created because full Xcode is not installed on this Mac (Command Line
Tools only, disk nearly full); `clerk init --starter` requires Xcode.

## Identity (provisional until a signing identity exists)

- Bundle ID (Info.plist): `site.open-connect.app`
- App ID Prefix (Team ID): NOT KNOWN YET — comes from your Apple
  Developer team / Xcode Personal Team. Production native-app
  registration in Clerk requires both values
  (`POST /platform/applications/<app>/instances/<prod>/native_applications/ios`
  with `bundle_id` + `app_id_prefix`); neither prod nor dev instance has
  any iOS native application registered yet (verified empty lists).
- Associated Domains (OpenConnectMacOS.entitlements):
  `webcredentials:clerk.open-connect.site` (production Frontend API
  domain), plus App Sandbox + outgoing network client for macOS.

## Keys

- Development publishable key is embedded in
  `Sources/OpenConnectMacOS/OpenConnectMacOSApp.swift`
  (public by design; `pk_test_...` for instance `ins_3N73ELQitG26Ia9pIeYSOfCwpcS`).
- For production: replace with the production publishable key for
  `clerk.open-connect.site` (instance `ins_3N78dGA2ZrYnLMP5cKNK6gIIBsI`)
  and register the native app on the production instance first so the
  `webcredentials:` relationship matches (bundle ID + Team ID prefix).
  Clerk serves the AASA document at
  `https://clerk.open-connect.site/.well-known/apple-app-site-association`
  (currently `{}` because no native apps are registered).

## Build / bundle

```sh
swift build            # compile check
./Scripts/make-app.sh  # assemble OpenConnectMacOS.app, ad-hoc signed
open OpenConnectMacOS.app
```

Ad-hoc signing cannot complete passkey/webcredentials verification;
that needs a real signing identity (Xcode + Apple Developer team),
then re-register with the true App ID Prefix.

## Auth approach

Hosted authentication (`clerk.auth.startHostedAuth`) per the manual
quickstart — no custom flow and no prebuilt ClerkKitUI views yet.
Custom flow guide: https://clerk.com/docs/ios/guides/development/custom-flows/overview.md

## Next steps when Xcode is available

1. Free disk space, install Xcode, open/create the Xcode project from
   this package (or rerun `clerk init --mode agent --app
   app_3N73EIZv09E7h9iKIzB38nYxvai` in this directory).
2. Set the team, confirm Bundle ID + App ID Prefix.
3. Register the iOS native application on dev AND production Clerk
   instances with those exact values; confirm AASA is non-empty.
4. Run `clerk doctor` and a signed build; test sign-in/sign-up,
   passkeys, and relaunch persistence.
