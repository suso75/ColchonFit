class Cabecera extends HTMLElement {
    constructor() {
        super()
        this.innerHTML = `<header><h1>Logo Tienda - Nombre Tienda Virtual</h1></header>`
    }
}
window.customElements.define('mi-cabecera', Cabecera);

class Pie extends HTMLElement {
    constructor() {
        super()
        this.innerHTML = `
        <footer class="fixed-bottom border-top bg-white text-center">
            &copy; 2024 - Jesús Goyena -
            <i class="bi bi-instagram i-redes"><a href="https://www.instagram.com/colchonfit/" target="_blank" class="link-redes">@ColchonFit</a></i>
            <i class="bi bi-telegram i-redes"><a href="https://web.telegram.org" target="_blank" class="link-redes">@colchonFitMensajes</a></i>
            <i class="bi bi-facebook i-redes"><a href="https://www.facebook.com/groups/448505576978666/" target="_blank" class="link-redes">@colchonFitOficial</a></i>
            <i class="bi bi-youtube i-redes"><a href="https://www.youtube.com/@Colchonfit" target="_blank" class="link-redes">@ColchonFitOficial</a></i>
            <i class="bi bi-telephone i-redes"><a class="link-redes">+600554221</a></i>
        </footer>    
        `
    }
}
window.customElements.define('mi-pie', Pie);

class Menu extends HTMLElement {
    constructor() {
        super()
        this.innerHTML = `
        <nav class="navbar fixed-top navbar-expand-lg navbar-dark bg-dark">
        <div class="container-fluid"> 
            <img class="logo" src="./img/logo.png" />
            <a class="navbar-brand active" href="index.jsp"">
                ColchonFit
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav">
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="empresa.jsp">
                            <i class="bi bi-suitcase-lg"></i>
                            Empresa
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="contacto.jsp">
                            <i class="bi bi-telephone"></i>
                            Contacto
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="productos.jsp">
                            <i class="bi bi-basket"></i>
                            Productos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" aria-current="page" href="loginUsuario.jsp">
                            <i class="bi bi-person-vcard"></i>
                            <span id="nombreUsuarioLogin"></span>
                        </a>
                    </li>
                </ul>
                <div class="navbar-nav dropstart ms-auto">
                    <a class="nav-link dropdown-toggle" href="#"role="button" data-bs-toggle="dropdown" float="right">
                        <span id="infoCantidad">0</span> productos | Precio <span id="infoPrecio">0</span>€
                    </a>
                    <ul class="dropdown-menu" id="dropdownMenu">
                        <h6 class="dropdown-header">Mi Carrito</h6>
                        <div class="dropdown-divider"></div>
                    </ul>
                </div>

            </div>
        </div>

    </nav>  
    <p class="inicio"></p>
    <li class="nav-item">
    <div id="google_translate_element"></div>
    </li>
    `
    }
}
window.customElements.define('mi-menu', Menu);