using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Configuration;
using MySql.Data.MySqlClient;



public partial class PlaceOrder : System.Web.UI.Page
{
    MySqlConnection conn;
    protected void Page_Load(object sender, EventArgs e)
    {
        conn = new MySqlConnection(@"Data Source=localhost;port=3306;Initial Catalog=bakery;User Id=root;password=''");
        conn.Open();

        if (!IsPostBack)
        {
            DataTable dt = new DataTable();
            DataRow dr;
            dt.Columns.Add("sno");
            dt.Columns.Add("pid");
            dt.Columns.Add("pname");
            dt.Columns.Add("quantity");
            dt.Columns.Add("price");
            dt.Columns.Add("totalprice");
            dt.Columns.Add("image");


            if (Request.QueryString["id"] != null)
            {
                if (Session["Buyitems"] == null)
                {

                    dr = dt.NewRow();
                    string myquery = "select * from product where pid=" + Request.QueryString["id"];
                    MySqlCommand cmd = new MySqlCommand();
                    cmd.CommandText = myquery;
                    cmd.Connection = conn;
                    MySqlDataAdapter da = new MySqlDataAdapter();
                    da.SelectCommand = cmd;
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    dr["sno"] = 1;
                    dr["pid"] = ds.Tables[0].Rows[0]["pid"].ToString();
                    dr["pname"] = ds.Tables[0].Rows[0]["pname"].ToString();
                    dr["image"] = ds.Tables[0].Rows[0]["image"].ToString();
                    dr["quantity"] = Request.QueryString["quantity"];
                    dr["price"] = ds.Tables[0].Rows[0]["price"].ToString();
                    int price = Convert.ToInt16(ds.Tables[0].Rows[0]["price"].ToString());
                    int quantity = Convert.ToInt16(Request.QueryString["quantity"].ToString());
                    int totalprice = price * quantity;
                    dr["totalprice"] = totalprice;

                    dt.Rows.Add(dr);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();

                    Session["buyitems"] = dt;
                    GridView1.FooterRow.Cells[5].Text = "Total Amount";
                    GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                    Response.Redirect("AddtoCart.aspx");

                }
                else
                {

                    dt = (DataTable)Session["buyitems"];
                    int sr;
                    sr = dt.Rows.Count;

                    dr = dt.NewRow();
                    
                    string myquery = "select * from product where pid=" + Request.QueryString["id"];
                    MySqlCommand cmd = new MySqlCommand();
                    cmd.CommandText = myquery;
                    cmd.Connection = conn;
                    MySqlDataAdapter da = new MySqlDataAdapter();
                    da.SelectCommand = cmd;
                    DataSet ds = new DataSet();
                    da.Fill(ds);
                    dr["sno"] = sr + 1;
                    dr["pid"] = ds.Tables[0].Rows[0]["pid"].ToString();
                    dr["pname"] = ds.Tables[0].Rows[0]["pname"].ToString();
                    dr["image"] = ds.Tables[0].Rows[0]["image"].ToString();
                    dr["quantity"] = Request.QueryString["quantity"];
                    dr["price"] = ds.Tables[0].Rows[0]["price"].ToString();
                    int price = Convert.ToInt16(ds.Tables[0].Rows[0]["price"].ToString());
                    int quantity = Convert.ToInt16(Request.QueryString["quantity"].ToString());
                    int totalprice = price * quantity;
                    dr["totalprice"] = totalprice;
                    dt.Rows.Add(dr);
                    GridView1.DataSource = dt;
                    GridView1.DataBind();

                    Session["buyitems"] = dt;
                    GridView1.FooterRow.Cells[5].Text = "Total Amount";
                    GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();
                    Response.Redirect("AddtoCart.aspx");

                }
            }
            else
            {
                dt = (DataTable)Session["buyitems"];
                GridView1.DataSource = dt;
                GridView1.DataBind();
                if (GridView1.Rows.Count > 0)
                {
                    GridView1.FooterRow.Cells[5].Text = "Total Amount";
                    GridView1.FooterRow.Cells[6].Text = grandtotal().ToString();

                }


            }
            // Label2.Text = GridView1.Rows.Count.ToString();

        }
        Label4.Text = DateTime.Now.ToShortDateString();
        findorderid();

    }

    public int grandtotal()
    {
        DataTable dt = new DataTable();
        dt = (DataTable)Session["buyitems"];
        int nrow = dt.Rows.Count;
        int i = 0;
        int gtotal = 0;
        while (i < nrow)
        {
            gtotal = gtotal + Convert.ToInt32(dt.Rows[i]["totalprice"].ToString());

            i = i + 1;
        }
        return gtotal;
    }
    public void findorderid()
    {
        string pass = "abcdefghijklmnopqrstuvwxyz123456789";
        Random r = new Random();
        char[] mypass = new char[5];
        for (int i = 0; i < 5; i++)
        {
            mypass[i] = pass[(int)(35 * r.NextDouble())];

        }
        string orderid;
        orderid = "Order" + DateTime.Now.Hour.ToString() + DateTime.Now.Minute.ToString() + DateTime.Now.Second.ToString() + DateTime.Now.Day.ToString() + DateTime.Now.Month.ToString() + DateTime.Now.Year.ToString() + new string(mypass);

        Label3.Text = orderid;


    }
    
    public void saveaddress()
    {


        string chk = "select mobilenumber from orderaddress where mobilenumber='" + TextBox2.Text + "'";

        MySqlDataAdapter adapter = new MySqlDataAdapter(chk, conn);

        DataTable tb = new DataTable();

        adapter.Fill(tb);

        if (tb.Rows.Count >= 1)
        {
            Response.Write("<script>alert('Mobile Number Already Exist!')</script>");
        }

        else
        {
            string s1 = Session["user"].ToString();
            string updatepass = "insert into orderaddress(orderid,address,mobilenumber,name) values('" + Label3.Text + "','" + TextBox1.Text + "','" + TextBox2.Text + "','" + s1 + "')";


            MySqlCommand cmd1 = new MySqlCommand();
            cmd1.CommandText = updatepass;
            cmd1.Connection = conn;
            cmd1.ExecuteNonQuery();

        }
    }

    
    protected void Button1_Click(object sender, EventArgs e)
    {

        DataTable dt;
        dt = (DataTable)Session["buyitems"];

        string s2 = Session["user"].ToString();

        for (int i = 0; i <= dt.Rows.Count - 1; i++)
        {
            string updatepass = "insert into orderdetails(orderid,sno,productid,productname,price,quantity,dateoforder,name,address,mobile) values('" + Label3.Text + "'," + dt.Rows[i]["sno"] + "," + dt.Rows[i]["pid"] + ",'" + dt.Rows[i]["pname"] + "'," + dt.Rows[i]["price"] + "," + dt.Rows[i]["quantity"] + ",'" + Label4.Text + "','" + s2 + "','"+ TextBox1.Text +"','"+ TextBox2.Text +"')";
            
            MySqlCommand cmd1 = new MySqlCommand();
            cmd1.CommandText = updatepass;
            cmd1.Connection = conn;
            cmd1.ExecuteNonQuery();
            

        }
        saveaddress();
        Response.Redirect("SuccessFullOrder.aspx");
        //Response.Write("<script>alert('Your Order Has Been Placed Successfully');window.location.href='SuccessFullOrder.aspx';</script>");
    }
}