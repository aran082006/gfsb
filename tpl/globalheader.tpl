<!DOCTYPE html>
<html lang="{$HtmlLang}" dir="{$HtmlTextDirection}">

<head>
    <title>{if isset($TitleKey) && $TitleKey neq ''}{translate key=$TitleKey args=$TitleArgs}{else}{$Title}{/if}</title>
    <meta http-equiv="Content-Type" content="text/html; charset={$Charset}" />
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="robots" content="noindex" />
    {if isset($ShouldLogout) && $ShouldLogout}
        <meta http-equiv="REFRESH"
            content="{$SessionTimeoutSeconds};URL={$Path}logout.php?{QueryStringKeys::REDIRECT}={$smarty.server.REQUEST_URI|urlencode}" />
    {/if}
    <link rel="shortcut icon" href="{$Path}{$FaviconUrl}" />
    <link rel="icon" href="{$Path}{$FaviconUrl}" />
    <!-- JavaScript -->
    {if isset($UseLocalJquery) && $UseLocalJquery}
        {vendor_js src="jquery/3.3.1/jquery-3.3.1.min.js"}
        {vendor_js src="jquery-migrate/3.6.0/jquery-migrate-3.6.0.min.js"}
        {vendor_js src="jquery-ui/1.14.2/js/jquery-ui.1.14.2.min.js"}
        {vendor_js src="bootstrap/5.3.3/js/bootstrap.bundle.min.js"}
    {else}
        <script src="https://code.jquery.com/jquery-3.3.1.min.js"
            integrity="sha256-FgpCb/KJQlLNfOu91ta32o/NMZxltwRo8QtmkMRdAu8=" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/jquery-migrate-3.6.0.min.js"
            integrity="sha256-LWwll4H5AAC/20gH21NFgk4rYMvZhvc1KD0c5iG7QvM=" crossorigin="anonymous"></script>
        <script src="https://code.jquery.com/ui/1.14.2/jquery-ui.min.js"
            integrity="sha256-mblSWfbYzaq/f+4akyMhE6XELCou4jbkgPv+JQPER2M=" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous">
        </script>
    {/if}

    <!-- End JavaScript -->

    <!-- CSS -->
    {if isset($UseLocalJquery) && $UseLocalJquery}
        {vendor_css src="jquery-ui/1.14.2/css/jquery-ui.1.14.2.min.css"}
        {vendor_css src="bootstrap-icons/1.11.3/css/bootstrap-icons.min.css"}
        {vendor_css src="bootstrap/5.3.3/css/bootstrap.css"}
        {vendor_css src="flatpickr/4.6.13/css/flatpickr.min.css"}
        {if isset($Trumbowyg) && $Trumbowyg}
            {vendor_css src="trumbowyg/2.27.3/css/trumbowyg.min.css"}
        {/if}
        {if isset($DataTable) && $DataTable}
            {vendor_css src="datatables/3.0.1/css/dataTables.bootstrap5.min.css"}
            {vendor_css src="datatables-responsive/4.0.1/css/responsive.bootstrap5.min.css"}
            {vendor_css src="datatables-buttons/4.0.1/css/buttons.bootstrap5.min.css"}
        {/if}
    {else}
        <link rel="stylesheet" href="https://code.jquery.com/ui/1.14.2/themes/smoothness/jquery-ui.css" type="text/css" />
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"
            integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/flatpickr@4.6.13/dist/flatpickr.min.css"
            integrity="sha384-RkASv+6KfBMW9eknReJIJ6b3UnjKOKC5bOUaNgIY778NFbQ8MtWq9Lr/khUgqtTt" crossorigin="anonymous">
        {if isset($Trumbowyg) && $Trumbowyg}
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/Trumbowyg/2.27.3/ui/trumbowyg.min.css"
                type="text/css" />
        {/if}
        {if isset($DataTable) && $DataTable}
            <link href="https://cdn.datatables.net/3.0.1/css/dataTables.bootstrap5.min.css" rel="stylesheet" integrity="sha384-OlHQFPrLwnmeXJfLPQ4jqFbOgPdCIW0hRoNKjPLyIZv7FxVwt3dythZstNHJQRtV" crossorigin="anonymous">
            <link href="https://cdn.datatables.net/responsive/4.0.1/css/responsive.bootstrap5.min.css" rel="stylesheet" integrity="sha384-IccFVZxMebKzou2YAT+5kHCpRTtvbJKtU1WS6PmGGeO3LvfGhMNgmeDE5k59j9Qk" crossorigin="anonymous">
            <link href="https://cdn.datatables.net/buttons/4.0.1/css/buttons.bootstrap5.min.css" rel="stylesheet" integrity="sha384-bYPwNBWmi1WFXmRpFZBo/GIeUEOJhbZ+Lcavx5JEeGMZVFxBtV7+FXUtsJZd/+yD" crossorigin="anonymous">
        {/if}
    {/if}
    {if isset($InlineEdit) && $InlineEdit}
        {vendor_css src="x-editable/1.5.1/css/bootstrap-editable.css"}
    {/if}
    {if isset($Select2) && $Select2}
        {if isset($UseLocalJquery) && $UseLocalJquery}
            {vendor_css src="select2/4.1.0/css/select2.min.css"}
        {else}
            <link href="https://cdn.jsdelivr.net/npm/select2@4.1.0/dist/css/select2.min.css" rel="stylesheet" />
        {/if}
    {/if}

    {if isset($UseLocalJquery) && $UseLocalJquery}
        {cssfile src="assets/fonts/hind/v18/hind.css"}
    {else}
        <link rel="preconnect" href="https://fonts.googleapis.com">
        <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hind:wght@300;400;500;700&display=swap" />
    {/if}
    {cssfile src="librebooking.css"}
    {if isset($cssFiles) && $cssFiles neq ''}
        {assign var='CssFileList' value=$cssFiles|split:','}
        {foreach from=$CssFileList item=cssFile}
            {cssfile src=$cssFile}
        {/foreach}
    {/if}
    {if isset($CssUrl) && $CssUrl neq ''}
        {cssfile src=$CssUrl}
    {/if}
    {if isset($CssStylingFile) && $CssStylingFile neq ''}
        {cssfile src='styling-plugin.php'}
    {/if}
    {if isset($CssExtensionFile) && $CssExtensionFile neq ''}
        {cssfile src=$CssExtensionFile}
    {/if}

    {if isset($printCssFiles) && $printCssFiles neq ''}
        {assign var='PrintCssFileList' value=$printCssFiles|split:','}
        {foreach from=$PrintCssFileList item=cssFile}
            <link rel='stylesheet' type='text/css' href='{$Path}{$cssFile}' media='print' />
        {/foreach}
    {/if}

    <!-- End CSS -->
