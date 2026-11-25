# GFSB Room Booking: the official LibreBooking 7.1.0 image + our theme files.
# Build:  docker build -t gfsb-librebooking:1.0 .
# Nothing else changes: the database, config and uploads stay in their volumes.
FROM librebooking/librebooking:7.1.0

# styles and calendar script
COPY css/gfsb-branding.css /var/www/html/Web/css/custom-style.css
COPY js/calendar.js /var/www/html/Web/scripts/calendar.js

# templates (same files that the local sandbox mounts one by one)
COPY tpl/dashboard.tpl /var/www/html/tpl/dashboard.tpl
COPY tpl/globalheader.tpl /var/www/html/tpl/globalheader.tpl
COPY tpl/Dashboard/announcements.tpl /var/www/html/tpl/Dashboard/announcements.tpl
COPY tpl/Dashboard/dashboard_reservation.tpl /var/www/html/tpl/Dashboard/dashboard_reservation.tpl
COPY tpl/Dashboard/resource_availability.tpl /var/www/html/tpl/Dashboard/resource_availability.tpl
COPY tpl/Schedule/schedule-reservations-grid.tpl /var/www/html/tpl/Schedule/schedule-reservations-grid.tpl
