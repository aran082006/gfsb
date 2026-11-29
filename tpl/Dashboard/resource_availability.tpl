{* GFSB: room availability shown as cards instead of an accordion list *}
<div class="dashboard gfsb-rooms availabilityDashboard" id="availabilityDashboard">
    <div class="gfsb-rooms-head">
        <div>
            <h2>Our rooms</h2>
            <div class="gfsb-rooms-sub">Availability for the next days &middot; Members &pound;20 per hour &middot; Non-members &pound;40 per hour</div>
            <p class="gfsb-rooms-help">Press <b>Reserve</b> on a free room, or open <b>Schedule</b> in the menu to find a time on any other day.</p>
        </div>
        <a class="gfsb-btn gfsb-btn-dark" href="{$Path}{Pages::CALENDAR}">See the full calendar</a>
    </div>

    {* Section settings *}
    {assign var=sections value=[
        [
            'title' => 'Available',
            'data' => $Available,
            'dateField' => 'NextTime',
            'label' => 'AvailableUntil',
            'badge' => 'gfsb-badge-free',
        ],
        [
            'title' => 'Unavailable',
            'data' => $Unavailable,
            'dateField' => 'ReservationEnds',
            'label' => 'AvailableBeginningAt',
            'badge' => 'gfsb-badge-busy',
        ],
        [
            'title' => 'UnavailableAllDay',
            'data' => $UnavailableAllDay,
            'dateField' => 'ReservationEnds',
            'label' => 'AvailableAt',
            'badge' => 'gfsb-badge-busy',
        ]
    ]}

    {* GFSB: loop over the three groups (Available, Unavailable, Unavailable all day) and print one card per room. *}
    {* Remembers if any room was printed, to show 'None' at the end *}
    {assign var=anyData value=false}

    {foreach from=$sections item=section}
        {assign var=hasData value=false}
        {* The cards are built first and printed later, so empty groups show no title *}
        {capture name=cards assign=cards}
            {foreach from=$Schedules item=s}
                {assign var=availability value=$section.data[$s->GetId()]}

                {if is_array($availability) && $availability|count > 0}
                    {assign var=hasData value=true}

                    {foreach from=$availability item=i}
                        {if $section.dateField == 'NextTime'}
                            {assign var=date value=$i->NextTime()}
                        {else}
                            {assign var=date value=$i->ReservationEnds()}
                        {/if}

                        {* Determine date format for future schedule availability *}
                        {assign var=dateFormat value='dashboard'}
                        {if $section.dateField == 'ReservationEnds' && $i->IsFutureScheduleAvailability()}
                            {assign var=dateFormat value='schedule_daily'}
                        {/if}

                        {* GFSB: one room card. {cycle} gives a fallback band colour; the CSS then colours it by resource-id.
The classes "availabilityItem", "resourceNameSelector" and "reserveButton" are LibreBooking's: its scripts use them. *}
                        <div class="gfsb-card availabilityItem">
                            <div class="gfsb-card-band {cycle values='gfsb-band-1,gfsb-band-2,gfsb-band-3,gfsb-band-4'}"></div>
                            <div class="gfsb-card-body">
                                <span class="gfsb-badge {$section.badge}">{translate key=$section.title}</span>
                                <h3 class="gfsb-card-title">
                                    <i resource-id="{$i->ResourceId()}" class="resourceNameSelector bi bi-info-circle-fill"></i>
                                    <a resource-id="{$i->ResourceId()}" class="resourceNameSelector"
                                        href="{$Path}{Pages::SCHEDULE}?{QueryStringKeys::SCHEDULE_ID}={$s->GetId()}&{QueryStringKeys::RESOURCE_ID}={$i->ResourceId()}{if ($section.dateField == 'ReservationEnds') && $date}&{QueryStringKeys::START_DATE}={format_date date=$date timezone=$Timezone key=url}{/if}">
                                        {$i->ResourceName()}
                                    </a>
                                </h3>

                                <div class="gfsb-card-availability availability">
                                    {if $date != null}
                                        {translate key=$section.label}
                                        {format_date date=$date timezone=$Timezone key=$dateFormat}
                                    {else}
                                        <span class="no-data fst-italic">
                                            {translate key=AllNoUpcomingReservations args=30}
                                        </span>
                                    {/if}
                                </div>

                                <a class="gfsb-btn gfsb-btn-dark gfsb-card-button reserveButton"
                                    href="{$Path}{Pages::RESERVATION}?{QueryStringKeys::RESOURCE_ID}={$i->ResourceId()}{if ($section.dateField == 'ReservationEnds') && $date}&{QueryStringKeys::START_DATE}={format_date date=$date timezone=$Timezone key=url_full}{/if}">
                                    {translate key=Reserve}
                                </a>
                            </div>
                        </div>
                    {/foreach}
                {/if}
            {/foreach}
        {/capture}

        {* Print the group only if it has rooms ('Available' needs no title) *}
        {if $hasData}
            {assign var=anyData value=true}
            {if $section.title != 'Available'}
                <div class="gfsb-section-title">{translate key=$section.title}</div>
            {/if}
            <div class="gfsb-cards">{$cards}</div>
        {/if}
    {/foreach}

    {* No rooms at all: show 'None' *}
    {if !$anyData}
        <div class="no-data text-center fst-italic fs-5">
            {translate key=None}
        </div>
    {/if}
</div>
