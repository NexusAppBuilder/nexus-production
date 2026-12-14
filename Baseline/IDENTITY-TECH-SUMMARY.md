# NEXUS Identity System — Detailed Technical Summary

**Identity v1.2 Base + v1.3 Addendum** **Consolidated Specification**

The NEXUS Identity System is responsible for authentication, account ownership, device binding, session management, device transfers, abuse prevention, and Premium entitlement management.

Its fundamental principle is:

**A Nexus Account belongs to the user, while a Device Binding determines which account is associated with a particular device. Premium belongs to the account, not the device.**

The Identity System consists of five major layers:

1. Login and Authentication
2. Device Identification and Hashing
3. Account and Device Binding
4. QR-Based Phone Transfer
5. Premium Entitlements

## **1. Identity Architecture**

NEXUS uses three separate identity layers.

**Layer 1 — Device Identity**

## **Device Hash**

Identifies a device without storing its raw device identifier

**Layer 2 — Provider Identity**

## **Google / Apple**

Verifies external account ownership using provider identifiers

**Layer 3 — Nexus Account**

## **account_id**

Owns Social, Chat, Dating and Premium data

These layers must remain logically separate.

For example:

- A user can change phones without changing their Nexus Account.
- A user can sign out without deleting their device binding.
- A Google or Apple identity can authenticate a Nexus Account.
- A Premium subscription remains associated with the Nexus Account after an authorized phone transfer.

## **2. Login Methods**

NEXUS supports three login methods.

| **Platform** | **Supported methods** |
| --- | --- |
| Android | Google, Guest |
| iOS | Google, Apple, Guest |

