
<%@ Page Title="Billing Dashboard" Language="C#" MasterPageFile="~/BDM/BDM.Master" AutoEventWireup="true" CodeBehind="DashboardNew.aspx.cs" Inherits="Canopy_Billing.BDM.DashboardNew" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style type="text/css">

        /* =====================================
           MAIN DASHBOARD
        ===================================== */

        .bdm-page {
            background: #f2f6fc;
            min-height: 100vh;
            padding: 15px;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        .dashboard-container {
            width: 100%;
            padding: 0;
        }

        /* =====================================
           CORPORATE HEADER
        ===================================== */

        .dashboard-header {
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 15px;
            background: linear-gradient(115deg, #103d76, #0876c9 65%, #35a6df);
            border-radius: 12px;
            padding: 23px 28px;
            margin-bottom: 18px;
            color: #fff;
            box-shadow: 0 5px 18px rgba(24, 77, 137, .15);
        }

        .dashboard-header:after {
            content: "";
            position: absolute;
            width: 260px;
            height: 260px;
            border: 35px solid rgba(255,255,255,.07);
            border-radius: 50%;
            right: 12%;
            top: -170px;
        }

        .dashboard-brand {
            display: flex;
            align-items: center;
            gap: 17px;
            position: relative;
            z-index: 1;
        }

        .dashboard-brand-icon {
            width: 52px;
            height: 52px;
            background: rgba(255,255,255,.15);
            border: 1px solid rgba(255,255,255,.25);
            border-radius: 12px;
            display: flex;
            justify-content: center;
            align-items: center;
            font-size: 30px;
            font-weight: 700;
        }

        .dashboard-header h2 {
            font-size: 25px;
            font-weight: 700;
            margin: 0 0 5px;
            color: #fff;
        }

        .dashboard-header p {
            font-size: 12px;
            margin: 0;
            color: #d9edff;
        }

        .dashboard-brand-name {
            font-size: 10px;
            letter-spacing: 1.5px;
            color: #bcdcff;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .dashboard-date {
            position: relative;
            z-index: 1;
            padding: 10px 16px;
            background: rgba(0, 35, 85, .28);
            border: 1px solid rgba(255,255,255,.18);
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #fff;
        }

        /* =====================================
           OVERVIEW STRIP
        ===================================== */

        .overview-row {
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            gap: 14px;
            margin-bottom: 19px;
        }

        .overview-card {
            background: #fff;
            border: 1px solid #e1eaf5;
            border-radius: 10px;
            padding: 14px 17px;
            display: flex;
            align-items: center;
            gap: 13px;
            min-width: 0;
            box-shadow: 0 3px 10px rgba(35, 65, 100, .035);
        }

        .overview-icon {
            height: 42px;
            width: 42px;
            min-width: 42px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 21px;
        }

        .overview-blue {
            background: #e7f1ff;
            color: #1873cf;
        }

        .overview-green {
            background: #e5f7ef;
            color: #139966;
        }

        .overview-orange {
            background: #fff2e4;
            color: #e18b29;
        }

        .overview-purple {
            background: #f1ebff;
            color: #8056ce;
        }

        .overview-title {
            color: #8492a6;
            font-size: 10px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .5px;
            margin-bottom: 4px;
        }

        .overview-value {
            color: #1d3557;
            font-size: 13px;
            font-weight: 700;
        }

        /* =====================================
           MAIN REPORT CARD
        ===================================== */

        .dashboard-card {
            background: #fff;
            border: 1px solid #dce6f1;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 18px rgba(31, 65, 110, .06);
        }

        .dashboard-card-header {
            background: linear-gradient(105deg, #174d86, #1769ae);
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
        }

        .dashboard-card-title {
            font-size: 16px;
            font-weight: 700;
            color: #fff;
            margin: 0;
        }

        .dashboard-card-subtitle {
            font-size: 11px;
            color: #d8eaff;
            margin-top: 4px;
        }

        .dashboard-card-body {
            padding: 17px;
        }

        /* =====================================
           EXPORT BUTTON
        ===================================== */

        .btn-export {
            background: #0879df !important;
            color: #fff !important;
            border: 1px solid rgba(255,255,255,.25) !important;
            border-radius: 7px !important;
            padding: 9px 17px !important;
            font-size: 12px !important;
            font-weight: 700 !important;
            cursor: pointer;
            transition: all .2s ease;
        }

        .btn-export:hover {
            background: #fff !important;
            color: #1764a4 !important;
            border-color: #fff !important;
        }

        /* =====================================
           NAVIGATION TABS
        ===================================== */

        .dashboard-tabs {
            display: flex;
            flex-wrap: wrap;
            gap: 7px;
            border-bottom: 1px solid #dce6f1;
            padding-bottom: 12px;
            margin-bottom: 17px;
        }

        .dashboard-tabs .nav-item {
            margin: 0;
        }

        .dashboard-tabs .nav-link {
            display: flex;
            align-items: center;
            padding: 11px 17px !important;
            border-radius: 8px !important;
            background: #f0f5fb !important;
            border: 1px solid #dce6f1 !important;
            color: #425b78 !important;
            font-size: 12px;
            font-weight: 700;
            transition: all .2s ease;
        }

        .dashboard-tabs .nav-link:hover {
            background: #e3efff !important;
            color: #1769ae !important;
        }

        .dashboard-tabs .nav-link.active {
            background: linear-gradient(110deg, #0874d1, #1769ae) !important;
            color: #fff !important;
            border-color: #1769ae !important;
            box-shadow: 0 3px 9px rgba(23,105,174,.18);
        }

        .tab-icon {
            margin-right: 8px;
            font-size: 15px;
        }

        /* =====================================
           TABLE WRAPPER
        ===================================== */

        .dashboard-table-wrapper {
            width: 100%;
            max-height: 650px;
            overflow: auto;
            border: 1px solid #dce6f1;
            border-radius: 8px;
            background: #fff;
        }

        /* =====================================
           FINANCIAL TABLE
        ===================================== */

        .dashboard-table {
            width: 100% !important;
            min-width: 1500px;
            margin-bottom: 0 !important;
            border-collapse: separate !important;
            border-spacing: 0 !important;
            font-family: 'Segoe UI', Arial, sans-serif;
            font-size: 12px;
            color: #334155;
        }

        .dashboard-table thead th {
            background: #dceafa !important;
            color: #173d68 !important;
            font-size: 11px !important;
            font-weight: 700 !important;
            text-align: center !important;
            vertical-align: middle !important;
            padding: 11px 10px !important;
            border: 1px solid #cbdced !important;
            white-space: nowrap;
        }

        /* First header row - YTD and months */

        .dashboard-table thead tr:first-child th {
            background: #cfe3f8 !important;
            color: #123b68 !important;
            font-size: 12px !important;
            padding: 13px 10px !important;
            position: sticky;
            top: 0;
            z-index: 6;
        }

        /* Second header row */

        .dashboard-table thead tr:nth-child(2) th {
            background: #e7f1fc !important;
            position: sticky;
            top: 39px;
            z-index: 6;
        }

        /* Process header */

        .dashboard-table thead th:first-child {
            background: #15538e !important;
            color: #fff !important;
        }

        /* Sticky process column */

        .dashboard-table thead th:first-child,
        .dashboard-table tbody td:first-child {
            position: sticky;
            left: 0;
            z-index: 5;
        }

        .dashboard-table tbody td:first-child {
            background: #f5f8fc;
            color: #244465;
            font-weight: 600;
            text-align: left;
            min-width: 135px;
            border-right: 1px solid #dce6f1 !important;
        }

        .dashboard-table thead th:first-child {
            z-index: 9;
        }

        /* Body */

        .dashboard-table tbody td {
            padding: 10px 11px !important;
            border-bottom: 1px solid #e8eef5 !important;
            border-right: 1px solid #edf1f6 !important;
            color: #43546b;
            font-size: 12px;
            vertical-align: middle !important;
            white-space: nowrap;
            background: #fff;
        }

        .dashboard-table tbody tr:nth-child(even) td {
            background: #f8fafd;
        }

        .dashboard-table tbody tr:nth-child(even) td:first-child {
            background: #f0f5fb;
        }

        .dashboard-table tbody tr:hover td {
            background: #edf5ff !important;
            color: #174d86;
        }

        .dashboard-table tbody tr:hover td:first-child {
            background: #e3efff !important;
        }

        /* YTD area - second, third and fourth columns */

        .dashboard-table tbody td:nth-child(2),
        .dashboard-table tbody td:nth-child(3),
        .dashboard-table tbody td:nth-child(4) {
            background-color: #f0f7ff;
        }

        /* =====================================
           SPECIAL FINANCIAL ROWS
        ===================================== */

        .dashboard-table tbody tr.row-total td {
            background: #dceeff !important;
            color: #103e70 !important;
            font-weight: 800 !important;
            border-top: 1px solid #a9cbed !important;
            border-bottom: 1px solid #a9cbed !important;
        }

        .dashboard-table tbody tr.row-direct-cost td {
          font-weight: 800 !important;
    color: #123f70 !important;
    background: #e4effb !important;
    border-top: 2px solid #9bbfe4 !important;
    border-bottom: 2px solid #9bbfe4 !important;
        }

        .dashboard-table tbody tr.row-salary td {
            background: #e5effb !important;
            color: #173f70 !important;
            font-weight: 700 !important;
            border-top: 1px solid #c9dced !important;
        }

        .dashboard-table tbody tr.row-total td:first-child,
        .dashboard-table tbody tr.row-direct-cost td:first-child,
        .dashboard-table tbody tr.row-salary td:first-child {
            background: inherit !important;
        }

        /* =====================================
           DATATABLE CONTROLS
        ===================================== */

        .dashboard-card .dataTables_wrapper {
            color: #64748b;
            font-size: 12px;
        }

        .dashboard-card .dataTables_filter {
            margin-bottom: 12px;
        }

        .dashboard-card .dataTables_filter input,
        .dashboard-card .dataTables_length select {
            border: 1px solid #d5e0ed !important;
            border-radius: 6px !important;
            padding: 7px 10px !important;
            color: #34445b;
            background: #fff;
            outline: none;
        }

        .dashboard-card .dataTables_filter input:focus {
            border-color: #348bd1 !important;
            box-shadow: 0 0 0 3px rgba(52,139,209,.09);
        }

        .dashboard-card .dataTables_info {
            padding-top: 13px;
            color: #718096;
        }

        .dashboard-card .dataTables_paginate {
            padding-top: 10px;
        }

        .dashboard-card .dataTables_paginate .paginate_button {
            border-radius: 5px !important;
            margin: 0 2px !important;
        }

        .dashboard-card .dataTables_paginate .paginate_button.current {
            background: #1769ae !important;
            color: #fff !important;
            border: 1px solid #1769ae !important;
        }

        /* =====================================
           LOADER
        ===================================== */

        #load1 {
            text-align: center;
            padding: 10px;
            color: #64748b;
        }

        #load1 img {
            max-width: 40px;
        }

        .loading__text {
            font-size: 12px;
            margin-top: 5px;
        }

        /* =====================================
           RESPONSIVE
        ===================================== */

        @media(max-width: 991px) {

            .overview-row {
                grid-template-columns: repeat(2, minmax(0, 1fr));
            }

        }

        @media(max-width: 767px) {

            .bdm-page {
                padding: 8px;
            }

            .dashboard-header {
                padding: 18px;
            }

            .dashboard-header h2 {
                font-size: 20px;
            }

            .dashboard-brand-icon {
                width: 42px;
                height: 42px;
                font-size: 24px;
            }

            .overview-row {
                grid-template-columns: 1fr 1fr;
                gap: 8px;
            }

            .overview-card {
                padding: 10px;
            }

            .overview-icon {
                width: 34px;
                height: 34px;
                min-width: 34px;
                font-size: 17px;
            }

            .overview-value {
                font-size: 11px;
            }

            .dashboard-card-body {
                padding: 10px;
            }

            .dashboard-tabs {
                gap: 5px;
            }

            .dashboard-tabs .nav-link {
                padding: 9px 10px !important;
                font-size: 11px;
            }

        }

    </style>


    <script type="text/javascript">

        $(document).ready(function () {

            // Existing binding functions - unchanged

            dashboard_arBind_displayERP_New();

            dashboard_arBind_displayERP_New_Client();

            dashboard_arBind_displayERP_New_Client_RL();

            dashboard_arBind_displayERP_New_Client_SS();


            // Highlight special financial rows after data is rendered

            function styleFinancialRows() {

                $('.dashboard-table tbody tr').each(function () {

                    var firstCell = $(this).find('td:first').text()
                        .replace(/\s+/g, ' ')
                        .trim()
                        .toLowerCase();

                    $(this).removeClass(
                        'row-total row-direct-cost row-salary'
                    );

                    if (firstCell === 'total') {
                        $(this).addClass('row-total');
                    }
                    else if (firstCell === 'direct cost') {
                        $(this).addClass('row-direct-cost');
                    }
                    else if (firstCell === 'salary') {
                        $(this).addClass('row-salary');
                    }

                });

            }


            // Observe AJAX-generated table rows

            $('.dashboard-table').each(function () {

                var table = this;

                var observer = new MutationObserver(function () {
                    styleFinancialRows();
                });

                observer.observe(table, {
                    childList: true,
                    subtree: true
                });

            });

            styleFinancialRows();


            // Adjust DataTables after opening hidden tabs

            $('a[data-toggle="pill"]').on('shown.bs.tab', function () {

                $.fn.dataTable.tables({
                    visible: true,
                    api: true
                }).columns.adjust();

                styleFinancialRows();

            });

        });


    </script>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="bdm-page">

        <div class="container-fluid dashboard-container">


            <!-- =================================
                 CORPORATE DASHBOARD HEADER
            ================================== -->

            <div class="dashboard-header">

                <div class="dashboard-brand">

                    <div class="dashboard-brand-icon">
                        &#8734;
                    </div>

                    <div>

                        <div class="dashboard-brand-name">
                            INFINITY FINANCIAL TECHNOLOGY PARTNERS
                        </div>

                        <h2>Billing Dashboard</h2>

                        <p>Loan Count, Amount &amp; Financial Overview</p>

                    </div>

                </div>


                <div class="dashboard-date">
                    &#128197; &nbsp; Monthly Billing Overview
                </div>

            </div>


            <!-- =================================
                 OVERVIEW CARDS
                 Informational labels only
            ================================== -->

            <div class="overview-row">


                <div class="overview-card">

                    <div class="overview-icon overview-blue">
                        &#128202;
                    </div>

                    <div>
                        <div class="overview-title">YTD Performance</div>
                        <div class="overview-value">Loan &amp; Billing Summary</div>
                    </div>

                </div>


                <div class="overview-card">

                    <div class="overview-icon overview-green">
                        &#128200;
                    </div>

                    <div>
                        <div class="overview-title">Monthly Trends</div>
                        <div class="overview-value">Month-wise Comparison</div>
                    </div>

                </div>


                <div class="overview-card">

                    <div class="overview-icon overview-orange">
                        &#128196;
                    </div>

                    <div>
                        <div class="overview-title">Client Billing</div>
                        <div class="overview-value">Client-wise Analysis</div>
                    </div>

                </div>


                <div class="overview-card">

                    <div class="overview-icon overview-purple">
                        &#128176;
                    </div>

                    <div>
                        <div class="overview-title">Financial Overview</div>
                        <div class="overview-value">Direct Cost &amp; Salary</div>
                    </div>

                </div>


            </div>


            <!-- =================================
                 MAIN REPORT
            ================================== -->

            <div class="dashboard-card">


                <!-- REPORT HEADER -->

                <div class="dashboard-card-header">

                    <div>

                        <h4 class="dashboard-card-title">
                            &#9635; &nbsp; Monthly Billing Summary
                        </h4>

                        <div class="dashboard-card-subtitle">
                            Consolidated monthly loan count, billing amount and rate analysis
                        </div>

                    </div>


                    <div>

                        <asp:Button
                            ID="exp_allgrid"
                            runat="server"
                            OnClick="exp_allgrid_Click"
                            Text="&#8659; Export To Excel"
                            CssClass="btn-export" />

                    </div>

                </div>


                <div class="dashboard-card-body">


                    <!-- LOADING -->

                    <div class="loading" id="load1">

                        <div class="loading__box">

                            <img src="../images/Load_1.gif" alt="Loading" />

                            <div class="loading__text">
                                Loading billing information...
                            </div>

                        </div>

                    </div>


                    <!-- =================================
                         REPORT TABS
                    ================================== -->

                    <ul class="nav nav-tabs dashboard-tabs" role="tablist">


                        <li class="nav-item">

                            <a class="nav-link active"
                               id="tab-process-link"
                               data-toggle="pill"
                               href="#tab-process"
                               role="tab"
                               aria-controls="tab-process"
                               aria-selected="true">

                                <span class="tab-icon">&#9635;</span>
                                Summary

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               id="tab-client-link"
                               data-toggle="pill"
                               href="#tab-client"
                               role="tab"
                               aria-controls="tab-client"
                               aria-selected="false">

                                <span class="tab-icon">&#10004;</span>
                                Review

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               id="tab-RL-link"
                               data-toggle="pill"
                               href="#tab-RL"
                               role="tab"
                               aria-controls="tab-RL"
                               aria-selected="false">

                                <span class="tab-icon">&#128196;</span>
                                Reliance Letter

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               id="tab-SS-link"
                               data-toggle="pill"
                               href="#tab-SSL"
                               role="tab"
                               aria-controls="tab-SSL"
                               aria-selected="false">

                                <span class="tab-icon">&#128203;</span>
                                Securitization

                            </a>

                        </li>


                        <li class="nav-item">

                            <a class="nav-link"
                               id="tab-LoanDet-link"
                               data-toggle="pill"
                               href="#tab-Loan"
                               role="tab"
                               aria-controls="tab-Loan"
                               aria-selected="false">

                                <span class="tab-icon">&#128221;</span>
                                Loan Details

                            </a>

                        </li>


                    </ul>


                    <!-- =================================
                         TAB CONTENT
                    ================================== -->

                    <div class="tab-content">


                        <!-- SUMMARY -->

                        <div class="tab-pane fade show active"
                             id="tab-process"
                             role="tabpanel"
                             aria-labelledby="tab-process-link">

                            <div class="dashboard-table-wrapper">

                                <table class="table table-hover dashboard-table"
                                       id="dashboard_arProcess"
                                       style="width:100%;">

                                </table>

                            </div>

                        </div>


                        <!-- REVIEW -->

                        <div class="tab-pane fade"
                             id="tab-client"
                             role="tabpanel"
                             aria-labelledby="tab-client-link">

                            <div class="dashboard-table-wrapper">

                                <table class="table table-hover dashboard-table"
                                       id="dashboard_arClient"
                                       style="width:100%;">

                                </table>

                            </div>

                        </div>


                        <!-- RELIANCE LETTER -->

                        <div class="tab-pane fade"
                             id="tab-RL"
                             role="tabpanel"
                             aria-labelledby="tab-RL-link">

                            <div class="dashboard-table-wrapper">

                                <table class="table table-hover dashboard-table"
                                       id="dashboard_arRL"
                                       style="width:100%;">

                                </table>

                            </div>

                        </div>


                        <!-- SECURITIZATION -->

                        <div class="tab-pane fade"
                             id="tab-SSL"
                             role="tabpanel"
                             aria-labelledby="tab-SS-link">

                            <div class="dashboard-table-wrapper">

                                <table class="table table-hover dashboard-table"
                                       id="dashboard_arSS"
                                       style="width:100%;">

                                </table>

                            </div>

                        </div>


                        <!-- LOAN DETAILS -->

                        <div class="tab-pane fade"
                             id="tab-Loan"
                             role="tabpanel"
                             aria-labelledby="tab-LoanDet-link">

                            <div class="text-center" style="padding:50px 15px;">

                                <div style="font-size:42px;color:#367bb8;">
                                    &#128221;
                                </div>

                                <h4 style="font-size:16px;font-weight:700;color:#244465;margin-top:15px;">
                                    Loan Details
                                </h4>

                                <p style="font-size:12px;color:#8492a6;">
                                    Loan-level details will be displayed here.
                                </p>

                            </div>

                        </div>


                    </div>

                </div>

            </div>r

        </div>

    </div>

</asp:Content>
