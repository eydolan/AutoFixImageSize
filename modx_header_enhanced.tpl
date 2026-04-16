<!DOCTYPE html>
<html lang="en-US" prefix="og: https://ogp.me/ns#">
<head>
    <base href="[[++site_url]]" />
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="robots" content="index,follow,max-image-preview:large,max-snippet:-1,max-video-preview:-1" />
    <meta name="googlebot" content="index,follow,max-image-preview:large,max-snippet:-1,max-video-preview:-1" />
    <meta name="bingbot" content="index,follow,max-image-preview:large,max-snippet:-1,max-video-preview:-1" />
    <meta name="author" content="[[++site_name]]" />
    <meta name="generator" content="MODX" />
    <meta name="msapplication-TileImage" content="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=270&zc=0`]]" />
    <meta name="description" content="[[*description:default=`[[*introtext]]`:stripTags:ellipsis=`160`]]" />

    <meta property="og:locale" content="en_US" />
    <meta property="og:type" content="website" />
    <meta property="og:title" content="[[*longtitle:default=`[[*pagetitle]]`]] | [[++site_name]]" />
    <meta property="og:description" content="[[*description:default=`[[*introtext]]`:stripTags:ellipsis=`200`]]" />
    <meta property="og:url" content="[[~[[*id]]? &scheme=`full`]]" />
    <meta property="og:site_name" content="[[++site_name]]" />
    <meta property="article:section" content="core-feature" />
    <meta property="article:published_time" content="[[*publishedon:strtotime:date=`%Y-%m-%dT%H:%M:%S%z`]]" />
    <meta property="article:modified_time" content="[[*editedon:default=`[[*publishedon]]`:strtotime:date=`%Y-%m-%dT%H:%M:%S%z`]]" />
    <meta property="og:image" content="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=1200&h=630&zc=1`]]" />
    <meta property="og:image:type" content="image/png" />
    <meta property="og:image:alt" content="[[++site_name]] logo" />
    <meta property="og:image:width" content="1200" />
    <meta property="og:image:height" content="630" />

    <meta name="twitter:card" content="summary_large_image" />
    <meta name="twitter:title" content="[[*longtitle:default=`[[*pagetitle]]`]] | [[++site_name]]" />
    <meta name="twitter:description" content="[[*description:default=`[[*introtext]]`:stripTags:ellipsis=`200`]]" />
    <meta name="twitter:image" content="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=1200&h=630&zc=1`]]" />

    <title>[[*longtitle:default=`[[*pagetitle]]`]] | [[++site_name]]</title>
    <link rel="canonical" href="[[~[[*id]]? &scheme=`full`]]" />

    <!-- Helps LLM crawlers and indexers discover canonical page assets -->
    <link rel="alternate" type="application/rss+xml" title="[[++site_name]] RSS" href="[[++site_url]]feed.xml" />

    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "Organization",
      "name": "[[++site_name]]",
      "url": "[[++site_url]]",
      "logo": "[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=512&h=512&zc=1`]]"
    }
    </script>
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "WebSite",
      "name": "[[++site_name]]",
      "url": "[[++site_url]]",
      "inLanguage": "en-US",
      "publisher": {
        "@type": "Organization",
        "name": "[[++site_name]]"
      }
    }
    </script>
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "WebPage",
      "name": "[[*longtitle:default=`[[*pagetitle]]`]]",
      "headline": "[[*pagetitle]]",
      "url": "[[~[[*id]]? &scheme=`full`]]",
      "description": "[[*description:default=`[[*introtext]]`:stripTags:ellipsis=`200`]]",
      "datePublished": "[[*publishedon:strtotime:date=`%Y-%m-%dT%H:%M:%S%z`]]",
      "dateModified": "[[*editedon:default=`[[*publishedon]]`:strtotime:date=`%Y-%m-%dT%H:%M:%S%z`]]",
      "isPartOf": {
        "@type": "WebSite",
        "name": "[[++site_name]]",
        "url": "[[++site_url]]"
      }
    }
    </script>

    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Roboto%3A700%7COpen+Sans%3A400%2C700&amp;subset=latin&amp;display=swap" type="text/css" media="all" />

    <link rel="stylesheet" href="/site_content/css/owl.theme.css" type="text/css" />
    <link rel="stylesheet" href="/site_content/css/storelocator.css" type="text/css" />
    <link rel="stylesheet" href="/site_content/css/style.css" type="text/css" />
    <link rel="stylesheet" href="/site_content/css/style-alt1.css" type="text/css" />
    <link rel="stylesheet" href="/site_content/css/featherlight.css" type="text/css" />
    <link rel="stylesheet" href="/site_content/css/owl.carousel.css" type="text/css" />

    <link rel="icon" href="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=32&zc=0`]]" sizes="32x32" />
    <link rel="icon" href="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=192&zc=0`]]" sizes="192x192" />
    <link rel="apple-touch-icon" href="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=180&zc=0`]]" />
    <link rel="apple-touch-icon-precomposed" href="[[thumb3x? &input=`[[++assets_url]]images/logoequalalpha.png` &options=`w=180&zc=0`]]" />
