<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/HeaderFooter.Master" CodeBehind="Default.aspx.cs" Inherits="MWM_webform.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="<%= ResolveUrl("~/Default.css?v=2") %>" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Hero Carousel Section -->
    <section class="hero-carousel">
        <div id="heroCarousel" class="carousel slide" data-bs-ride="carousel">
            <div class="carousel-indicators">
                <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
                <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="1" aria-label="Slide 2"></button>
                <button type="button" data-bs-target="#heroCarousel" data-bs-slide-to="2" aria-label="Slide 3"></button>
            </div>
            
            <div class="carousel-inner">
                <div class="carousel-item active" style="background-image: url('/Images/hero-1.jpg');">
                    <div class="carousel-overlay">
                        <div class="carousel-content">
                            <h1>Elevate Your Style with Premium Eyewear</h1>
                            <p>Discover our exclusive collection of designer frames that blend comfort, durability, and contemporary fashion.</p>
                            <div>
                                <a href="/Public_pages/ProductList.aspx" class="btn btn-primary carousel-btn">Shop Collection</a>
                                <a href="#about-section" class="btn btn-outline-light carousel-btn">Learn More</a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="carousel-item" style="background-image: url('/Images/hero-2.png');">
                    <div class="carousel-overlay">
                        <div class="carousel-content">
                            <h1>Elevate Your Style with Premium Eyewear</h1>
                            <p>Discover our exclusive collection of designer frames that blend comfort, durability, and contemporary fashion.</p>
                            <div>
                                <a href="/Public_pages/ProductList.aspx" class="btn btn-primary carousel-btn">Shop Collection</a>
                                <a href="#about-section" class="btn btn-outline-light carousel-btn">Learn More</a>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="carousel-item" style="background-image: url('/Images/hero-3.png');">
                    <div class="carousel-overlay">
                        <div class="carousel-content">
                            <h1>Elevate Your Style with Premium Eyewear</h1>
                            <p>Discover our exclusive collection of designer frames that blend comfort, durability, and contemporary fashion.</p>
                            <div>
                                <a href="/Public_pages/ProductList.aspx" class="btn btn-primary carousel-btn">Shop Collection</a>
                                <a href="#about-section" class="btn btn-outline-light carousel-btn">Learn More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <button class="carousel-control-prev" type="button" data-bs-target="#heroCarousel" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Previous</span>
            </button>
            <button class="carousel-control-next" type="button" data-bs-target="#heroCarousel" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="visually-hidden">Next</span>
            </button>
        </div>
    </section>
    
    <!-- Featured Products Section -->
    <section class="products-section">
        <div class="container">
            <div class="section-heading">
                <h2>Featured Collections</h2>
                <p>Explore our handpicked selection of premium eyewear, designed to enhance your vision and complement your style.</p>
            </div>
            
            <div class="row mt-5">
                <div class="col-md-4 col-sm-6">
                    <div class="product-card">
                        <div class="product-image">
                            <asp:Image runat="server" ImageUrl="~/Images/Products/Black sunglasses.jpg" AlternateText="Stylish Sunglasses" />
                            <span class="product-badge">New</span>
                        </div>
                        <div class="product-details">
                            <h3>Urban Explorer Sunglasses</h3>
                            <p>Lightweight frames with polarized lenses, perfect for city adventures.</p>
                            <div class="product-price">
                                $129.99 <del>$159.99</del>
                            </div>
                            
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4 col-sm-6">
                    <div class="product-card">
                        <div class="product-image">
                            <asp:Image runat="server" ImageUrl="~/Images/Products/Blue light blocker2.jpg" AlternateText="Blue Light Glasses" />
                            <span class="product-badge">Bestseller</span>
                        </div>
                        <div class="product-details">
                            <h3>Digital Comfort Blue Light Glasses</h3>
                            <p>Reduce eye strain with these stylish blue light blocking frames.</p>
                            <div class="product-price">
                                $89.99 <del>$109.99</del>
                            </div>
                            
                        </div>
                    </div>
                </div>
                
                <div class="col-md-4 col-sm-6">
                    <div class="product-card">
                        <div class="product-image">
                            <asp:Image runat="server" ImageUrl="~/Images/Products/GrinderPUNCH.Jpg" AlternateText="Prescription Glasses" />
                        </div>
                        <div class="product-details">
                            <h3>Modern Classic GrinderPunch</h3>
                            <p>Timeless design meets modern comfort in these versatile frames.</p>
                            <div class="product-price">
                                $149.99
                            </div>
                            
                        </div>
                    </div>
                </div>
                
                <div class="col-12 text-center mt-4">
                    <a href="/Public_pages/ProductList.aspx" class="btn btn-outline-primary btn-lg">View All Products</a>
                </div>
            </div>
        </div>
    </section>
    
    <!-- About Section -->
    <section class="about-section" id="about-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 mb-lg-0">
                    <div class="about-image">
                        <asp:Image runat="server" ImageUrl="~/Images/About.png" AlternateText="About SPECSY" CssClass="img-fluid" />
                    </div>
                </div>
            
                <div class="col-lg-6">
                    <div class="about-content">
                        <h2>About SPECSY</h2>
                        <p>Founded in 2023, SPECSY has quickly established itself as a leading provider of premium eyewear for the modern individual. Our passion for quality craftsmanship and innovative design drives everything we do.</p>
                        <p>At SPECSY, we believe that eyewear is more than just a visual aid – it's a statement of personal style and a reflection of who you are. That's why we work with top designers and use only the finest materials to create frames that are both functional and fashionable.</p>
                    
                        <div class="about-items mt-4">
                            <div class="about-item">
                                <i class="fas fa-check-circle"></i>
                                <p>Handcrafted frames using sustainable materials</p>
                            </div>
                            <div class="about-item">
                                <i class="fas fa-check-circle"></i>
                                <p>Prescription lenses with anti-glare and scratch-resistant coating</p>
                            </div>
                            <div class="about-item">
                                <i class="fas fa-check-circle"></i>
                                <p>Rigorous quality testing for durability and comfort</p>
                            </div>
                            <div class="about-item">
                                <i class="fas fa-check-circle"></i>
                                <p>Designed in Nepal, loved worldwide</p>
                            </div>
                        </div>
                    
                        <a href="/Public_pages/About.aspx" class="btn btn-primary mt-4">Learn More About Us</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
    <!-- Features Section -->
    <section class="features-section" id="features-section">
        <div class="container">
            <div class="section-heading">
                <h2>Why Choose SPECSY?</h2>
                <p>We combine quality materials, innovative designs, and exceptional customer service to deliver the best eyewear experience.</p>
            </div>
            
            <div class="row mt-5">
                <div class="col-lg-3 col-md-6">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-medal"></i>
                        </div>
                        <h3 class="feature-title">Premium Quality</h3>
                        <p class="feature-desc">Crafted from the highest-grade materials to ensure durability and comfort for everyday wear.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-shield-alt"></i>
                        </div>
                        <h3 class="feature-title">UV Protection</h3>
                        <p class="feature-desc">All our lenses provide 100% UV protection to keep your eyes safe from harmful rays.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-shipping-fast"></i>
                        </div>
                        <h3 class="feature-title">Fast Shipping</h3>
                        <p class="feature-desc">Enjoy free shipping on all orders with expedited delivery options available.</p>
                    </div>
                </div>
                
                <div class="col-lg-3 col-md-6">
                    <div class="feature-item">
                        <div class="feature-icon">
                            <i class="fas fa-undo"></i>
                        </div>
                        <h3 class="feature-title">Easy Returns</h3>
                        <p class="feature-desc">Not satisfied? Return within 30 days for a full refund or exchange.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>
    
    
    

</asp:Content>
