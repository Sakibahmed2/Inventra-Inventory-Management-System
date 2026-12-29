<%@ Page Title="Stock Entry" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StockEntry.aspx.cs" Inherits="inventra.StockEntry" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold mb-0">Stock Entry (In / Out)</h3>
        <a href="StockHistory.aspx" class="btn btn-outline-secondary btn-sm">View Stock History &rarr;</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="card shadow-sm" style="max-width: 650px;">
        <div class="card-body p-4">
            <div class="mb-3">
                <label class="form-label">Product</label>
                <asp:DropDownList ID="ddlProduct" runat="server" CssClass="form-select"></asp:DropDownList>
            </div>
            <div class="row g-3 mb-3">
                <div class="col-md-6">
                    <label class="form-label">Movement Type</label>
                    <asp:DropDownList ID="ddlMovementType" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Stock In (+ Add)" Value="IN"></asp:ListItem>
                        <asp:ListItem Text="Stock Out (- Remove)" Value="OUT"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Quantity</label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" min="1" placeholder="e.g. 10"></asp:TextBox>
                </div>
            </div>
            <div class="mb-3">
                <label class="form-label">Notes / Reference</label>
                <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="e.g. Supplier delivery #104, Customer order, Damaged item"></asp:TextBox>
            </div>
            <div class="d-flex gap-2">
                <asp:Button ID="btnSubmit" runat="server" Text="Record Stock Movement" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                <a href="Products.aspx" class="btn btn-secondary">Cancel</a>
            </div>
        </div>
    </div>
</asp:Content>