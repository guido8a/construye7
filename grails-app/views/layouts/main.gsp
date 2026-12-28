<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><g:layoutTitle default="Grails"/></title>
    <asset:link rel="icon" href="favicon.ico" type="image/x-ico"/>
    <asset:javascript src="application.js"/>
    <asset:stylesheet src="application.css"/>
    <g:layoutHead/>
</head>

<body style="background-color: #d8d8df">

%{--    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/css/bootstrap.min.css" rel="stylesheet">--}%
%{--    <link href="https://getbootstrap.com/docs/5.3/assets/css/docs.css" rel="stylesheet">--}%
%{--    <title>Bootstrap Example</title>--}%
%{--    <script defer src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.9/dist/js/bootstrap.bundle.min.js"></script>--}%
%{--    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/@fortawesome/fontawesome-free@6.2.1/css/all.min.css">--}%
<mn:menu title="${g.layoutTitle(default: 'G7')}"/>


%{--<nav class="navbar navbar-expand-lg bg-body border-bottom shadow-sm">--}%
%{--    <div class="container-lg">--}%
%{--        <a class="navbar-brand d-flex align-items-center" href="${request.contextPath}/">--}%
%{--            <asset:image class="w-75" src="grails.svg" alt="Grails Logo"/>--}%
%{--        </a>--}%
%{--    </div>--}%
%{--</nav>--}%

<div class="bg-body-tertiary">
    <div class="container-lg py-4">
        <g:flashMessages />
        <g:layoutBody/>
    </div>
</div>

<div id="spinner" class="position-absolute top-0 end-0 p-1" style="display:none;">
    <div class="spinner-border spinner-border-sm" role="status">
        <span class="visually-hidden">Loading...</span>
    </div>
</div>
%{--<asset:javascript src="application.js"/>--}%

<style>
.modal-body {
    background-color: #e8e8e8;
}
</style>

</body>
</html>
