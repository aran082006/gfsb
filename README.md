# GFSB Room Booking System

A room booking system for the Gibraltar Federation of Small Businesses (GFSB), built as a Year 3 group project at the University of Gibraltar. It is based on the open-source LibreBooking 7.1.0, running in Docker, with a redesigned interface.

This is a student project, not an official GFSB product.

**Tech:** Docker and Docker Compose, MariaDB, Smarty (PHP) templates, CSS, JavaScript (FullCalendar), AWS EC2, Git.

## My part

- Redesigned the interface: dashboard, calendars, booking form, "Find a Time", room list and menus, following the client's brand.
- Ran LibreBooking in Docker on AWS EC2 with my group, set up daily database backups and patched a PHP vulnerability.
- Built this repository's local sandbox and Dockerfile.

The redesign was tested in the local sandbox and then deployed to the live server on AWS EC2.

## What is in the repository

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

- **Local sandbox:** each file is mounted read-only with `docker-compose.yml` (see `sandbox/`). Edit, restart the `app` service, press Ctrl+Shift+R.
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

## Folders added for this repository

- `sandbox/`: local test environment. Copy `.env.example` to `.env`, set your own passwords, then run `docker compose up -d` inside the folder and open http://localhost:8080. A new sandbox starts empty, so run the LibreBooking installer the first time.
- `database/schema.sql`: database structure only (57 tables), without any data.

## Licence

These templates and the calendar script are modified copies of LibreBooking files (LibreBooking is released under GPL-3.0).
