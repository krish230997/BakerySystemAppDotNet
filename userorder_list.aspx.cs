using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using MySql.Data.MySqlClient;

public partial class userorder_list : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        Label2.Text = Session["user"].ToString();

        if (!Page.IsPostBack)
        {
            string sq = "select distinct(dateoforder) from orderdetails where name='" + Label2.Text + "'";
            MySqlCommand c = new MySqlCommand(sq, conn);

            MySqlDataAdapter adapter = new MySqlDataAdapter(c);

            DataTable dta = new DataTable();

            adapter.Fill(dta);

            DropDownList2.DataSource = dta;

            DropDownList2.DataTextField = "dateoforder";

            DropDownList2.DataBind();
            conn.Close();
        }  
       
    }

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        string us=Session["user"].ToString();

        string sq = "select sno, productname, price, quantity, dateoforder from orderdetails where dateoforder like '" + DropDownList2.SelectedItem.Text + "' && name='"+ us +"'";
        MySqlCommand c = new MySqlCommand(sq, conn);

        MySqlDataAdapter adapter = new MySqlDataAdapter(c);

        DataTable dta = new DataTable();

        adapter.Fill(dta);

        GridView1.DataSource = dta;

                
        GridView1.DataBind();


        conn.Close();
    }
}