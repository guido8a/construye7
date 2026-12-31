<div id="show-parroquia" class="tedein-show" role="main">
    <div class="show-grid">
        <g:if test="${parroquiaInstance?.canton}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-geo-fill"></i>
                    Cantón
                </div>
                <div class="show-value">
                    ${parroquiaInstance?.canton?.nombre}
                </div>
            </div>
        </g:if>

        <g:if test="${parroquiaInstance?.codigo}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-hash"></i>
                    Código
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${parroquiaInstance}" field="codigo"/>
                </div>
            </div>
        </g:if>

        <g:if test="${parroquiaInstance?.nombre}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-tag"></i>
                    Nombre
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${parroquiaInstance}" field="nombre"/>
                </div>
            </div>
        </g:if>

        <g:if test="${parroquiaInstance?.latitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Latitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${parroquiaInstance}" field="latitud"/>
                </div>
            </div>
        </g:if>

        <g:if test="${parroquiaInstance?.longitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Longitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${parroquiaInstance}" field="longitud"/>
                </div>
            </div>
        </g:if>

    </div>

</div>