function aumentarCantidad(id){
    var numero = document.getElementById(id);
    numero.value++;
    
}

function disminuirCantidad(id){
    var numero = document.getElementById(id);
    if(numero.value > numero.min)
        numero.value--;
}

function actualizarMenu(usuario){ 
    document.getElementById('nombreUsuarioLogin').innerText=usuario;
}

function modificarActivo(id, idBoton){
    var input = document.getElementById(id);
    var boton = document.getElementById(idBoton);
    if(input.hasAttribute("disabled")){
        input.removeAttribute("disabled");
        boton.innerText="Guardar";
    }
    else{
        input.setAttribute("disabled","");
        boton.innerText="Modificar";

    }
}

function validarContraseñas() {
    var clave = document.getElementById("clave").value;
    var clave2 = document.getElementById("clave2").value;

    // Verificar si las contraseñas coinciden
    if (clave !== clave2) {
        alert("Las contraseñas no coinciden.");
        return false; // Evitar enviar el formulario
    }
    return true; // Permitir enviar el formulario si las contraseñas coinciden
}

function mostrarDatosTransferencia(){
    var tt = document.getElementById("tablaTransferencia");
    var ttr = document.getElementById("tablaTarjeta");
    
    ttr.classList = "tablaMetodoPago";
    tt.classList = "";
}

function mostrarDatosTarjeta(){
    var tt = document.getElementById("tablaTransferencia");
    var ttr = document.getElementById("tablaTarjeta");

    tt.classList = "tablaMetodoPago";
    ttr.classList = "";
}

function googleTranslateElementInit() {
    new google.translate.TranslateElement({pageLanguage: 'es'}, 'google_translate_element');
}

function hideTranslateHeader() {
    var header = document.querySelector(".goog-te-banner-frame.skiptranslate");
    if (header) {
      header.style.display = "none";
    }
}

document.addEventListener("DOMContentLoaded", function() {
    var observer = new MutationObserver(function(mutations) {
      mutations.forEach(function(mutation) {
        if (mutation.type === "attributes" && mutation.attributeName === "lang") {
          hideTranslateHeader();
        }
      });
    });
    var target = document.querySelector("#google_translate_element");
    observer.observe(target, {
      attributes: true,
      attributeFilter: ["lang"]
    });
  });