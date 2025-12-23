
# expense-flow-backend (Backend Design)

This repository contains a simplified backend database design for a group
expense sharing application similar to Splitwise.

## Features
- User and group management
- Equal, exact, and percentage expense splitting
- Balance tracking (who owes whom)
- Settlement support

## Technology
- MySQL
- Single SQL file design

## Design Approach
Final split amounts are stored per user for each expense. This simplifies
balance calculation and supports multiple split types without schema changes.
