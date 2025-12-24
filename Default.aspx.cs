using System;
using System.Configuration;
using System.Data;
using System.Data.OleDb;
using System.Web.UI;

namespace CineVerse
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindNavbarUser();
                LoadMovies();
            }
            else
            {
                BindNavbarUser();
            }
        }



        private void BindNavbarUser()
        {
            var isLoggedIn = Session["user_id"] != null;

            pnlGuest.Visible = !isLoggedIn;
            pnlUser.Visible = isLoggedIn;

            if (isLoggedIn)
            {
                litNavUsername.Text = (Session["username"] ?? "").ToString();
                litNavEmail.Text = (Session["email"] ?? "").ToString();
                litNavRole.Text = (Session["role"] ?? "").ToString();

                var role = (Session["role"] ?? "").ToString();
                lnkAdminPanel.Visible = string.Equals(role, "admin", StringComparison.OrdinalIgnoreCase);
            }
            else
            {
                pnlUserDropdown.Visible = false;
                lnkAdminPanel.Visible = false;
            }
        }


        protected global::System.Web.UI.WebControls.HyperLink lnkReadMore;

        protected void btnUserMenu_Click(object sender, EventArgs e)
        {
            pnlUserDropdown.Visible = !pnlUserDropdown.Visible;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Default.aspx");
        }



        private void LoadMovies()
        {
            var q = (txtSearch.Text ?? "").Trim();
            var cs = ConfigurationManager.ConnectionStrings["CineVerseConn"].ConnectionString;

            using (var con = new OleDbConnection(cs))
            {
                con.Open();

                var idCol = GetIdColumn(con);

                int featuredId = -1;

                using (var cmdHero = con.CreateCommand())
                {
                    cmdHero.CommandText =
                        "SELECT TOP 1 [" + idCol + "] AS [id], [title], [genre], [durationmin], [rating], [language], [description] " +
                        "FROM [movies] " +
                        "WHERE [isactive] = True AND [isfeatured] = True " +
                        "ORDER BY [" + idCol + "] DESC";

                    using (var r = cmdHero.ExecuteReader())
                    {
                        if (r.Read())
                        {
                            featuredId = Convert.ToInt32(r["id"]);
                            litHeroTitle.Text = r["title"]?.ToString() ?? "";
                            litHeroDesc.Text = r["description"]?.ToString() ?? "";
                            litHeroDuration.Text = r["durationmin"]?.ToString() ?? "";
                            litHeroLang.Text = r["language"]?.ToString() ?? "";
                            litHeroRating.Text = r["rating"] == DBNull.Value ? "0.0" : Convert.ToDouble(r["rating"]).ToString("0.0");
                        }
                        else
                        {
                            litHeroTitle.Text = "";
                            litHeroDesc.Text = "";
                            litHeroDuration.Text = "";
                            litHeroLang.Text = "";
                            litHeroRating.Text = "";
                        }
                    }
                }

                using (var cmdList = con.CreateCommand())
                {
                    var sql =
                        "SELECT [" + idCol + "] AS [id], [title], [genre], [posterurl] " +
                        "FROM [movies] " +
                        "WHERE [isactive] = True ";

                    if (featuredId > 0)
                    {
                        sql += "AND [" + idCol + "] <> ? ";
                        cmdList.Parameters.AddWithValue("?", featuredId);
                    }

                    if (q.Length > 0)
                    {
                        sql += "AND ([title] LIKE ? OR [genre] LIKE ?) ";
                        cmdList.Parameters.AddWithValue("?", "%" + q + "%");
                        cmdList.Parameters.AddWithValue("?", "%" + q + "%");
                    }

                    sql += "ORDER BY [isfeatured] DESC, [" + idCol + "] DESC";

                    cmdList.CommandText = sql;

                    var dt = new DataTable();
                    using (var da = new OleDbDataAdapter(cmdList))
                    {
                        da.Fill(dt);
                    }

                    rptMovies.DataSource = dt;
                    rptMovies.DataBind();
                }
            }
        }

        private string GetIdColumn(OleDbConnection con)
        {
            using (var cmd = con.CreateCommand())
            {
                cmd.CommandText = "SELECT TOP 1 * FROM [movies]";
                using (var r = cmd.ExecuteReader(CommandBehavior.SchemaOnly))
                {
                    var schema = r.GetSchemaTable();
                    if (schema != null)
                    {
                        foreach (DataRow row in schema.Rows)
                        {
                            var name = row["ColumnName"]?.ToString();
                            if (string.Equals(name, "id", StringComparison.OrdinalIgnoreCase)) return name;
                        }
                        foreach (DataRow row in schema.Rows)
                        {
                            var name = row["ColumnName"]?.ToString();
                            if (string.Equals(name, "id", StringComparison.OrdinalIgnoreCase)) return name;
                        }
                    }
                }
            }
            return "id";
        }

        protected void lnkReadMore_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Pages/Tickets.aspx");
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadMovies();
        }


        protected void btnWatchTrailer_Click(object sender, EventArgs e)
        {
            Response.Redirect("https://www.youtube.com/");
        }

        protected void btnShowMore_Click(object sender, EventArgs e)
        {
            LoadMovies();
        }
    }
}