</head>
<body>
    <div class="boxed-container">
        <header>
            <div class="top">
                <div class="container top__container">
                    <div class="top__tagline">
                        [[++site_name]] - [[#1.description]]
                    </div>
                </div>
            </div>
            <div class="header">
                <div class="container">
                    <div class="header__logo">
                        <a href="[[~[[++site_start]]]]">
                            <img src="[[thumb3x? &input=`[[++assets_url]]images/logo.png` &options=`w=120&zc=0`]]" alt="[[++site_name]]" class="img-fluid" width="120" fetchpriority="high" decoding="async" />
                        </a>
                    </div>
                    <button class="btn btn-primary header__navbar-toggler hidden-lg-up" type="button" data-toggle="collapse" data-target="#structurepress-main-navigation">
                        <i class="fa fa-bars hamburger"></i>
                        <span>MENU</span>
                    </button>
                    <nav class="header__navigation collapse navbar-toggleable-md" id="structurepress-main-navigation" aria-label="Main Menu">
                        [[!pdoMenu?
                            &parents=`0`
                            &level=`2`
                            &outerTpl=`topNavOuterTpl`
                            &rowTpl=`topNavRowTpl`
                            &innerTpl=`topNavInnerTpl`
                            &innerRowTpl=`topNavInnerRowTpl`
                            &parentClass=`menu-item-has-children`
                            &hereClass=`current-menu-item`
                        ]]
                    </nav>
                    <div class="jumbotron__widgets hidden-lg-up">
                        <div class="widget">
                            <div class="icon-box">
                                <i class="fa fa-phone"></i>
                                <div class="icon-box__text">
                                    <h4 class="icon-box__title">Phone number:</h4>
                                    <span class="icon-box__subtitle">[[#8.phone]]</span>
                                </div>
                            </div>
                        </div>
                        <div class="widget">
                            <div class="icon-box">
                                <i class="fa fa-location"></i>
                                <div class="icon-box__text">
                                    <h4 class="icon-box__title">Address:</h4>
                                    <span class="icon-box__subtitle">[[#8.address]]</span>
                                </div>
                            </div>
                        </div>
                        <div class="widget">
                            <div class="icon-box">
                                <i class="fa fa-envelope-o"></i>
                                <div class="icon-box__text">
                                    <h4 class="icon-box__title">E-mail address:</h4>
                                    <span class="icon-box__subtitle">[[#8.email]]</span>
                                </div>
                            </div>
                        </div>
                        <div class="widget">
                            [[#10.published:is=`1`:then=`
                                <a class="social-icons__link" href="[[~10]]" target="_blank" rel="noopener noreferrer">
                                    <i class="fa fa-facebook-square"></i>
                                </a>
                            `]]
                            [[#11.published:is=`1`:then=`
                                <a class="social-icons__link" href="[[~11]]" target="_blank" rel="noopener noreferrer">
                                    <i class="fa fa-twitter-square"></i>
                                </a>
                            `]]
                            [[#12.published:is=`1`:then=`
                                <a class="social-icons__link" href="[[~12]]" target="_blank" rel="noopener noreferrer">
                                    <i class="fa fa-linkedin-square"></i>
                                </a>
                            `]]
                        </div>
                    </div>
                    <div class="header__featured-link">
                        <a class="btn btn-primary" target="_blank" rel="noopener noreferrer" href="[[~45]]">[[#45.pagetitle]]</a>
                    </div>
                </div>
            </div>
        </header>
