<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PlaceOrder.aspx.cs" Inherits="PlaceOrder" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style2 {
            width: 147px;
            height: 63px;
        }
        .auto-style3 {
            height: 63px;
        }
        .auto-style4 {
            width: 147px;
            height: 76px;
        }
        .auto-style5 {
            height: 76px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <table border="1" cellspacing="4" cellpadding="5" width="30%" bordercolor="red">
            <tr align="center">
            <th class="auto-style9">Order ID</th>
            <td class="auto-style8"> <asp:Label ID="Label3" runat="server"></asp:Label></td>
                </tr>

            <tr align="center">
            <th class="auto-style9">Order Date</th>
            <td class="auto-style8"> <asp:Label ID="Label4" runat="server"></asp:Label></td>
                </tr>
            


         </table>

        <br />
        <br />
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="White" BorderColor="#CC9966" BorderStyle="None" BorderWidth="1px" CellPadding="4" Height="189px" ShowFooter="True" Width="718px">
            <Columns>
                <asp:BoundField DataField="sno" HeaderText="S.No" >
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="pid" HeaderText="Product ID" >
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:ImageField DataImageUrlField="image" HeaderText="Product Image">
                    <ItemStyle HorizontalAlign="Center" />
                </asp:ImageField>
                <asp:BoundField DataField="pname" HeaderText="Product Name" >
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="price" HeaderText="Price" >
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="quantity" HeaderText="Quantity" >
                <ItemStyle HorizontalAlign="Center" />
                </asp:BoundField>
                <asp:BoundField DataField="totalprice" HeaderText="Total Price" >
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

        <table border="1" cellspacing="4" cellpadding="5" width="30%" bordercolor="red">
            <tr>
            <th class="auto-style4">Address</th>
            <td class="auto-style5" align="center"> <asp:TextBox ID="TextBox1" required="required" style="border:1px solid black;border-radius:10px;outline:none;" runat="server" Height="41px" TextMode="MultiLine" placeholder="Enter Your Address...." Width="206px"></asp:TextBox></td>
                </tr>

            <tr align="center">
            <th class="auto-style2">Mobile Number</th>
            <td class="auto-style3" align="center"><asp:TextBox ID="TextBox2" required="required"  style="border:1px solid black;border-radius:10px;outline:none;" runat="server" placeholder="Enter Your Mobile No." TextMode="Number" Height="26px" Width="199px"></asp:TextBox></td>
                </tr>
            

     
         <tr>
        <td colspan="2" align="center"><asp:Button ID="Button1" class="form-control" runat="server"  OnClick="Button1_Click" Text="Place Order"  style="cursor:pointer;color:white;font-size:15px;font-weight:bold;background:blue;padding:5px;border:1px solid blue;outline:none;border-radius:10px" Width="355px"/></td>
        </tr>

         </table>


       
        
        <br />
        <br />
        
    
    </div>
    </form>
</body>
</html>
