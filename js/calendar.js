/*
 * GFSB Room Booking: calendar.js
 * This is LibreBooking 7.1.0's own Web/scripts/calendar.js with GFSB changes.
 * Every change is marked with a comment that starts with "GFSB:". In short:
 *   1. The month view shows five whole weeks starting from the week of the chosen day (view "dayGridThirty").
 *   2. My Calendar also has an Agenda view (a list, view "gfsbAgenda").
 *   3. The arrows jump five weeks (month and agenda) instead of one month.
 *   4. The room filter <select> is replaced by a dropdown with a colour square per room.
 *   5. Each reservation passes its room colour to the CSS (--gfsb-rc) instead of painting itself.
 *   6. Clicking an empty day opens the new reservation form straight away.
 * The styles are in css/gfsb-branding.css (section 5).
 */
function Calendar(opts) {
  var _options = opts;
  var _fullCalendar;
  var dateVar = null;

  var dayDialog = $('#dayDialog');

  var elements = {
    loadingIndicator: $('#loadingIndicator'),
    moveReservationForm: $('#moveReservationForm'),
    moveReferenceNumber: $('#moveReferenceNumber'),
    moveStartDate: $('#moveStartDate'),
    moveErrorOk: $('#moveErrorOk'),
    moveErrorDialog: $('#moveErrorDialog'),
    moveErrorsList: $('#moveErrorsList'),
  };

  // Helper functions for FullCalendar v6

  function mapCurrentViewToLegacy(viewType) {
    switch (viewType) {
      case 'timeGridWeek':
      case 'listWeek':
        return 'agendaWeek';
      case 'timeGridDay':
      case 'listDay':
        return 'agendaDay';
      case 'listMonth':
      case 'dayGridMonth':
      default:
        return 'month';
    }
  }

  // GFSB: the default view is our five-week month ('dayGridThirty')
  function mapLegacyViewToCurrent(viewName) {
    switch (viewName) {
      case 'agendaWeek':
        return 'timeGridWeek';
      case 'agendaDay':
        return 'timeGridDay';
      case 'month':
      default:
        return 'dayGridThirty';
    }
  }

  function getTimeFormatOptions(format) {
    switch (format) {
      case 'H:i':
        return { hour: '2-digit', minute: '2-digit', hour12: false };
      case 'G:i':
      case 'G.i':
        return { hour: 'numeric', minute: '2-digit', hour12: false };
      case 'h:i':
        return { hour: '2-digit', minute: '2-digit', hour12: true, meridiem: false };
      case 'h:i A':
      case 'h:i a':
        return { hour: '2-digit', minute: '2-digit', hour12: true, meridiem: 'short' };
      case 'g:i A':
      case 'g:i a':
        return { hour: 'numeric', minute: '2-digit', hour12: true, meridiem: 'short' };
      default:
        return { hour: '2-digit', minute: '2-digit', hour12: false };
    }
  }

  Calendar.prototype.init = function () {
    function showLoadingIndicator() {
      elements.loadingIndicator.removeClass('d-none');
    }

    function hideLoadingIndicator() {
      elements.loadingIndicator.addClass('d-none');
    }

    // GFSB: step 35 days (five weeks) in the long view, a week in the week views and a day in the day view
    function gfsbStep(direction) {
      var type = _fullCalendar.view.type;
      // 35 days for the five-week views, 1 for the day view, 7 for week views
      var days = (type === 'dayGridThirty' || type === 'gfsbAgenda') ? 35 : type === 'timeGridDay' ? 1 : 7;
      var d = new Date(_fullCalendar.getDate().getTime());
      d.setDate(d.getDate() + direction * days);
      return d;
    }

    var calendarElement = document.getElementById('calendar');
    var timeFormat = getTimeFormatOptions(_options.timeFormat);

    _fullCalendar = new FullCalendar.Calendar(calendarElement, {
      themeSystem: 'standard',
      // GFSB: toolbar with our two custom buttons (prev30/next30); Month for Bookings, Month and Agenda for My Calendar
      headerToolbar: {
        left: 'prev30,next30,today',
        center: 'title',
        // This file is shared by both pages: My Calendar is recognised by its page id or address.
        right: (document.getElementById('page-my-calendar') || /my-calendar/.test(window.location.pathname)) ? 'dayGridThirty,gfsbAgenda' : 'dayGridThirty',
      },
      buttonText: {
        today: _options.todayText,
      },
      // GFSB: arrows that jump five weeks (see gfsbStep)
      customButtons: {
        prev30: {
          icon: 'chevron-left',
          click: function () {
            _fullCalendar.gotoDate(gfsbStep(-1));
          },
        },
        next30: {
          icon: 'chevron-right',
          click: function () {
            _fullCalendar.gotoDate(gfsbStep(1));
          },
        },
      },
      // GFSB: rows follow the CSS min-height instead of the calendar's aspect ratio
      height: 'auto',
      allDaySlot: false,
      weekNumbers: _options.showWeekNumbers,
      initialView: mapLegacyViewToCurrent(_options.view),
      initialDate: _options.defaultDate,
      locale: document.documentElement.lang.slice(0, 2) || 'en',
      events: {
        url: _options.eventsUrl,
        extraParams: function () {
          return Object.assign({}, _options.eventsData);
        },
      },
      eventDidMount: function (info) {
        if (!_.isEmpty(info.event.id) && !$(info.el).hasClass('unreservable')) {
          $(info.el).attachReservationPopup(info.event.id);
        }

        var eventBackgroundColor = info.event.backgroundColor;
        var eventTextColor = info.event.textColor;

        var startStr;
        // Use currentStart to maintain a stable URL across all main views
        switch (info.view.type) {
          case 'dayGridThirty':
          case 'dayGridMonth':
          case 'timeGridWeek':
          case 'timeGridDay':
          case 'listWeek':
          case 'listDay':
            // GFSB: in the five-week view keep the chosen day, so the user comes back to the same weeks
            startStr = dateHelper.formatDate(info.view.type === 'dayGridThirty' ? _fullCalendar.getDate() : info.view.currentStart);
            break;
          default:
            startStr = dateHelper.formatDate(info.event.start);
        }
        var redirect =
          _options.returnTo +
          encodeURIComponent('?ct=' + mapCurrentViewToLegacy(info.view.type) + '&start=' + startStr);
        var finalUrl = info.event.url ? info.event.url.replace('[redirect]', redirect) : null;
        if (finalUrl) {
          info.el.setAttribute('href', finalUrl);
        }

        var styleTargets = [info.el];
        var innerAnchor = info.el.querySelector('a.fc-event, a.fc-daygrid-event, a.fc-timegrid-event, a.fc-list-event');
        if (innerAnchor) {
          styleTargets.push(innerAnchor);
        }

        // GFSB: the room colour goes to a CSS variable; the stylesheet draws the soft label with a coloured bar
        // info.event.backgroundColor is the colour of the room, set by the administrator.
        if (eventBackgroundColor) {
          styleTargets.forEach(function (target) {
            target.style.setProperty('--gfsb-rc', eventBackgroundColor);
          });
        }
      },
      eventClick: function (info) {
        var startStr =
          // GFSB: same rule as above when a reservation is clicked
          (info.view.type === 'dayGridMonth' || info.view.type === 'dayGridThirty')
            ? dateHelper.formatDate(info.view.type === 'dayGridThirty' ? _fullCalendar.getDate() : info.view.currentStart)
            : dateHelper.formatDate(info.event.start);
        var redirect =
          _options.returnTo +
          encodeURIComponent('?ct=' + mapCurrentViewToLegacy(info.view.type) + '&start=' + startStr);
        var finalUrl = info.event.url ? info.event.url.replace('[redirect]', redirect) : null;
        if (finalUrl) {
          info.jsEvent.preventDefault();
          window.location = finalUrl;
        }
      },
      dateClick: dayClick,
      firstDay: _options.firstDay,
      views: {
        // GFSB: five whole weeks starting on the first day of the week that contains the chosen day
        dayGridThirty: {
          type: 'dayGrid',
          buttonText: _options.monthText,
          visibleRange: function (d) {
            // five whole weeks, starting on the first day of the week that contains the chosen day
            var s = new Date(d.getTime());
            s.setHours(0, 0, 0, 0);
            // Move back to the first day of the week (0 = Sunday); "+ 7) % 7" keeps the result positive.
            var firstDay = parseInt(_options.firstDay, 10) || 0;
            s.setDate(s.getDate() - ((s.getDay() - firstDay + 7) % 7));
            var e = new Date(s.getTime());
            // The end date is exclusive: 35 days = 5 rows of 7.
            e.setDate(e.getDate() + 35);
            return { start: s, end: e };
          },
        },
        // GFSB: agenda (list) view from the chosen day, five weeks ahead
        gfsbAgenda: {
          type: 'list',
          buttonText: 'Agenda',
          visibleRange: function (d) {
            // from the chosen day, five weeks ahead
            var s = new Date(d.getTime());
            s.setHours(0, 0, 0, 0);
            var e = new Date(s.getTime());
            e.setDate(e.getDate() + 35);
            return { start: s, end: e };
          },
        },
        timeGridDay: { buttonText: _options.dayText, slotLabelFormat: timeFormat },
        timeGridWeek: { buttonText: _options.weekText, slotLabelFormat: timeFormat },
        listWeek: { buttonText: _options.listText || 'List' },
      },
      slotLabelFormat: timeFormat,
      eventTimeFormat: timeFormat,
      loading: function (isLoading) {
        if (isLoading) {
          showLoadingIndicator();
        } else {
          hideLoadingIndicator();
        }
      },
      eventDrop: function (info) {
        var handleMoveResponse = function (result) {
          hideLoadingIndicator();
          if (result.errors.length > 0) {
            info.revert();

            var messages = result.errors.join('</li><li>');
            messages = '<li>' + messages + '</li>';
            elements.moveErrorsList.empty().append(messages);
            elements.moveErrorDialog.modal('show');
          }
        };

        elements.moveReferenceNumber.val(info.event.id);
        elements.moveStartDate.val(dateHelper.formatDate(info.event.start, true));
        ajaxPost(elements.moveReservationForm, _options.moveReservationUrl, showLoadingIndicator, handleMoveResponse);
      },
    });

    _fullCalendar.render();

    // GFSB: custom dropdown that drives the hidden <select id="calendarFilter">
    (function () {
      var select = $('#calendarFilter');
      // Pages without the room filter: do nothing.
      if (!select.length) {
        return;
      }
      // One colour per room, in the order of the filter list (same order as the rooms in the admin panel).
      var colors = ['#00BCF2', '#FC5914', '#FFFF14', '#FF148A'];
      var wrap = $('<div class="gfsb-dd"></div>');
      var btn = $('<button type="button" class="gfsb-dd-btn" aria-haspopup="listbox" aria-expanded="false"></button>');
      var btnDot = $('<i class="gfsb-dot"></i>');
      var btnLabel = $('<span class="gfsb-dd-label"></span>');
      btn.append(btnDot).append(btnLabel);
      var list = $('<ul class="gfsb-dd-list" role="listbox"></ul>');
      var items = [];
      var roomIndex = 0;
      select.find('option').each(function () {
        var opt = $(this);
        var value = opt.val();
        // Keep "All Reservations" (value 's') and the rooms; skip the schedule entry (for example 's1').
        if (opt.hasClass('schedule') && value !== 's') {
          return;
        }
        // Only rooms get a colour; 'All Reservations' has none.
        var color = '';
        if (opt.hasClass('resource')) {
          color = colors[roomIndex % colors.length];
          roomIndex++;
        }
        var item = $('<button type="button" class="gfsb-dd-item" role="option"></button>');
        if (color) {
          item.append($('<i class="gfsb-dot"></i>').css('background', color));
        }
        item.append(document.createTextNode(opt.text().trim()));
        item.attr('data-value', value).data('color', color);
        // Choosing an item changes the hidden <select>, so LibreBooking's own filter code does the work.
        item.on('click', function () {
          select.val(value).trigger('change');
          close();
        });
        items.push(item);
        list.append($('<li></li>').append(item));
      });
      // Closes the list and tells screen readers it is closed (aria-expanded).
      function close() {
        wrap.removeClass('open');
        btn.attr('aria-expanded', 'false');
      }
      // Marks the selected option and copies its name and colour to the button.
      function sync() {
        var current = String(select.val());
        $.each(items, function (i, item) {
          var on = item.attr('data-value') === current;
          item.toggleClass('on', on);
          if (on) {
            btnLabel.text(item.text());
            var color = item.data('color');
            btnDot.css('background', color || 'transparent').toggle(!!color);
          }
        });
      }
      // stopPropagation: the click does not reach 'document', which would close the list at once.
      btn.on('click', function (e) {
        e.stopPropagation();
        var open = !wrap.hasClass('open');
        wrap.toggleClass('open', open);
        btn.attr('aria-expanded', String(open));
      });
      // Clicking outside or pressing Escape closes the list.
      $(document).on('click', close).on('keydown', function (e) {
        if (e.key === 'Escape') {
          close();
        }
      });
      // Keeps the dropdown in step with the hidden <select>, also on first load.
      select.on('change', sync);
      sync();
      wrap.append(btn).append(list);
      // Put the dropdown inside the calendar toolbar so everything sits on one line.
      var toolbar = $('.fc-header-toolbar').first();
      if (toolbar.length) {
        toolbar.append(wrap);
      } else {
        $('#filter').append(wrap);
      }
    })();

    $('.reservation').each(function (index, value) {
      var refNum = $(this).attr('refNum');
      if (!$(value).hasClass('unreservable')) {
        value.attachReservationPopup(refNum);
      }
    });

    $('#calendarFilter').on('change', function () {
      var sid = '';
      var rid = '';
      var gid =
        typeof _options.eventsData.gid !== 'undefined'
          ? _options.eventsData.gid
          : typeof getQueryStringValue === 'function'
            ? getQueryStringValue('gid')
            : '';

      if ($(this).find(':selected').hasClass('schedule')) {
        sid = $(this).val().replace('s', '');
      } else {
        sid = $(this).find(':selected').prevAll('.schedule').val().replace('s', '');
        rid = $(this).val().replace('r', '');
      }

      _options.eventsData.sid = sid;
      _options.eventsData.rid = rid;
      _options.eventsData.gid = gid;
      _options.dayClickUrl = _options.dayClickUrlTemplate
        .replace('[sid]', sid)
        .replace('[rid]', rid)
        .replace('[gid]', gid);
      _options.reservationUrl = _options.reservationUrlTemplate
        .replace('[sid]', sid)
        .replace('[rid]', rid)
        .replace('[gid]', gid);
      _fullCalendar.refetchEvents();

      rebindSubscriptionData(rid, sid, gid);
    });

    $('#subscriptionContainer').on('click', '#turnOffSubscription', function (e) {
      e.preventDefault();
      PerformAsyncAction(
        $(this),
        function () {
          return opts.subscriptionDisableUrl;
        },
        null,
        function () {
          return rebindSubscriptionData('', '', '');
        }
      );
    });

    $('#subscriptionContainer').on('click', '#turnOnSubscription', function (e) {
      e.preventDefault();
      PerformAsyncAction(
        $(this),
        function () {
          return opts.subscriptionEnableUrl;
        },
        null,
        function () {
          return rebindSubscriptionData('', '', '');
        }
      );
    });

    dayDialog.find('a').click(function (e) {
      e.preventDefault();
    });

    $('#dayDialogCancel').click(function (e) {
      dayDialog.addClass('d-none');
    });

    $('#dayDialogView').click(function (e) {
      drillDownClick();
    });

    $('#dayDialogCreate').click(function (e) {
      openNewReservation();
    });

    $('#showResourceGroups').click(function (e) {
      e.preventDefault();

      var resourceGroupsContainer = $('#resourceGroupsContainer');

      if (resourceGroupsContainer.is(':visible')) {
        resourceGroupsContainer.hide();
      } else {
        if (!resourceGroupsContainer.data('positionSet')) {
          resourceGroupsContainer.position({
            my: 'left top',
            at: 'right bottom',
            of: '#showResourceGroups',
          });
        }
        resourceGroupsContainer.data('positionSet', true);
        resourceGroupsContainer.show();
      }
    });

    elements.moveErrorOk.click(function (e) {
      e.preventDefault();
      elements.moveErrorDialog.modal('hide');
    });

    function selectOwner(ui, textbox) {
      textbox.val(ui.item.label);
      _options.eventsData.uid = ui.item.value;
      _fullCalendar.refetchEvents();
    }

    function selectParticipant(ui, textbox) {
      textbox.val(ui.item.label);
      _options.eventsData.pid = ui.item.value;
      _fullCalendar.refetchEvents();
    }

    const ownerFilter = $('#ownerFilter');
    const participantFilter = $('#participantFilter');

    if (ownerFilter.length !== 0) {
      ownerFilter.userAutoComplete(opts.autocompleteUrl, selectOwner);
    }

    if (participantFilter.length !== 0) {
      participantFilter.userAutoComplete(opts.autocompleteUrl, selectParticipant);
    }

    $('#clearUserFilter').on('click', function (e) {
      _options.eventsData.uid = null;
      _options.eventsData.pid = null;
      ownerFilter.val('');
      participantFilter.val('');
      _fullCalendar.refetchEvents();
    });
  };

  Calendar.prototype.bindResourceGroups = function (resourceGroups, selectedNode) {
    if (resourceGroups.length == 0) {
      $('#showResourceGroups').hide();
      return;
    }

    // this is copied out of schedule.js, so this needs to be fixed

    function ChangeGroup(groupId) {
      RedirectToSelf('gid', /gid=\d+/i, 'gid=' + groupId, RemoveResourceId);
    }

    function ChangeResource(resourceId) {
      RedirectToSelf('rid', /rid=\d+/i, 'rid=' + resourceId, RemoveGroupId);
    }

    function RemoveResourceId(url) {
      if (!url) {
        url = window.location.href;
      }
      return url.replace(/&*rid=\d+/i, '');
    }

    function RemoveGroupId(url) {
      return url.replace(/&*gid=\d+/i, '');
    }

    function RedirectToSelf(queryStringParam, regexMatch, substitution, preProcess) {
      var url = window.location.href;
      var newUrl = window.location.href;

      if (preProcess) {
        newUrl = preProcess(url);
        newUrl = newUrl.replace(/&{2,}/i, '');
      }

      if (newUrl.indexOf(queryStringParam + '=') != -1) {
        newUrl = newUrl.replace(regexMatch, substitution);
      } else if (newUrl.indexOf('?') != -1) {
        newUrl = newUrl + '&' + substitution;
      } else {
        newUrl = newUrl + '?' + substitution;
      }

      newUrl = newUrl.replace('#', '');

      window.location = newUrl;
    }

    var groupDiv = $('#resourceGroups');
    groupDiv.tree({
      data: resourceGroups,
      saveState: 'resourceCalendar',

      onCreateLi: function (node, $li) {
        if (node.type == 'resource') {
          $li.addClass('group-resource');
        }
      },
    });

    groupDiv.bind('tree.select', function (event) {
      if (event.node) {
        var node = event.node;
        if (node.type == 'resource') {
          ChangeResource(node.resource_id);
        } else {
          ChangeGroup(node.id);
        }
      }
    });

    if (selectedNode) {
      groupDiv.tree('openNode', groupDiv.tree('getNodeById', selectedNode));
    }
  };

  // GFSB: clicking a day goes straight to the new reservation form (no small dialog)
  var dayClick = function (info) {
    dateVar = new Date(info.date);

    if (!opts.reservable) {
      drillDownClick();
      return;
    }

    if (info.view.type.indexOf('timeGrid') === 0) {
      handleTimeClick();
    } else {
      openNewReservation();
    }
  };

  // GFSB: clicking a time slot also opens the new reservation form
  var handleTimeClick = function () {
    openNewReservation();
  };

  var rebindSubscriptionData = function (rid, sid, gid) {
    var url = _options.getSubscriptionUrl + '&rid=' + rid + '&sid=' + sid + '&gid=' + gid;
    ajaxGet(
      url,
      function () {
        // Disable the button while it may still reflect the previous filter's URL.
        $('#subscribeToCalendar').prop('disabled', true);
      },
      function (response) {
        // Re-enabling happens by replacement: the button lives inside #calendarSubscription
        // and is rendered fresh, enabled, and carrying the current filter's URL.
        $('#calendarSubscription').html(response);
      }
    );
  };

  var drillDownClick = function () {
    if (_fullCalendar && dateVar) {
      _fullCalendar.changeView('timeGridDay', dateVar);
      dayDialog.addClass('d-none');
    }
  };

  var openNewReservation = function () {
    var view = _fullCalendar.view;
    var end = new Date(dateVar.getTime() + 30 * 60000);
    var start = dateHelper.formatDate(dateVar);

    // GFSB: with "All reservations" no room is chosen yet: start with the first room (it can be changed in the form)
    var reservationUrl = _options.reservationUrl;
    var firstRoom = $('#calendarFilter option.resource').first().val();
    // The regular expression matches an empty "rid=" parameter in the address; option values look like 'r3'.
    if (firstRoom && /([?&])rid=(&|$)/.test(reservationUrl)) {
      reservationUrl = reservationUrl.replace(/([?&])rid=(&|$)/, '$1rid=' + firstRoom.replace('r', '') + '$2');
    }
    var url =
      reservationUrl +
      '&sd=' +
      getUrlFormattedDate(dateVar) +
      '&ed=' +
      getUrlFormattedDate(end) +
      '&redirect=' +
      _options.returnTo +
      encodeURIComponent('?ct=' + mapCurrentViewToLegacy(view.type) + '&start=' + start);
    window.location = url;
  };

  var getUrlFormattedDate = function (d) {
    return encodeURIComponent(dateHelper.formatDate(d, true));
  };
}
