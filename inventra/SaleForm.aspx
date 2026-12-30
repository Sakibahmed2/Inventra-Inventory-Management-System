<%@ Page Title="New Sale" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="SaleForm.aspx.cs" Inherits="inventra.SaleForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="inv-form-wrap" style="max-width: 880px;">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

        <div class="inv-form-card">
            <div class="inv-form-header">
                <div class="d-flex align-items-center gap-3">
                    <div class="inv-form-header-icon"><i class="bi bi-receipt"></i></div>
                    <div>
                        <h4 class="fw-bold mb-0">Record New Sale</h4>
                        <p class="text-muted small mb-0">Completing a sale deducts stock atomically and creates an audit entry.</p>
                    </div>
                </div>
                <a href="Sales.aspx" class="btn btn-outline-secondary btn-sm px-3">
                    <i class="bi bi-arrow-left me-1"></i>Back to Sales
                </a>
            </div>

            <div class="inv-form-body">
                <div class="row g-4">
                    <div class="col-md-8">
                        <label class="form-label">Select Product</label>
                        <asp:DropDownList ID="ddlProduct" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" min="1" Text="1"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Customer Name</label>
                        <asp:TextBox ID="txtCustomer" runat="server" CssClass="form-control" placeholder="Walk-in Customer"></asp:TextBox>
                    </div>
                    <div class="col-md-6">
                        <label class="form-label">Notes (Optional)</label>
                        <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" placeholder="Payment method or order note"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="inv-form-footer">
                <a href="Sales.aspx" class="btn btn-outline-secondary px-4">Cancel</a>
                <asp:Button ID="btnSave" runat="server" Text="Complete Sale" CssClass="btn btn-inv-primary px-4"
                    OnClick="btnSave_Click" OnClientClick="return confirm('Complete this sale and deduct stock?');" />
            </div>
        </div>
    </div>
</asp:Content>