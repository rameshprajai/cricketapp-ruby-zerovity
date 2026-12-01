# Cricket club website (Ruby on Rails 8)

## Run it
Needs Ruby 3.2 or newer.

    bundle install
    bin/rails db:prepare
    ADMIN_EMAIL=you@example.com ADMIN_PASSWORD='choose-a-long-one' bin/rails db:seed
    bin/rails server

Open http://localhost:3000. Run tests with `bin/rails test`.

In development no email is sent. After signing up, copy the line starting
`Password setup link:` from the server output and open it in your browser.
(A copy of each email is also written to `tmp/mails/`.)

## Features
- Home, fixtures, results, teams, news, about
- Email sign-up, activation link, password set and reset, sign in and out (no third-party login)
- Junior accounts added by a parent or carer, with consent
- Membership requests approved or rejected by an administrator
- Admin pages for teams, fixtures, results and news

## Make it yours
- Club name, ground and contact details: `config/club.yml`
- Colours: the variables at the top of `public/site.css`

## Production
Set `SECRET_KEY_BASE`, `APP_HOST`, `SMTP_ADDRESS`, `SMTP_PORT`, `SMTP_USERNAME`,
`SMTP_PASSWORD`, and `mail_from` in `config/club.yml`. Keep `storage/` on a persistent disk.
