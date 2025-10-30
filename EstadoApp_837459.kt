// Classe selada para representar diferentes estados
sealed class EstadoApp {
    object Carregando : EstadoApp()
    object Sucesso : EstadoApp()
    object Erro : EstadoApp()
    data class Dados(val informacao: String) : EstadoApp()
}

// Exemplo de uso da classe selada
fun main() {
    val estado: EstadoApp = EstadoApp.Carregando
    
    when (estado) {
        is EstadoApp.Carregando -> println("Carregando...")
        is EstadoApp.Sucesso -> println("Operação bem-sucedida!")
        is EstadoApp.Erro -> println("Ocorreu um erro!")
        is EstadoApp.Dados -> println("Dados recebidos: ${estado.informacao}")
    }
}