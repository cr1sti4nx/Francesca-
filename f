<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Sobre con Nota</title>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<style>
body {
    font-family: Arial, sans-serif;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    height: 100vh;
    background-color: #fce4ec;
}

/* Sobre más grande */
#envelope {
    width: 350px;
    height: 250px;
    background-color: #ff6666;
    border: 2px solid #d94f6f;
    border-radius: 10px;
    position: relative;
    cursor: pointer;
    overflow: hidden;
    transition: all 0.5s ease;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Clase abrir/cerrar */
#envelope.open {
    background-color: #ffe6e6;
}

/* Nota más grande */
#note {
    display: none;
    text-align: center;
    font-size: 14px;
    color: #333;
    padding: 15px;
    background-color: #fff3f3;
    border: 1px solid #d94f6f;
    border-radius: 8px;
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    width: 90%;
    line-height: 1.5;
    max-height: 80%;
    overflow-y: auto; /* para que aparezca scroll si llega a ser muy largo */
}

/* Mostrar nota al abrir */
#envelope.open #note {
    display: block;
}

/* Botones */
button {
    margin-top: 20px;
    padding: 10px 20px;
    font-size: 16px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    background-color: #d94f6f;
    color: white;
    transition: background 0.3s;
}

button:hover {
    background-color: #b03c5f;
}
</style>
</head>
<body>

<div id="envelope" class="close">
    <div id="note">
        En este día, sé que se regalan flores amarillas, y aunque no puedo entregarte flores ni nada por el estilo, decidí hacer esta carta junto con estas melodías que me recuerdan a ti como un regalo ❤️.<br><br>
        Puedes escuchar la canción aquí:<br>
        <a href="https://youtu.be/_3dc-pIZQtI" target="_blank">👉 Escuchar canción</a>
    </div>
</div>

<div>
    <button id="open">Abrir</button>
    <button id="reset">Cerrar</button>
</div>

<script>
$( document ).ready(function() {
    
    var envelope = $('#envelope');
    var btn_open = $("#open");
    var btn_reset = $("#reset");
    
    envelope.click( function() {
        open();
    });
    btn_open.click( function() {
        open();
    });
    btn_reset.click( function() {
        close();
    });

    function open() {
        envelope.addClass("open")
           .removeClass("close");
    }
    function close() {
        envelope.addClass("close")
           .removeClass("open");
    }
   
});
</script>

</body>
</html>
