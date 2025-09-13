using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using MySql.Data.MySqlClient;
using System.IO;

public partial class admin : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null)
        {
            Response.Write("<script>alert('You Need to Login');window.location.href='index.aspx'</script>");
            //Response.Redirect("index.aspx");   
        }

        Label1.Text = Session["user"].ToString();

        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();
    }

    protected void update_btn(object sender, EventArgs e)
    {
        string opass, npass;

        opass = TextBoxOld.Text;
        npass = TextBoxNew.Text;
        string ut = "Admin";

        string q = "update login set pass='"+npass+"' where pass='"+opass+"' and type='"+ut+"'";
        MySqlCommand cmd = new MySqlCommand(q, conn);

        int row = cmd.ExecuteNonQuery();

        if (row > 0)
        {
            Response.Write("<script>alert('Update Successfully')</script>");
        }
        else
        {
            Response.Write("<script>alert('Not Found!')</script>");
        }

    }

    protected void insert_product(object sender, EventArgs e)
    {
        string pname = TextBoxName.Text;
        string price = TextBoxPrice.Text;
        string cat = DropDownList1.SelectedItem.ToString();
       
        FileUpload1.SaveAs(Server.MapPath("~/products/") + Path.GetFileName(FileUpload1.FileName));
        string link = "products/" + Path.GetFileName(FileUpload1.FileName);



        string chk = "select pname,image from product where (pname='" + pname + "' and image='" + link + "') or image='" + link + "'";

        MySqlDataAdapter adapter = new MySqlDataAdapter(chk, conn);

        DataTable tb = new DataTable();

        adapter.Fill(tb);

        if (tb.Rows.Count >= 1)
        {
            Response.Write("<script>alert('Already Added!')</script>");
        }

        else
        {


            string sq = "insert into product(pname,price,category,image) values('" + pname + "','" + price + "','" + cat + "','" + link + "')";

            MySqlCommand cmd = new MySqlCommand(sq, conn);

            int row = cmd.ExecuteNonQuery();

            if (row > 0)
            {
                Response.Write("<script>alert('Add Successfully')</script>");
                TextBoxName.Text = "";
                TextBoxPrice.Text = "";
                

            }
            else
            {
                Response.Write("<script>alert('Not Added')</script>");
            }
        }
    }
}