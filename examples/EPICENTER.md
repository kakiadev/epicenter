# Epicenter

**The one thing:** A freelancer can paste their hours for the month and get a correct invoice PDF.

**Done when:** I paste last month's hours from my spreadsheet and download a PDF I would send to a
client, without editing it.

## Not now
- Accounts and login (single user, local file)
- Sending invoices by email
- Multiple currencies
- Recurring invoices
- Client portal
- Stripe payments
- Time tracking (people already have a spreadsheet)
- Dark mode
- Mobile app

## Decisions
- 2026-12-11: Everything in one JSON file. No database until there are two users.
- 2026-12-11: Render the PDF from HTML with the browser's print, not a PDF library. Revisit if page
  breaks go wrong.
