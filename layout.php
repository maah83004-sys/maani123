<?php

declare(strict_types=1);

require_once __DIR__ . '/bootstrap.php';

function render_head(string $title): void
{
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title><?= e($title) ?></title>
        <link rel="stylesheet" href="styles.css">
    </head>
    <?php
}

function user_nav_items(): array
{
    return [
        'dashboard' => ['Overview', 'dashboard.php'],
        'medications' => ['Medications', 'medications.php'],
        'appointments' => ['Appointments', 'appointments.php'],
        'prescriptions' => ['Prescriptions', 'prescriptions.php'],
        'messages' => ['Messages', 'messages.php'],
        'emergency' => ['Emergency', 'emergency.php'],
        'profile' => ['Profile', 'profile.php'],
    ];
}

function admin_nav_items(): array
{
    return [
        'admin' => ['Admin Overview', 'admin.php'],
        'reports' => ['Reports', 'reports.php'],
    ];
}

function doctor_nav_items(): array
{
    return [
        'doctor' => ['Doctor Overview', 'doctor.php'],
    ];
}

function pharmacy_nav_items(): array
{
    return [
        'pharmacy' => ['Pharmacy Overview', 'pharmacy.php'],
    ];
}

function emergency_nav_items(): array
{
    return [
        'emergency_staff' => ['Emergency Overview', 'emergency_staff.php'],
    ];
}

function render_sidebar(string $currentPage, string $role, ?array $identity = null): void
{
    $navItems = match ($role) {
        'admin' => admin_nav_items(),
        'doctor' => doctor_nav_items(),
        'pharmacy' => pharmacy_nav_items(),
        'emergency' => emergency_nav_items(),
        default => user_nav_items(),
    };
    ?>
    <aside class="sidebar">
        <div class="brand">
            <span class="brand-mark">SC</span>
            <div>
                <h1>SilverCare</h1>
                <p><?= match ($role) {
                    'admin' => 'Admin workspace',
                    'doctor' => 'Doctor workspace',
                    'pharmacy' => 'Pharmacy workspace',
                    'emergency' => 'Emergency workspace',
                    default => 'Elderly care support',
                } ?></p>
            </div>
        </div>

        <nav class="nav-list" aria-label="Primary">
            <?php foreach ($navItems as $key => [$label, $path]): ?>
                <a class="nav-item <?= $currentPage === $key ? 'active' : '' ?>" href="<?= e($path) ?>"><?= e($label) ?></a>
            <?php endforeach; ?>
            <a class="nav-item" href="logout.php">Logout</a>
        </nav>

        <section class="sidebar-panel">
            <dl>
                <?php if ($role !== 'user'): ?>
                    <div>
                        <dt>Signed in as</dt>
                        <dd><?= e($identity['FullName'] ?? $identity['Name'] ?? 'Staff') ?></dd>
                    </div>
                    <?php if (!empty($identity['Email'])): ?>
                        <div>
                            <dt>Email</dt>
                            <dd><?= e($identity['Email']) ?></dd>
                        </div>
                    <?php endif; ?>
                <?php else: ?>
                    <div>
                        <dt>Signed in as</dt>
                        <dd><?= e($identity['FullName'] ?? 'User') ?></dd>
                    </div>
                    <div>
                        <dt>Email</dt>
                        <dd><?= e($identity['Email'] ?? '') ?></dd>
                    </div>
                <?php endif; ?>
            </dl>
        </section>
    </aside>
    <?php
}

function render_app_start(string $title, string $page, string $eyebrow, string $heading, string $subheading, string $role, ?array $identity = null): void
{
    render_head($title);
    ?>
    <body data-page="<?= e($page) ?>">
    <div class="app-shell">
        <?php render_sidebar($page, $role, $identity); ?>
        <main class="main-content">
            <header class="topbar">
                <div>
                    <p class="eyebrow"><?= e($eyebrow) ?></p>
                    <h2><?= e($heading) ?></h2>
                    <p class="muted"><?= e($subheading) ?></p>
                </div>
                <div class="topbar-meta">
                    <div class="live-box">
                        <span>Live time</span>
                        <strong id="live-time">--:--</strong>
                    </div>
                    <?php if ($identity !== null && $role === 'user'): ?>
                        <div class="profile-chip">
                            <span class="avatar"><?= e(strtoupper(substr($identity['FullName'], 0, 2))) ?></span>
                            <div>
                                <strong>User ID <?= e((string) $identity['UserID']) ?></strong>
                                <span><?= e($identity['Email']) ?></span>
                            </div>
                        </div>
                    <?php endif; ?>
                </div>
            </header>
            <?php render_flash(); ?>
    <?php
}

function render_flash(): void
{
    $flash = get_flash();
    if ($flash === null) {
        return;
    }
    $class = $flash['type'] === 'error' ? 'danger-btn' : 'primary-btn';
    ?>
    <section class="page-section">
        <div class="content-card">
            <span class="<?= e($class) ?>"><?= e($flash['message']) ?></span>
        </div>
    </section>
    <?php
}

function render_app_end(): void
{
    ?>
        </main>
    </div>
    <script src="script.js"></script>
    </body>
    </html>
    <?php
}