</head>

<body data-bs-theme='{$cssTheme}'>

    <noscript>
        <div class="alert alert-warning text-center m-2" role="alert">
            {translate key="JavascriptRequired"}
        </div>
    </noscript>

    {* Alert everyone if `script.url` is unset or missing the required `/Web` suffix, as either will cause issues. *}
    {if !isset($ScriptUrl) || $ScriptUrl eq ''}
        <div id="script-url-warning" class="alert alert-danger text-center m-2" role="alert">
            {translate key="ScriptUrlNotConfigured"}
        </div>
    {elseif !empty($ScriptUrlMissingWebSuffix)}
        <div id="script-url-web-suffix-warning" class="alert alert-danger text-center m-2" role="alert">
            {translate key="ScriptUrlMissingWebSuffix"}
        </div>
    {/if}

    {if !isset($HideNavBar) || $HideNavBar == false}
        <div class="d-flex align-items-center gap-2 m-2">
            <a class="navbar-brand" href="{$HomeUrl}">
                <img src="{$Path}{$LogoUrl}?{$Version}" alt="{$Title}" class="logo">
            </a>
            <div class="border-start ps-2 d-flex flex-column">
                {if $CompanyName neq ''}
                    <h5 class="mb-0"><a class="link-primary" href="{$CompanyUrl}">{$CompanyName}</a></h5>
                {/if}
                <h5 class="mb-0"><a class="link-primary" href="{$HomeUrl}">{$AppTitle}</a></h5>
            </div>
        </div>
        <nav class="navbar navbar-expand-lg bg-light shadow-sm py-2 sticky-top">
            <div class="container-fluid">
                <button type="button" class="navbar-toggler" data-bs-toggle="collapse"
                    data-bs-target="#librebooking-navigation" aria-controls="librebooking-navigation" aria-expanded="false"
                    aria-label="{translate key=ShowHideNavigation}">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="librebooking-navigation">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        {if isset($LoggedIn) && $LoggedIn}
                            <li class="nav-item" id="navDashboard"><a class="nav-link link-primary"
                                    href="{$Path}{Pages::DASHBOARD}">{translate key="Dashboard"}</a></li>
                            <li class="nav-item dropdown" id="navMyAccountDropdown">
                                <a href="#" class="nav-link  link-primary dropdown-toggle" role="button"
                                    data-bs-toggle="dropdown">{translate key="MyAccount"}</a>
                                <ul class="dropdown-menu">
                                    <li id="navProfile"><a class="dropdown-item"
                                            href="{$Path}{Pages::PROFILE}">{translate key="Profile"}</a></li>
                                    <li id="navPassword"><a class="dropdown-item"
                                            href="{$Path}{Pages::PASSWORD}">{translate key="ChangePassword"}</a></li>
                                    <li id="navNotification">
                                        <a class="dropdown-item"
                                            href="{$Path}{Pages::NOTIFICATION_PREFERENCES}">{translate key="NotificationPreferences"}</a>
                                    </li>
                                    {if isset($ShowParticipation) && $ShowParticipation}
                                        <li id="navInvitations">
                                            <a class="dropdown-item"
                                                href="{$Path}{Pages::PARTICIPATION}">{translate key="OpenInvitations"}</a>
                                        </li>
                                    {/if}
                                    {if isset($CreditsEnabled) && $CreditsEnabled}
                                        <li id="navUserCredits">
                                            <a class="dropdown-item" href="{$Path}{Pages::CREDITS}">{translate key="Credits"}</a>
                                        </li>
                                    {/if}
                                </ul>
                            </li>
                            <li class="nav-item dropdown" id="navScheduleDropdown">
                                <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                    data-bs-toggle="dropdown">{translate key="Schedule"}</a>
                                <ul class="dropdown-menu">
                                    <li id="navBookings"><a class="dropdown-item"
                                            href="{$Path}{Pages::CALENDAR}">{translate key="Bookings"}</a>
                                    </li>
                                    <li>
                                        <hr class="dropdown-divider">
                                    </li>
                                    <li id="navMyCalendar"><a class="dropdown-item"
                                            href="{$Path}{Pages::MY_CALENDAR}">{translate key="MyCalendar"}</a></li>
                                    <li id="navResourceCalendar"><a class="dropdown-item"
                                            href="{$Path}{Pages::CALENDAR}">{translate key="ResourceCalendar"}</a></li>
                                    <!--<li class="menuitem"><a href="#">{translate key="Current Status"}</a></li>-->
                                    <li>
                                        <hr class="dropdown-divider">
                                    </li>
                                    <li id="navFindATime"><a class="dropdown-item"
                                            href="{$Path}{Pages::OPENINGS}">{translate key="FindATime"}</a>
                                    </li>
                                    <li id="navFindATime"><a class="dropdown-item"
                                            href="{$Path}{Pages::SEARCH_RESERVATIONS}">{translate key="SearchReservations"}</a>
                                    </li>
                                </ul>
                            </li>
                            {* GFSB: the old "Check" menu (Resources and Schedules) is replaced by this single link *}
                            <li class="nav-item" id="navResources">
                                <a class="nav-link link-primary" href="{$Path}view_resources.php">{translate key=Resources}</a>
                            </li>
                            {if isset($CanViewAdmin) && $CanViewAdmin}
                                <li class="nav-item dropdown" id="navApplicationManagementDropdown">
                                    <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                        data-bs-toggle="dropdown">{translate key="ApplicationManagement"}</a>
                                    <ul class="dropdown-menu">
                                        <li id="navManageReservations"><a class="dropdown-item"
                                                href="{$Path}admin/manage_reservations.php">{translate key="ManageReservations"}</a>
                                        </li>
                                        <li id="navManageBlackouts"><a class="dropdown-item"
                                                href="{$Path}admin/manage_blackouts.php">{translate key="ManageBlackouts"}</a>
                                        </li>
                                        <li id="navManageQuotas"><a class="dropdown-item"
                                                href="{$Path}admin/manage_quotas.php">{translate key="ManageQuotas"}</a>
                                        </li>
                                        <li>
                                            <hr class="dropdown-divider">
                                        </li>
                                        <li id="navManageSchedules"><a class="dropdown-item"
                                                href="{$Path}admin/manage_schedules.php">{translate key="ManageSchedules"}</a>
                                        <li id="navManageResources"><a class="dropdown-item"
                                                href="{$Path}admin/manage_resources.php">{translate key="ManageResources"}</a>
                                        </li>
                                        <li id="navManageAccessories"><a class="dropdown-item"
                                                href="{$Path}admin/manage_accessories.php">{translate key="ManageAccessories"}</a>
                                        </li>

                                        <li>
                                            <hr class="dropdown-divider">
                                        </li>
                                        <li id="navManageUsers"><a class="dropdown-item"
                                                href="{$Path}admin/manage_users.php">{translate key="ManageUsers"}</a>
                                        </li>
                                        <li id="navManageGroups"><a class="dropdown-item"
                                                href="{$Path}admin/manage_groups.php">{translate key="ManageGroups"}</a>
                                        </li>

                                        <li id="navManageAnnouncements"><a class="dropdown-item"
                                                href="{$Path}admin/manage_announcements.php">{translate key="ManageAnnouncements"}</a>
                                        </li>
                                        <li class="divider"></li>
                                        {if isset($PaymentsEnabled) && $PaymentsEnabled}
                                            <li id="navManagePayments"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_payments.php">{translate key="ManagePayments"}</a>
                                            </li>
                                        {/if}
                                        <li id="navManageAttributes"><a class="dropdown-item"
                                                href="{$Path}admin/manage_attributes.php">{translate key="CustomAttributes"}</a>
                                        </li>
                                    </ul>
                                </li>
                            {/if}
                            {if isset($CanViewResponsibilities) && $CanViewResponsibilities}
                                <li class="nav-item dropdown" id="navResponsibilitiesDropdown">
                                    <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                        data-bs-toggle="dropdown">{translate key="Responsibilities"}</a>
                                    <ul class="dropdown-menu">
                                        {if isset($CanViewGroupAdmin) && $CanViewGroupAdmin}
                                            <li id="navResponsibilitiesGAUsers"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_group_users.php">{translate key="ManageUsers"}</a>
                                            </li>
                                            <li id="navResponsibilitiesGAReservations"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_group_reservations.php">{translate key="GroupReservations"}</a>
                                            </li>
                                            <li id="navResponsibilitiesGAGroups"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_admin_groups.php">{translate key="ManageGroups"}</a>
                                            </li>
                                        {/if}
                                        {if (isset($CanViewResourceAdmin) && $CanViewResourceAdmin) || (isset($CanViewScheduleAdmin) && $CanViewScheduleAdmin)}
                                            <li id="navResponsibilitiesRAResources"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_admin_resources.php">{translate key="ManageResources"}</a>
                                            </li>
                                            <li id="navResponsibilitiesRABlackouts"><a class="dropdown-item"
                                                    href="{$Path}admin/manage_blackouts.php">{translate key="ManageBlackouts"}</a>
                                            </li>
                                        {/if}
                                        {if isset($CanViewResourceAdmin) && $CanViewResourceAdmin}
                                            <li id="navResponsibilitiesRAReservations">
                                                <a class="dropdown-item"
                                                    href="{$Path}admin/manage_resource_reservations.php">{translate key="ResourceReservations"}</a>
                                            </li>
                                        {/if}
                                        {if isset($CanViewScheduleAdmin) && $CanViewScheduleAdmin}
                                            <li id="navResponsibilitiesSASchedules">
                                                <a class="dropdown-item"
                                                    href="{$Path}admin/manage_admin_schedules.php">{translate key="ManageSchedules"}</a>
                                            </li>
                                            <li id="navResponsibilitiesSAReservations">
                                                <a class="dropdown-item"
                                                    href="{$Path}admin/manage_schedule_reservations.php">{translate key="ScheduleReservations"}</a>
                                            </li>
                                        {/if}
                                        <li id="navResponsibilitiesAnnouncements">
                                            <a class="dropdown-item"
                                                href="{$Path}admin/manage_announcements.php">{translate key="ManageAnnouncements"}</a>
                                        </li>
                                    </ul>
                                </li>
                            {/if}
                            {if isset($CanViewReports) && $CanViewReports}
                                <li class="nav-item dropdown" id="navReportsDropdown">
                                    <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                        data-bs-toggle="dropdown">{translate key="Reports"}</a>
                                    <ul class="dropdown-menu">
                                        <li id="navGenerateReport">
                                            <a class="dropdown-item"
                                                href="{$Path}reports/{Pages::REPORTS_GENERATE}">{translate key=GenerateReport}</a>
                                        </li>
                                        <li id="navSavedReports">
                                            <a class="dropdown-item"
                                                href="{$Path}reports/{Pages::REPORTS_SAVED}">{translate key=MySavedReports}</a>
                                        </li>
                                        <li id="navCommonReports">
                                            <a class="dropdown-item"
                                                href="{$Path}reports/{Pages::REPORTS_COMMON}">{translate key=CommonReports}</a>
                                        </li>
                                    </ul>
                                </li>
                            {/if}
                        {/if}

                    </ul>
                    <ul class="navbar-nav navbar-right">
                        {if isset($ShowScheduleLink) && $ShowScheduleLink}
                            <li class="nav-item dropdown" id="navScheduleDropdown">
                                <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                    data-bs-toggle="dropdown">{translate key="Schedule"}</a>
                                <ul class="dropdown-menu">
                                    <li id="navViewSchedule"><a class="dropdown-item"
                                            href="view-schedule.php">{translate key='ViewSchedule'}</a>
                                    </li>
                                    <li id="navViewCalendar"><a class="dropdown-item"
                                            href="view-calendar.php">{translate key='ViewCalendar'}</a>
                                    </li>
                                </ul>
                            </li>
                        {/if}
                        {if isset($CanViewAdmin) && $CanViewAdmin}
                            <li class="nav-item dropdown" id="navHelpDropdown">
                                <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                    data-bs-toggle="dropdown">
                                    <span class="visually-hidden">Configuration</span>
                                    <i class="bi bi-gear-fill"></i>
                                    {if isset($ShowNewVersion) && $ShowNewVersion}<span
                                            class="badge badge-new-version new-version"
                                        id="newVersionBadge">{translate key=NewVersion}</span>{/if}
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    {if isset($EnableConfigurationPage) && $EnableConfigurationPage}
                                        <li id="navManageConfiguration"><a class="dropdown-item"
                                                href="{$Path}admin/manage_configuration.php">{translate key="ManageConfiguration"}</a>
                                        </li>
                                    {/if}
                                    <li id="navEmailTemplates"><a class="dropdown-item"
                                            href="{$Path}admin/manage_email_templates.php">{translate key="ManageEmailTemplates"}</a>
                                    </li>
                                    <li id="navLookAndFeel"><a class="dropdown-item"
                                            href="{$Path}admin/manage_theme.php">{translate key="LookAndFeel"}</a>
                                    </li>
                                    <li id="navImport"><a class="dropdown-item"
                                            href="{$Path}admin/ics_import.php">{translate key="Import"}</a>
                                    </li>
                                    <li id="navServerSettings"><a class="dropdown-item"
                                            href="{$Path}admin/server_settings.php">{translate key="ServerSettings"}</a>
                                    </li>
                                    <li id="navDataCleanup"><a class="dropdown-item"
                                            href="{$Path}admin/data_cleanup.php">{translate key="DataCleanup"}</a>
                                    </li>
                                    {if isset($ShowNewVersion) && $ShowNewVersion}
                                        <li>
                                            <hr class="dropdown-divider">
                                        </li>
                                        <li id="navNewVersion" class="new-version">
                                            <a class="dropdown-item"
                                                href="https://github.com/LibreBooking/librebooking/releases">{translate key=WhatsNew}</a>
                                        </li>
                                    {/if}
                                </ul>
                            </li>
                        {/if}
                        {if isset($LoggedIn) && $LoggedIn && count($AvailableLanguages) > 1}
                            <li class="nav-item dropdown" id="navLanguageDropdown">
                                <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                    data-bs-toggle="dropdown" aria-label="{translate key=ChangeLanguage}"
                                    title="{translate key=ChangeLanguage}">
                                    <span class="visually-hidden">{translate key=ChangeLanguage}</span>
                                    <i class="bi bi-globe-americas" aria-hidden="true"></i>
                                </a>
                                <ul class="dropdown-menu dropdown-menu-end" id="languageDropdownMenu"
                                    style="max-height: 70vh; overflow-y: auto; min-width: 14rem;">
                                    {foreach from=$AvailableLanguages item=lang}
                                        <li>
                                            <a class="dropdown-item {if $CurrentLanguage == $lang->GetLanguageCode()}active{/if}"
                                                href="#" data-lang-code="{$lang->GetLanguageCode()}">
                                                {$lang->GetDisplayName()}
                                            </a>
                                        </li>
                                    {/foreach}
                                </ul>
                            </li>
                        {/if}
                        <li class="nav-item dropdown" id="navHelpDropdown">
                            <a href="#" class="nav-link link-primary dropdown-toggle" role="button"
                                data-bs-toggle="dropdown">{translate key="Help"}</a>
                            <ul class="dropdown-menu  dropdown-menu-end">
                                <li id="navHelp"><a class="dropdown-item"
                                        href="https://librebooking.readthedocs.io/en/latest/">{translate key=Help}</a>
                                </li>
                                {if isset($CanViewAdmin) && $CanViewAdmin}
                                    <li id="navHelpAdmin"><a class="dropdown-item"
                                            href="https://librebooking.readthedocs.io/en/latest/ADMINISTRATION.html">{translate key=Administration}</a>
                                    </li>
                                {/if}
                                <li id="navAbout"><a class="dropdown-item"
                                        href="{$Path}help.php?ht=about">{translate key=About}</a></li>
                            </ul>
                        </li>
                        {if isset($LoggedIn) && $LoggedIn}
                            <li class="nav-item" id="navSignOut"><a class="nav-link link-primary"
                                    href="{$Path}logout.php">{translate key="SignOut"}</a></li>
                        {else}
                            <li class="nav-item" id="navLogIn"><a class="nav-link  link-primary"
                                    href="{$Path}index.php">{translate key="LogIn"}</a></li>
                        {/if}
                    </ul>
                </div>
            </div>
        </nav>
    {/if}

