<%@ Page Title="Category Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CategoryForm.aspx.cs" Inherits="inventra.CategoryForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="inv-form-wrap" style="max-width: 820px;">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

        <div class="inv-form-card">
            <div class="inv-form-header">
                <div class="d-flex align-items-center gap-3">
                    <div class="inv-form-header-icon"><i class="bi bi-tags"></i></div>
                    <div>
                        <h4 class="fw-bold mb-0"><asp:Label ID="lblTitle" runat="server" Text="Add Category"></asp:Label></h4>
                        <p class="text-muted small mb-0">Group similar products for cleaner filtering and reporting.</p>
                    </div>
                </div>
                <a href="Categories.aspx" class="btn btn-outline-secondary btn-sm px-3">
                    <i class="bi bi-arrow-left me-1"></i>Back to Categories
                </a>
            </div>

            <div class="inv-form-body">
                <div class="row g-4">
                    <div class="col-12">
                        <label class="form-label">Category Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Electronics & Accessories"></asp:TextBox>
                    </div>
                    <div class="col-12">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Add a short description of what belongs in this category (optional)..."></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="inv-form-footer">
                <a href="Categories.aspx" class="btn btn-outline-secondary px-4">Cancel</a>
                <asp:Button ID="btnSave" runat="server" Text="Save Category" CssClass="btn btn-inv-primary px-4" OnClick="btnSave_Click" />
            </div>
        </div>
    </div>
</asp:Content>