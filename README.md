# GFSB LibreBooking theme

Custom templates, CSS and calendar script for the GFSB Room Booking System (LibreBooking 7.1.0, UniGib Computer Science Year 3).

Only the files we changed live here. The rest is the unmodified LibreBooking image.

| File | Goes to (inside the container) |
|---|---|
| `css/gfsb-branding.css` | `/var/www/html/Web/css/custom-style.css` |
| `js/calendar.js` | `/var/www/html/Web/scripts/calendar.js` |
| `tpl/dashboard.tpl` | `/var/www/html/tpl/dashboard.tpl` |
| `tpl/globalheader.tpl` | `/var/www/html/tpl/globalheader.tpl` (menu, plus the scripts of the reservation form, Find a Time and Resources pages) |
| `tpl/Dashboard/announcements.tpl` | `/var/www/html/tpl/Dashboard/announcements.tpl` |
| `tpl/Dashboard/dashboard_reservation.tpl` | `/var/www/html/tpl/Dashboard/dashboard_reservation.tpl` |
| `tpl/Dashboard/resource_availability.tpl` | `/var/www/html/tpl/Dashboard/resource_availability.tpl` |
| `tpl/Schedule/schedule-reservations-grid.tpl` | `/var/www/html/tpl/Schedule/schedule-reservations-grid.tpl` |

## Two ways to use it

- **Local sandbox:** each file is mounted read-only with `docker-compose.yml` (see `librebooking-local`). Edit, restart the `app` service, press Ctrl+Shift+R.
- **Server:** build one image that contains the files (see `Dockerfile`):

```
docker build -t gfsb-librebooking:1.0 .
```

The image is the official `librebooking/librebooking:7.1.0` plus the files above. The database, `config.php` and uploads stay in their volumes.

## How the code is organised

- `css/gfsb-branding.css`: one file in 11 numbered sections (colours, base, login, dashboard, calendars, schedule grid, reservation form, Find a Time, Resources, reservation details, menu clean-up). Brand colours are variables at the top (`--gfsb-blue`, `--gfsb-ink`...).
- `tpl/globalheader.tpl`: LibreBooking's menu plus ONE script block at the end with four parts (reservation form, room dropdown, Find a Time, Resources) and shared helpers.
- `js/calendar.js`: LibreBooking's calendar script with changes marked `GFSB:` (see the comment at the top).
- Classes starting with `gfsb-` are ours. The scripts add them to the page; the CSS styles them.

## Settings that are NOT in these files

They live in the database or in `config.php`, so they must be repeated by hand on the server: rooms (names, capacity 50/12/4/4, colours, order, approval off), schedule name, announcement, logo and favicon (admin panel), calendar labels (`{title}`) and `title.required` in `config.php`, and SMTP.

The first commit holds the original 7.1.0 templates, so `git diff` shows exactly what we changed.
Do not commit passwords, `.env` files or keys.
