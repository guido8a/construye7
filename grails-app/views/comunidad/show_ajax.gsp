<div id="show-comunidad" class="tedein-show" role="main">
    <div class="show-grid">
        <g:if test="${comunidadInstance?.numero}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-hash"></i>
                    Número
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${comunidadInstance}" field="numero"/>
                </div>
            </div>
        </g:if>
        <g:if test="${comunidadInstance?.nombre}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-tag"></i>
                    Nombre
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${comunidadInstance}" field="nombre"/>
                </div>
            </div>
        </g:if>
        <g:if test="${comunidadInstance?.parroquia}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-geo"></i>
                    Parroquia
                </div>
                <div class="show-value">
                    ${comunidadInstance?.parroquia?.encodeAsHTML()}
                </div>
            </div>
        </g:if>
        <g:if test="${comunidadInstance?.latitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Latitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${comunidadInstance}" field="latitud"/>
                </div>
            </div>
        </g:if>

        <g:if test="${comunidadInstance?.longitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Longitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${comunidadInstance}" field="longitud"/>
                </div>
            </div>
        </g:if>

    </div>

</div>
