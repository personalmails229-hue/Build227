/* Backend notes for Escrow+Wallet:
 - Create orders using Razorpay server-side API and return order_id to client.
 - Verify payment signature server-side and capture payment.
 - When verified, create an escrow document in Firestore with status 'held'.
 - When job completes, server calculates labour share (93%) and commission (7%), then initiates transfer/payout and updates Firestore.
 - For payouts use Razorpay Transfers/Payouts or a payout provider.
*/
