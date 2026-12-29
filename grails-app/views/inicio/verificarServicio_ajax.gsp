<style>
/* ===== CONFIRMACIÓN DE AUTENTIFICACIÓN ===== */
.auth-confirm {
    padding: 6px 4px;
}

.auth-confirm-header {
    display: flex;
    align-items: center;
    gap: 16px;
    margin-bottom: 18px;
}

.auth-icon {
    width: 56px;
    height: 56px;
    border-radius: 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: #fff;
    flex-shrink: 0;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
    transition: all 0.25s ease;
}

.auth-icon i {
    font-size: 26px;
    line-height: 1;
}

.auth-icon.is-on {
    background: linear-gradient(135deg, #2e7d5b, #5fb87a);
    box-shadow: 0 8px 20px rgba(46, 125, 91, 0.35);
}

.auth-icon.is-off {
    background: linear-gradient(135deg, #a23a3a, #d96a6a);
    box-shadow: 0 8px 20px rgba(162, 58, 58, 0.35);
}

.auth-confirm-title h4 {
    margin: 0 0 4px;
    font-size: 15px;
    font-weight: 700;
    color: #00485a;
    letter-spacing: 0.02em;
}

.auth-confirm-title p {
    margin: 0;
    font-size: 13.5px;
    color: #5a6b73;
    line-height: 1.45;
}

.auth-confirm-title p strong {
    color: #00485a;
}

/* Estado */
.auth-status {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding: 14px 16px;
    background: #f9fbfc;
    border: 1px solid #e3e9ee;
    border-radius: 12px;
    flex-wrap: wrap;
}

.auth-status-label {
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 0.06em;
    text-transform: uppercase;
    color: #5a6b73;
}

.auth-status-pill {
    display: inline-flex;
    align-items: center;
    gap: 6px;
    padding: 6px 14px;
    border-radius: 999px;
    font-size: 12.5px;
    font-weight: 800;
    letter-spacing: 0.04em;
}

.auth-status-pill i {
    font-size: 14px;
    line-height: 1;
}

.auth-status-pill.is-on {
    background: rgba(46, 125, 91, 0.12);
    color: #2e7d5b;
    border: 1px solid rgba(46, 125, 91, 0.25);
}

.auth-status-pill.is-off {
    background: rgba(162, 58, 58, 0.10);
    color: #a23a3a;
    border: 1px solid rgba(162, 58, 58, 0.22);
}

</style>

<div class="auth-confirm">
    <div class="auth-confirm-header">
        <div class="auth-icon ${estado ? 'is-on' : 'is-off'}" aria-hidden="true">
            <i class="bi bi-shield-check"></i>
        </div>
        <div class="auth-confirm-title">
            <h4>Servicio de autentificación</h4>
            <p>¿Está seguro de querer <strong>${estado ? 'desactivar' : 'activar'}</strong> el servicio?</p>
        </div>
    </div>

    <div class="auth-status">
        <span class="auth-status-label">Estado actual del servicio</span>
        <span class="auth-status-pill ${estado ? 'is-on' : 'is-off'}">
            <i class="bi ${estado ? 'bi-check-circle-fill' : 'bi-x-circle-fill'}"></i>
            ${estado ? 'ACTIVADO' : 'DESACTIVADO'}
        </span>
    </div>
</div>
