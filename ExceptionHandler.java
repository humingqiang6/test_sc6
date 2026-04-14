import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.UUID;

public class ExceptionHandler {
    public static void main(String[] args) {
        try {
            // Lançar uma exceção deliberadamente
            throw new IllegalArgumentException("Esta é uma exceção de exemplo!");
        } catch (Exception e) {
            // Capturar a exceção
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerar nome aleatório para o arquivo
            String randomFileName = "exception_" + UUID.randomUUID().toString() + ".txt";
            
            // Salvar a exceção no arquivo
            saveExceptionToFile(e, randomFileName);
        }
    }
    
    private static void saveExceptionToFile(Exception e, String fileName) {
        try (PrintWriter writer = new PrintWriter(new FileWriter(fileName))) {
            writer.println("Arquivo de log de exceção");
            writer.println("Nome do arquivo: " + fileName);
            writer.println("Data: " + new java.util.Date());
            writer.println("=================================");
            writer.println();
            e.printStackTrace(writer);
            System.out.println("Exceção salva no arquivo: " + fileName);
        } catch (IOException ioException) {
            System.err.println("Erro ao salvar exceção no arquivo: " + ioException.getMessage());
            ioException.printStackTrace();
        }
    }
}
