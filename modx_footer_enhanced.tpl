<footer role="contentinfo">
    <div class="footer-top">
        <div class="container">
            <div class="row">
                <div class="col-xs-12 col-md-3">
                    <div class="widget">
                        <a href="[[++site_url]]" aria-label="[[++site_name]] home">
                            <img src="[[!Thumb3x? &input=`[[++assets_url]]images/logo.png` &options=`w=120&zc=0`]]" alt="[[++site_name]] logo" />
                        </a>
                        <br /><br />
                        <p>[[#1.longtitle]]<br />[[#1.description]]</p>
                    </div>
                </div>
                <div class="col-xs-12 col-md-3">
                    <div class="widget widget_nav_menu">
                        <h2 class="footer-top__headings">MENU</h2>
                        <nav aria-label="Footer primary menu">
                            [[!pdoMenu?
                                &parents=`0`
                                &level=`1`
                                &outerTpl=`footerNavOuterTpl`
                                &rowTpl=`footerNavRowTpl`
                            ]]
                        </nav>
                    </div>
                </div>

                <div class="col-xs-12 col-md-3">
                    <div class="widget widget_nav_menu">
                        <h2 class="footer-top__headings">[[#5.pagetitle]]</h2>
                        <nav aria-label="Footer secondary menu">
                            [[!pdoMenu?
                                &parents=`5`
                                &level=`1`
                                &outerTpl=`footerNavOuterTpl`
                                &rowTpl=`footerNavRowTpl`
                            ]]
                        </nav>
                    </div>
                </div>
                <div class="col-xs-12 col-md-3">
                    <div class="widget">
                        <h2 class="footer-top__headings">[[#8.menutitle]]</h2>
                        <address>
                            <span class="icon-container">
                                <span class="fa fa-map-marker" aria-hidden="true"></span>
                            </span>
                            [[#8.address]]<br />
                            <span class="icon-container">
                                <span class="fa fa-phone" aria-hidden="true"></span>
                            </span>
                            <a href="tel:[[#8.phone]]">[[#8.phone]]</a><br />
                            <span class="icon-container">
                                <span class="fa fa-envelope" aria-hidden="true"></span>
                            </span>
                            <a href="mailto:[[#8.email]]">[[#8.email]]</a><br />
                            <span class="icon-container">
                                <span class="fa fa-globe" aria-hidden="true"></span>
                            </span>
                            <a href="[[++site_url]]">[[++site_url]]</a>
                        </address>
                        <p aria-label="Social links">
                            [[#10.published:is=`1`:then=`
                            <a class="icon-container" href="[[~10]]" target="_blank" rel="noopener noreferrer" aria-label="Facebook">
                                <span class="fa fa-facebook-square" aria-hidden="true"></span>
                            </a>
                            `]]
                            [[#11.published:is=`1`:then=`
                            <a class="icon-container" href="[[~11]]" target="_blank" rel="noopener noreferrer" aria-label="X / Twitter">
                                <span class="fa fa-twitter-square" aria-hidden="true"></span>
                            </a>
                            `]]
                            [[#12.published:is=`1`:then=`
                            <a class="icon-container" href="[[~12]]" target="_blank" rel="noopener noreferrer" aria-label="LinkedIn">
                                <span class="fa fa-linkedin-square" aria-hidden="true"></span>
                            </a>
                            `]]
                        </p>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <div class="footer-bottom">
        <div class="container">
            <div class="footer-bottom__left">
                <a href="[[++site_url]]">[[++site_name]]</a>
            </div>
            <div class="footer-bottom__right"></div>
        </div>
    </div>
</footer>
</div>

<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  "name": "[[++site_name]]",
  "url": "[[++site_url]]",
  "description": "[[#1.description:stripTags:ellipsis=`200`]]",
  "telephone": "[[#8.phone]]",
  "email": "[[#8.email]]",
  "address": {
    "@type": "PostalAddress",
    "streetAddress": "[[#8.address:stripTags]]"
  },
  "sameAs": [
    "[[~10? &scheme=`full`]]",
    "[[~11? &scheme=`full`]]",
    "[[~12? &scheme=`full`]]"
  ]
}
</script>

<script src="https://maps.googleapis.com/maps/api/js?key=[[++google_maps_api_key]]&libraries=places" defer></script>
<script>
const mapMarkers = [
    {
        id: "1",
        title: "[[++site_name]]",
        address: "[[#8.address]]"
    }
];
const latslangz = "34.040345, -84.329793";
const zoomsz = 16;
const thetitle = "[[++site_name]]";
const theaddress = "[[#8.address]]";
</script>

[[-+MinifyX.javascript]]

<script src="/site_content/js/jquery.js" defer></script>
<script src="/site_content/js/modernizr.custom.24530.js" defer></script>
<script src="/site_content/js/underscore.min.js?ver=1.6.0" defer></script>
<script src="/site_content/js/featherlight.js" defer></script>
<script src="/site_content/js/main.min.js?ver=1.1.0-3-g4c75ad2" defer></script>
<script src="/site_content/js/validator.js" defer></script>
<script src="/site_content/js/SimpleMap.js" defer></script>
<script src="/site_content/js/handlebars.min.js" defer></script>
<script src="/site_content/js/jquery.storelocator.js" defer></script>
<script src="/site_content/js/owl.carousel.min.js" defer></script>
<script src="/site_content/js/custom.js" defer></script>

<script>
jQuery(function() {
    if (!jQuery("#bh-sl-map-container").length) {
        return;
    }

    jQuery("#bh-sl-map-container").storeLocator({
        defaultLoc: true,
        defaultLat: 34.0404004,
        defaultLng: -84.3319739,
        slideMap: false,
        fullMapStart: true,
        distanceAlert: 2000,
        dataLocation: "[[~39]]",
        storeLimit: 1000,
        mapSettings: {
            zoom: 4,
            mapTypeId: google.maps.MapTypeId.ROADMAP,
            scrollwheel: false,
            draggable: true
        }
    });
});
</script>
[[*id:is=`45`:then=`
<script>
(function(d) {
  var iframe = d.body.appendChild(d.createElement("iframe")),
  doc = iframe.contentWindow.document;

  iframe.style.cssText = "position:absolute;width:200px;height:100px;left:0;";

  doc.open().write("<body onload=\\"" +
  "var d = document;d.getElementsByTagName('head')[0]." +
  "appendChild(d.createElement('script')).src" +
  "='/path/to/file'\\">");

  doc.close();
})(document);
</script>
`]]
</body>
</html>
