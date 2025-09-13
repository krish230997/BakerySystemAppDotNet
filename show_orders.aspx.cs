using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using MySql.Data.MySqlClient;
public partial class show_orders : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        if (!Page.IsPostBack)
        {

            string sq = "select distinct(name) from orderdetails";
            MySqlCommand c = new MySqlCommand(sq, conn);

            MySqlDataAdapter adapter = new MySqlDataAdapter(c);

            DataTable dta = new DataTable();

            adapter.Fill(dta);

            DropDownList2.DataSource = dta;

            DropDownList2.DataTextField = "name";

            DropDownList2.DataBind();
            conn.Close();
        }

    }

    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();
        string sq = "select sno, name, productname, price, quantity, dateoforder,address,mobile from orderdetails where name like '" + DropDownList2.SelectedItem.ToString() + "'";
        MySqlCommand c = new MySqlCommand(sq, conn);

        MySqlDataAdapter adapter = new MySqlDataAdapter(c);

        DataTable dta = new DataTable();

        adapter.Fill(dta);

        GridView1.DataSource = dta;

        GridView1.DataBind();

        conn.Close();
    }

   
}