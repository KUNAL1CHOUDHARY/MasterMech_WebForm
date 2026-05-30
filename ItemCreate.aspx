<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="ItemCreate.aspx.cs"
    Inherits="MyWebForm.ItemCreate"
    MasterPageFile="~/Site.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
      .btn-save {
      background: #2563eb;
      color: white;
      border: none;
      padding: 10px 24px;
      border-radius: 8px;
  }

  .btn-cancel {
      background: #d1d5db;
      border: none;
      padding: 10px 24px;
      border-radius: 8px;
  }

</style>


<div class="d-flex justify-content-center mt-5">

    <div class="card shadow" style="width:700px; border-radius:15px;">

        <!-- HEADER -->
        <div class="card-header text-white text-center"
             style="background: linear-gradient(90deg,#1e90ff,#4facfe); border-radius:15px 15px 0 0;">
            <h4>📦 Create New Item</h4>
        </div>

        <!-- BODY -->
        <div class="card-body">

            <div class="row">

                <!-- LEFT -->
                <div class="col-md-6">
                    <label>Item No</label>
                    <asp:TextBox ID="txtItemNo" runat="server" CssClass="form-control mb-3" />

                    <label>Item Description</label>
                    <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control mb-3" />

                    <!-- Item Type -->
                    <label>Item Type</label>
                    <asp:DropDownList ID="ddlType" runat="server"
                        CssClass="form-control mb-3"
                        onchange="setGST()">
                        <asp:ListItem Text="Select Type" Value="" />
                        <asp:ListItem Text="PARTS" Value="PARTS" />
                        <asp:ListItem Text="LABOUR" Value="LABOUR" />
                    </asp:DropDownList>

                    <!-- Category -->
                    <label>Category</label>
                    <asp:DropDownList ID="ddlCat" runat="server"
                        CssClass="form-control mb-3">
                        <asp:ListItem Text="Select Category" Value="" />
                        <asp:ListItem Text="BODY" Value="BODY" />
                        <asp:ListItem Text="ENGINE" Value="ENGINE" />
                        <asp:ListItem Text="DRIVE" Value="DRIVE" />
                        <asp:ListItem Text="ELECTRICAL" Value="ELECTRICAL" />
                    </asp:DropDownList>

                    <label>Price</label>
                    <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control mb-3" />
                </div>

                <!-- RIGHT -->
                <div class="col-md-6">
                    <label>UOM</label>
                    <asp:TextBox ID="txtUOM" runat="server" CssClass="form-control mb-3" />

                    <label>Quantity</label>
                    <asp:TextBox ID="txtQty" runat="server" CssClass="form-control mb-3" />

                    <label>CGSTRate</label>
                    <asp:TextBox ID="txtCGST" runat="server" CssClass="form-control mb-3" />

                    <label>SGSTRate</label>
                    <asp:TextBox ID="txtSGST" runat="server" CssClass="form-control mb-3" />

                    <label>IGSTRate</label>
                    <asp:TextBox ID="txtIGST" runat="server" CssClass="form-control mb-3" />
                </div>

            </div>

            <!-- FULL WIDTH -->
            <label>Remarks</label>
            <asp:TextBox ID="txtRemarks" runat="server"
                CssClass="form-control mb-3" TextMode="MultiLine" Rows="2" />

            <!-- BUTTONS -->
            <asp:Button ID="btnSave" runat="server"
                Text="💾 Save"
                CssClass="btn btn-success w-100 mb-2"
                OnClick="btnSave_Click" />

            <asp:Button ID="btnCancel" runat="server"
                Text="Cancel"
                CssClass="btn btn-danger w-100"
                PostBackUrl="~/ItemList.aspx" />

            <asp:Label ID="lblMsg" runat="server" CssClass="text-success mt-2 d-block text-center" />

        </div>

    </div>

</div>

    <script>
    function setGST() {
        var type = document.getElementById('<%= ddlType.ClientID %>').value;

        var cgst = document.getElementById('<%= txtCGST.ClientID %>');
        var sgst = document.getElementById('<%= txtSGST.ClientID %>');
        var igst = document.getElementById('<%= txtIGST.ClientID %>');

        if (type === "PARTS") {
            cgst.value = 9;
            sgst.value = 9;
            igst.value = 18;
        }
        else if (type === "LABOUR") {
            cgst.value = 9;
            sgst.value = 9;
            igst.value = 18;
        }
        else {
            cgst.value = "";
            sgst.value = "";
            igst.value = "";
        }
    }
    </script>

</asp:Content>