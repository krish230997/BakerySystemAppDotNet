<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SuccessFullOrder.aspx.cs" Inherits="SuccessFullOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 100%;
            height: 690px;
        }
        .auto-style2 {
            height: 97px;
        }
        .auto-style3 {
            width: 100%;
            height: 146px;
        }
        .auto-style4 {
            width: 377px;
        }
        .auto-style5 {
            height: 159px;
        }
        .auto-style6 {
            margin-top: 26px;
        }
        .auto-style7 {
            margin-left: 0px;
        }
        .auto-style8 {
            height: 35px;
        }
        .auto-style9 {
            height: 35px;
            width: 84px;
        }
        .auto-style10 {
            width: 84px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font color="red" size="20" face="Edwardian Script ITC">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Welcome
        <asp:Label ID="Label9" runat="server"></asp:Label></font>
        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
    
        <asp:Button ID="Button3" runat="server" OnClick="Button3_Click" Text="Sign Out" CssClass="auto-style7" style="cursor:pointer;color:white;font-size:15px;font-weight:bold;background:purple;padding:5px;border:1px solid purple;outline:none;border-radius:10px" Width="97px" />
        <br />
        <br />
        <table border="1" cellspacing="4" cellpadding="5" width="30%" bordercolor="red">
            <tr>
            <th class="auto-style9">Order ID</th>
            <td class="auto-style8"><asp:Label ID="Label3" runat="server"></asp:Label></td>
                </tr>
            <tr>
        <th class="auto-style10">Verification</th>
        <td ><asp:TextBox ID="TextBox1" style="padding:5px;width:270px;border:1px solid black;border-radius:10px;outline:none;" placeholder="Enter Mobile No. for Your Address" runat="server" required="required"></asp:TextBox></td>
        </tr>

        <tr>
        <td colspan="2" align="center"><asp:Button ID="Button2" style="color:white;font-size:15px;cursor:pointer;font-weight:bold;background:skyblue;padding:5px;border:1px solid skyblue;outline:none;border-radius:10px" runat="server" OnClick="Button2_Click" Text="Verify" Width="355px" /></td>
        </tr>
         <tr>
        <td colspan="2" align="center"><asp:Button ID="Button1" class="form-control" runat="server"  OnClick="Button1_Click" Text="Download Invoice"  style="cursor:pointer;color:white;font-size:15px;font-weight:bold;background:red;padding:5px;border:1px solid red;outline:none;border-radius:10px" Width="355px"/></td>
        </tr>

         </table>

        <br />

        <br/>
        <asp:Panel ID="Panel1" runat="server" Height="749px">
            <table class="auto-style1" border="1">
                <tr>
                    <td style="text-align: center"><strong>Retail Invoice</strong></td>
                </tr>
                <tr>
                    <td class="auto-style2"><strong>Order No</strong> <strong>:</strong>
                        <asp:Label ID="Label4" runat="server"></asp:Label>
                        <br />
                        <br />
                        <strong>Order Date</strong> <strong>:</strong>
                        <asp:Label ID="Label5" runat="server"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td>
                        <table class="auto-style3">
                            <tr>
                                <td class="auto-style4"><strong>Buyer Address</strong><br />
                                    <asp:Label ID="Label6" runat="server"></asp:Label>
                                </td>
                                <td><strong>Seller Address</strong><br />
                                    Sanskruti Apartment,B-205,Post Office,Virar(E).</td>
                            </tr>
                        </table>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style5">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="auto-style6" Height="204px" Width="802px">
                            <Columns>
                                <asp:BoundField DataField="sno" HeaderText="S.No">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                                <asp:BoundField DataField="pid" HeaderText="Product ID">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                                <asp:BoundField DataField="pname" HeaderText="Product Name">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                                <asp:BoundField DataField="quantity" HeaderText="Quantity">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                                <asp:BoundField DataField="price" HeaderText="Price">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                                <asp:BoundField DataField="totalprice" HeaderText="Total Price">
                                <ItemStyle HorizontalAlign="Center" />
                                </asp:BoundField>
                            </Columns>
                        </asp:GridView>
                        <br />
                    </td>
                </tr>
                <tr>
                    <td><strong>Grand Total</strong> <strong>:</strong>
                        <asp:Label ID="Label8" runat="server"></asp:Label>
                        &nbsp;Rs.</td>
                </tr>
                <tr>
                    <td><strong>Declaration:</strong></td>
                </tr>
            </table>
            <h3>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Only Cash Payment Accepted</h3>
        </asp:Panel>
        </div>
    </form>
</body>
</html>
