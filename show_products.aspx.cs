using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using MySql.Data.MySqlClient;

public partial class show_products : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        /*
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
        */
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        if (!Page.IsPostBack)
        {

            string query = "select distinct(category) from product";

            MySqlDataAdapter mda = new MySqlDataAdapter(query, conn);

            DataSet ds = new DataSet();
            mda.Fill(ds);

            //            DataList1.DataSource = ds;
            //          DataList1.DataBind();

            DropDownList2.DataSource = ds;

            DropDownList2.DataTextField = "category";
            DropDownList2.DataBind();
            conn.Close();
        }
        

    }

    protected void DataList1_ItemCommand(object source,DataListCommandEventArgs e)
    {
        /*
        if (e.CommandName == "addtocart")
        {
            Response.Redirect("AddtoCart.aspx?id=" + e.CommandArgument.ToString());

        }
        */
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();
        if (e.CommandName == "delete")
        {
            string q = "delete from product where pid='" + e.CommandArgument.ToString() + "'";
            MySqlCommand cmd = new MySqlCommand(q, conn);
            cmd.ExecuteNonQuery();

            Response.Redirect("show_products.aspx");
            conn.Close();
        }
    }

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {

        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();
        string sq = "select * from product where category like '" + DropDownList2.SelectedItem.Text + "'";
        MySqlCommand c = new MySqlCommand(sq, conn);

        MySqlDataAdapter adapter = new MySqlDataAdapter(c);

        DataTable dta = new DataTable();

        adapter.Fill(dta);

        DataList1.DataSource = dta;


        DataList1.DataBind();
        conn.Close();
    }



}