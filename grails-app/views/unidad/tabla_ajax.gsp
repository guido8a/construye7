<div class="mx-auto" style="width: 100%;">
    <div class="tedein-table-scroll" style="max-height: 400px; overflow-y: auto;">
        <table class="tedein-table">
            <thead class="table-dark sticky-top">
            <tr>
                <th scope="col" style="width: 20%;">Código</th>
                <th scope="col" style="width: 65%;">Descripción</th>
                <th scope="col" style="width: 15%;" class="text-center">Acciones</th>
            </tr>
            </thead>
            <tbody>
            <g:if test="${unidadInstanceList}">
                <g:each in="${unidadInstanceList}" var="unidadInstance">
                    <tr>
                        <td class="td-name" data-label="Código">
                            ${unidadInstance?.codigo}
                        </td>
                        <td class="td-desc" data-label="Descripción">
                            ${unidadInstance?.descripcion}
                        </td>
                        <td class="td-actions" data-label="Acciones">
                            <a class="btn-row-tedein btn-edit" href="#" title="Editar"
                               data-id="${unidadInstance.id}">
                                <i class="bi bi-pencil"></i>
                            </a>
                            <a class="btn-row-tedein btn-delete" href="#" title="Eliminar"
                               data-id="${unidadInstance.id}">
                                <i class="bi bi-trash"></i>
                            </a>
                        </td>
                    </tr>
                </g:each>
            </g:if>
            <g:else>
                <tr>
                    <td colspan="3">
                        <div class="tedein-empty">
                            <i class="bi bi-inbox"></i>
                            <p>No hay unidades registradas.</p>
                        </div>
                    </td>
                </tr>
            </g:else>
            </tbody>
        </table>
    </div>
</div>

<script type="text/javascript">

    $(".btn-edit").click(function () {
        var id = $(this).data("id");
        createEditRow(id);
    });

    $(".btn-delete").click(function () {
        var id = $(this).data("id");
        deleteRow(id);
    });

</script>

