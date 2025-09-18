<%@ Page Title="About SPECSY" Language="C#" MasterPageFile="~/HeaderFooter.master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="MWM_webform.Public_pages.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .about-hero {
            background: linear-gradient(135deg, #2c3e50 0%, #1a1a1a 100%);
            color: white;
            padding: 5rem 0;
            margin-bottom: 3rem;
            border-radius: 0 0 20px 20px;
        }
        
        .section-title {
            position: relative;
            margin-bottom: 2.5rem;
            font-weight: 600;
        }
        
        .section-title:after {
            content: '';
            position: absolute;
            left: 0;
            bottom: -10px;
            width: 50px;
            height: 3px;
            background: #4e73df;
        }
        
        .feature-icon {
            font-size: 2.5rem;
            color: #4e73df;
            margin-bottom: 1rem;
        }
        
        .team-card {
            border: none;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }
        
        .team-card:hover {
            transform: translateY(-10px);
        }
        
        .team-img {
            height: 250px;
            object-fit: cover;
        }
        
        .stats-item {
            text-align: center;
            padding: 2rem;
            border-radius: 10px;
            background: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        .stats-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #4e73df;
            margin-bottom: 0.5rem;
        }
        
        .materials-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 2rem;
        }
        
        .material-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            transition: transform 0.3s ease;
        }
        
        .material-card:hover {
            transform: translateY(-5px);
        }
        
        .material-img {
            height: 200px;
            object-fit: cover;
        }
        
        .eyewear-showcase {
            position: relative;
            height: 400px;
            background-size: cover;
            background-position: center;
            border-radius: 15px;
            margin: 3rem 0;
        }
        
        .showcase-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            background: rgba(0,0,0,0.6);
            color: white;
            padding: 2rem;
            border-radius: 0 0 15px 15px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Section -->
    <section class="about-hero">
        <div class="container text-center">
            <h1 class="display-4 fw-bold mb-4">About SPECSY</h1>
            <p class="lead mx-auto" style="max-width: 700px;">
                Redefining eyewear for the modern individual. Where exceptional vision meets unparalleled style.
            </p>
        </div>
    </section>

    <!-- About Section -->
    <section class="py-5">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-lg-6 mb-4 mb-lg-0">
                    <h2 class="section-title">Our Vision</h2>
                    <p>Founded in 2023, SPECSY has quickly established itself as a leading provider of premium eyewear for the modern individual. Our passion for quality craftsmanship and innovative design drives everything we do.</p>
                    <p>At SPECSY, we believe that eyewear is more than just a visual aid – it's a statement of personal style and a reflection of who you are. That's why we work with top designers and use only the finest materials to create frames that are both functional and fashionable.</p>
                    <p>Every pair of SPECSY glasses is meticulously crafted to provide perfect vision while making you look and feel your best. We combine cutting-edge technology with timeless design principles to create eyewear that stands out from the crowd.</p>
                </div>
                <div class="col-lg-6">
                    <img src="/Images/hero-1.jpg" alt="Eyewear design process" class="img-fluid rounded shadow" />
                </div>
            </div>
        </div>
    </section>

    <!-- Eyewear Showcase -->
    <div class="eyewear-showcase" style="background-image: url('/Images/hero-2.png');">
        <div class="showcase-overlay">
            <h3 class="text-white">Our Signature Collection</h3>
            <p class="text-white-50">Discover frames that complement your unique personality and lifestyle</p>
        </div>
    </div>

    <!-- Materials Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="section-title d-inline-block">Premium Materials</h2>
                <p class="lead mx-auto mt-3" style="max-width: 700px;">
                    We source only the finest materials from around the world to ensure comfort, durability, and style
                </p>
            </div>
            <div class="materials-grid">
                <div class="material-card">
                    <img src="/Images/Products/Black sunglasses.jpg" class="material-img w-100" alt="Titanium frames">
                    <div class="p-4">
                        <h4>Medical-Grade Titanium</h4>
                        <p class="text-muted">Lightweight, hypoallergenic, and exceptionally durable</p>
                    </div>
                </div>
                <div class="material-card">
                    <img src="/Images/Products/Classic Black glasses.jpeg" class="material-img w-100" alt="Acetate frames">
                    <div class="p-4">
                        <h4>Italian Acetate</h4>
                        <p class="text-muted">Handcrafted from premium cellulose acetate for rich colors and patterns</p>
                    </div>
                </div>
                <div class="material-card">
                    <img src="/Images/Products/thin metal frame.jpg" class="material-img w-100" alt="Wood frames">
                    <div class="p-4">
                        <h4>Metalic Frame</h4>
                        <p class="text-muted">Metalic frames from renewable sources with unique grain patterns</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Features Section -->
    <section class="py-5">
        <div class="container">
            <div class="text-center mb-5">
                <h2 class="section-title d-inline-block">The SPECSY Difference</h2>
            </div>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-eye"></i>
                        </div>
                        <h3>Precision Optics</h3>
                        <p>
                            Our lenses are crafted with advanced optical technology for crystal-clear vision and reduced eye strain
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-ruler-combined"></i>
                        </div>
                        <h3>Perfect Fit</h3>
                        <p>
                            Customizable nose pads and adjustable temples ensure all-day comfort for every face shape
                        </p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="text-center p-4">
                        <div class="feature-icon">
                            <i class="fas fa-award"></i>
                        </div>
                        <h3>Quality Guarantee</h3>
                        <p>
                            Every pair comes with our 2-year craftsmanship warranty against manufacturing defects
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="py-5 bg-light">
        <div class="container">
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="stats-item">
                        <div class="stats-number">100+</div>
                        <div class="stats-label">Happy Customers</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-item">
                        <div class="stats-number">15+</div>
                        <div class="stats-label">Frame Styles</div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="stats-item">
                        <div class="stats-number">98%</div>
                        <div class="stats-label">Satisfaction Rate</div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- CTA Section -->
    <section class="py-5 bg-primary text-white">
        <div class="container text-center">
            <h2 class="mb-4">Ready to find your perfect pair?</h2>
            <a href="/Public_pages/ProductList.aspx" class="btn btn-light btn-lg px-4 me-3">Browse Collection</a>
            
        </div>
    </section>
</asp:Content>
