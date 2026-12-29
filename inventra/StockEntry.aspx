<%@ Page Title="Stock Entry" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="StockEntry.aspx.cs" Inherits="inventra.StockEntry" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="inv-form-wrap">
        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" Visible="false"></asp:Label>

        <div class="inv-form-card">
            <div class="inv-form-header">
                <div class="d-flex align-items-center gap-3">
                    <div class="inv-form-header-icon"><i class="bi bi-arrow-left-right"></i></div>
                    <div>
                        <h4 class="fw-bold mb-0">Stock Entry</h4>
                        <p class="text-muted small mb-0">Record transactional Stock In and Stock Out movements with full audit logging.</p>
                    </div>
                </div>
                <a href="StockHistory.aspx" class="btn btn-outline-secondary btn-sm px-3">
                    <i class="bi bi-clock-history me-1"></i>View Audit Ledger
                </a>
            </div>

            <div class="inv-form-body">
                <!-- Wide Visual In / Out Toggle -->
                <div class="row g-3 mb-4">
                    <div class="col-md-6">
                        <button type="button" id="btnModeIn" class="btn w-100 py-3 px-4 border-2 border-success bg-success-subtle text-success fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2"
                            onclick="setMovementMode('IN')">
                            <i class="bi bi-arrow-down-left-circle fs-4"></i>
                            <div class="text-start">
                                <div class="lh-1">Stock In</div>
                                <small class="fw-normal opacity-75">Add incoming inventory</small>
                            </div>
                        </button>
                    </div>
                    <div class="col-md-6">
                        <button type="button" id="btnModeOut" class="btn w-100 py-3 px-4 border bg-white text-muted fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2"
                            onclick="setMovementMode('OUT')">
                            <i class="bi bi-arrow-up-right-circle fs-4"></i>
                            <div class="text-start">
                                <div class="lh-1">Stock Out</div>
                                <small class="fw-normal opacity-75">Deduct outgoing stock</small>
                            </div>
                        </button>
                    </div>
                </div>

                <div class="d-none">
                    <asp:DropDownList ID="ddlMovementType" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Stock In (+ Add)" Value="IN"></asp:ListItem>
                        <asp:ListItem Text="Stock Out (- Remove)" Value="OUT"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="row g-4">
                    <div class="col-md-8">
                        <label class="form-label">Select Product</label>
                        <asp:DropDownList ID="ddlProduct" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server" CssClass="form-control" TextMode="Number" min="1" placeholder="e.g. 10"></asp:TextBox>
                    </div>
                    <div class="col-12">
                        <label class="form-label">Notes / Reference</label>
                        <asp:TextBox ID="txtNotes" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"
                            placeholder="e.g. Supplier delivery #104, Customer order #882, Damaged item"></asp:TextBox>
                    </div>
                </div>
            </div>

            <div class="inv-form-footer">
                <a href="Products.aspx" class="btn btn-outline-secondary px-4">Cancel</a>
                <asp:Button ID="btnSubmit" runat="server" Text="Confirm Stock In" CssClass="btn btn-success px-4"
                    OnClick="btnSubmit_Click"
                    OnClientClick="return confirmStockMovement();" />
            </div>
        </div>
    </div>

    <script>
function setMovementMode(mode) {
    var ddl = document.getElementById('<%= ddlMovementType.ClientID %>');
            var btnIn = document.getElementById('btnModeIn');
            var btnOut = document.getElementById('btnModeOut');
            var submit = document.getElementById('<%= btnSubmit.ClientID %>');

            ddl.value = mode;

            if (mode === 'IN') {
                btnIn.className = 'btn w-100 py-3 px-4 border-2 border-success bg-success-subtle text-success fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2';
                btnOut.className = 'btn w-100 py-3 px-4 border bg-white text-muted fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2';
                submit.value = 'Confirm Stock In';
                submit.className = 'btn btn-success px-4';
            } else {
                btnOut.className = 'btn w-100 py-3 px-4 border-2 border-danger bg-danger-subtle text-danger fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2';
                btnIn.className = 'btn w-100 py-3 px-4 border bg-white text-muted fw-semibold rounded-3 d-flex align-items-center justify-content-center gap-2';
                submit.value = 'Confirm Stock Out';
                submit.className = 'btn btn-danger px-4';
            }
        }

        function confirmStockMovement() {
            var ddl = document.getElementById('<%= ddlMovementType.ClientID %>');
            var qty = document.getElementById('<%= txtQuantity.ClientID %>').value;
            var action = ddl.value === 'IN' ? 'ADD' : 'REMOVE';
            return confirm('Are you sure you want to ' + action + ' ' + (qty || '0') + ' unit(s)?');
        }
    </script>
</asp:Content>