(function () {
    'use strict';

    var selectoresBusqueda = 'input[type="search"], #searchInput, .bootstrap-select .bs-searchbox input';
    var selectorNumerosLimitados = 'input[type="number"][data-maxlength]';

    function limitarBusqueda(elemento) {
        if (elemento.nodeType !== 1) return;
        if (elemento.matches && elemento.matches(selectoresBusqueda) && !elemento.hasAttribute('maxlength')) {
            elemento.setAttribute('maxlength', '100');
        }
        if (elemento.querySelectorAll) {
            elemento.querySelectorAll(selectoresBusqueda).forEach(function (campo) {
                if (!campo.hasAttribute('maxlength')) campo.setAttribute('maxlength', '100');
            });
        }
    }

    function limitarNumero(evento) {
        var campo = evento.target;
        if (!campo.matches || !campo.matches(selectorNumerosLimitados)) return;

        var limite = parseInt(campo.getAttribute('data-maxlength'), 10);
        if (Number.isInteger(limite) && limite > 0 && campo.value.length > limite) {
            campo.value = campo.value.slice(0, limite);
        }
    }

    limitarBusqueda(document.documentElement);
    document.addEventListener('input', limitarNumero);
    document.addEventListener('change', limitarNumero);

    if (window.MutationObserver) {
        var observador = new MutationObserver(function (cambios) {
            cambios.forEach(function (cambio) {
                cambio.addedNodes.forEach(limitarBusqueda);
            });
        });
        observador.observe(document.documentElement, { childList: true, subtree: true });
    }
})();