# GFSB LibreBooking theme

Custom templates and CSS for the GFSB Room Booking System (LibreBooking 7.1.0, UniGib Computer Science Year 3).

Only the files we changed live here. The rest is the unmodified LibreBooking image.

| File | Mounted at (inside the container) |
|---|---|
| `tpl/dashboard.tpl` | `/var/www/html/tpl/dashboard.tpl` |
| `tpl/Dashboard/resource_availability.tpl` | `/var/www/html/tpl/Dashboard/resource_availability.tpl` |
| `css/gfsb-branding.css` | `/var/www/html/Web/css/custom-style.css` |

The first commit holds the original 7.1.0 templates, so `git diff` shows exactly what we changed.
Do not commit passwords, `.env` files or keys.