[Photovoltaik im Kreis Steinfurt | PV-Anlagen von Ems Suntec](https://images.openai.com/static-rsc-4/dSVEhZ0dhoE3f97NUgCKzXtkYfgGofBiD5wEwEahJxPx56FQ6QUsVHsJRzg-06GG_HqhsUguvI2o2pq9l7qwq-4JAhnK9ltd5MwVtGprlyngy8rJEShRignhJu1N9mMb-Z7TSzttIAtm6ThudLhhvyE_LBLV6CNHb74fYk76veI?purpose=inline)

**Google Sign-In**

Android and iOS

- Uses Google's stable **`sub`** identifier.
- Server verifies the Google ID token.

[Icône de Apple logo](https://images.openai.com/static-rsc-4/ivfwZqnINB7H4EnH4N3wmnZNLHWohZ5MYfqIydUhhYe4mV0xOiL2zuALqDXMHVDqCgYG8kI1WOg1FWJgxzOxdAkZK5QiX1oQ6nXvUoCGBoY05j2M_Tp7Gr02C3mzYGkSYjptFNGHGQFBywu5xKEOX5ihN0nvZqZSdcTjyXjfPys?purpose=inline)

**Apple Sign-In**

iOS

- Uses Apple's stable **`sub`** identifier.
- Server verifies the Apple identity token.

**Guest Login**

Android and iOS

- Creates a Nexus Guest Account.
- Uses device binding.
- Has restricted account-management capabilities.

### **2.1 Google Authentication**

Login process:

1. User selects Continue with Google.
2. Google authentication takes place.
3. Client receives an ID token.
4. Client sends the token to the NEXUS server.
5. Server verifies token signature, issuer, audience and expiry.
6. Server extracts Google's **`sub`**.
7. Server looks up the corresponding provider identity.
8. Server resolves the associated Nexus Account.
9. Server checks device binding.
10. Server issues a NEXUS session.

### **2.2 Apple Authentication**

The Apple flow follows the same general architecture.

- Apple provides an identity token.
- Server validates the token.
- Server extracts Apple's **`sub`**.
- Server resolves the existing Nexus Account.
- Server checks device binding and session eligibility.

Apple's private relay email must not be treated as the primary account identifier.

### **2.3 Guest Authentication**

Guest login creates a new Nexus Account associated with the current device.

Guest limitations:

- Cannot use Sign out other devices.
- Cannot purchase Premium.
- Cannot use account transfer as an independent account-recovery method.
- Cannot use Google/Apple provider functionality unless the account is upgraded or linked through a separately approved flow.

Guest accounts must be protected against accidental deletion and account switching.

### **2.4 Removed Authentication Methods**

The following methods are explicitly excluded:

- Phone OTP
- SMS Verification
- Phone Number Login
- Phone Number Change
- Phone Number Visibility Settings

Phone replacement is handled through QR Phone Transfer instead.

## **3. Device Identification and Device Hashing**

Device identification is used for device binding and abuse prevention.

NEXUS must not store raw device identifiers in Abuse Logs.

### **3.1 Device Hash Generation**

The specified algorithm is:

H=HMAC-SHA256⁡(P,D)*H*=HMAC-SHA256(*P*,*D*)

Where:

- H*H* = Device Hash
- P*P* = Server-side Pepper
- D*D* = Raw Device Identifier

The resulting hash is used as the device identifier within the relevant server-side workflows.

Example conceptual implementation:

python

```powershell
import hmacimport hashlibdefgenerate_device_hash(raw_id:str, pepper:bytes) ->str:return hmac.new(        pepper,        raw_id.encode("utf-8"),        hashlib.sha256    ).hexdigest()
```

This is a conceptual example, not a complete production device-identification implementation.

### **3.2 Security Requirements**

- Use HMAC-SHA256.
- Keep the Pepper exclusively on the server.
- Never embed the Pepper in the Flutter application.
- Never write raw Device IDs into application logs.
- Never expose raw Device IDs through API responses.
- Restrict access to Device Hash records.
- Protect Pepper rotation and versioning.

A Device Hash is pseudonymous, not anonymous. It remains sensitive security-related data.

### **3.3 Abuse Logging**

Only two principal event types are specified:

| **Event** | **Description** |
| --- | --- |
| **`guest_created`** | A Guest Account was created |
| **`account_deleted`** | An Account was deleted |

Each event records the relevant Device Hash and timestamp.

It must not include:

- Raw Device ID
- Provider Sub
- Account ID

### **3.4 Abuse Limits and Retention**

| **Policy** | **Rule** |
| --- | --- |
| Cooldown period | 30 days |
| Abuse Log retention | 90 days |
| Raw Device ID | Never logged |
| Initial monitoring | First month |
| Aggregated data | Retain aggregate counts after log expiry |

The initial implementation uses Device Hash only.

Additional abuse signals such as IP addresses, provider identifiers or device-integrity signals are not part of the current approved baseline.

## **4. Account Binding System**

Device Binding establishes the relationship between a physical device and a Nexus Account.

### **4.1 Core Rules**

1. One device can have only one active account binding.
2. One Google/Apple provider identity can belong to only one Nexus Account.
3. Logout does not delete device binding.
4. Resume uses the existing device binding.
5. Sign out other devices revokes other device sessions and prevents their normal Resume.
6. Account Deletion removes the relevant binding and starts the cooldown process.

### **4.2 Database Structure**

The Identity System uses the following core tables.

| **Table** | **Responsibility** |
| --- | --- |
| **`accounts`** | Nexus Account records |
| **`auth_identities`** | Google/Apple provider identities |
| **`device_bindings`** | Device-to-account relationships |
| **`sessions`** | Access and refresh sessions |
| **`device_cooldowns`** | Device cooldown records |
| **`entitlements`** | Premium ownership and status |
| **`transfer_tokens`** | QR transfer tokens |

### **4.3 Account Binding Relationship**

**Device A**

device_hash_A

**Device Binding**

account_id = NEXUS_001

**Nexus Account NEXUS_001**

- Social Profile
- Chat History
- Dating Profile
- Friends and Groups
- Premium Entitlement

### **4.4 Logout vs Account Deletion**

These operations must never be treated as equivalent.

| **Action** | **Session** | **Binding** | **Account** |
| --- | --- | --- | --- |
| Logout | Revoke current | Keep | Keep |
| Resume | Create/refresh | Keep | Keep |
| Sign out other devices | Revoke other sessions | Retain but disable normal Resume | Keep |
| Account deletion | Revoke all | Remove | Delete/purge |

Account deletion additionally starts the specified Device Hash cooldown.

## **5. QR Phone Transfer System — v1.3**

**v1.3 Addendum**

QR Phone Transfer allows users to migrate their Nexus Account from an old phone to a new phone without using SMS or OTP.

The transfer must be explicitly authorized from the old device.

### **5.1 Transfer Requirements**

| **Parameter** | **Specification** |
| --- | --- |
| Token lifetime | 120 seconds |
| Token usage | Single-use |
| Confirmation | Biometric or Device Passcode |
| Old device | Must authorize transfer |
| New device | Must be eligible |
| Existing Guest on new device | Transfer rejected |
| Old sessions | Revoked after successful transfer |
| New binding | Created after successful transfer |

### **5.2 Transfer Flow**

**Step 1 — Old Phone**

**Old device**

[如何將驗證器應用程式轉移至新手機](https://images.openai.com/static-rsc-4/m83kqCXmT3y9a3PD9pZWMdnelDQnk1VrDOIGnUZ9_PZpvGkZCzuP6MNnkZo99eBoJKkHTRUdhbLWJdHjh9f8ImZimxivH0b87gkmtjmTpwbQ0pxLqYl3rDBcMUMICSbNRhnQ2GScSL8Rl-f537hN4fjFcanyAxVrhmh2MX2tB8A?purpose=inline)

- User opens Transfer Account.
- Server creates a short-lived transfer token.
- Old phone displays the QR code.

**Step 2 — New Phone**

[如何用手机扫描二维码 - iPhone 和安卓指南 | ImgConvert](https://images.openai.com/static-rsc-4/s2gqJDQxX7LxYLwLTZ9dMz2TnVsYFrzCwoH7LRXPvSkjYtKMsM46Tc1QNecg40kFupu3X-FW3MG8GtGh5vmIPoZ4vPw2ukqyPdS2mUACXXsl6c2J4zx4m9_ddduT8hI_CXSnNpLesfYkJRPit2Ik5tRXJBycKhXu-uUHxB1Hoew?purpose=inline)

- User opens the transfer screen.
- New phone scans the QR code.
- Server checks token validity and new-device eligibility.

**Step 3 — Old Phone Confirmation**

[Secure mobile transactions with biometric payment solutions. M-commerce contactless transactions using fingerprint authentication for e-commerce payments on mobile phones. Flat vector illustration](https://images.openai.com/static-rsc-4/fVwdKJx3nQfNqYR6oCgV_eMYkqb8uuOocGGdMeuFkUhp-Mg_NTjnCoS2PseYQWHrKDgNMUdV3ZEqMEjybcd7E0IO90B-xLmKNKBPK8l8iwBnm6ITSbp2Lutr5AUs-wGnhqf_fRwwlwUBTQLh5FpaQzoFF0NCgmYpY9wBQvBALIdzi5446JOn6mNodWLDcHun?purpose=inline)

- Old phone displays the transfer confirmation.
- User authorizes using biometric authentication or device passcode.

**Step 4 — Server Executes Transfer**

**Transfer Authorized**

- Token consumed.
- Old binding removed.
- New binding created.
- Old sessions revoked.
- New device receives a new session.

### **5.3 Token Security**

The QR token must:

- Be cryptographically random.
- Expire after 120 seconds.
- Be single-use.
- Be stored securely on the server.
- Be consumed atomically.
- Be invalidated after failed or expired transfer attempts according to security policy.

The QR should contain an opaque, short-lived transfer credential, not an account password, provider token or long-lived session token.

### **5.4 Transfer Restrictions**

Transfer must be rejected if:

- Token has expired.
- Token has already been consumed.
- Old-device confirmation fails.
- New device already has an ineligible Guest Account.
- Device eligibility checks fail.

### **5.5 Lost Old Phone**

If the old phone is lost:

1. User installs NEXUS on a replacement phone.
2. User authenticates using Google or Apple.
3. Server resolves the existing Nexus Account.
4. Server checks account and device eligibility.
5. User can establish a new device binding through the approved recovery flow.

This is an alternative to QR transfer and must have its own account-recovery security controls. It must not silently bypass account ownership verification.

## **6. Premium Entitlement System — v1.3**

**Account-based ownership**

The most important Premium rule is:

**Premium belongs to `account_id`, not `device_hash`.**

This ensures that an authorized phone replacement does not automatically remove Premium access.

### **6.1 Premium Ownership**

**Nexus Account**

# **Premium Active**

entitlements.account_id

**Old Phone**

Binding removed

**New Phone**

New binding

**Premium remains with the Nexus Account**

### **6.2 Premium Eligibility**

| **Account Type** | **Premium Purchase** |
| --- | --- |
| Guest | Not allowed |
| Google Account | Allowed |
| Apple Account | Allowed |

Premium requires an eligible authenticated Nexus Account.

### **6.3 Platform Restrictions**

- Google Play purchases are processed on Android.
- Apple App Store purchases are processed on iOS.
- A platform purchase must be validated by the NEXUS server.
- Client-side purchase success alone must not activate Premium.

### **6.4 Purchase Flow**

1. User selects a Premium subscription.
2. Client initiates the appropriate store purchase.
3. Store returns purchase information.
4. Client sends the receipt or purchase token to NEXUS.
5. Server validates it with the appropriate store.
6. Server checks purchase ownership and transaction status.
7. Server creates or updates the **`entitlements`** record.
8. Client refreshes account entitlement status.

### **6.5 Restore Purchases**

When a user changes phones:

1. User logs in to the existing Nexus Account.
2. User selects Restore Purchases.
3. Client requests the relevant platform purchase information.
4. Server validates the purchase with Apple or Google.
5. Server checks whether it is already associated with another Nexus Account.
6. Server restores entitlement to the legitimate account.
7. Premium becomes available on the authorized device.

### **6.6 Premium Restrictions**

- One subscription cannot be linked to two Nexus Accounts.
- Guest Accounts cannot purchase Premium.
- A device change does not transfer ownership to a different Nexus Account.
- Receipt validation is mandatory.
- Refunds must update entitlement status.
- Cancellations must update renewal status.
- Renewals must update subscription expiry and entitlement state.

An important distinction: cancelling a subscription generally stops future renewal; it does not necessarily terminate current paid access immediately. The server should retain access until the verified entitlement expiry unless a refund, revocation or other store event requires earlier removal.

## **7. Identity Database Relationships**

The consolidated database design is:

mermaid

```

erDiagram
    accounts ||--o{ auth_identities : owns
    accounts ||--o{ device_bindings : has
    accounts ||--o{ sessions : authenticates
    accounts ||--o{ entitlements : receives
    accounts ||--o{ transfer_tokens : authorizes
    device_bindings ||--o{ sessions : supports

    accounts {
        uuid account_id PK
        string account_type
        string status
        timestamp created_at
    }

    auth_identities {
        uuid identity_id PK
        uuid account_id FK
        string provider
        string provider_sub
    }

    device_bindings {
        uuid binding_id PK
        uuid account_id FK
        string device_hash
        string status
    }

    sessions {
        uuid session_id PK
        uuid account_id FK
        uuid binding_id FK
        string refresh_token_hash
        timestamp expires_at
    }

    device_cooldowns {
        uuid cooldown_id PK
        string device_hash
        timestamp expires_at
    }

    entitlements {
        uuid entitlement_id PK
        uuid account_id FK
        string platform
        string status
        timestamp expires_at
    }

    transfer_tokens {
        uuid transfer_id PK
        uuid account_id FK
        string token_hash
        timestamp expires_at
        boolean consumed
    }
```

This is a logical relationship diagram. Exact indexes, constraints, and additional audit fields should be specified in the implementation schema.

## **8. Identity Security Rules**

The following rules are mandatory for the consolidated design.

| **Security Area** | **Requirement** |
| --- | --- |
| Authentication | Server-side Google/Apple verification |
| Provider identity | Unique provider + subject |
| Device binding | One active account binding per device |
| Device hash | HMAC-SHA256 |
| Server secret | Pepper never exposed to clients |
| Session | Refresh-token protection and revocation |
| QR transfer | 120-second, single-use token |
| Transfer confirmation | Old-device authorization |
| Premium | Server-side receipt validation |
| Guest | No Premium purchase |
| Abuse logging | No raw Device ID or Account ID |
| Account deletion | Session and binding removal |
| Cooldown | 30 days |

## **9. Identity Test Cases**

The original Identity v1.2 tests 1–20 and v1.3 tests 21–35 should remain the authoritative test baseline.

The major verification groups are:

| **Test Group** | **Expected Result** |
| --- | --- |
| Google Login | Correct account resolution |
| Apple Login | Correct account resolution |
| Guest Login | Guest account created |
| Device Binding | No conflicting active binding |
| Logout | Binding remains |
| Resume | Existing account restored |
| Sign out other devices | Other sessions revoked |
| Account Deletion | Binding removed and cooldown started |
| Device Hash | Correct HMAC output |
| Abuse Logging | Only approved pseudonymous fields |
| QR Expiry | Expired transfer rejected |
| QR Replay | Reused token rejected |
| QR Confirmation | Old-device approval required |
| Guest on new device | Transfer rejected |
| Premium Purchase | Server validates receipt |
| Premium Restore | Existing account entitlement restored |
| Duplicate Purchase | Cannot associate with two accounts |
| Refund | Entitlement updated |
| Subscription Cancel | Renewal status updated |

## **10. Final Identity System Rules**

The following are the core non-negotiable design decisions:

1. **No phone OTP or SMS authentication.**
2. Google, Apple and Guest are the supported login methods.
3. Device Identity, Provider Identity and Nexus Account remain separate.
4. Device Hash uses HMAC-SHA256 with a server-side Pepper.
5. One device can have only one active account binding.
6. Logout does not delete the device binding.
7. Account Deletion removes binding and initiates the 30-day cooldown.
8. QR Phone Transfer uses a 120-second single-use token.
9. The old phone must authorize QR transfer.
10. Premium belongs to the Nexus Account, not the device.
11. Guest Accounts cannot purchase Premium.
12. Google Play and Apple purchases must be verified server-side.
13. Premium cannot be duplicated across multiple Nexus Accounts.
14. Abuse Logs retain Device Hash events for 90 days.
15. Identity security decisions must be enforced server-side, not trusted to Flutter client logic.

**Final architectural principle:** NEXUS Identity must provide continuity of account ownership across devices without sacrificing security, privacy, or subscription ownership.

The v1.2 Identity specification remains the foundation. The v1.3 QR Phone Transfer and account-based Premium entitlement rules extend that foundation without replacing the original login resolution, database, or device-binding architecture.

[**Nexus Production Upgrade Plan — Premium Android**](https://app.notion.com/p/Nexus-Production-Upgrade-Plan-Premium-Android-42f520cd152c805a864aef7908969b0e?pvs=21)

[**Master Engineering Instructions**](https://app.notion.com/p/Master-Engineering-Instructions-42f520cd152c8007a1dde27195cb26d8?pvs=21)

[Nexus Production လမ်းညွှန်](https://app.notion.com/p/Nexus-Production-430520cd152c81ef85ede879ad19223f?pvs=21)

[](https://app.notion.com/p/430520cd152c819a8e42ef7e69b6b42e?pvs=21)