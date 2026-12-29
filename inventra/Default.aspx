<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="inventra._Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.4/dist/chart.umd.min.js"></script>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <!-- KPI Row -->
    <div class="row g-3 mb-4">
        <div class="col-sm-6 col-xl-3">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Total Products</div>
                    <div class="inv-kpi-value"><asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label></div>
                    <div class="text-muted small mt-1"><asp:Label ID="lblTotalUnits" runat="server" Text="0"></asp:Label> total units</div>
                </div>
                <div class="inv-kpi-icon inv-icon-primary"><i class="bi bi-box-seam"></i></div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Total Categories</div>
                    <div class="inv-kpi-value"><asp:Label ID="lblTotalCategories" runat="server" Text="0"></asp:Label></div>
                    <div class="text-muted small mt-1">Active groupings</div>
                </div>
                <div class="inv-kpi-icon inv-icon-warning"><i class="bi bi-tags"></i></div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Inventory Value</div>
                    <div class="inv-kpi-value"><asp:Label ID="lblTotalValue" runat="server" Text="0.00"></asp:Label></div>
                    <div class="text-muted small mt-1">Total asset valuation</div>
                </div>
                <div class="inv-kpi-icon inv-icon-success"><i class="bi bi-cash-stack"></i></div>
            </div>
        </div>
        <div class="col-sm-6 col-xl-3">
            <div class="inv-kpi-card">
                <div>
                    <div class="inv-kpi-label">Low Stock Items</div>
                    <div class="inv-kpi-value text-danger"><asp:Label ID="lblLowStockCount" runat="server" Text="0"></asp:Label></div>
                    <div class="text-muted small mt-1">Needs restocking</div>
                </div>
                <div class="inv-kpi-icon inv-icon-danger"><i class="bi bi-exclamation-triangle"></i></div>
            </div>
        </div>
    </div>

    <!-- Chart + Recent Movements -->
    <div class="row g-3 mb-4">
        <div class="col-lg-5">
            <div class="inv-card h-100">
                <div class="inv-card-header">
                    <h6 class="fw-bold mb-0"><i class="bi bi-bar-chart-line me-2 text-primary"></i>Stock Movement Overview</h6>
                    <span class="inv-badge inv-badge-primary">Recent</span>
                </div>
                <div class="p-3" style="height: 290px;">
                    <canvas id="movementChart"></canvas>
                </div>
            </div>
        </div>

        <div class="col-lg-7">
            <div class="inv-card h-100">
                <div class="inv-card-header">
                    <h6 class="fw-bold mb-0"><i class="bi bi-clock-history me-2 text-primary"></i>Recent Stock Movements</h6>
                    <a href="StockHistory.aspx" class="btn btn-sm btn-outline-secondary">View All</a>
                </div>
                <div class="table-responsive">
                    <asp:GridView ID="gvRecentMovements" runat="server" AutoGenerateColumns="false"
                        CssClass="table inv-table align-middle" GridLines="None">
                        <Columns>
                            <asp:BoundField DataField="SKU" HeaderText="SKU" />
                            <asp:BoundField DataField="ProductName" HeaderText="Product" />
                            <asp:TemplateField HeaderText="Type">
                                <ItemTemplate>
                                    <span class='<%# Eval("MovementType").ToString() == "IN" ? "inv-badge inv-badge-success" : "inv-badge inv-badge-danger" %>'>
                                        <i class='<%# Eval("MovementType").ToString() == "IN" ? "bi bi-arrow-down-left" : "bi bi-arrow-up-right" %>'></i>
                                        <%# Eval("MovementType") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                            <asp:BoundField DataField="PerformedBy" HeaderText="By" />
                            <asp:BoundField DataField="CreatedAt" HeaderText="Date" DataFormatString="{0:MMM dd, HH:mm}" />
                        </Columns>
                        <EmptyDataTemplate>
                            <div class="p-4 text-center text-muted small">
                                <i class="bi bi-inbox fs-4 d-block mb-1"></i>No stock movements recorded yet.
                            </div>
                        </EmptyDataTemplate>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <!-- Low Stock Alerts -->
    <div class="inv-card">
        <div class="inv-card-header">
            <h6 class="fw-bold mb-0"><i class="bi bi-exclamation-circle me-2 text-danger"></i>Low Stock Alerts</h6>
            <a href="StockEntry.aspx" class="btn btn-inv-primary btn-sm"><i class="bi bi-plus-lg me-1"></i>Record Stock Entry</a>
        </div>
        <div class="table-responsive">
            <asp:GridView ID="gvLowStock" runat="server" AutoGenerateColumns="false"
                CssClass="table inv-table align-middle" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="SKU" HeaderText="SKU" />
                    <asp:BoundField DataField="Name" HeaderText="Product" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:TemplateField HeaderText="Current Stock">
                        <ItemTemplate>
                            <span class='<%# Convert.ToInt32(Eval("Quantity")) == 0 ? "inv-badge inv-badge-danger" : "inv-badge inv-badge-warning" %>'>
                                <%# Eval("Quantity") %> left
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="LowStockThreshold" HeaderText="Threshold" />
                    <asp:TemplateField HeaderText="Action" ItemStyle-Width="120px">
                        <ItemTemplate>
                            <a href="StockEntry.aspx" class="btn btn-sm btn-outline-success">
                                <i class="bi bi-arrow-down-circle me-1"></i>Restock
                            </a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-4 text-center text-muted small">
                        <i class="bi bi-check-circle text-success fs-4 d-block mb-1"></i>All products are sufficiently stocked.
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>

    <script>
        (function () {
            var ctx = document.getElementById('movementChart');
            if (!ctx) return;

            var stockInTotal = <%= ChartStockIn %>;
    var stockOutTotal = <%= ChartStockOut %>;

    new Chart(ctx, {
        type: 'bar',
        data: {
            labels: ['Stock In (IN)', 'Stock Out (OUT)'],
            datasets: [{
                label: 'Units Moved',
                data: [stockInTotal, stockOutTotal],
                backgroundColor: ['#059669', '#E11D48'],
                borderRadius: 8,
                barThickness: 56
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    grid: { color: '#E2E8F0' },
                    ticks: { precision: 0 }
                },
                x: {
                    grid: { display: false }
                }
            }
        }
    });
})();
</script>
</asp:Content>