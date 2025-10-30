import java.io.FileWriter;
import java.io.IOException;
import java.util.UUID;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Simular uma exceção
            throw new IllegalArgumentException("Esta é uma exceção de exemplo");
        } catch (IllegalArgumentException e) {
            // Capturar a exceção e salvar em um arquivo com nome aleatório
            String randomFileName = UUID.randomUUID().toString() + ".txt";
            
            try (FileWriter writer = new FileWriter(randomFileName)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("StackTrace:\n");
                for (StackTraceElement element : e.getStackTrace()) {
                    writer.write(element.toString() + "\n");
                }
                
                System.out.println("Exceção capturada e salva no arquivo: " + randomFileName);
            } catch (IOException ioException) {
                System.err.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}