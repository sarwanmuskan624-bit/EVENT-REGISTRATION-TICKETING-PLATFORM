# Eventory — Event Registration & Ticketing

A responsive event discovery and ticketing platform built to match Project No. 3 in the supplied MERN capstone brief. The local demo includes event search and filters, event creation, attendee registration, QR-coded tickets, a ticket collection and organizer analytics. Demo bookings are stored in the browser so the experience works without external credentials.

## Stack

- React + Vite frontend
- Node.js + Express API
- Supabase (PostgreSQL) schema and API integration
- Razorpay Orders API integration for test-mode checkout
- QR ticket rendering and server-side check-in endpoint

## Run the demo

1. Install Node.js 20 or newer.
2. Run `npm install`.
3. Run `npm run dev` and open the local URL shown by Vite.

No secrets or database are required for the browser-only demo. Events, tickets and organizer-created events persist in local storage on the current device.

## Configure the backend

1. Copy `.env.example` to `.env` and set `SUPABASE_URL`, `SUPABASE_SERVICE_ROLE_KEY`, `RAZORPAY_KEY_ID`, and `RAZORPAY_KEY_SECRET`.
2. Run `supabase/schema.sql` in the Supabase SQL editor.
3. Start the API with `npm run server`.
4. Add `VITE_API_BASE=http://localhost:4000` to a local `.env` to point a frontend integration at the API.

The API exposes event, ticket, analytics, payment order, Razorpay signature verification, and check-in endpoints. Razorpay secrets remain server-side. Use Razorpay test credentials until you intentionally configure a production account.

## Deploy

Deploy the Vite frontend to Vercel or Netlify and the Express API to a Node host. Set the backend environment variables in the hosting dashboard, set the frontend API base URL, and allow the deployed frontend origin with `CLIENT_ORIGIN`. Configure database row-level security and access policies before using real attendee data. Static hosting alone runs the demo but does not enable server-backed payments, database sync, or check-in.
