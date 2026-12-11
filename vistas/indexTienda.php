<?php
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');
header('Pragma: no-cache');
?>
<!DOCTYPE html>
<html lang="es" data-type="product" data-radius="soft" data-buttons="solid" data-motion>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>coffeetime | Café y accesorios para casa</title>
    <meta name="description" content="Elegí café en grano, molido, cápsulas y métodos de preparación. Comprá en línea y coordinamos pago y entrega.">
    <meta name="site-kind" content="other">
    <meta name="page-type" content="product">
    <meta property="og:type" content="website">
    <meta property="og:locale" content="es_AR">
    <meta property="og:title" content="coffeetime | Café y accesorios para casa">
    <meta property="og:description" content="Café en grano, molido, cápsulas y métodos para preparar en casa.">
    <meta name="theme-color" content="#f7f6f3">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Geist:wght@400..700&family=Instrument+Serif:ital@0;1&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="../public2/styles.css?v=<?php echo @filemtime(__DIR__ . '/../public2/styles.css'); ?>">
    <link rel="stylesheet" href="../public2/storefront.css?v=<?php echo @filemtime(__DIR__ . '/../public2/storefront.css'); ?>">
    <link rel="stylesheet" href="../public2/storefront-identity.css?v=<?php echo @filemtime(__DIR__ . '/../public2/storefront-identity.css'); ?>">
    <link rel="stylesheet" href="../public2/motion/motion.css">
    <script>document.documentElement.classList.add('m-enter');setTimeout(()=>document.documentElement.classList.add('m-enter-done'),700)</script>
    <script src="../public/plugins/jQuery/jQuery-2.1.4.min.js"></script>
