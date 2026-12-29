<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="inventra.Products" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <h3 class="fw-bold mb-3">Products</h3>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <!-- Add / Edit Form -->
    <div class="card shadow-sm mb-4">
        <div class="card-body">
            <h6 class="fw-bold mb-3">
                <asp:Label ID="lblFormTitle" runat="server" Text="Add New Product"></asp:Label>
            </h6>
            <asp:HiddenField ID="hfProductId" runat="server" />
            <div class="row g-3">
                <div class="col-md-2">
                    <label class="form-label">SKU</label>
                    <asp:TextBox ID="txtSku" runat="server" CssClass="form-control" placeholder="EL-001"></asp:TextBox>
                </div>
                <div class="col-md-3">
                    <label class="form-label">Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Wireless Mouse"></asp:TextBox>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Category</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select"></asp:DropDownList>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Unit Price</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control" TextMode="Number" step="0.01" placeholder="0.00"></asp:TextBox>
                </div>
                <div class="col-md-1">
                    <label class="form-label">Qty</label>
                    <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" Text="0"></asp:TextBox>
                </div>
                <div class="col-md-2">
                    <label class="form-label">Low Alert</label>
                    <asp:TextBox ID="txtLowStock" runat="server" CssClass="form-control" TextMode="Number" Text="5"></asp:TextBox>
                </div>
                <div class="col-12 d-flex gap-2">
                    <asp:Button ID="btnSave" runat="server" Text="Save Product" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" Visible="false" />
                </div>
            </div>
        </div>
    </div>

    <!-- Search & Filter Bar -->
    <div class="card shadow-sm mb-3">
        <div class="card-body py-2">
            <div class="row g-2 align-items-center">
                <div class="col-md-5">
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-sm" placeholder="Search by SKU or product name..."></asp:TextBox>
                </div>
                <div class="col-md-3">
                    <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
                </div>
                <div class="col-md-4 d-flex gap-2">
                    <asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn btn-sm btn-dark" OnClick="btnFilter_Click" />
                    <asp:Button ID="btnClearFilter" runat="server" Text="Clear" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnClearFilter_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Products Grid -->
    <div class="card shadow-sm">
        <div class="table-responsive">
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="false"
                DataKeyNames="Id,CategoryId" AllowPaging="true" PageSize="10"
                CssClass="table table-hover align-middle mb-0" GridLines="None"
                OnPageIndexChanging="gvProducts_PageIndexChanging"
                OnRowCommand="gvProducts_RowCommand">
                <PagerStyle CssClass="pagination-ys p-2" />
                <Columns>
                    <asp:BoundField DataField="SKU" HeaderText="SKU" />
                    <asp:BoundField DataField="Name" HeaderText="Product" />
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="UnitPrice" HeaderText="Price" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:BoundField DataField="LowStockThreshold" HeaderText="Low Alert" />
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="160px">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkEdit" runat="server" CommandName="EditProd"
                                CommandArgument='<%# Container.DataItemIndex %>' CssClass="btn btn-sm btn-outline-primary me-1">Edit</asp:LinkButton>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteProd"
                                CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-danger"
                                OnClientClick="return confirm('Delete this product?');">Delete</asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-4 text-center text-muted">No products found.</div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>