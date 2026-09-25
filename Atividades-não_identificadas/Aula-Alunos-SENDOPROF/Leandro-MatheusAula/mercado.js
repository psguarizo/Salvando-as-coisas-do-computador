let macarrao = 80
let arroz = 70
let feijao = 60

function calcularTotal() {
    return macarrao + arroz + feijao
}

function processarCompra() {
    let total = calcularTotal()
    return total
}

let total = processarCompra()

console.log("Preço total da compra foi R$" + total.toFixed(2))

if (total > 200) {
    console.log("A compra falhou. O cartão não passou.")
} else {
    console.log("A compra foi um sucesso. Volte sempre!")
}