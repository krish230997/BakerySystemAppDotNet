using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using MySql.Data.MySqlClient;

public partial class user_profile : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        string s = "User";
                string query = "select * from login where type='"+s+"'";

                MySqlDataAdapter mda = new MySqlDataAdapter(query, conn);

                DataSet ds = new DataSet();
                mda.Fill(ds);

                DataList1.DataSource = ds;
                DataList1.DataBind();
    }

  
   
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        if (e.CommandName == "delete")
        {
            string q = "delete from login where id='" + e.CommandArgument.ToString() + "'";
            MySqlCommand cmd = new MySqlCommand(q, conn);
            cmd.ExecuteNonQuery();

            //Response.Write("del");
            Response.Redirect("user_profile.aspx");
        }
    }

    
}
 