<%@ Page Title="Products" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="inventra.Products" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
        <div>
            <p class="text-muted small mb-0">Manage catalog items, pricing, and low-stock thresholds.</p>
        </div>
        <a href="ProductForm.aspx" class="btn btn-inv-primary btn-sm">
            <i class="bi bi-plus-lg me-1"></i>Add Product
        </a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

    <!-- Search & Filter Bar -->
    <div class="inv-card mb-3 p-3">
        <div class="row g-2 align-items-center">
            <div class="col-md-5">
                <div class="input-group input-group-sm">
                    <span class="input-group-text bg-white text-muted"><i class="bi bi-search"></i></span>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by SKU or product name..."></asp:TextBox>
                </div>
            </div>
            <div class="col-md-4">
                <asp:DropDownList ID="ddlFilterCategory" runat="server" CssClass="form-select form-select-sm"></asp:DropDownList>
            </div>
            <div class="col-md-3 d-flex gap-2">
                <asp:Button ID="btnFilter" runat="server" Text="Apply Filter" CssClass="btn btn-sm btn-inv-primary flex-grow-1" OnClick="btnFilter_Click" />
                <asp:Button ID="btnClearFilter" runat="server" Text="Reset" CssClass="btn btn-sm btn-outline-secondary" OnClick="btnClearFilter_Click" />
            </div>
        </div>
    </div>

    <!-- Products Table -->
    <div class="inv-card">
        <div class="table-responsive">
            <asp:GridView ID="gvProducts" runat="server" AutoGenerateColumns="false"
                DataKeyNames="Id" AllowPaging="true" PageSize="10"
                CssClass="table inv-table align-middle" GridLines="None"
                OnPageIndexChanging="gvProducts_PageIndexChanging"
                OnRowCommand="gvProducts_RowCommand">
                <PagerStyle CssClass="inv-pager" />
<PagerSettings Mode="NumericFirstLast" FirstPageText="&laquo;" LastPageText="&raquo;" PageButtonCount="5" />
                <Columns>
                    <asp:BoundField DataField="SKU" HeaderText="SKU" />
                    <asp:BoundField DataField="Name" HeaderText="Product Name" />
                    <asp:TemplateField HeaderText="Category">
                        <ItemTemplate>
                            <span class="inv-badge inv-badge-primary"><%# Eval("CategoryName") %></span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="UnitPrice" HeaderText="Unit Price" DataFormatString="{0:N2}" />
                    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# Convert.ToInt32(Eval("Quantity")) == 0
                                ? "inv-badge inv-badge-danger"
                                : (Convert.ToInt32(Eval("Quantity")) <= Convert.ToInt32(Eval("LowStockThreshold"))
                                    ? "inv-badge inv-badge-warning"
                                    : "inv-badge inv-badge-success") %>'>
                                <%# Convert.ToInt32(Eval("Quantity")) == 0
                                    ? "Out of Stock"
                                    : (Convert.ToInt32(Eval("Quantity")) <= Convert.ToInt32(Eval("LowStockThreshold"))
                                        ? "Low Stock"
                                        : "In Stock") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="165px">
                        <ItemTemplate>
                            <a href='<%# "ProductForm.aspx?id=" + Eval("Id") %>' class="btn btn-sm btn-outline-primary me-1">
                                <i class="bi bi-pencil"></i> Edit
                            </a>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="DeleteProd"
                                CommandArgument='<%# Eval("Id") %>' CssClass="btn btn-sm btn-outline-danger"
                                OnClientClick="return confirm('Delete this product? Historical stock movements will be preserved.');">
                                <i class="bi bi-trash"></i>
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
                <EmptyDataTemplate>
                    <div class="p-5 text-center text-muted">
                        <i class="bi bi-box-seam fs-2 d-block mb-2"></i>
                        <div class="fw-medium">No products found</div>
                        <div class="small">Try adjusting your filters or add a new product.</div>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>
    </div>
</asp:Content>