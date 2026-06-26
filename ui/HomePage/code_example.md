<!DOCTYPE html><html lang="en"><head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>CurveFit - Homepage</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,600;0,700;1,400;1,600;1,700&amp;family=Inter:wght@400;500;600&amp;display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet">
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet">
<script id="tailwind-config">
        tailwind.config = {
          darkMode: "class",
          theme: {
            extend: {
              "colors": {
                      "on-primary": "#ffffff",
                      "primary-fixed": "#ffdbd0",
                      "on-error-container": "#93000a",
                      "inverse-surface": "#313030",
                      "primary-fixed-dim": "#ffb59d",
                      "background": "#fcf9f8",
                      "surface-container-highest": "#e5e2e1",
                      "surface-tint": "#914b34",
                      "surface-container-low": "#f6f3f2",
                      "tertiary-container": "#66a1a1",
                      "secondary-fixed-dim": "#c6c7c2",
                      "tertiary-fixed": "#b1eeed",
                      "secondary-fixed": "#e3e3de",
                      "outline": "#86736d",
                      "inverse-on-surface": "#f3f0ef",
                      "on-primary-fixed-variant": "#73341f",
                      "error-container": "#ffdad6",
                      "secondary-container": "#e0e0db",
                      "surface-variant": "#e5e2e1",
                      "primary-container": "#d48166",
                      "error": "#ba1a1a",
                      "outline-variant": "#d9c1bb",
                      "on-surface-variant": "#54433e",
                      "surface": "#fcf9f8",
                      "on-surface": "#1c1b1b",
                      "surface-dim": "#dcd9d9",
                      "secondary": "#5d5f5b",
                      "tertiary-fixed-dim": "#95d1d1",
                      "on-tertiary-fixed-variant": "#074f4f",
                      "on-primary-container": "#551d09",
                      "surface-bright": "#fcf9f8",
                      "primary": "#914b34",
                      "surface-container-high": "#eae7e7",
                      "surface-container-lowest": "#ffffff",
                      "on-tertiary": "#ffffff",
                      "inverse-primary": "#ffb59d",
                      "on-error": "#ffffff",
                      "on-secondary-fixed-variant": "#454744",
                      "on-tertiary-fixed": "#002020",
                      "on-secondary": "#ffffff",
                      "on-tertiary-container": "#003636",
                      "on-secondary-fixed": "#1a1c19",
                      "tertiary": "#2a6767",
                      "on-background": "#1c1b1b",
                      "surface-container": "#f0eded",
                      "on-secondary-container": "#62635f",
                      "on-primary-fixed": "#390b00"
              },
              "borderRadius": {
                      "DEFAULT": "0.25rem",
                      "lg": "0.5rem",
                      "xl": "0.75rem",
                      "full": "9999px"
              },
              "spacing": {
                      "gutter": "16px",
                      "container-padding-mobile": "20px",
                      "unit": "8px",
                      "container-padding-desktop": "64px",
                      "section-gap": "80px"
              },
              "fontFamily": {
                      "headline-sm": [
                              "Playfair Display"
                      ],
                      "body-sm": [
                              "Inter"
                      ],
                      "data-mono": [
                              "Inter"
                      ],
                      "display-lg": [
                              "Playfair Display"
                      ],
                      "body-md": [
                              "Inter"
                      ],
                      "display-lg-mobile": [
                              "Playfair Display"
                      ],
                      "headline-md": [
                              "Playfair Display"
                      ],
                      "body-lg": [
                              "Inter"
                      ],
                      "label-caps": [
                              "Inter"
                      ]
              },
              "fontSize": {
                      "headline-sm": [
                              "24px",
                              {
                                      "lineHeight": "32px",
                                      "fontWeight": "600"
                              }
                      ],
                      "body-sm": [
                              "14px",
                              {
                                      "lineHeight": "20px",
                                      "fontWeight": "400"
                              }
                      ],
                      "data-mono": [
                              "14px",
                              {
                                      "lineHeight": "20px",
                                      "letterSpacing": "-0.01em",
                                      "fontWeight": "500"
                              }
                      ],
                      "display-lg": [
                              "48px",
                              {
                                      "lineHeight": "56px",
                                      "letterSpacing": "-0.02em",
                                      "fontWeight": "700"
                              }
                      ],
                      "body-md": [
                              "16px",
                              {
                                      "lineHeight": "24px",
                                      "fontWeight": "400"
                              }
                      ],
                      "display-lg-mobile": [
                              "36px",
                              {
                                      "lineHeight": "44px",
                                      "letterSpacing": "-0.01em",
                                      "fontWeight": "700"
                              }
                      ],
                      "headline-md": [
                              "32px",
                              {
                                      "lineHeight": "40px",
                                      "fontWeight": "600"
                              }
                      ],
                      "body-lg": [
                              "18px",
                              {
                                      "lineHeight": "28px",
                                      "fontWeight": "400"
                              }
                      ],
                      "label-caps": [
                              "12px",
                              {
                                      "lineHeight": "16px",
                                      "letterSpacing": "0.1em",
                                      "fontWeight": "600"
                              }
                      ]
              }
      },
          },
        }
      </script>
