<%@ Page Title="Product Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductForm.aspx.cs" Inherits="inventra.ProductForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold mb-0"><asp:Label ID="lblTitle" runat="server" Text="Add Product"></asp:Label></h3>
        <a href="Products.aspx" class="btn btn-outline-secondary btn-sm">&larr; Back to Products</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="card shadow-sm" style="max-width: 720px;">
        <div class="card-body p-4">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label">SKU</label>
                    <asp:TextBox ID="txtSku" runat="server" CssClass="form-control" placeholder="e.g. EL-001"></asp:TextBox>
                </div>
                <div class="col-md-8">
                    <label class="form-label">Product Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Wireless Mouse"></asp:TextBox>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Unit Price</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Initial Quantity</label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                    <asp:Label ID="lblQtyNote" runat="server" CssClass="form-text text-muted" Visible="false"
                        Text="Stock quantity is adjusted via Stock Entry (Milestone 3)."></asp:Label>
                </div>
                <div class="col-md-6">
                    <label class="form-label">Low Stock Alert Threshold</label>
                    <asp:TextBox ID="txtLowStock" runat="server" CssClass="form-control" TextMode="Number" Text="5"></asp:TextBox>
                </div>
                <div class="col-12 d-flex gap-2 mt-3">
                    <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <a href="Products.aspx" class="btn btn-secondary">Cancel</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>