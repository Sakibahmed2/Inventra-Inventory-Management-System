<%@ Page Title="Inventra — Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="inventra._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="card shadow-sm mx-auto" style="max-width: 600px;">
            <div class="card-body text-center p-4">
                <h2 class="fw-bold">Inventra v0.1</h2>
                <p class="text-muted">Small ERP Inventory Management System — ASP.NET Web Forms (3-Tier)</p>
                <hr />
                <asp:Label ID="lblDbStatus" runat="server" CssClass="badge fs-6 p-2"></asp:Label>
                <p class="mt-3 mb-0 small text-secondary">
                    <asp:Label ID="lblDbDetails" runat="server"></asp:Label>
                </p>
            </div>
        </div>
    </div>
</asp:Content>