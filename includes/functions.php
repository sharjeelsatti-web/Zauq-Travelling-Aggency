<?php
function h($value) { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); }
function redirect($path) { header('Location: ' . $path); exit; }
function require_admin() { if (empty($_SESSION['admin_id'])) { redirect('login.php'); } }
function money($amount) { return 'Rs. ' . number_format((float)$amount); }
