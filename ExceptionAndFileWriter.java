import java.io.FileWriter;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Random;

public class ExceptionAndFileWriter {
    public static void main(String[] args) {
        try {
            // Lançando uma exceção intencionalmente
            throw new IllegalArgumentException("Esta é uma exceção lançada intencionalmente!");
        } catch (IllegalArgumentException e) {
            System.out.println("Exceção capturada: " + e.getMessage());
            
            // Gerando um nome de arquivo aleatório
            String fileName = generateRandomFileName();
            
            // Salvando a mensagem da exceção em um arquivo
            try (FileWriter fileWriter = new FileWriter(fileName);
                 PrintWriter printWriter = new PrintWriter(fileWriter)) {
                printWriter.write("Exceção capturada: " + e.getMessage() + "\n");
                printWriter.write("StackTrace:\n");
                e.printStackTrace(printWriter);
                System.out.println("Exceção salva no arquivo: " + fileName);
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
    
    private static String generateRandomFileName() {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789";
        StringBuilder fileName = new StringBuilder();
        Random random = new Random();
        
        // Gerando um nome com 10 caracteres aleatórios
        for (int i = 0; i < 10; i++) {
            fileName.append(characters.charAt(random.nextInt(characters.length())));
        }
        
        fileName.append(".txt");
        return fileName.toString();
    }
}