<style>
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .material-symbols-outlined.fill {
            font-variation-settings: 'FILL' 1, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
    </style>
<style>
    body {
      min-height: max(884px, 100dvh);
    }
  </style>
</head>
<body class="bg-background text-on-background font-body-md min-h-screen pb-24 md:pb-0">
<!-- TopAppBar -->
<header class="w-full top-0 sticky bg-surface dark:bg-surface text-primary dark:text-primary-fixed-dim font-headline-sm text-headline-sm bg-surface-container-low dark:bg-surface-container flat no shadows z-40">
<div class="flex justify-between items-center px-gutter h-16 w-full">
<button class="text-on-surface-variant dark:text-on-surface-variant hover:opacity-80 transition-opacity scale-95 active:duration-150">
<span class="material-symbols-outlined">menu</span>
</button>
<div class="font-headline-md text-headline-md italic tracking-tighter text-primary dark:text-primary-fixed-dim">
                CurveFit
            </div><div class="w-full text-center font-body-sm text-on-surface-variant mt-1">Xin chào, <span class="font-medium">Minh</span></div>
<button class="text-on-surface-variant dark:text-on-surface-variant hover:opacity-80 transition-opacity scale-95 active:duration-150">
<span class="material-symbols-outlined">shopping_bag</span>
</button>
</div>
</header>
<main class="max-w-7xl mx-auto md:px-container-padding-desktop">
<!-- Hero Section -->
<section class="relative w-full h-[530px] md:h-[707px] overflow-hidden md:mt-unit md:rounded-xl">
<div class="absolute inset-0 bg-cover bg-center" data-alt="A diverse group of plus-size women laughing and posing confidently together in stylish, form-fitting activewear and casual chic clothing. The setting is a bright, modern studio with natural sunlight streaming in, creating a high-end, editorial fashion aesthetic. The color palette features warm terracottas, deep teals, and soft creams, conveying a body-positive and empowering mood." style="background-image: url('https://lh3.googleusercontent.com/aida-public/AB6AXuC9UvbpR3xwggdXcB9bfdaRtZosVjRu4ajXEHxIhhKKb1x0NT7NBt8jnlgXNUwlrNN01xMpbh3jhskwZLrQVDkAcw851VaNBcFz8Qr3zhgnlU2TLxDR0llGonJvmS1KLVrLd-pTg8LoM5GQ9TJ_UPUieONZjU9BPd_W27BGuip_emlS9xbO091kKlq0Jr7CAWjhVjWVmm7PTmA_wUPdB3MfkqJOMRnclQE-3GuR8OB60PD0NId6Yu2Iyk5Z5WDNheFR54KzsnLyMtQ')"></div>
<div class="absolute inset-0 bg-gradient-to-t from-black/60 to-transparent"></div>
<div class="absolute bottom-0 left-0 p-container-padding-mobile md:p-container-padding-desktop w-full text-on-primary">
<h1 class="font-display-lg-mobile md:font-display-lg text-display-lg-mobile md:text-display-lg mb-unit">Tôn vinh mọi đường cong</h1>
<p class="font-body-lg text-body-lg mb-gutter max-w-md">Sự vừa vặn chính xác kết hợp với phong cách cao cấp. Khám phá thời trang được thiết kế riêng cho vóc dáng của bạn với công nghệ Smart Size.</p>
<button class="bg-primary text-on-primary px-6 py-3 rounded-[16px] font-label-caps text-label-caps hover:bg-primary-container transition-colors">Mua ngay bộ sưu tập</button>
</div>
</section>
<!-- Categories -->
<section class="py-section-gap px-container-padding-mobile md:px-0">
<h2 class="font-headline-md text-headline-md mb-gutter text-center">Mua sắm theo danh mục</h2>
<div class="flex flex-nowrap overflow-x-auto gap-gutter pb-unit md:justify-center no-scrollbar">
<div class="flex flex-col items-center flex-shrink-0 cursor-pointer group">
<div class="w-24 h-24 md:w-32 md:h-32 rounded-full overflow-hidden bg-surface-container-high mb-unit group-hover:shadow-[0_10px_30px_rgba(212,129,102,0.15)] transition-shadow">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="A close-up fashion editorial shot of a beautifully tailored, breathable linen blouse in a soft terracotta color. The lighting is bright and airy, highlighting the texture of the fabric. High-end minimal background." src="https://lh3.googleusercontent.com/aida-public/AB6AXuBMZLI06G_OCh61ngNq_ALPoHiu_X72eXP8kfMxxrhn1ScyyEZB6LEVoZWYS6CSxeB-jCRCg2ql6k6e2Jn2WWJEQtIl-vDCga2fpOP5glDB3YQtjQ-OPAu7AtaU7js8LNtDWnQKdjQybeG2vWkWSLZRiIsn3HnYK7009ZoKA80Jx1G33XGXnny75mdsUPSR8Y12EVx_CAdW2jdNz_GsPEOt1rfxEb5ry51nwe_vph_wJUSu_waRGl9jsAdZgHymeUcB9yYapbKSQ2A">
</div>
<span class="font-label-caps text-label-caps text-on-surface">Áo</span>
</div>
<div class="flex flex-col items-center flex-shrink-0 cursor-pointer group">
<div class="w-24 h-24 md:w-32 md:h-32 rounded-full overflow-hidden bg-surface-container-high mb-unit group-hover:shadow-[0_10px_30px_rgba(212,129,102,0.15)] transition-shadow">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="A stylish, confident woman wearing deep teal tailored trousers that fit perfectly around the hips and waist. The shot focuses on the lower half, set against a pristine, light beige architectural backdrop. Editorial lighting." src="https://lh3.googleusercontent.com/aida-public/AB6AXuB2_VzZQCBOW-ChrP7vK1_npcR7eMWiNIdGJXWL04-BECwg34k2uLE1qzgsOB4SrJoIva3PzKb1LXxKFoEzOF__kSMZXaqUda9aEmOx4ButzysPlzeA8FSv4ImC7AYbLPLWXLQUY8eeffOofcCquqbbYRzg2GJIVFGUxK2KRl_1uSrWSAJ0wn51bR9400lNCZzZCnMaMpEaskxahBhhPt6hef7l-Eoxw8_jQdUnza5Vuz06VSqYVDqy5Q_krx53rCt5oBFEAsLovLY">
</div>
<span class="font-label-caps text-label-caps text-on-surface">Quần</span>
</div>
<div class="flex flex-col items-center flex-shrink-0 cursor-pointer group">
<div class="w-24 h-24 md:w-32 md:h-32 rounded-full overflow-hidden bg-surface-container-high mb-unit group-hover:shadow-[0_10px_30px_rgba(212,129,102,0.15)] transition-shadow">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="An elegant, flowing wrap dress in a rich terracotta shade, worn by a curvy model. The dress drapes beautifully, capturing movement in a bright, modern studio with soft, diffused sunlight. High-fashion aesthetic." src="https://lh3.googleusercontent.com/aida-public/AB6AXuCh0s84Rf7hG9Ls9i3B7EayN2kpRNLJDyvoKDZiHFf-G4v8qQo3KCRRytLYxwDzNcf09CHyM-uVp0gMN-E0L2jUQnEZUUU3pHuPSOzlMwjXbLTw4j--ZOh2fISYX3BXl2aNXEU8jhUlEh8jW4DoUYvuEymbCr54vNg698Aj645G0M4kTYPN1AdRZjOc5yHc19qzfxSJc4Z3Z444DHnbIMCwXR3gghs82ZnJ5mYlvammsmfhxscs9dg4svvojDPRVVnpa0AbgBZwplE">
</div>
<span class="font-label-caps text-label-caps text-on-surface">Váy</span>
</div>
<div class="flex flex-col items-center flex-shrink-0 cursor-pointer group">
<div class="w-24 h-24 md:w-32 md:h-32 rounded-full overflow-hidden bg-surface-container-high mb-unit group-hover:shadow-[0_10px_30px_rgba(212,129,102,0.15)] transition-shadow">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="High-performance, size-inclusive activewear featuring matching deep teal leggings and a supportive sports bra. The model is mid-stretch in a clean, minimalist workout space with soft cream walls and natural light." src="https://lh3.googleusercontent.com/aida-public/AB6AXuD7I04giMz1iUX1sgbXTcONxxBLXnFnduXHfTUweXrDmh0Z2I3r0gmC8v31-Wd8mtVbwg0XcWjC5tivsoaDah4d_2VV0YuPXrpyYRLNO-KQq7pG5TqPgHt8kep0uStLsMlh_-Zmr9MXGLFuYfeGv_pp1JNS71ribDGb8EEhUP-mWeXU0wgD2lM1IeMwBe0uBFJPF5pIbp_Vx464BhkBmBQxeGcirejj9Fa3r01K7_UaKjyjkDi2-BBY_v86n02uRt5rnvOHJeihrvQ">
</div>
<span class="font-label-caps text-label-caps text-on-surface">Activewear</span>
</div>
</div>
</section>
<!-- Recommended Section -->
<section class="py-section-gap px-container-padding-mobile md:px-0 bg-surface-container-low md:rounded-xl mb-section-gap">
<div class="flex justify-between items-end mb-gutter md:px-gutter">
<div>
<h2 class="font-headline-md text-headline-md">Gợi ý cho bạn</h2>
<p class="font-body-sm text-body-sm text-on-surface-variant mt-1">Dựa trên hồ sơ Smart Size của bạn</p>
</div>
<button class="hidden md:block font-label-caps text-label-caps text-primary hover:text-primary-container transition-colors">View All</button>
</div>
<div class="grid grid-cols-2 md:grid-cols-4 gap-4 md:gap-gutter md:px-gutter">
<!-- Product Card 1 -->
<div class="group cursor-pointer"><div class="relative w-full aspect-[3/4] bg-surface-container-high rounded-lg overflow-hidden mb-unit"><img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" src="https://lh3.googleusercontent.com/aida-public/AB6AXuDCVzSeBMYa50QNKiznIZhJrATLjbggQrwQwGDMm8KKTTmlVAy5c9wHz10e3CdTyagti-Lut4AANmyM6QP2iHSvaKjl0CaRhO1p2EdenYFBMQf0FvBueKOeBuywvLCXdsYBlViExshZDRxMuh3QOiZRFOL3vN8tk1oQO7bgjNoFtQ3gGejEjijj-__Z__xDF1nlTRskdFiMKZRc0aqUhSX-clX63CoaCNtsw_JYt9PB3KO3P6KH1RTR6CBxcn8udJ5k9OpO4c-9ahU"><div class="absolute top-2 left-2 bg-tertiary text-on-tertiary font-label-caps text-[10px] px-2 py-1 rounded-full flex items-center gap-1 shadow-sm"><span class="material-symbols-outlined text-[12px]">check_circle</span> 98% Match</div></div><div class="flex gap-1 mb-unit overflow-x-auto no-scrollbar"><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">2XL</span><span class="px-2 py-1 bg-primary text-on-primary rounded text-[10px] relative">3XL<span class="absolute -top-1 -right-1 text-[8px] material-symbols-outlined fill">check_circle</span></span><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">4XL</span><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">5XL</span></div><p class="text-[11px] text-on-surface-variant mb-1">98% Match. Gợi ý: 3XL</p><p class="font-data-mono text-data-mono text-on-surface mb-2">$145.00</p><button class="w-full bg-primary-container text-on-primary-container py-2 rounded-lg font-label-caps text-[12px] mb-1">Thêm vào giỏ</button><p class="text-[10px] text-on-surface-variant text-center">Tồn kho: 2XL(2), 3XL(1)</p></div>
<!-- Product Card 2 -->
<div class="group cursor-pointer"><div class="relative w-full aspect-[3/4] bg-surface-container-high rounded-lg overflow-hidden mb-unit"><img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" src="https://lh3.googleusercontent.com/aida-public/AB6AXuD_D6_xzJ3mnPQzlNS4YN-usYxZBNttMzWk-zNTYUlQLTpgXctL2_yZGkmlgI5XmUY7DLVDmwdfEAlR9RBo3KnoYmVz7nOrFj_k_XTksIPTKxoEdVwgqqt-oCLdSnpLWh5o-6HMUxpANskqG1uhBuyGnAqsYEXsEVkMj_EKP0y_0xavaTeLW_OoOZIfE5TrvP9mXPiax7MAAetpkp4ZdlVkkl9S15-bSyaABkyq_17hXqmkHmyINFWwVo8q1tTvU2n3JO3mZii9nWY"><div class="absolute top-2 left-2 bg-tertiary text-on-tertiary font-label-caps text-[10px] px-2 py-1 rounded-full flex items-center gap-1 shadow-sm"><span class="material-symbols-outlined text-[12px]">check_circle</span> 95% Match</div></div><div class="flex gap-1 mb-unit overflow-x-auto no-scrollbar"><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">2XL</span><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">3XL</span><span class="px-2 py-1 bg-primary text-on-primary rounded text-[10px] relative">4XL<span class="absolute -top-1 -right-1 text-[8px] material-symbols-outlined fill">check_circle</span></span><span class="px-2 py-1 border border-outline-variant rounded text-[10px]">5XL</span></div><p class="text-[11px] text-on-surface-variant mb-1">95% Match. Gợi ý: 4XL</p><p class="font-data-mono text-data-mono text-on-surface mb-2">$98.00</p><button class="w-full bg-primary-container text-on-primary-container py-2 rounded-lg font-label-caps text-[12px] mb-1">Thêm vào giỏ</button><p class="text-[10px] text-on-surface-variant text-center">Tồn kho: 3XL(4), 4XL(3)</p></div>
<!-- Product Card 3 -->
<div class="group cursor-pointer hidden md:block">
<div class="relative w-full aspect-[3/4] bg-surface-container-high rounded-lg overflow-hidden mb-unit">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="A sleek, deep teal midi dress with a subtle side slit, hugging the curves perfectly. The model looks radiant in a bright, editorial-style studio with a minimalist aesthetic and soft shadow play." src="https://lh3.googleusercontent.com/aida-public/AB6AXuA2ZaS_LVSxYnqjC1GywdLdS7Uj_UrtI1ETr4Sa6UZInYMBZlcyYdh8X2pGowhTZlWDM3SQdgjJZ3_fHbFUqUPmPCax1jXQ0yKj_jq9AosSFlcbGON0mMptG80DYwC5gj8tpmFXONoypTZPPf68CwJSFx8GNRlHQPAUUvh3G3MXwLMNyMU4Ei_XavU4azdqu0HEgEe9CPVYaE9o918lMnCq_lvWQcSC-H9KXwlAbo6JSGUh83X4JMAFB7HodwisCt9bny_RvtCLBKU">
<div class="absolute top-2 right-2 bg-tertiary text-on-tertiary font-label-caps text-[10px] px-2 py-1 rounded-full flex items-center gap-1 shadow-sm">
<span class="material-symbols-outlined text-[12px]">check_circle</span> 92% Match
                        </div>
</div>
<h3 class="font-body-md text-body-md font-medium text-on-surface truncate">Contour Midi Dress</h3>
<p class="font-data-mono text-data-mono text-on-surface-variant">$120.00</p>
</div>
<!-- Product Card 4 -->
<div class="group cursor-pointer hidden md:block">
<div class="relative w-full aspect-[3/4] bg-surface-container-high rounded-lg overflow-hidden mb-unit">
<img class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-500" data-alt="A crisp, white organic cotton button-down shirt styled effortlessly on a plus-size model. The fit is relaxed yet tailored. The lighting is bright and optimistic, emphasizing the premium quality of the garment." src="https://lh3.googleusercontent.com/aida-public/AB6AXuBKhgt9Fi5aFPowPr6j3dU0RN9DNyWaCWgrOnoRix_IM-my8Qb_DhgHrTLqTja_f0GnMsNFy2n6HmQXtwUnRCsKyRBfBrlJuhFcQC7ng4zbLUu0-uW2dnN4V0a6s9FtUaxHP4EYzXFM_Ur32mImpROFSzwaDZWLYFbxX71w65vy4JCyJ-xFwHYUBIk3NeBjsDRBBmVI1zd9Q2kYwmwb9i3tjaAMC7Q43zSb4Nrc27b3XPHUrrJyiWqGfaDnjyWE8uwWjn9gfqJzXzU">
<div class="absolute top-2 right-2 bg-tertiary text-on-tertiary font-label-caps text-[10px] px-2 py-1 rounded-full flex items-center gap-1 shadow-sm">
<span class="material-symbols-outlined text-[12px]">check_circle</span> 89% Match
                        </div>
</div>
<h3 class="font-body-md text-body-md font-medium text-on-surface truncate">Signature Poplin Shirt</h3>
<p class="font-data-mono text-data-mono text-on-surface-variant">$85.00</p>
</div>
</div>
</section>
<section class="px-container-padding-mobile mb-section-gap"><div class="bg-surface-container-high rounded-xl p-4 flex items-center justify-between gap-4"><div class="flex items-center gap-4"><div class="w-16 h-16 bg-surface rounded-lg flex items-center justify-center overflow-hidden"><img class="w-full h-full object-cover" src="https://lh3.googleusercontent.com/aida-public/AB6AXuC9UvbpR3xwggdXcB9bfdaRtZosVjRu4ajXEHxIhhKKb1x0NT7NBt8jnlgXNUwlrNN01xMpbh3jhskwZLrQVDkAcw851VaNBcFz8Qr3zhgnlU2TLxDR0llGonJvmS1KLVrLd-pTg8LoM5GQ9TJ_UPUieONZjU9BPd_W27BGuip_emlS9xbO091kKlq0Jr7CAWjhVjWVmm7PTmA_wUPdB3MfkqJOMRnclQE-3GuR8OB60PD0NId6Yu2Iyk5Z5WDNheFR54KzsnLyMtQ"></div><div><h3 class="font-headline-sm text-[18px]">Tạo hồ sơ Smart Size</h3><button class="mt-2 bg-primary text-on-primary px-6 py-2 rounded-full font-label-caps text-[12px] flex items-center gap-2">Nhập số đo <span class="material-symbols-outlined text-[16px]">arrow_forward</span></button></div></div></div></section></main>
<!-- BottomNavBar -->
<nav class="md:hidden fixed bottom-0 w-full z-50 rounded-t-xl bg-surface dark:bg-surface shadow-[0_-4px_20px_rgba(212,129,102,0.05)] text-primary dark:text-primary-fixed-dim font-label-caps text-label-caps shadow-lg">
<div class="fixed bottom-0 left-0 w-full z-50 flex justify-around items-center px-4 py-2 pb-safe bg-surface dark:bg-surface">
<button class="flex flex-col items-center justify-center text-primary dark:text-primary-fixed-dim bg-primary-fixed dark:bg-on-primary-fixed-variant rounded-full px-4 py-1 transition-all duration-300 ease-in-out">
<span class="material-symbols-outlined fill">storefront</span>
<span>Shop</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant dark:text-on-surface-variant opacity-70 hover:text-primary dark:hover:text-primary-fixed-dim transition-all duration-300 ease-in-out">
<span class="material-symbols-outlined">straighten</span>
<span>Fit Check</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant dark:text-on-surface-variant opacity-70 hover:text-primary dark:hover:text-primary-fixed-dim transition-all duration-300 ease-in-out">
<span class="material-symbols-outlined">shopping_cart</span>
<span>Cart</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant dark:text-on-surface-variant opacity-70 hover:text-primary dark:hover:text-primary-fixed-dim transition-all duration-300 ease-in-out">
<span class="material-symbols-outlined">package_2</span>
<span>Orders</span>
</button>
<button class="flex flex-col items-center justify-center text-on-surface-variant dark:text-on-surface-variant opacity-70 hover:text-primary dark:hover:text-primary-fixed-dim transition-all duration-300 ease-in-out">
<span class="material-symbols-outlined">person</span>
<span>Profile</span>
</button>
</div>
</nav>
</body></html>