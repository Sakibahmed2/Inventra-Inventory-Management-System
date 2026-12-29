<%@ Page Title="Category Form" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="CategoryForm.aspx.cs" Inherits="inventra.CategoryForm" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3 class="fw-bold mb-0"><asp:Label ID="lblTitle" runat="server" Text="Add Category"></asp:Label></h3>
        <a href="Categories.aspx" class="btn btn-outline-secondary btn-sm">&larr; Back to Categories</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <div class="card shadow-sm" style="max-width: 600px;">
        <div class="card-body p-4">
            <div class="mb-3">
                <label class="form-label">Category Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Electronics"></asp:TextBox>
            </div>
            <div class="mb-3">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Optional description"></asp:TextBox>
            </div>
            <div class="d-flex gap-2">
                <asp:Button ID="btnSave" runat="server" Text="Save Category" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                <a href="Categories.aspx" class="btn btn-secondary">Cancel</a>
            </div>
        </div>
    </div>
</asp:Content>