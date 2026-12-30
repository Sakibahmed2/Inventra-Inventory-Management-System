<%@ Page Title="Sales" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Sales.aspx.cs" Inherits="inventra.Sales" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <p class="text-muted small mb-0">Record customer sales with automatic stock deduction and invoice generation.</p>
        <a href="SaleForm.aspx" class="btn btn-inv-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>New Sale
        </a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="inv-card mb-3 p-3">
        <div class="row g-2 align-items-center">
            <div class="col-md-4">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" placeholder="Search invoice, customer, or product..."></asp:TextBox>
            </div>
            <div class="col-md-3">
                <asp:TextBox ID="txtFromDate" runat="server" CssClass="form-control form-control-sm" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-md-3">
                <asp:TextBox ID="txtToDate" runat="server" CssClass="form-control form-control-sm" TextMode="Date"></asp:TextBox>
            </div>
            <div class="col-md-2 d-flex gap-2">
                <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-sm btn-inv-primary flex-grow-1" OnClick="btnFilter_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnReset_Click" />
            </div>
        </div>
    </div>

    <div class="inv-card">
        <div class="table-responsive">
            <asp:GridView ID="gvSales" runat="server" AutoGenerateColumns="false" AllowPaging="true" PageSize="10"
                CssClass="table inv-table align-middle" GridLines="None" OnPageIndexChanging="gvSales_PageIndexChanging">
               <PagerStyle CssClass="inv-pager" />
<PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                <Columns>
                    <asp:TemplateField HeaderText="Invoice">
                        <ItemTemplate><span class="fw-semibold text-primary"><%# Eval("InvoiceNo") %></span></ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="CustomerName" HeaderText="Customer" NullDisplayText="Walk-in" />
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="SoldBy" HeaderText="Sold By" />
                    <asp:BoundField DataField="SaleDate" HeaderText="Date (UTC)" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-5 text-center text-muted">
                        <i class="bi bi-receipt fs-2 d-block mb-2"></i>
                        <div class="fw-medium">No sales recorded yet</div>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>