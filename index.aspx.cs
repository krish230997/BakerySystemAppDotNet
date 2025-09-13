using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using MySql.Data.MySqlClient;

public partial class index : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();
    }
    protected void login_btn(object sender, EventArgs e)
    {
        
        string query = "select * from login where user='"+TextBox1.Text+"' and pass='"+TextBox2.Text+"' and type='"+DropDownList1.SelectedItem.ToString()+"'";
        MySqlDataAdapter mda = new MySqlDataAdapter(query,conn);
        DataTable dt = new DataTable();
        mda.Fill(dt);
        foreach (DataRow dr in dt.Rows)
        {
            
                Session["user"] = dr["user"].ToString();
               
                if (DropDownList1.SelectedIndex == 0)
                {
                    Response.Redirect("admin.aspx");
                }
                else if (DropDownList1.SelectedIndex == 1)
                {
                    Response.Redirect("user.aspx");
                }

           

            
        }
        Response.Write("<script>alert('Try Again!!')</script>");

    }


    protected void register_btn(object sender, EventArgs e)
    {
        string contact, email, gender, username, password, utype,tdate;
        
        contact = TextBoxContact.Text;
        email = TextBoxEmail.Text;
        gender = TextBoxGender.SelectedItem.ToString();
        username = TextBoxUser.Text;
        password = TextBoxPass.Text;
        //utype = TextBoxType.SelectedItem.ToString();
        utype = "User";
        tdate = DateTime.Now.ToString();

        string chk = "select email from login where email='"+email+"'";

        MySqlDataAdapter adapter = new MySqlDataAdapter(chk, conn);

        DataTable tb = new DataTable();

        adapter.Fill(tb);

        if (tb.Rows.Count >= 1)
        {
            Response.Write("<script>alert('You Already Registered or Your Email Already Exist!')</script>");
        }

        else
        {
            string sql = "insert into login(user,pass,type,gender,email,contact,dt) values('" + username + "','" + password + "','" + utype + "','" + gender + "','" + email + "','" + contact + "','" + tdate + "')";

            MySqlCommand cmd = new MySqlCommand(sql, conn);

            int row = cmd.ExecuteNonQuery();

            if (row > 0)
            {
                Response.Write("<script>alert('Register Successfully')</script>");
                
                TextBoxContact.Text="";
                TextBoxEmail.Text="";
                
                TextBoxUser.Text="";
                TextBoxPass.Text="";
            }
            else
            {
                Response.Write("<script>alert('Not Register')</script>");
            }
        }
        
    }
}

