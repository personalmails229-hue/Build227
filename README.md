BuildMate - Escrow + Wallet (Demo)
=================================

This project is a demo scaffold implementing an Escrow + Wallet flow, integrating Razorpay client checkout (demo) and Firebase-ready services (Firestore).

Key features:
- Contractor pays into Escrow when posting job or paying advance.
- Escrow holds funds until job completion; funds released to Labour wallet minus 7% commission.
- Wallet allows Labours to check balance and request withdrawal (payouts require backend).
- Razorpay client triggers payment; backend must verify and perform server-side transfers/payouts (recommended).
- Add google-services.json under android/app/ to enable Firebase when building.

Files to review:
- lib/services/wallet_service.dart  -> wallet & escrow logic (client-side bookkeeping; backend required for real money movement)
- lib/services/payment_service.dart -> Razorpay checkout trigger and callbacks (client)
- lib/services/firestore_service.dart -> Firestore schema helpers
- lib/screens/wallet_screen.dart    -> Wallet UI (top-up, withdraw, balances)
- backend_sample.md                 -> Node.js snippets for server-side verification and transfers

Important: Real money transfers MUST be handled server-side. This demo shows client flow and Firestore bookkeeping to reflect balances.
