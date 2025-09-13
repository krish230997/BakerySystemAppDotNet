<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AddtoCart.aspx.cs" Inherits="AddtoCart" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <p>
        &nbsp;</p>
    <form id="form1" runat="server">
    <div>

        <table border="1" cellspacing="4" cellpadding="5" width="30%" bordercolor="red">
            <tr>
            <th class="auto-style9">Total Cart Product</th>
            <td class="auto-style8"><asp:Label ID="Label1" runat="server"></asp:Label></td>
                </tr>
            

        <tr>
        <td colspan="2" align="center"><a href="user.aspx"><input type="button" value="Continue Shopping" style="color:white;font-size:15px;cursor:pointer;font-weight:bold;background:skyblue;padding:5px;border:1px solid skyblue;outline:none;border-radius:10px" runat="server" Width="355px" /></a></td>
        </tr>
         <tr>
        <td colspan="2" align="center"><asp:Button ID="Button1" class="form-control" runat="server"  OnClick="Button1_Click" Text="Checkout"  style="cursor:pointer;color:white;font-size:15px;font-weight:bold;background:red;padding:5px;border:1px solid red;outline:none;border-radius:10px" Width="355px"/></td>
        </tr>

         </table>

       <br />
        <br />
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4" Height="249px" ShowFooter="True" Width="901px">
            <Columns>
                <asp:BoundField DataField="sno" HeaderText="SNo">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="pid" HeaderText="Product ID">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:ImageField DataImageUrlField="image" HeaderText="Product Image">
                    <ItemStyle HorizontalAlign="Center" />
                </asp:ImageField>
                <asp:BoundField DataField="pname" HeaderText="Product Name">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="price" HeaderText="Price">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="quantity" HeaderText="Quantity">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="totalprice" HeaderText="Total Price">
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
            </Columns>
            <FooterStyle BackColor="#FFFFCC" ForeColor="#330099" />
            <HeaderStyle BackColor="#990000" Font-Bold="True" ForeColor="#FFFFCC" Height="50px" />
            <PagerStyle BackColor="#FFFFCC" ForeColor="#330099" HorizontalAlign="Center" />
            <RowStyle BackColor="White" ForeColor="#330099" />
            <SelectedRowStyle BackColor="#FFCC66" Font-Bold="True" ForeColor="#663399" />
            <SortedAscendingCellStyle BackColor="#FEFCEB" />
            <SortedAscendingHeaderStyle BackColor="#AF0101" />
            <SortedDescendingCellStyle BackColor="#F6F0C0" />
            <SortedDescendingHeaderStyle BackColor="#7E0000" />
        </asp:GridView>
        <br />
        <br />
        
        <br />
    
    </div>
    </form>
</body>
</html>
