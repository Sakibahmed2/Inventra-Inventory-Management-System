<%@ Page Title="Reports & Analytics" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="inventra.Reports" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js"></script>
    <style>
        @media print {
            .inv-sidebar, .inv-topbar, .no-print { display: none !important; }
            .inv-main { margin-left: 0 !important; }
            .inv-card { box-shadow: none !important; border: 1px solid #cbd5e1 !important; }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3 no-print">
        <p class="text-muted small mb-0">Sales revenue summary, category valuation, and exportable inventory reports.</p>
        <div class="d-flex gap-2">
            <asp:Button ID="btnExportCsv" runat="server" Text="Export Valuation CSV" CssClass="btn btn-outline-secondary btn-sm" OnClick="btnExportCsv_Click" />
            <button type="button" class="btn btn-inv-primary btn-sm" onclick="window.print()">
                <i class="bi bi-printer me-1"></i>Print Report
            </button>
        </div>
    </div>

    <!-- Sales KPIs -->
    <div class="row g-3 mb-4">
        <div class="col-md-4">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Total Sales Orders</div>
                    <div class="inv-kpi-value"><asp:Label ID="lblOrders" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="inv-kpi-icon inv-icon-primary"><i class="bi bi-receipt"></i></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Total Units Sold</div>
                    <div class="inv-kpi-value"><asp:Label ID="lblUnitsSold" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="inv-kpi-icon inv-icon-warning"><i class="bi bi-cart-check"></i></div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Total Sales Revenue</div>
                    <div class="inv-kpi-value text-success">$<asp:Label ID="lblRevenue" runat="server" Text="0.00"></asp:Label></div>
                </div>
                <div class="inv-kpi-icon inv-icon-success"><i class="bi bi-cash-coin"></i></div>
            </div>
        </div>
    </div>

    <div class="row g-3">
        <!-- Chart -->
        <div class="col-lg-5">
            <div class="inv-card h-100">
                <div class="inv-card-header">
                    <h6 class="fw-bold mb-0"><i class="bi bi-pie-chart me-2 text-primary"></i>Inventory Value by Category</h6>
                </div>
                <div class="p-3" style="height: 300px;">
                    <canvas id="catValuationChart"></canvas>
                </div>
            </div>
        </div>

        <!-- Category Valuation Table -->
        <div class="col-lg-7">
            <div class="inv-card h-100">
                <div class="inv-card-header">
                    <h6 class="fw-bold mb-0"><i class="bi bi-table me-2 text-primary"></i>Category Valuation Breakdown</h6>
                </div>
                <div class="table-responsive">
                    <asp:GridView ID="gvValuation" runat="server" AutoGenerateColumns="false"
    AllowPaging="true" PageSize="10"
    CssClass="table inv-table align-middle" GridLines="None"
    OnPageIndexChanging="gvValuation_PageIndexChanging">
    <PagerStyle CssClass="inv-pager" />
    <PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                        <Columns>
                            <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                            <asp:BoundField DataField="ProductCount" HeaderText="Products" />
                            <asp:BoundField DataField="TotalUnits" HeaderText="Total Units" />
                            <asp:BoundField DataField="TotalValue" HeaderText="Asset Value" DataFormatString="{0:N2}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <script>
        (function () {
            var ctx = document.getElementById('catValuationChart');
            if (!ctx) return;

            var labels = <%= ChartLabelsJson %>;
    var values = <%= ChartValuesJson %>;

    new Chart(ctx, {
        type: 'doughnut',
        data: {
            labels: labels,
            datasets: [{
                data: values,
                backgroundColor: ['#4F46E5', '#059669', '#D97706', '#E11D48', '#0EA5E9', '#64748B'],
                borderWidth: 2,
                borderColor: '#FFFFFF'
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { position: 'bottom' }
            }
        }
    });
})();
</script>
</asp:Content>