</head>
<body>
    <!-- Product identity: Apple-inspired minimalism, warmed with coffee tones; Geist + Instrument Serif; original illustration; solid rounded buttons; word-highlight moment. -->
    <a class="skip-link" href="#catalogo">Saltar al catálogo</a>
    <header class="site-header" id="top">
        <div class="header-inner">
            <a class="brand" href="indexTienda.php">
                <span class="brand-mark" aria-hidden="true"><svg viewBox="0 0 48 48"><path d="M9 19h23v12a9 9 0 0 1-9 9h-5a9 9 0 0 1-9-9V19Zm23 3h3a6 6 0 0 1 0 12h-5"/><path d="M16 13c-3-4 3-5 0-9m9 9c-3-4 3-5 0-9"/></svg></span>
                <span class="brand-text">
                    <strong>coffeetime</strong>
                    <small>Café y accesorios</small>
                </span>
            </a>

            <nav class="site-nav" aria-label="Navegación principal">
                <a href="#catalogo">Catálogo</a>
                <a href="#pedido">Cómo comprar</a>
            </nav>

            <form id="searchForm" class="search" role="search" autocomplete="off">
                <svg class="search-icon" viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
                <input type="text" id="storeSearchField" class="search-input" maxlength="100" placeholder="Buscar café o accesorios" aria-label="Buscar productos" aria-controls="productsContainer" inputmode="search" enterkeyhint="search" autocomplete="off">
                <button type="submit" class="search-btn">Buscar</button>
            </form>

            <button type="button" id="btnCarrito" class="cart-button btn" aria-label="Abrir carrito">
                <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M3 4h2l2.4 10.2a2 2 0 0 0 2 1.5h7.7a2 2 0 0 0 1.9-1.4L21 8H6.2"/><circle cx="10" cy="20" r="1.4"/><circle cx="17" cy="20" r="1.4"/></svg>
                <span class="cart-label">Carrito</span>
                <span id="cartCount" class="cart-count" aria-live="polite">0</span>
            </button>
        </div>
    </header>

    <main id="contenido">
        <section class="hero" data-enter aria-labelledby="heroTitle">
            <div class="hero-inner wrap">
                <div class="hero-copy">
                    <h1 id="heroTitle">Café para disfrutar<br><em>en casa.</em></h1>
                    <p class="hero-text">En grano o molido, con los accesorios para prepararlo a tu gusto.</p>
                    <a class="hero-cta btn btn--primary js-scroll-catalogo" href="#catalogFilters">Comprar café <span aria-hidden="true">↘</span></a>
                </div>
                <div class="hero-art" data-enter-media>
                    <img src="../public2/media/hero-stilllife.svg?v=<?php echo @filemtime(__DIR__ . '/../public2/media/hero-stilllife.svg'); ?>" alt="Ilustración de una taza de café y granos sobre una mesa cálida" data-source="illustration" data-subject="taza de café y granos" fetchpriority="high">
                </div>
            </div>
        </section>

        <section class="shop-section" id="catalogo" aria-labelledby="catalogTitle">
            <div class="container wrap">
                <div class="catalog-intro">
                    <h2 id="catalogTitle">Café y accesorios</h2>
                    <p>Encontrá cafés, cafeteras y accesorios para preparar tu próxima taza.</p>
                </div>

                <div class="toolbar" id="catalogFilters" aria-label="Filtros del catálogo">
                    <div class="filter-field">
                        <label for="categoryFilter">Categoría</label>
                        <select id="categoryFilter" class="filter-select">
                            <option value="">Todas las categorías</option>
                        </select>
                    </div>
                    <div class="filter-field">
                        <label for="marcaFilter">Marca</label>
                        <select id="marcaFilter" class="filter-select">
                            <option value="">Todas las marcas</option>
                        </select>
                    </div>
                    <div class="filter-field">
                        <label for="sortFilter">Ordenar</label>
                        <select id="sortFilter" class="filter-select">
                            <option value="">Más recientes</option>
                            <option value="price_asc">Precio: menor a mayor</option>
                            <option value="price_desc">Precio: mayor a menor</option>
                        </select>
                    </div>
                    <button type="button" id="btnLimpiarFiltros" class="btn btn-ghost">Limpiar filtros</button>
                </div>

                <div class="results-bar">
                    <p id="resultsCount" class="results-count" aria-live="polite"></p>
                </div>
                <div id="productsContainer" class="products-grid" aria-live="polite" aria-busy="true"></div>
                <nav id="pagination" class="pagination" aria-label="Paginación del catálogo" aria-controls="productsContainer"></nav>
            </div>
        </section>

        <section class="order-section" id="pedido" data-moment="word-highlight" aria-labelledby="orderTitle">
            <div class="order-inner wrap">
                <h2 id="orderTitle">Cómo funciona tu pedido</h2>
                <p class="mo-wh__text">El pedido se arma en el catálogo y se confirma desde tu <strong>carrito</strong>.</p>
                <ol class="order-steps">
                    <li><h3>Elegí productos</h3><p>Sumá café o accesorios al carrito.</p></li>
                    <li><h3>Completá tus datos</h3><p>Confirmá nombre, documento y dirección de entrega.</p></li>
                    <li><h3>Coordinamos el envío</h3><p>Te contactamos para acordar el pago y la entrega.</p></li>
                </ol>
            </div>
        </section>
    </main>

    <footer class="site-footer closing">
        <div class="footer-inner wrap">
            <div class="footer-close">
                <div>
                    <h2>Elegí tu próximo café</h2>
                    <p>Molido, en grano y accesorios en el catálogo.</p>
                </div>
                <a class="btn btn--primary js-scroll-catalogo" href="#catalogFilters">Comprar café <span aria-hidden="true">↗</span></a>
            </div>
            <div class="footer-bottom">
                <a class="footer-wordmark" href="#top">coffeetime</a>
                <nav aria-label="Enlaces del pie de página">
                    <a href="#catalogo">Catálogo</a>
                    <a href="#pedido">Cómo comprar</a>
                </nav>
                <small>© <?php echo date('Y'); ?> coffeetime</small>
            </div>
        </div>
    </footer>

    <!-- Modal de detalle de producto -->
    <div id="productModal" class="modal" hidden>
        <div class="modal-dialog" role="dialog" aria-modal="true" aria-label="Detalle del producto">
            <button type="button" class="modal-close" id="btnCerrarModal" aria-label="Cerrar detalle del producto">&times;</button>
            <div id="productModalBody" class="modal-body"></div>
        </div>
    </div>

    <!-- Carrito lateral -->
    <div id="cartOverlay" class="drawer-overlay"></div>
    <aside id="cartDrawer" class="cart-drawer" aria-hidden="true" aria-labelledby="drawerTitle">
        <div class="drawer-header">
            <h2 id="drawerTitle">Tu carrito</h2>
            <button type="button" id="btnCerrarCarrito" class="drawer-close" aria-label="Cerrar carrito">&times;</button>
        </div>

        <!-- Vista: ítems del carrito -->
        <div id="cartView" class="drawer-body"></div>
        <div id="cartFooter" class="drawer-footer" hidden>
            <div class="summary-row"><span>Productos (<span id="cartItemsCount">0</span>)</span><span id="cartSubtotal">$0,00</span></div>
            <div class="summary-row muted"><span>Envío</span><span>A coordinar</span></div>
            <div class="summary-row total"><span>Total</span><span id="cartTotal">$0,00</span></div>
            <p class="summary-note">Precios finales con IVA incluido.</p>
            <button type="button" id="btnIrCheckout" class="btn btn-primary btn--primary btn-block">Finalizar compra</button>
            <button type="button" id="btnVaciarCarrito" class="btn btn-link btn-block">Vaciar carrito</button>
        </div>

        <!-- Vista: datos del comprador -->
        <form id="checkoutForm" class="drawer-body checkout" hidden novalidate>
            <p class="checkout-intro">Completá tus datos para coordinar el pago y la entrega.</p>
            <p id="checkoutError" class="form-error" role="alert" hidden></p>
            <div class="form-field">
                <label for="ckNombre">Nombre y apellido *</label>
                <input type="text" id="ckNombre" name="nombre" minlength="3" maxlength="100" autocomplete="name" required aria-describedby="ckNombreError">
                <small class="field-error" id="ckNombreError" hidden></small>
            </div>
            <div class="form-row">
                <div class="form-field form-field-sm">
                    <label for="ckTipoDoc">Tipo de documento *</label>
                    <select id="ckTipoDoc" name="tipo_documento" required aria-describedby="ckTipoDocError">
                        <option value="DNI">DNI</option>
                        <option value="CUIT">CUIT</option>
                        <option value="Pasaporte">Pasaporte</option>
                    </select>
                    <small class="field-error" id="ckTipoDocError" hidden></small>
                </div>
                <div class="form-field">
                    <label for="ckDocumento">Número *</label>
                    <input type="text" id="ckDocumento" name="num_documento" maxlength="8" minlength="7" inputmode="numeric" autocomplete="off" placeholder="7 u 8 dígitos" required aria-describedby="ckDocumentoError">
                    <small class="field-error" id="ckDocumentoError" hidden></small>
                </div>
            </div>
            <div class="form-row form-row--contact">
                <div class="form-field">
                    <label for="ckEmail">Email *</label>
                    <input type="email" id="ckEmail" name="email" maxlength="50" autocomplete="email" autocapitalize="none" required aria-describedby="ckEmailError">
                    <small class="field-error" id="ckEmailError" hidden></small>
                </div>
                <div class="form-field">
                    <label for="ckTelefono">Teléfono</label>
                    <input type="tel" id="ckTelefono" name="telefono" maxlength="20" autocomplete="tel" placeholder="Opcional" aria-describedby="ckTelefonoError">
                    <small class="field-error" id="ckTelefonoError" hidden></small>
                </div>
            </div>
            <div class="form-field">
                <label for="ckDireccion">Dirección de entrega *</label>
                <input type="text" id="ckDireccion" name="direccion" minlength="5" maxlength="70" autocomplete="street-address" required aria-describedby="ckDireccionError">
                <small class="field-error" id="ckDireccionError" hidden></small>
            </div>

            <div class="checkout-summary">
                <div class="summary-row total"><span>Total a pagar</span><span id="checkoutTotal">$0,00</span></div>
            </div>

            <button type="submit" id="btnConfirmar" class="btn btn-primary btn--primary btn-block">Confirmar pedido</button>
            <button type="button" id="btnVolverCarrito" class="btn btn-link btn-block">← Volver al carrito</button>
        </form>

        <!-- Vista: pedido confirmado -->
        <div id="orderSuccess" class="drawer-body order-success" hidden></div>
    </aside>

    <!-- Notificaciones -->
    <div id="toastContainer" class="toast-container" aria-live="polite" aria-atomic="false"></div>

    <!-- Scripts -->
    <script type="module" src="../public2/motion/motion.js"></script>
    <script type="module" src="../public2/moments/moments.js"></script>
    <script type="text/javascript" src="scripts/limitesCampos.js"></script>
    <script type="text/javascript" src="scripts/tienda.js?v=<?php echo @filemtime(__DIR__ . '/scripts/tienda.js'); ?>"></script>
</body>
</html>


