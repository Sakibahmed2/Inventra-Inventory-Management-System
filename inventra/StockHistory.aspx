<%@ Page Title="Stock History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StockHistory.aspx.cs" Inherits="inventra.StockHistory" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold mb-0">Stock Movement History</h3>
        <a href="StockEntry.aspx" class="btn btn-primary">+ New Stock Entry</a>
    </div>

    <div class="card shadow-sm mb-3">
        <div class="card-body py-2">
            <div class="row g-2 align-items-center">
                <div class="col-md-5">
                    <asp:DropDownList ID="ddlFilterProduct" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <asp:DropDownList ID="ddlFilterType" runat="server" CssClass="form-select form-select-sm">
                        <asp:ListItem Text="All Movements" Value=""></asp:ListItem>
                        <asp:ListItem Text="Stock In (IN)" Value="IN"></asp:ListItem>
                        <asp:ListItem Text="Stock Out (OUT)" Value="OUT"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-sm btn-dark" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnClear_Click" />
                </div>
            </div>
        </div>
    </div>

    <div class="card shadow-sm">
        <div class="table-responsive">
            <asp:GridView ID="gvHistory" runat="server" AutoGenerateColumns="false"
                CssClass="table table-hover align-middle mb-0" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="CreatedAt" HeaderText="Date (UTC)" DataFormatString="{0:yyyy-MM-dd HH:mm}" />
                    <asp:BoundField DataField="SKU" HeaderText="SKU" />
                    <asp:BoundField DataField="ProductName" HeaderText="Product" />
                    <asp:TemplateField HeaderText="Type">
                        <ItemTemplate>
                            <span class='<%# Eval("MovementType").ToString() == "IN" ? "badge bg-success" : "badge bg-danger" %>'>
                                <%# Eval("MovementType") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="Notes" HeaderText="Notes" />
                    <asp:BoundField DataField="PerformedBy" HeaderText="By" />
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-4 text-center text-muted">No stock movements recorded yet.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>