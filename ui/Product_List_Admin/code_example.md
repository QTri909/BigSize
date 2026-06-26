<!DOCTYPE html>

<html class="light" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>CurveFit Admin - Product Management</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&amp;family=Playfair+Display:wght@600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "on-secondary-fixed-variant": "#36485b",
                        "error": "#ba1a1a",
                        "outline": "#86736d",
                        "error-container": "#ffdad6",
                        "surface-bright": "#fff8f6",
                        "surface-dim": "#e5d7d3",
                        "on-tertiary-fixed-variant": "#404754",
                        "surface-container-highest": "#eedfdb",
                        "surface-tint": "#914b34",
                        "secondary-fixed": "#d1e4fb",
                        "tertiary": "#585f6c",
                        "primary-fixed-dim": "#ffb59d",
                        "on-surface": "#211a18",
                        "primary": "#914b34",
                        "inverse-primary": "#ffb59d",
                        "on-background": "#211a18",
                        "on-primary-fixed": "#390b00",
                        "secondary": "#4e6073",
                        "background": "#fff8f6",
                        "surface-variant": "#eedfdb",
                        "secondary-fixed-dim": "#b5c8df",
                        "surface-container": "#faebe7",
                        "on-primary": "#ffffff",
                        "on-surface-variant": "#54433e",
                        "secondary-container": "#cfe2f9",
                        "on-error-container": "#93000a",
                        "inverse-surface": "#372f2c",
                        "tertiary-fixed": "#dce2f3",
                        "primary-fixed": "#ffdbd0",
                        "on-secondary-fixed": "#091d2e",
                        "tertiary-container": "#9097a6",
                        "primary-container": "#d48166",
                        "on-tertiary": "#ffffff",
                        "outline-variant": "#d9c1bb",
                        "surface-container-lowest": "#ffffff",
                        "on-tertiary-container": "#282f3c",
                        "on-primary-container": "#551d09",
                        "surface-container-low": "#fff1ed",
                        "surface-container-high": "#f4e5e1",
                        "on-error": "#ffffff",
                        "on-secondary-container": "#526478",
                        "inverse-on-surface": "#fdeee9",
                        "on-tertiary-fixed": "#151c27",
                        "on-secondary": "#ffffff",
                        "on-primary-fixed-variant": "#73341f",
                        "surface": "#fff8f6",
                        "tertiary-fixed-dim": "#c0c7d6"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.125rem",
                        "lg": "0.25rem",
                        "xl": "0.5rem",
                        "full": "0.75rem"
                    },
                    "spacing": {
                        "stack-md": "16px",
                        "stack-xs": "4px",
                        "stack-lg": "24px",
                        "container-max": "1440px",
                        "gutter": "24px",
                        "margin-x-mobile": "16px",
                        "margin-x-desktop": "32px",
                        "stack-sm": "8px"
                    },
                    "fontFamily": {
                        "headline-md": ["Playfair Display"],
                        "title-lg": ["Inter"],
                        "display-lg-mobile": ["Playfair Display"],
                        "body-md": ["Inter"],
                        "code-sm": ["Inter"],
                        "body-sm": ["Inter"],
                        "display-lg": ["Playfair Display"],
                        "label-md": ["Inter"]
                    },
                    "fontSize": {
                        "headline-md": ["24px", { "lineHeight": "32px", "fontWeight": "600" }],
                        "title-lg": ["18px", { "lineHeight": "24px", "fontWeight": "600" }],
                        "display-lg-mobile": ["24px", { "lineHeight": "32px", "fontWeight": "700" }],
                        "body-md": ["14px", { "lineHeight": "20px", "fontWeight": "400" }],
                        "code-sm": ["12px", { "lineHeight": "16px", "fontWeight": "400" }],
                        "body-sm": ["13px", { "lineHeight": "18px", "fontWeight": "400" }],
                        "display-lg": ["32px", { "lineHeight": "40px", "fontWeight": "700" }],
                        "label-md": ["12px", { "lineHeight": "16px", "letterSpacing": "0.05em", "fontWeight": "600" }]
                    }
                }
            }
        }
    </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .material-symbols-outlined.fill {
            font-variation-settings: 'FILL' 1;
        }
        /* Custom scrollbar for data tables to match aesthetic */
        ::-webkit-scrollbar {
            width: 8px;
            height: 8px;
        }
        ::-webkit-scrollbar-track {
            background: #f4e5e1; /* surface-container-high */
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb {
            background: #d9c1bb; /* outline-variant */
            border-radius: 4px;
        }
        ::-webkit-scrollbar-thumb:hover {
            background: #86736d; /* outline */
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
</head>
<body class="bg-background text-on-background font-body-md min-h-screen flex flex-col md:flex-row overflow-x-hidden">
<!-- NavigationDrawer (Desktop) -->
<nav class="hidden md:flex flex-col py-stack-lg bg-on-secondary-fixed-variant dark:bg-on-secondary-fixed text-primary-fixed dark:text-primary-fixed-dim font-label-md text-label-md fixed left-0 top-0 h-full w-[280px] border-r border-outline-variant shadow-md z-40 transition-all duration-200 ease-in-out">
<div class="px-gutter mb-stack-lg">
<h2 class="font-headline-md text-headline-md text-primary-fixed">Management</h2>
</div>
<ul class="flex flex-col gap-2 px-stack-sm">
<li>
<a class="flex items-center gap-3 px-stack-md py-stack-sm rounded-lg hover:bg-on-secondary-fixed hover:text-white transition-colors text-on-secondary-fixed-variant opacity-80" href="#">
<span class="material-symbols-outlined">inventory_2</span>
                    Inventory
                </a>
</li>
<li>
<a class="flex items-center gap-3 px-stack-md py-stack-sm rounded-lg border-l-4 border-primary text-primary-fixed-dim bg-on-secondary-fixed transition-colors" href="#">
<span class="material-symbols-outlined fill">grid_view</span>
                    Products
                </a>
</li>
<li>
<a class="flex items-center gap-3 px-stack-md py-stack-sm rounded-lg hover:bg-on-secondary-fixed hover:text-white transition-colors text-on-secondary-fixed-variant opacity-80" href="#">
<span class="material-symbols-outlined">shopping_cart</span>
                    Orders
                </a>
</li>
<li>
<a class="flex items-center gap-3 px-stack-md py-stack-sm rounded-lg hover:bg-on-secondary-fixed hover:text-white transition-colors text-on-secondary-fixed-variant opacity-80" href="#">
<span class="material-symbols-outlined">bar_chart</span>
                    Analytics
                </a>
</li>
<li>
<a class="flex items-center gap-3 px-stack-md py-stack-sm rounded-lg hover:bg-on-secondary-fixed hover:text-white transition-colors text-on-secondary-fixed-variant opacity-80" href="#">
<span class="material-symbols-outlined">settings</span>
                    Settings
                </a>
</li>
</ul>
</nav>
<!-- Main Content Area -->
<main class="flex-1 md:ml-[280px] flex flex-col min-h-screen relative pb-24 md:pb-0">
<!-- TopAppBar -->
<header class="bg-surface dark:bg-inverse-surface text-primary dark:text-inverse-primary w-full top-0 sticky border-b border-outline-variant dark:border-outline shadow-sm flex items-center justify-between px-gutter w-full h-16 z-30 transition-colors">
<div class="flex items-center gap-4">
<button class="md:hidden p-2 rounded-full hover:bg-surface-container-high dark:hover:bg-on-surface-variant transition-colors cursor-pointer active:opacity-80 text-on-surface-variant dark:text-surface-variant">
<span class="material-symbols-outlined">menu</span>
</button>
<h1 class="font-headline-md text-headline-md font-semibold text-primary dark:text-inverse-primary">CurveFit Admin</h1>
</div>
<button class="p-2 rounded-full hover:bg-surface-container-high dark:hover:bg-on-surface-variant transition-colors cursor-pointer active:opacity-80 text-on-surface-variant dark:text-surface-variant">
<span class="material-symbols-outlined">account_circle</span>
</button>
</header>
<!-- Page Canvas -->
<div class="flex-1 p-margin-x-mobile md:p-margin-x-desktop max-w-container-max mx-auto w-full">
<!-- Page Header & Actions -->
<div class="flex flex-col md:flex-row md:items-center justify-between gap-stack-md mb-stack-lg">
<div>
<h2 class="font-title-lg text-title-lg text-on-surface mb-1">Product Catalog</h2>
<p class="font-body-sm text-body-sm text-on-surface-variant">Manage your inventory, pricing, and availability.</p>
</div>
<div class="flex flex-col sm:flex-row gap-stack-sm"><div class="relative w-full mb-stack-sm"><span class="material-symbols-outlined absolute left-3 top-1/2 -translate-y-1/2 text-on-surface-variant text-[20px]">search</span><input class="w-full pl-10 pr-4 py-2 bg-surface-container-lowest border border-outline-variant rounded-lg text-body-md focus:outline-none focus:border-primary focus:ring-2 focus:ring-primary/20 transition-all text-on-surface placeholder-on-surface-variant" placeholder="Search products..." type="text"/></div><button class="w-full flex items-center justify-center gap-2 px-4 py-2 bg-surface-container-lowest border border-outline-variant rounded-lg text-on-surface hover:bg-surface-container transition-colors font-label-md text-label-md uppercase"><span class="material-symbols-outlined text-[18px]">filter_list</span> FILTERS</button></div>
</div>
<!-- Bento Grid Layout for Data Presentation -->
<div class="bg-surface-container-lowest rounded-xl border border-outline-variant shadow-sm overflow-hidden mb-stack-lg">
<!-- Table Header (Desktop only) -->
<!-- Product List -->
<div class="divide-y divide-outline-variant"><div class="p-stack-md border-b border-outline-variant"><div class="flex gap-4 mb-4"><div class="w-32 h-32 rounded-lg overflow-hidden shrink-0"><img class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBzUXgKIz-sasmzoTGaejXIu9RmcKSZPqZmp-t0ZE7fp8y1zBi5afyMS9n1QGVDl6eD9a733h-j8G8DKiPMCEP5N899zvsi29JkpDs-Mf0EkDOxPhzyZPNjbzQtwaDKgHdkYuSDmbRLw5iU0atVGOHRXTMkxF5GFwQvxBTpNu8YNlTHqr7jDqXfOeCRYtSxEpqe0itwvTxbNmXXtm54BDs5QY_PIu6AmIt6MhnV88TP-u22U7E4EJNZaMCEPRoWNWKxw3VagfL3b-0"/></div><div class="flex-1"><h3 class="font-headline-md text-[20px] leading-tight mb-1">Bộ Sculpt &amp; Flow Leggings</h3><p class="text-primary font-semibold text-[18px] mb-2">$215.000đ</p><div class="flex items-center gap-2 mb-2"><span class="inline-flex items-center px-2 py-0.5 rounded-full bg-green-100 text-green-700 text-[10px] font-bold uppercase"><span class="w-1.5 h-1.5 rounded-full bg-green-600 mr-1"></span> Đang bán</span><span class="text-body-sm text-on-surface-variant">Tồn kho: 240</span></div></div></div><div class="overflow-x-auto mb-4"><table class="w-full text-center border-collapse border border-outline-variant rounded-lg overflow-hidden"><thead class="bg-surface-container-high text-label-md"><tr><th class="p-2 border border-outline-variant">Size</th><th class="p-2 border border-outline-variant">L</th><th class="p-2 border border-outline-variant">XL</th><th class="p-2 border border-outline-variant">2XL</th><th class="p-2 border border-outline-variant">3XL</th><th class="p-2 border border-outline-variant">4XL</th></tr></thead><tbody class="text-body-sm"><tr><td class="p-2 border border-outline-variant font-semibold">Tồn...</td><td class="p-2 border border-outline-variant">25</td><td class="p-2 border border-outline-variant">40</td><td class="p-2 border border-outline-variant">60</td><td class="p-2 border border-outline-variant">70</td><td class="p-2 border border-outline-variant">45</td></tr></tbody></table></div><div class="flex justify-end gap-4"><button class="text-on-surface-variant"><span class="material-symbols-outlined">edit</span></button><button class="text-on-surface-variant"><span class="material-symbols-outlined">block</span></button></div></div><div class="p-stack-md border-b border-outline-variant bg-surface-container-highest/10"><div class="flex gap-4 mb-4"><div class="w-32 h-32 rounded-lg overflow-hidden shrink-0 grayscale"><img class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBaQ9FsqymrB3PfIKFNUyTrQN8NG_nil1z8pSSKCCF6e3AYST0lOxRBhtHxGn_U1Nh6rq3ACIMjMtGpVnZ5j08WYDouDBna6Pi3unrBCprQPxsacjfpLcu8_e59cVNR5m8OWo-v2k22AMq8ZHlOJkNFyeahhvp93z341MyOiF7lltk2bG72Sq39Q0Ej64Ds2UvnkzJiOS6llQ9B7NeQIIu82Rz2LQYJGrq_Upolg3K4p2rY1XiLcQX5n9nulV6evYHYawbcuLSTxgM"/></div><div class="flex-1"><h3 class="font-headline-md text-[20px] leading-tight mb-1 text-on-surface-variant">Áo Croptop Năng Động</h3><p class="text-on-surface-variant font-semibold text-[18px] mb-2">$165.000đ</p><div class="flex items-center gap-2 mb-2"><span class="inline-flex items-center px-2 py-0.5 rounded-full bg-surface-variant text-on-surface-variant text-[10px] font-bold uppercase"><span class="material-symbols-outlined text-[12px] mr-1">visibility_off</span> Tạm ẩn</span><span class="text-body-sm text-on-surface-variant">Tồn kho: 95</span></div></div></div><div class="overflow-x-auto mb-4"><table class="w-full text-center border-collapse border border-outline-variant rounded-lg overflow-hidden opacity-60"><thead class="bg-surface-container-high text-label-md"><tr><th class="p-2 border border-outline-variant">Size</th><th class="p-2 border border-outline-variant">XL</th><th class="p-2 border border-outline-variant">2XL</th><th class="p-2 border border-outline-variant">3XL</th></tr></thead><tbody class="text-body-sm"><tr><td class="p-2 border border-outline-variant font-semibold">Tồn kho</td><td class="p-2 border border-outline-variant">15</td><td class="p-2 border border-outline-variant">30</td><td class="p-2 border border-outline-variant">50</td></tr></tbody></table></div><div class="flex justify-end gap-4"><button class="text-on-surface-variant"><span class="material-symbols-outlined">edit</span></button><button class="text-on-surface-variant"><span class="material-symbols-outlined">restore</span></button></div></div></div>
<!-- Pagination Footer -->
<div class="px-stack-lg py-stack-sm border-t border-outline-variant bg-surface-container-lowest flex items-center justify-between text-body-sm text-on-surface-variant">
<div>Showing 1 to 3 of 42 entries</div>
<div class="flex gap-1">
<button class="p-1 rounded hover:bg-surface-container transition-colors disabled:opacity-50" disabled="">
<span class="material-symbols-outlined text-[20px]">chevron_left</span>
</button>
<button class="p-1 rounded hover:bg-surface-container transition-colors">
<span class="material-symbols-outlined text-[20px]">chevron_right</span>
</button>
</div>
</div>
</div>
</div>
<!-- Floating Action Button (FAB) -->
<button class="fixed right-margin-x-mobile md:right-margin-x-desktop bottom-[88px] md:bottom-margin-x-desktop flex items-center gap-2 bg-primary text-on-primary px-4 py-3 rounded-xl shadow-lg hover:bg-on-primary-fixed-variant transition-colors z-40 active:scale-95 group border border-primary-fixed/20"><span class="material-symbols-outlined">add</span><span class="font-label-md text-label-md uppercase tracking-wider">THÊM SẢN PHẨM MỚI</span></button>
</main>
<!-- BottomNavBar (Mobile) -->
<nav class="md:hidden fixed bottom-0 left-0 w-full flex justify-around items-center px-4 py-2 bg-surface-container dark:bg-surface-container-highest text-primary dark:text-primary-container font-label-md text-label-md z-50 border-t border-outline-variant shadow-lg pb-[env(safe-area-inset-bottom)]"><a class="flex flex-col items-center justify-center text-on-surface-variant p-2" href="#"><span class="material-symbols-outlined">grid_view</span><span class="text-[10px] mt-1">Products</span></a><a class="flex flex-col items-center justify-center text-on-surface-variant p-2" href="#"><span class="material-symbols-outlined">local_shipping</span><span class="text-[10px] mt-1">Orders</span></a><a class="flex flex-col items-center justify-center text-on-surface-variant p-2" href="#"><span class="material-symbols-outlined">assessment</span><span class="text-[10px] mt-1">Reports</span></a><a class="flex flex-col items-center justify-center bg-primary-container/30 text-primary rounded-xl p-2 px-4" href="#"><span class="material-symbols-outlined">build</span><span class="text-[10px] mt-1 font-bold">Tools</span></a></nav>
</body></html>