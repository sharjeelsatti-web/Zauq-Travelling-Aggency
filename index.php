<?php
require_once 'includes/config.php'; require_once 'includes/functions.php';
$page_title='Home'; $packages=$conn->query("SELECT * FROM packages WHERE is_active=1 ORDER BY package_id");
require 'includes/header.php';
?>
<section class="hero"><div class="hero-content"><div class="eyebrow">Discover Pakistan with us</div><h1>Every journey has a story.</h1><p>Find your next escape among Pakistan's beautiful valleys, lakes and mountain destinations.</p><a class="btn" href="#packages">Explore packages</a></div></section>
<section class="section" id="packages"><div class="section-heading"><div class="pill">Handpicked experiences</div><h2>Popular travel packages</h2><p>Choose a destination and send us your booking request. Our team will contact you to confirm the details.</p></div><div class="cards">
<?php while($p=$packages->fetch_assoc()): ?><article class="card"><img src="<?= h($p['image_url']) ?>" alt="<?= h($p['destination']) ?>"><div class="card-body"><div class="pill"><?= h($p['duration']) ?></div><h3><?= h($p['title']) ?></h3><p class="muted"><?= h($p['description']) ?></p><div class="price"><?= money($p['price']) ?> <small class="muted">/ person</small></div><a class="btn" href="booking.php?package=<?= (int)$p['package_id'] ?>">Book this trip</a></div></article><?php endwhile; ?>
</div></section>
<section class="section" style="background:#e9eee5"><div class="split"><div><div class="pill">Travel with confidence</div><h2>Good planning makes great memories.</h2><p>From the first inquiry to the final view, Zauq Travels helps you plan a smooth trip to some of Pakistan's most memorable destinations.</p><a class="btn" href="about.php">Discover our story</a></div><img src="https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=1100&q=85" alt="Mountain lake"></div></section>
<?php require 'includes/footer.php'; ?>
