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
        <header>
            <nav class="navbar fixed-top navbar-expand-lg navbar-light bg-light">
                <div class="container-fluid">
                <img class="logo" src="./img/logo.png" /> 
                    <a class="navbar-brand d-inline active am" href="mensajes.php">
                        ColchonFit
                    </a>
                    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                        <span class="navbar-toggler-icon"></span>
                    </button>
                    <div class="collapse navbar-collapse" id="navbarNav">
                        <ul class="navbar-nav">
                            <li class="nav-item">
                                <a class="nav-link active am" aria-current="page" href="usuarios.php">
                                    <i class="bi bi-person-fill"></i>
                                    Usuarios
                                </a>
                            </li>
                            <li class="nav-item">
                                
                                <a class="nav-link active am" aria-current="page" href="productos.php">
                                    <i class="bi bi-wallet-fill"></i>
                                    Productos
                                </a>
                            </li>
                            <li class="nav-item">
                                <a class="nav-link active am" aria-current="page" href="pedidos.php">
                                    <i class="bi bi-send-fill d-inline "></i>
                                    Pedidos
                                </a>
                            </li>
                            <li class="nav-item">
                                
                                <a class="nav-link active am" aria-current="page" href="logout.php">
                                    <i class="bi bi-box-arrow-right"></i>
                                    Cerrar Sesion
                                </a>
                            </li>
                        </ul>
                    </div>
                </div>
            </nav>  
        </header>
        `
    }
}
window.customElements.define('mi-menu', Menu);