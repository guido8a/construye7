// This is a manifest file that'll be compiled into application.js.
//
// Any JavaScript file within this directory can be referenced here using a relative path.
//
// You're free to add application-wide JavaScript to this file, but it's generally better
// to create separate JavaScript files as needed.
//
//= require jquery3.7.1.min.js
//= require bootstrap.bundle.min
//= require_self

if (typeof jQuery !== 'undefined') {
    (function($) {
        $('#spinner').ajaxStart(function() {
            $(this).fadeIn();
        }).ajaxStop(function() {
            $(this).fadeOut();
        });
    })(jQuery);
}

function cargarLoader(texto){
    var cl = bootbox.dialog({
        id: 'loader',
        message: '<p class="text-center mb-0" style="font-size: 14px"><i class="bi bi-gear bi-spin" style="font-size: 3em;"></i>' + texto + '</p>',
        closeButton: false
    });
    return cl
}
function cerrarLoader($loader) {
    if (!$loader || $loader.length === 0) return;
    var el = $loader[0];

    // 1. Intentar con Bootstrap
    try {
        var inst = bootstrap.Modal.getInstance(el);
        if (inst) {
            inst._isTransitioning = false;
            inst.hide();
        }
    } catch (e) {}
}
function resultado(texto, tipo) {
    let icono, color;
    if (tipo === 'success') {
        icono = 'bi-check-circle-fill';
        color = 'text-success';
    } else if (tipo === 'error') {
        icono = 'bi-x-circle-fill';
        color = 'text-danger';
    } else if (tipo === 'warning') {
        icono = 'bi-exclamation-triangle-fill';
        color = 'text-warning';
    } else {
        icono = 'bi-gear bi-spin';   // spinner por defecto
        color = 'text-primary';
    }

    var dr = bootbox.dialog({
        message: '<p class="text-center mb-0" style="font-size: 14px">' +
            '<i class="bi ' + icono + ' ' + color + '" style="font-size: 3em;" ></i><br>' +
            texto +
            '</p>',
    });

    setTimeout(function () {
        dr.modal('hide');
    }, 3000);
    return dr;
}

function validarSoloNumeros(ev) {
    if (ev.key >= '0' && ev.key <= '9') return true;
    if (['Backspace', 'Delete', 'Tab', 'ArrowLeft', 'ArrowRight', 'Enter'].includes(ev.key)) return true;
    return false;
}

