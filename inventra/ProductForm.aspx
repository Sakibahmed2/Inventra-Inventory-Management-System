<%@ Page Title="Product Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ProductForm.aspx.cs" Inherits="inventra.ProductForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="inv-form-wrap">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

        <div class="inv-form-card">
            <div class="inv-form-header">
                <div class="d-flex align-items-center gap-3">
                    <div class="inv-form-header-icon"><i class="bi bi-box-seam"></i></div>
                    <div>
                        <h4 class="fw-bold mb-0"><asp:Label ID="lblTitle" runat="server" Text="Add Product"></asp:Label></h4>
                        <p class="text-muted small mb-0">Enter product catalog details, pricing, and stock alert thresholds.</p>
                    </div>
                </div>
                <a href="Products.aspx" class="btn btn-outline-secondary btn-sm px-3">
                    <i class="bi bi-arrow-left me-1"></i>Back to Products
                </a>
            </div>

            <div class="inv-form-body">
                <div class="row g-4">
                    <div class="col-md-4">
                        <label class="form-label">SKU Code</label>
                        <asp:TextBox ID="txtSku" runat="server" CssClass="form-control" placeholder="e.g. EL-001"></asp:TextBox>
                    </div>
                    <div class="col-md-8">
                        <label class="form-label">Product Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Wireless Ergonomic Mouse"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Category</label>
                        <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Unit Price</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light text-muted fw-semibold">$</span>
                            <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Initial Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                        <asp:Label ID="lblQtyNote" runat="server" CssClass="form-text text-muted small mt-1 d-block" Visible="false"
                            Text="Stock quantity is adjusted via Stock Entry to preserve the audit ledger."></asp:Label>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Low Stock Alert Threshold</label>
                        <asp:TextBox ID="txtLowStock" runat="server" CssClass="form-control" TextMode="Number" Text="5"></asp:TextBox>
                        <div class="form-text text-muted small">Dashboard flags this product when stock drops to or below this number.</div>
                    </div>
                </div>
            </div>

            <div class="inv-form-footer">
                <a href="Products.aspx" class="btn btn-outline-secondary px-4">Cancel</a>
                <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn btn-inv-primary px-4" OnClick="btnSave_Click" />
            </div>
        </div>
    </div>
</asp:Content>