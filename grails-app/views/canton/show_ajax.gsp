<div id="show-canton" class="tedein-show" role="main">
    <div class="show-grid">
        <g:if test="${cantonInstance?.provincia}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-geo-alt-fill"></i>
                    Provincia
                </div>
                <div class="show-value">
                    ${cantonInstance?.provincia?.nombre}
                </div>
            </div>
        </g:if>

        <g:if test="${cantonInstance?.numero}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-hash"></i>
                    Número
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${cantonInstance}" field="numero"/>
                </div>
            </div>
        </g:if>

        <g:if test="${cantonInstance?.nombre}">
            <div class="show-item show-item-wide">
                <div class="show-label">
                    <i class="bi bi-tag"></i>
                    Nombre
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${cantonInstance}" field="nombre"/>
                </div>
            </div>
        </g:if>

        <g:if test="${cantonInstance?.latitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Latitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${cantonInstance}" field="latitud"/>
                </div>
            </div>
        </g:if>

        <g:if test="${cantonInstance?.longitud}">
            <div class="show-item">
                <div class="show-label">
                    <i class="bi bi-geo-alt"></i>
                    Longitud
                </div>
                <div class="show-value">
                    <g:fieldValue bean="${cantonInstance}" field="longitud"/>
                </div>
            </div>
        </g:if>

    </div>

</div>