<div id="main" class="container-fluid my-3" role="main">

{*
  GFSB scripts. They run on every page and each part only acts on its own page.
  Smarty would read the { } of JavaScript as its own tags, so everything between
  {literal} and {/literal} is passed through untouched.

  Parts:
    0. Helpers (el, onReady, poll, createDropdown)
    1. New reservation form: "Booking" card and "Participants" accordion
    2. New reservation form: room dropdown
    3. Find a Time: one row per question and a room dropdown
    4. Resources: intro, colour, short rules and two buttons
  The matching styles are in css/gfsb-branding.css (sections 7 to 9).
*}
{literal}
<script>
(function () {

  /* ---------------------------------------------------------------------
     0. HELPERS
     --------------------------------------------------------------------- */

  /* create an element with a class and optional text */
  function el(tag, className, text) {
    var node = document.createElement(tag);
    if (className) { node.className = className; }
    if (text) { node.textContent = text; }
    return node;
  }

  /* run fn once the page has been read */
  function onReady(fn) {
    if (document.readyState === 'loading') {
      document.addEventListener('DOMContentLoaded', fn);
    } else {
      fn();
    }
  }

  /* LibreBooking fills some parts with Ajax: try every 200 ms (max 10 s) until fn returns true.
     keepTrying: do not stop on the first success until this many tries have passed. */
  function poll(fn, minTries) {
    var tries = 0;
    var timer = setInterval(function () {
      tries++;
      var done = fn();
      if ((done && tries > (minTries || 0)) || tries > 50) { clearInterval(timer); }
    }, 200);
  }

  /* The GFSB dropdown (same look as the one in the calendars).
     options.extraClass: extra class for the wrapper.
     options.alwaysDot: every item and the button show a colour square, even without colour.
     Returns { wrap, add(key, name, color, onPick), select(key) }. */
  function createDropdown(options) {
    var wrap = el('div', 'gfsb-dd' + (options.extraClass ? ' ' + options.extraClass : ''));
    var btn = el('button', 'gfsb-dd-btn');
    btn.type = 'button';
    var dot = el('i', 'gfsb-dot');
    var label = el('span');
    btn.appendChild(dot);
    btn.appendChild(label);
    var list = el('ul', 'gfsb-dd-list');
    var items = [];

    function close() { wrap.classList.remove('open'); }
    btn.addEventListener('click', function (e) { e.stopPropagation(); wrap.classList.toggle('open'); });
    document.addEventListener('click', close);
    document.addEventListener('keydown', function (e) { if (e.key === 'Escape') { close(); } });
    wrap.appendChild(btn);
    wrap.appendChild(list);

    return {
      wrap: wrap,
      add: function (key, name, color, onPick) {
        var li = el('li');
        var b = el('button', 'gfsb-dd-item');
        b.type = 'button';
        if (color || options.alwaysDot) {
          var d = el('i', 'gfsb-dot');
          d.style.background = color || 'transparent';
          b.appendChild(d);
        }
        b.appendChild(document.createTextNode(name));
        b.addEventListener('click', function () { onPick(); close(); });
        li.appendChild(b);
        list.appendChild(li);
        items.push({ key: key, name: name, color: color, el: b });
      },
      /* mark the item with this key as the chosen one */
      select: function (key) {
        items.forEach(function (it) {
          var on = it.key === key;
          it.el.classList.toggle('on', on);
          if (on) {
            label.textContent = it.name;
            dot.style.background = it.color || 'transparent';
            if (!options.alwaysDot) { dot.style.display = it.color ? 'inline-block' : 'none'; }
          }
        });
      }
    };
  }


  /* ---------------------------------------------------------------------
     1. NEW RESERVATION FORM: "BOOKING" CARD AND "PARTICIPANTS" ACCORDION
        The fields are moved, not copied, so LibreBooking keeps working with them.
     --------------------------------------------------------------------- */
  onReady(function () {
    var form = document.getElementById('form-reservation');
    if (!form) { return; }
    // ":scope >" looks only at direct children of the form.
    var row = form.querySelector(':scope > .row.gx-2');
    if (!row || row.classList.contains('gfsb-built')) { return; }

    var kids = Array.prototype.slice.call(row.children);
    var res = row.querySelector(':scope > #reservation-resources');
    var dates = row.querySelector(':scope > .reservationDates');
    var title = row.querySelector(':scope > .reservationTitle');
    var desc = row.querySelector(':scope > .reservationDescription');
    var groups = kids.filter(function (k) { return k.classList.contains('form-group'); });
    // The .form-group children are, in order: owner, participant list, accessories, invitees.
    var owner = groups[0];
    var part = groups[1];
    var inv = groups[groups.length - 1];
    var acc = row.querySelector(':scope > .form-group > .accessoriesDiv');
    // If LibreBooking's structure is not the expected one, do nothing and keep the normal form.
    if (!res || !dates || !title || !desc || !owner || !part || !inv || part === inv) { return; }

    /* card with the booking fields */
    var card = el('div', 'gfsb-bk');
    owner.classList.add('gfsb-owner');
    [el('div', 'gfsb-bk-h', 'Booking'), res, dates, title, desc, owner].forEach(function (node) { card.appendChild(node); });

    /* accordion with participants and invitees */
    var box = el('div', 'gfsb-acc');
    var btn = el('button', 'gfsb-acc-btn', 'Participants');
    btn.type = 'button';
    var body = el('div', 'gfsb-acc-body');
    body.appendChild(part);
    body.appendChild(inv);
    box.appendChild(btn);
    box.appendChild(body);
    btn.addEventListener('click', function () { box.classList.toggle('open'); });

    row.insertBefore(card, row.firstChild);
    row.insertBefore(box, card.nextSibling);
    if (acc && acc.parentElement) { acc.parentElement.style.display = 'none'; } /* accessories are not used */
    row.classList.add('gfsb-built');
  });


  /* ---------------------------------------------------------------------
     2. NEW RESERVATION FORM: ROOM DROPDOWN
        Choosing a room does what the "Change" dialog does: it ticks that room
        in the dialog and presses its confirm button, so LibreBooking changes the room itself.
     --------------------------------------------------------------------- */
  poll(function () {
    var host = document.getElementById('reservation-resources');
    if (!host) { return true; }
    if (host.querySelector('.gfsb-dd')) { return true; }
    // The room list (with names and colours) is read from LibreBooking's own "Change" dialog.
    var boxes = document.querySelectorAll('#dialogResourceGroups .additionalResourceCheckbox');
    var primary = document.getElementById('primaryResourceId');
    if (!boxes.length || !primary) { return false; } /* the dialog is not loaded yet */

    var seen = {};
    var dd = createDropdown({ alwaysDot: true });
    function sync() { dd.select(String(primary.value)); }

    Array.prototype.forEach.call(boxes, function (cb) {
      var id = cb.getAttribute('resource-id');
      // A room can appear twice in the dialog (once per group): add it only once.
      if (!id || seen[id]) { return; }
      seen[id] = true;
      var name = cb.parentElement.textContent.trim();
      dd.add(id, name, cb.getAttribute('reservation-color') || '', function () {
        var dlg = window.jQuery('#dialogResourceGroups');
        dlg.find('.additionalResourceCheckbox').prop('checked', false);
        dlg.find('.additionalResourceCheckbox[resource-id="' + id + '"]').first().prop('checked', true);
        window.jQuery('.btnConfirmAddResources').first().trigger('click');
        sync();
      });
    });
    host.appendChild(dd.wrap);
    sync();
    return true;
  });


  /* ---------------------------------------------------------------------
     3. FIND A TIME: ONE ROW PER QUESTION AND A ROOM DROPDOWN
        "Any Resource" + the room list become one dropdown: "Any room" or one room.
     --------------------------------------------------------------------- */
  onReady(function () {
    var page = document.querySelector('.page-search-availability');
    var form = document.getElementById('searchForm');
    if (!page || !form || form.classList.contains('gfsb-built')) { return; }
    var top = form.querySelector(':scope > .row.gy-2.mb-2');
    var any = document.getElementById('anyResource');
    var select = document.getElementById('resourceGroups');
    if (!top || !any || !select || top.children.length < 5) { return; }
    // Columns of the original first row: 0 any resource, 1 room list, 2 hours, 3 minutes, 4 specific time.
    var colHours = top.children[2], colMin = top.children[3], colSpec = top.children[4];
    var kids = Array.prototype.slice.call(form.children);
    // Original form blocks: 1 date shortcuts, 2 repeat, 3 "More Options".
    var quick = kids[1], repeat = kids[2], more = kids[3];

    /* a row: label on the left, the existing fields on the right */
    function row(label, nodes, cls) {
      var r = el('div', 'gfsb-fg' + (cls ? ' ' + cls : ''));
      var c = el('div', 'gfsb-ctl');
      nodes.forEach(function (n) { c.appendChild(n); });
      r.appendChild(el('span', 'gfsb-lbl', label));
      r.appendChild(c);
      return r;
    }

    /* room dropdown. Colours follow the order of the rooms. */
    var colors = ['#00BCF2', '#FC5914', '#FFFF14', '#FF148A'];
    var dd = createDropdown({ extraClass: 'gfsb-dd-wide' });
    function sync() { dd.select(any.checked ? '' : String((window.jQuery(select).val() || [])[0] || '')); }
    /* LibreBooking listens to the click on "Any Resource" (it enables or disables the room list) */
    dd.add('', 'Any room', '', function () {
      window.jQuery(select).val([]).trigger('change');
      if (!any.checked) { any.click(); }
      sync();
    });
    Array.prototype.forEach.call(select.options, function (o, i) {
      dd.add(o.value, o.textContent.trim(), colors[i % colors.length], function () {
        if (any.checked) { any.click(); }
        window.jQuery(select).val([o.value]).trigger('change');
        sync();
      });
    });

    top.classList.add('gfsb-hide'); /* the old checkbox and list stay in the page, hidden */
    [
      row('Room', [dd.wrap]),
      row('Length', [colHours, colMin], 'gfsb-len'),
      row('When', [quick]),
      row('Time of day', [colSpec]),
      row('Repeat', [repeat])
    ].forEach(function (r) { form.insertBefore(r, more); });
    sync();
    form.classList.add('gfsb-built');
  });


  /* ---------------------------------------------------------------------
     4. RESOURCES (view_resources.php)
     --------------------------------------------------------------------- */
  (function () {
    /* only on this page; the class lets the CSS apply from the first moment */
    if (!/view_resources/.test(window.location.pathname)) { return; }
    document.documentElement.classList.add('gfsb-rcpage');

    /* technical rules that are hidden (texts of LibreBooking in English) */
    var technical = /made up until|updated up until|deleted up until|end at any point|automatically granted|check in\/out|concurrent|no buffer/i;

    poll(function () {
      var page = document.getElementById('page-manage-resources');
      // Each room is one collapsible item in LibreBooking's table.
      var items = document.querySelectorAll('#resourcesTable tbody .accordion-item');
      if (!page || !items.length) { return false; }

      /* intro text and the three steps */
      if (!page.querySelector('.gfsb-rc-intro')) {
        var head = page.querySelector('.clearfix.border-bottom');
        var intro = el('p', 'gfsb-rc-intro', 'Resources are the rooms you can book. Look here to see what each room is like (how many people fit, where it is and its rules) before you book it.');
        var steps = el('ol', 'gfsb-rc-steps');
        ['Look at the room', 'Check when it is free', 'Book it'].forEach(function (t, i) {
          var li = el('li');
          li.appendChild(el('b', '', String(i + 1)));
          li.appendChild(document.createTextNode(' ' + t));
          steps.appendChild(li);
        });
        head.parentNode.insertBefore(intro, head.nextSibling);
        head.parentNode.insertBefore(steps, intro.nextSibling);
      }

      Array.prototype.forEach.call(items, function (item) {
        if (item.classList.contains('gfsb-rc')) { return; }
        item.classList.add('gfsb-rc');

        /* room colour: LibreBooking prints it as a small swatch; the CSS uses it for the header */
        var sw = item.querySelector('.resourceImage [style*="background-color"]');
        var color = sw ? sw.style.backgroundColor : '';
        if (color) { item.style.setProperty('--gfsb-rc', color); }

        /* keep only "Location" (shown as "Where") in the left column */
        Array.prototype.forEach.call(item.querySelectorAll('.resourceDetails > div:first-child .col-sm-9 > div'), function (line) {
          var label = line.querySelector('label');
          var name = label ? label.textContent.replace(':', '').trim() : '';
          if (name === 'Location') { label.textContent = 'Where'; } else if (!line.classList.contains('title')) { line.classList.add('gfsb-off'); }
        });
        Array.prototype.forEach.call(item.querySelectorAll('.fs-6.fw-bold'), function (l) {
          if (l.textContent.trim() === 'Access') { l.textContent = 'Rules'; }
        });
        Array.prototype.forEach.call(item.querySelectorAll('.accessPlaceHolder > div, .durationPlaceHolder > div'), function (line) {
          if (technical.test(line.textContent) || !line.textContent.trim()) { line.classList.add('gfsb-off'); }
        });

        /* two buttons at the bottom */
        var idEl = item.querySelector('input.id');
        var foot = el('div', 'gfsb-rc-f');
        var book = el('a', 'gfsb-rc-btn dark', 'Book this room');
        book.href = 'reservation.php?rid=' + encodeURIComponent(idEl ? idEl.value : '');
        var free = el('a', 'gfsb-rc-btn', 'See free times');
        free.href = 'search-availability.php';
        foot.appendChild(book);
        foot.appendChild(free);
        item.appendChild(foot);
      });
      return true;
    }, 5);
  })();

})();
</script>
{/literal}
