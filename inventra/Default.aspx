<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="inventra._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h3 class="fw-bold mb-0">Dashboard</h3>
        <a href="StockEntry.aspx" class="btn btn-primary btn-sm">+ Record Stock Movement</a>
    </div>

    <div class="row g-3 mb-4">
        <div class="col-md-3">
            <div class="card shadow-sm border-0 border-start border-primary border-4">
                <div class="card-body">
                    <div class="text-muted small">Active Products</div>
                    <div class="fs-3 fw-bold"><asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0 border-start border-info border-4">
                <div class="card-body">
                    <div class="text-muted small">Total Stock Units</div>
                    <div class="fs-3 fw-bold"><asp:Label ID="lblTotalUnits" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0 border-start border-success border-4">
                <div class="card-body">
                    <div class="text-muted small">Inventory Value</div>
                    <div class="fs-3 fw-bold"><asp:Label ID="lblTotalValue" runat="server" Text="0.00"></asp:Label></div>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card shadow-sm border-0 border-start border-danger border-4">
                <div class="card-body">
                    <div class="text-muted small">Low Stock Alerts</div>
                    <div class="fs-3 fw-bold text-danger"><asp:Label ID="lblLowStockCount" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="card-header bg-white fw-bold">Low Stock Products</div>
        <div class="table-responsive">
            <asp:GridView ID="gvLowStock" runat="server" AutoGenerateColumns="false"
                CssClass="table table-hover align-middle mb-0" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="SKU" HeaderText="SKU" />
                    <asp:BoundField DataField="Name" HeaderText="Product" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="Quantity" HeaderText="Current Qty" />
                    <asp:BoundField DataField="LowStockThreshold" HeaderText="Threshold" />
                    <asp:TemplateField HeaderText="Action" ItemStyle-Width="120px">
                        <ItemTemplate>
                            <a href="StockEntry.aspx" class="btn btn-sm btn-outline-success">Restock</a>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-4 text-center text-muted">All products are sufficiently stocked.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>