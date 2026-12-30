<%@ Page Title="Stock History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StockHistory.aspx.cs" Inherits="inventra.StockHistory" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <p class="text-muted small mb-0">Complete audit ledger of every inventory movement.</p>
        <a href="StockEntry.aspx" class="btn btn-inv-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>New Stock Entry
        </a>
    </div>

    <div class="inv-card mb-3 p-3">
        <div class="row g-2 align-items-center">
            <div class="col-md-5">
                <asp:DropDownList ID="ddlFilterProduct" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
            </div>
            <div class="col-md-4">
                <asp:DropDownList ID="ddlFilterType" runat="server" CssClass="form-select form-select-sm">
                    <asp:ListItem Text="All Movements" Value=""></asp:ListItem>
                    <asp:ListItem Text="Stock In (IN)" Value="IN"></asp:ListItem>
                    <asp:ListItem Text="Stock Out (OUT)" Value="OUT"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="col-md-3 d-flex gap-2">
                <asp:Button ID="btnFilter" runat="server" Text="Apply Filter" CssClass="btn btn-sm btn-inv-primary flex-grow-1" OnClick="btnFilter_Click" />
                <asp:Button ID="btnClear" runat="server" Text="Reset" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnClear_Click" />
            </div>
        </div>
    </div>

    <div class="inv-card">
        <div class="table-responsive">
            <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="false"
    AllowPaging="true" PageSize="10"
    CssClass="table inv-table align-middle" GridLines="None"
    OnPageIndexChanging="gvHistory_PageIndexChanging">
    <PagerStyle CssClass="inv-pager" />
    <PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                <Columns>
                    <asp:BoundField DataField="CreatedAt" HeaderText="Date (UTC)" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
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
                    <asp:BoundField DataField="Notes" HeaderText="Notes / Reference" />
                    <asp:BoundField DataField="PerformedBy" HeaderText="Performed By" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-5 text-center text-muted">
                        <i class="bi bi-clock-history fs-2 d-block mb-2"></i>
                        <div class="fw-medium">No stock movements found</div>
                        <div class="small">Record a Stock In or Stock Out entry to populate the audit ledger.</div>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>