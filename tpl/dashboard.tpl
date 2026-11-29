{include file='globalheader.tpl'}

{* GFSB: welcome hero *}
<section class="gfsb-hero">
	<div class="gfsb-hero-text">
		<small class="gfsb-kicker">GFSB HOUSE &middot; IRISH TOWN</small>
		<h1>Book your<br>meeting room.</h1>
		<p>Check what is free and book it. Four rooms, seven days a week.</p>
		<div class="gfsb-hero-buttons">
			<a class="gfsb-btn gfsb-btn-dark" href="{$Path}{Pages::CALENDAR}">Book a room</a>
			<a class="gfsb-btn" href="{$Path}{Pages::CALENDAR}">See the calendar</a>
		</div>
	</div>
	{* GFSB: decorative logo squares, hidden from screen readers *}
	<div class="gfsb-hero-side" aria-hidden="true">
			<div class="gfsb-sqlogo"><b>G</b><b>F</b><b>S</b><b>B</b></div>
			<div class="gfsb-arrowsq">&#8599;</div>
	</div>
</section>

{* GFSB: three steps that explain how booking works *}
<div class="gfsb-steps">
	<div><span class="gfsb-num">1</span><div><b>Choose a room</b><span>Pick one of our four rooms and a free time.</span></div></div>
	<div><span class="gfsb-num">2</span><div><b>Choose your time</b><span>Pick the hours in 30-minute steps.</span></div></div>
	<div><span class="gfsb-num">3</span><div><b>It is booked</b><span>Free time is confirmed at once.</span></div></div>
</div>

{* LibreBooking's own dashboard blocks (each one loads itself) *}
<div class="accordion" id="page-dashboard">
	<div id="dashboardList">
		{foreach from=$items item=dashboardItem}
			<div>{$dashboardItem->PageLoad()}</div>
		{/foreach}
		{* GFSB: contact block, shown as one more dashboard block *}
		<div class="gfsb-help">
			<div class="gfsb-help-head">Need a hand?</div>
			<p>GFSB House, 122 Irish Town<br>gfsb@gfsb.gi<br>+350 200 47722</p>
		</div>
	</div>

	{include file="javascript-includes.tpl"}

	{jsfile src="reservationPopup.js"}
	{jsfile src="dashboard.js"}
	{jsfile src="resourcePopup.js"}
	{jsfile src="ajax-helpers.js"}

	<script type="text/javascript">
		$(document).ready(function() {

			var dashboardOpts = {
				reservationUrl: "{Pages::RESERVATION}?{QueryStringKeys::REFERENCE_NUMBER}=",
				summaryPopupUrl: "ajax/respopup.php",
				scriptUrl: '{$ScriptUrl}'
			};

			var dashboard = new Dashboard(dashboardOpts);
			dashboard.init();
		});
	</script>
</div>

<div id="wait-box" class="modal fade" aria-labelledby="update-boxLabel" data-bs-backdrop="static" aria-hidden="true">
	<div class="modal-dialog modal-dialog-centered">
		<div class="modal-content">
			<div class="modal-body">
				<div id="creatingNotification">
					{include file='wait-box.tpl' translateKey='Working'}
				</div>
				<div id="result" class="text-center"></div>
			</div>
		</div>
	</div>
</div>
{include file='globalfooter.tpl'}

