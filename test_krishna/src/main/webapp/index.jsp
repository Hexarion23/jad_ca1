<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<jsp:include page="header.jsp" />

<section class="hero">
    <div class="hero-container">
        <div class="hero-content">
            <h1>
                Compassionate Care for Your
                <span class="highlight">Loved Ones</span>
            </h1>
            <p>
                Professional elderly care services designed to enhance quality of life
                and provide peace of mind for families across Singapore.
            </p>
            <div class="hero-buttons">
                <a href="services.jsp" class="btn btn-primary">
                    <i class="fas fa-search"></i> Explore Services
                </a>
                <a href="register.jsp" class="btn btn-secondary">
                    <i class="fas fa-user-plus"></i> Get Started
                </a>
            </div>

            <div class="hero-stats">
                <div class="stat-item">
                    <div class="stat-number">500+</div>
                    <div class="stat-label">Happy Families</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">50+</div>
                    <div class="stat-label">Professional Caregivers</div>
                </div>
                <div class="stat-item">
                    <div class="stat-number">10+</div>
                    <div class="stat-label">Years of Experience</div>
                </div>
            </div>
        </div>

        <div class="hero-image">
            <img src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=1200&q=80"
                 alt="Elderly care">
        </div>
    </div>
</section>

<section style="background:#f8fafc;padding:5rem 2rem;">
    <div class="container" style="max-width:1100px;margin:0 auto;text-align:center;">
        <h2 style="font-size:2.5rem;font-weight:800;color:#0f172a;margin-bottom:1rem;">
            Why Choose SilverCare?
        </h2>
        <p style="color:#64748b;font-size:1.1rem;margin-bottom:3rem;">
            We combine compassion, professionalism, and reliability to support your loved ones.
        </p>

        <div style="
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
            gap:2.5rem;
            text-align:left;
        ">
            <div class="benefit-card" style="
                background:white;
                padding:1.8rem;
                border-radius:16px;
                box-shadow:0 10px 30px rgba(0,0,0,0.05);
                transition:transform 0.3s ease, box-shadow 0.3s ease;
            ">
                <div style="display:flex;align-items:center;gap:1rem;margin-bottom:1rem;">
                    <div style="width:50px;height:50px;
                                background:linear-gradient(135deg,#10b981,#14b8a6);
                                border-radius:12px;display:flex;align-items:center;
                                justify-content:center;color:white;font-size:1.3rem;">
                        <i class="fas fa-heart"></i>
                    </div>
                    <h3 style="font-weight:700;font-size:1.2rem;color:#0f172a;margin:0;">
                        Compassionate Care
                    </h3>
                </div>
                <p style="color:#475569;font-size:1rem;margin:0;">
                    Personalized assistance delivered with empathy and respect for every individual.
                </p>
            </div>

            <div class="benefit-card" style="
                background:white;
                padding:1.8rem;
                border-radius:16px;
                box-shadow:0 10px 30px rgba(0,0,0,0.05);
                transition:transform 0.3s ease, box-shadow 0.3s ease;
            ">
                <div style="display:flex;align-items:center;gap:1rem;margin-bottom:1rem;">
                    <div style="width:50px;height:50px;
                                background:linear-gradient(135deg,#3b82f6,#2563eb);
                                border-radius:12px;display:flex;align-items:center;
                                justify-content:center;color:white;font-size:1.3rem;">
                        <i class="fas fa-user-shield"></i>
                    </div>
                    <h3 style="font-weight:700;font-size:1.2rem;color:#0f172a;margin:0;">
                        Trusted Professionals
                    </h3>
                </div>
                <p style="color:#475569;font-size:1rem;margin:0;">
                    Certified and vetted caregivers to ensure safety and peace of mind.
                </p>
            </div>

            <div class="benefit-card" style="
                background:white;
                padding:1.8rem;
                border-radius:16px;
                box-shadow:0 10px 30px rgba(0,0,0,0.05);
                transition:transform 0.3s ease, box-shadow 0.3s ease;
            ">
                <div style="display:flex;align-items:center;gap:1rem;margin-bottom:1rem;">
                    <div style="width:50px;height:50px;
                                background:linear-gradient(135deg,#f59e0b,#d97706);
                                border-radius:12px;display:flex;align-items:center;
                                justify-content:center;color:white;font-size:1.3rem;">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3 style="font-weight:700;font-size:1.2rem;color:#0f172a;margin:0;">
                        24/7 Availability
                    </h3>
                </div>
                <p style="color:#475569;font-size:1rem;margin:0;">
                    Flexible hours and round-the-clock support whenever you need it.
                </p>
            </div>

            <div class="benefit-card" style="
                background:white;
                padding:1.8rem;
                border-radius:16px;
                box-shadow:0 10px 30px rgba(0,0,0,0.05);
                transition:transform 0.3s ease, box-shadow 0.3s ease;
            ">
                <div style="display:flex;align-items:center;gap:1rem;margin-bottom:1rem;">
                    <div style="width:50px;height:50px;
                                background:linear-gradient(135deg,#8b5cf6,#7c3aed);
                                border-radius:12px;display:flex;align-items:center;
                                justify-content:center;color:white;font-size:1.3rem;">
                        <i class="fas fa-people-group"></i>
                    </div>
                    <h3 style="font-weight:700;font-size:1.2rem;color:#0f172a;margin:0;">
                        Family-Centered
                    </h3>
                </div>
                <p style="color:#475569;font-size:1rem;margin:0;">
                    We work closely with families to create tailored care plans.
                </p>
            </div>
        </div>
    </div>
</section>

<script>
    // Simple hover animation for cards
    const cards = document.querySelectorAll('.benefit-card');
    cards.forEach(card => {
        card.addEventListener('mouseenter', () => {
            card.style.transform = 'translateY(-6px)';
            card.style.boxShadow = '0 15px 40px rgba(0,0,0,0.12)';
        });
        card.addEventListener('mouseleave', () => {
            card.style.transform = 'translateY(0)';
            card.style.boxShadow = '0 10px 30px rgba(0,0,0,0.05)';
        });
    });
</script>

<section class="section" style="background:linear-gradient(135deg,#f8fafc 0%,#ecfdf5 100%);">
    <div class="section-header">
        <h2>Featured Care Services</h2>
        <p>Explore some of our popular services designed around safety, dignity, and comfort.</p>
    </div>

    <div class="services-grid">
        <a href="service-details.jsp?id=1" class="service-card">
            <img class="service-image"
                 src="https://images.unsplash.com/photo-1576765608535-5f04d1e3f289?w=800&q=80"
                 alt="In-Home Care">
            <div class="service-content">
                <span class="service-category">In-Home Care</span>
                <h3>Personal Home Care</h3>
                <p>Support with bathing, grooming, hygiene and daily routines at home.</p>
                <div class="service-meta">
                    <div class="service-price">$50</div>
                    <div class="service-duration">Per Hour</div>
                </div>
            </div>
        </a>

        <a href="service-details.jsp?id=7" class="service-card">
            <img class="service-image"
                 src="https://images.unsplash.com/photo-1559839734-2b71ea197ec2?w=800&q=80"
                 alt="Dementia Care">
            <div class="service-content">
                <span class="service-category">Dementia Care</span>
                <h3>Memory Care</h3>
                <p>Specialized routines and support for seniors with memory conditions.</p>
                <div class="service-meta">
                    <div class="service-price">$60</div>
                    <div class="service-duration">Per Hour</div>
                </div>
            </div>
        </a>

        <a href="service-details.jsp?id=10" class="service-card">
            <img class="service-image"
                 src="https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80"
                 alt="Transport">
            <div class="service-content">
                <span class="service-category">Transportation</span>
                <h3>Medical Transport</h3>
                <p>Safe assisted transport for hospital and clinic visits.</p>
                <div class="service-meta">
                    <div class="service-price">$65</div>
                    <div class="service-duration">Per Trip</div>
                </div>
            </div>
        </a>
    </div>

    <div style="text-align:center;margin-top:2rem;">
        <a href="services.jsp" class="btn btn-secondary">
            View All Services <i class="fas fa-arrow-right"></i>
        </a>
    </div>
</section>

<!-- ==============================
     Testimonials Section
     ============================== -->
<section style="background:white;padding:5rem 2rem 6rem;"> <!-- increased bottom padding -->
    <div class="container" style="max-width:900px;margin:0 auto;text-align:center;">
        <h2 style="font-size:2.5rem;font-weight:800;color:#0f172a;margin-bottom:1rem;">
            What Families Say
        </h2>
        <p style="color:#64748b;font-size:1.1rem;margin-bottom:3rem;">
            Stories from families who trust SilverCare with their loved ones.
        </p>

        <!-- Testimonial 1 -->
        <div style="text-align:left;margin-bottom:3rem;">
            <div style="color:#facc15;font-size:1.2rem;margin-bottom:0.5rem;">
                ★★★★★
            </div>
            <p style="color:#475569;font-style:italic;margin-bottom:1.2rem;">
                "SilverCare has been a blessing. Their caregivers are patient, kind and truly care for my mother."
            </p>
            <div style="display:flex;align-items:center;gap:1rem;">
                <div style="width:45px;height:45px;background:#10b981;color:white;
                            display:flex;align-items:center;justify-content:center;
                            border-radius:50%;font-weight:700;">T</div>
                <div>
                    <h4 style="margin:0;font-weight:700;color:#0f172a;">Mrs. Tan</h4>
                    <p style="margin:0;color:#64748b;">Daughter of Client</p>
                </div>
            </div>
        </div>

        <!-- Testimonial 2 -->
        <div style="text-align:left;margin-bottom:3rem;">
            <div style="color:#facc15;font-size:1.2rem;margin-bottom:0.5rem;">
                ★★★★★
            </div>
            <p style="color:#475569;font-style:italic;margin-bottom:1.2rem;">
                "Professional, reliable and caring. SilverCare gave our family complete peace of mind."
            </p>
            <div style="display:flex;align-items:center;gap:1rem;">
                <div style="width:45px;height:45px;background:#14b8a6;color:white;
                            display:flex;align-items:center;justify-content:center;
                            border-radius:50%;font-weight:700;">L</div>
                <div>
                    <h4 style="margin:0;font-weight:700;color:#0f172a;">Mr. Lim</h4>
                    <p style="margin:0;color:#64748b;">Son of Client</p>
                </div>
            </div>
        </div>
    </div>
</section>

<section class="section" style="background:linear-gradient(135deg,#10b981 0%,#14b8a6 100%);color:white;text-align:center;">
    <div class="container">
        <h2 style="font-size:2.5rem;font-weight:800;margin-bottom:1rem;">
            Ready to Get Started?
        </h2>
        <p style="font-size:1.15rem;margin-bottom:2rem;opacity:0.95;">
            Join families who trust SilverCare to care for their loved ones with dignity and respect.
        </p>
        <div style="display:flex;gap:1rem;justify-content:center;flex-wrap:wrap;">
            <a href="register.jsp" class="btn" style="background:white;color:#10b981;">
                <i class="fas fa-user-plus"></i> Create an Account
            </a>
            <a href="services.jsp" class="btn"
               style="background:transparent;border:2px solid white;color:white;">
                <i class="fas fa-th-large"></i> Explore Services
            </a>
        </div>
    </div>
</section>

<jsp:include page="footer.jsp" />


</body>
</html>