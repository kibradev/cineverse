<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CineVerse._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        /* --- HACK: Master Page'deki Standart Menüyü Ezme --- */
        nav.navbar { display: none !important; }
        .container.body-content { padding-top: 0 !important; margin-top: 0 !important; max-width: 100% !important; padding-left:0; padding-right:0; }

        /* --- GENEL AYARLAR --- */
        body {
            background-color: #0f1014;
            color: #fff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            overflow-x: hidden;
        }

        /* --- NAVBAR (Header) --- */
        .custom-navbar {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            z-index: 1000;
            padding: 25px 0;
            background: linear-gradient(to bottom, rgba(0,0,0,0.95) 0%, rgba(0,0,0,0) 100%);
        }
        
        .nav-link-custom {
            color: #e0e0e0;
            text-decoration: none;
            margin-right: 25px;
            font-size: 1rem;
            font-weight: 500;
            transition: 0.3s;
            position: relative;
        }
        
        .nav-link-custom:hover { color: #fff; }
        .nav-link-custom.active { color: #fff; font-weight: 700; }

        /* Aktif linkin altına çizgi efekti */
        .nav-link-custom::after {
            content: '';
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -5px;
            left: 0;
            background-color: #e50914;
            transition: width 0.3s;
        }
        .nav-link-custom:hover::after { width: 100%; }

        .brand-logo {
            font-size: 1.8rem;
            font-weight: 900;
            color: #e50914;
            text-decoration: none;
            letter-spacing: 1.5px;
            margin-right: 50px;
            text-transform: uppercase;
        }

        /* --- HERO BÖLÜMÜ (Sinematik Görünüm) --- */
        .hero-section {
            background: linear-gradient(to right, rgba(0,0,0,0.9) 0%, rgba(0,0,0,0.4) 50%, rgba(0,0,0,0.1) 100%), 
                        url('https://i.pinimg.com/1200x/ae/30/9d/ae309d8d679ff0faeafe4fd8c7bc0413.jpg');
            background-size: cover; 
            background-position: center top;
            background-repeat: no-repeat;
            
            min-height: 100vh;
            display: flex;
            align-items: center;
            position: relative;
            padding-bottom: 80px;
        }

        /* --- TİPOGRAFİ --- */
        .hero-title {
                font-size: clamp(2.5rem, 5vw, 5rem);
                font-weight: 700;
                line-height: 1.1;
                margin-bottom: 1.5rem;
        }

        .hero-desc {
            font-size: 1.2rem;
            line-height: 1.6;
            max-width: 700px;
            color: #ddd;
            margin-bottom: 2rem;
            text-shadow: 1px 1px 2px rgba(0,0,0,0.8);
        }

        /* --- BUTONLAR --- */
        .btn-custom-red {
            background-color: #e50914;
            color: white;
            border-radius: 50px;
            padding: 12px 35px;
            border: none;
            font-weight: 700;
            font-size: 1rem;
            box-shadow: 0 4px 15px rgba(229, 9, 20, 0.5);
            transition: all 0.3s ease;
        }
        .btn-custom-red:hover {
            background-color: #ff0f1f;
            color: white;
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(229, 9, 20, 0.7);
        }

        .btn-glass {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(5px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            color: white;
            border-radius: 50px;
            padding: 12px 35px;
            font-weight: 600;
            text-decoration: none;
            transition: 0.3s;
        }
        .btn-glass:hover {
            background: rgba(255, 255, 255, 0.25);
            color: white;
        }

        /* --- FİLTRE BAR & INPUTS --- */
        .filter-bar {
            background: #161616;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #333;
        }
        .custom-dropdown {
            background-color: #222;
            color: white;
            border: 1px solid #444;
            padding: 10px;
            border-radius: 8px;
        }
        .search-input {
            background-color: #222;
            border: 1px solid #444;
            color: white;
            border-radius: 50px;
            padding: 10px 20px;
        }
        .search-input:focus {
            background-color: #333;
            color: white;
            border-color: #e50914;
            box-shadow: none;
        }

        /* --- 🔥 YENİ NESİL FİLM KARTLARI (REVİZE EDİLDİ) --- */
        .movie-card {
            position: relative;
            border-radius: 16px;
            overflow: hidden;
            background: #18181b;
            box-shadow: 0 4px 20px rgba(0,0,0,0.4);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            height: 100%;
            border: 1px solid rgba(255,255,255,0.05);
            cursor: pointer;
            display: block; /* Link kapsayıcı olduğu için */
        }

        .movie-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 15px 30px rgba(229, 9, 20, 0.3); /* Arkaya kırmızı neon ışık */
            border-color: rgba(229, 9, 20, 0.5);
        }

        /* Poster Alanı */
        .movie-poster-wrapper {
            position: relative;
            width: 100%;
            height: 400px;
            overflow: hidden;
        }

        .movie-poster-wrapper img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s ease;
        }

        .movie-card:hover .movie-poster-wrapper img {
            transform: scale(1.1);
            opacity: 0.6;
        }

        /* Hoverda çıkan "Bilet Al" ikonu */
        .movie-overlay-btn {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%) scale(0);
            background: #e50914;
            color: #fff;
            width: 60px;
            height: 60px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            transition: transform 0.3s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            z-index: 10;
            box-shadow: 0 0 20px rgba(229, 9, 20, 0.8);
        }

        .movie-card:hover .movie-overlay-btn {
            transform: translate(-50%, -50%) scale(1);
        }

        /* Alt Bilgi Alanı */
        .movie-info {
            padding: 20px;
            position: relative;
            z-index: 2;
            background: linear-gradient(to top, #18181b 0%, rgba(24,24,27,0.95) 100%);
        }

        .movie-title {
            font-size: 1.15rem;
            font-weight: 800;
            color: #fff;
            margin-bottom: 5px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
            letter-spacing: 0.5px;
        }

        .movie-genre {
            color: #a1a1aa;
            font-size: 0.85rem;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Rating Badge'i */
        .rating-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background: rgba(0,0,0,0.7);
            backdrop-filter: blur(4px);
            color: #fbbf24;
            padding: 5px 10px;
            border-radius: 8px;
            font-weight: bold;
            font-size: 0.8rem;
            z-index: 5;
            border: 1px solid rgba(255,255,255,0.1);
        }

        /* Linkin alt çizgisini kaldır */
        a.text-decoration-none { text-decoration: none !important; }
    </style>

    <div class="custom-navbar">
        <div class="container d-flex align-items-center justify-content-between">
            <div class="d-flex align-items-center">
                <a href="#" class="brand-logo">CINEVERSE</a>
                <div class="d-none d-lg-block">
                    <a href="#" class="nav-link-custom active">Ana Sayfa</a>
                    <a href="Pages/Movies.aspx" class="nav-link-custom active">Filmler</a>
                    <a href="Pages/Salons.aspx" class="nav-link-custom">Salonlar</a>
                    <a href="#" class="nav-link-custom">İletişim</a>
                </div>
            </div>

            <div class="d-flex align-items-center gap-3">
                <asp:Panel ID="pnlGuest" runat="server">
                    <a href="/Account/Login.aspx" class="btn text-white fw-bold d-none d-sm-block">Giriş Yap</a>
                    <a href="/Account/Register.aspx" class="btn-custom-red py-2 px-4" style="font-size: 0.9rem;">Kayıt Ol</a>
                </asp:Panel>

                <asp:Panel ID="pnlUser" runat="server" Visible="false">
                    <div class="dropdown">
                        <asp:LinkButton ID="btnUserMenu" runat="server" CssClass="btn p-0 text-white d-flex align-items-center gap-2"
                            OnClick="btnUserMenu_Click" CausesValidation="false" style="text-decoration:none;">
                            <i class="fas fa-user-circle fa-2x"></i>
                            <span class="fw-bold d-none d-md-inline"><asp:Literal ID="litNavUsername" runat="server" /></span>
                        </asp:LinkButton>

                        <asp:Panel ID="pnlUserDropdown" runat="server" Visible="false"
                            CssClass="position-absolute end-0 mt-2 p-2 rounded"
                            style="min-width:220px; background:#18181b; border:1px solid rgba(255,255,255,0.12); box-shadow:0 20px 40px rgba(0,0,0,0.6); z-index:2000;">
                            
                            <div class="px-2 py-2 small text-white-50">
                                <div class="fw-bold text-white"><asp:Literal ID="litNavEmail" runat="server" /></div>
                                <div class="text-white-50"><asp:Literal ID="litNavRole" runat="server" /></div>
                            </div>

                            <div style="height:1px; background:rgba(255,255,255,0.08); margin:6px 0;"></div>

                            <a href="/Account/Profile.aspx" class="d-block px-2 py-2 text-white text-decoration-none" style="border-radius:8px;">Hesabım</a>
                            <a href="/Pages/MyTickets.aspx" class="d-block px-2 py-2 text-white text-decoration-none" style="border-radius:8px;">Biletlerim</a>
                            
                            <asp:HyperLink ID="lnkAdminPanel" runat="server" NavigateUrl="~/Admin/Default.aspx" Visible="false"
                                CssClass="d-block px-2 py-2 text-white text-decoration-none" style="border-radius:8px;">
                                Admin Panel
                            </asp:HyperLink>
                            
                            <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click" CausesValidation="false"
                                CssClass="d-block w-100 text-start px-2 py-2 text-white text-decoration-none" style="border-radius:8px; background:none; border:none;">
                                Çıkış Yap
                            </asp:LinkButton>
                        </asp:Panel>
                    </div>
                </asp:Panel>
            </div>
        </div>
    </div>

    <div class="container-fluid hero-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-8 col-md-10 mt-5 pt-5">
                    <span class="badge bg-danger mb-3 px-3 py-2">VİZYONDA</span>
                    <span class="text-uppercase text-warning fw-bold small ms-2">2024 • IMAX</span>
                    
                    <h1 class="hero-title text-white"><asp:Literal ID="litHeroTitle" runat="server" /></h1>

                    <p class="hero-desc">
                        <asp:Literal ID="litHeroDesc" runat="server" />
                    </p>

                    <div class="d-flex align-items-center gap-4 mb-5">
                        <span class="text-white"><i class="far fa-clock me-2 text-danger"></i> <asp:Literal ID="litHeroDuration" runat="server" /> dk</span>
                        <span class="text-white"><i class="fas fa-language me-2 text-danger"></i> <asp:Literal ID="litHeroLang" runat="server" /></span>
                        <span class="text-white fw-bold"><i class="fas fa-star me-2 text-warning"></i> <asp:Literal ID="litHeroRating" runat="server" />/10</span>
                    </div>

                    <div class="d-flex gap-3 flex-wrap">
                        <asp:Button ID="btnWatchTrailer" runat="server" Text="▶ Fragmanı İzle" CssClass="btn-custom-red" OnClick="btnWatchTrailer_Click" />

                        <asp:HyperLink ID="lnkBuyTicket" runat="server" CssClass="btn-glass" NavigateUrl="~/Pages/Ticket.aspx">
                            <i class="fa-solid fa-ticket"></i> Bilet Al
                        </asp:HyperLink>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="container my-5 py-5">
        
        <div class="filter-bar mb-5 d-flex flex-column flex-md-row justify-content-between align-items-center gap-3">
            <div class="d-flex gap-3 flex-wrap justify-content-center">
                <asp:DropDownList ID="ddlFormats" runat="server" CssClass="form-select custom-dropdown w-auto">
                    <asp:ListItem>Tüm Formatlar</asp:ListItem>
                    <asp:ListItem>IMAX</asp:ListItem>
                    <asp:ListItem>2D</asp:ListItem>
                </asp:DropDownList>

                <asp:DropDownList ID="ddlDate" runat="server" CssClass="form-select custom-dropdown w-auto">
                    <asp:ListItem>Tarihe Göre</asp:ListItem>
                    <asp:ListItem>Bugün</asp:ListItem>
                </asp:DropDownList>

                 <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-select custom-dropdown w-auto">
                    <asp:ListItem>Kategoriye Göre</asp:ListItem>
                    <asp:ListItem>Aksiyon</asp:ListItem>
                    <asp:ListItem>Bilim Kurgu</asp:ListItem>
                </asp:DropDownList>
            </div>
            
            <div class="position-relative w-100 w-md-auto" style="max-width: 300px;">
               <asp:TextBox ID="txtSearch" runat="server"
                    CssClass="form-control search-input"
                    placeholder="Film ara..."
                    AutoPostBack="true"
                    OnTextChanged="txtSearch_TextChanged" />
                <i style="margin-right: 2rem !important;" class="fas fa-search position-absolute top-50 end-0 translate-middle-y me-3 text-white-50"></i>
            </div>
        </div>

        <div class="row g-4">
            <asp:Repeater ID="rptMovies" runat="server">
                <ItemTemplate>
                    <div class="col-lg-3 col-md-4 col-sm-6">
                        <a href='Pages/Ticket.aspx?movieId=<%# Eval("id") %>' class="text-decoration-none">
                            <div class="movie-card">
                                
                                <div class="movie-poster-wrapper">
                                    <div class="rating-badge"><i class="fas fa-star me-1"></i>8.5</div>
                                    <img src="<%# Eval("posterurl") %>" alt="<%# Eval("title") %>">
                                    
                                    <div class="movie-overlay-btn">
                                        <i class="fa-solid fa-ticket"></i>
                                    </div>
                                </div>

                                <div class="movie-info">
                                    <div class="movie-title"><%# Eval("title") %></div>
                                    <div class="movie-genre">
                                        <i class="fas fa-film me-1 text-danger"></i> <%# Eval("genre") %>
                                    </div>
                                </div>
                            </div>
                        </a>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <div class="row mt-5">
            <div class="col-12 text-center">
                 <asp:Button ID="btnShowMore" runat="server" Text="Daha Fazla Göster" CssClass="btn btn-outline-light rounded-pill px-5 py-3 fw-bold" />
            </div>
        </div>
    </div>

</asp:Content>