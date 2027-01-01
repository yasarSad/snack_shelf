# Snack Shelf

Tracks office snacks and flags what needs restocking.

**Live:** https://snack-shelf-phi.vercel.app (the first visit can take a minute)

I built this to learn Ruby on Rails and Vue, coming from Python and React.

## What it does
- Flags a snack when it drops below its minimum
- Saves every restock or use as history, in one transaction with the quantity
- Refuses any change that would take stock below zero

## Stack
Rails API, PostgreSQL, Vue, RSpec, SimpleCov, GitHub Actions, Render, Vercel

## Run it
```bash
bundle install
bin/rails db:prepare db:seed
bin/rails server
```

In a second terminal:

```bash
cd frontend
npm install
npm run dev
```

## Tests
```bash
bundle exec rspec
```

## Next
- Restock button on the page
- Login
