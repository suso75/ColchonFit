class Producto {
    constructor(codigo, nombre, precio, cantidad,existencias) {
        this.codigo = codigo;
        this.nombre = nombre;
        this.precio = precio ;
        this.cantidad = cantidad;
        this.existencias;
    }
}

function agregarProducto(prod){
    carrito.push(prod);
    alert('Se ha añadido un producto al carrito');
}

var carrito = null;
var sesionIniciada = false;

document.addEventListener("DOMContentLoaded",function(){
    cargarCarrito();
    actualizarCarrito();
});
function actualizarEstadoSesion(ok){
    cargarCarrito();
    sesionIniciada=ok;
    actualizarCarrito();
}
function anyadirAlCarrito(codigo,nombre,precio,cantidad,existencias){
    cargarCarrito(); 
    var index = carrito.findIndex(producto => producto.codigo === codigo);
    if(index !== -1){
        if(carrito[index].cantidad+cantidad > existencias)
            alert('No nos queda más stock');
        else{
            alert('Se ha modificado la cantidad de un producto del carrito');
            carrito[index].cantidad += cantidad;
            carrito[index].existencias = existencias;
        }
    }
    else if(cantidad > existencias)
        alert('No nos queda más stock, existencias = '+existencias);
    else
        agregarProducto(new Producto(codigo,nombre,precio,cantidad,existencias));
    actualizarCarrito();
}
function eliminarProducto(codigoProducto){
    const index = carrito.findIndex(producto => producto.codigo === codigoProducto);
    if (index !== -1) { 
        // Elimina el producto del carrito
        if(carrito[index].cantidad > 1)
            carrito[index].cantidad--;
        else
            carrito.splice(index, 1);
        // Actualiza el dropdown y cualquier otra parte de la interfaz que necesite actualización
        actualizarCarrito();
    }
}

function destruirProducto(codigoProducto){
    const index = carrito.findIndex(producto => producto.codigo === codigoProducto);
    if (index !== -1) { 
        // Elimina el producto del carrito
        carrito.splice(index, 1);
        // Actualiza el dropdown y cualquier otra parte de la interfaz que necesite actualización
        actualizarCarrito();
    }
}

function actualizarCarrito() {
    const dropdownMenu = document.getElementById('dropdownMenu');
    dropdownMenu.style='normal';
    dropdownMenu.innerHTML = '<h6 class="dropdown-header">Mi carrito</h6>';
    
    for (let index in carrito) {
        const info = carrito[index];
        const item_li = document.createElement('li');
        const item_a = document.createElement('a');
        const item_mas = document.createElement('a');
        const item_menos = document.createElement('a');
        const equis = document.createElement('a');
        item_li.appendChild(item_a);
        item_a.classList.add('dropdown-item');
        equis.innerHTML=`<i class="bi bi-ban"></i>`;
        equis.className = 'quitar-carrito';
        equis.addEventListener('click', function(){destruirProducto(carrito[index].codigo);})
        item_a.innerText = `${info.nombre} - ${info.cantidad} - ${info.precio*info.cantidad}€`;
        item_mas.innerText = ` +  `;
        item_mas.style="font-size:20px;cursor: pointer;";
        item_mas.addEventListener('click',function(){anyadirAlCarrito(carrito[index].codigo,carrito[index].nombre,carrito[index].precio,1,carrito[index].existencias)});
        item_menos.innerText = ` -  `;
        item_menos.style="font-size:20px;cursor: pointer;";
        item_menos.addEventListener('click',function(){eliminarProducto(carrito[index].codigo)});
        item_a.appendChild(item_mas);
        item_a.appendChild(item_menos);
        item_a.appendChild(equis);
        dropdownMenu.appendChild(item_li);
    }
    if(sesionIniciada){
        let botonComprar = document.createElement('button');
        botonComprar.type = 'submit';
        botonComprar.className = 'bg-primary text-white botonPedir';
        botonComprar.innerText = "Tramitar Pedido";
        botonComprar.addEventListener('click',function(){EnviarCarrito('RecogerCarrito.html',"response", carrito);});
        dropdownMenu.appendChild(botonComprar);
    }
    let total = 0;
    let cont = 0;
    // Iterar sobre cada producto en el carrito y sumar sus precios
    for (let producto of carrito) {
        cont += producto.cantidad;
        total += producto.precio*producto.cantidad;
    }

    const cantidad = document.getElementById('infoCantidad');
    const precio = document.getElementById('infoPrecio');
    precio.innerText = total;
    cantidad.innerText = cont;
    if(carrito.length === 0){
        dropdownMenu.style='display:none';
    }
    
    guardarCarrito();
}

function guardarCarrito(){
    localStorage.setItem("mi-carrito-almacenado", JSON.stringify(carrito));
}

function cargarCarrito(){
    if(carrito === null){
        carrito = [];
        var infoProd = JSON.parse(localStorage.getItem("mi-carrito-almacenado"));
        
        if(infoProd !== null){
            for(let prod of infoProd){
                carrito.push(prod);
            }
        }
    }
}

function vaciarCarrito(){
    localStorage.removeItem("mi-carrito-almacenado");
    carrito=null;
    cargarCarrito();
    actualizarCarrito();
    window.location.href=".";
}