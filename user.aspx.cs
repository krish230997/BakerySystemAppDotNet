using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using MySql.Data.MySqlClient;

public partial class user : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null)
        {
            Response.Write("<script>alert('You Need to Login');window.location.href='index.aspx'</script>");
            //Response.Redirect("index.aspx");
        }

        Label2.Text = Session["user"].ToString();

        DataTable dt = new DataTable();
        dt = (DataTable)Session["buyitems"];
        if (dt != null)
        {

            Label1.Text = dt.Rows.Count.ToString();
        }
        else
        {
            Label1.Text = "0";
        }

        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        /*
                string query = "select * from product";

                MySqlDataAdapter mda = new MySqlDataAdapter(query, conn);

                DataSet ds = new DataSet();
                mda.Fill(ds);

                DataList1.DataSource = ds;
                DataList1.DataBind();


                if (!Page.IsPostBack)
                {
                    string sq = "select * from product";
                    MySqlCommand c = new MySqlCommand(sq, conn);

                    MySqlDataAdapter adapter = new MySqlDataAdapter(c);

                    DataTable dta = new DataTable();

                    adapter.Fill(dta);

                    DropDownList2.DataSource = dta;
                    DropDownList2.DataTextField = "pname";

                    DropDownList2.DataBind();


                }

            */
    }


    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
       
        if (e.CommandName == "addtocart")
        { 

            DropDownList dlist = (DropDownList)(e.Item.FindControl("DropDownList1"));
            Response.Redirect("AddtoCart.aspx?id=" + e.CommandArgument.ToString() + "&quantity=" + dlist.SelectedItem.ToString());

        }

    }

    

    

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        string sq = "select * from product where category like '" + DropDownList2.SelectedItem.Text + "'";
        MySqlCommand c = new MySqlCommand(sq, conn);

        MySqlDataAdapter adapter = new MySqlDataAdapter(c);

        DataTable dta = new DataTable();

        adapter.Fill(dta);

        DataList1.DataSource = dta;

        DataList1.DataBind();
    }
}