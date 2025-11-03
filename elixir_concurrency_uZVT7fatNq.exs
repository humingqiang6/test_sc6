# Exemplo de concorrência em Elixir usando processos

defmodule ConcurrencyExample do
  # Função para demonstrar o uso de processos com spawn
  def basic_process do
    # Criando um novo processo
    pid = spawn(fn -> 
      receive do
        {:hello, name} -> 
          IO.puts("Olá, #{name}!")
      end
    end)
    
    # Enviando uma mensagem para o processo
    send(pid, {:hello, "Elixir"})
    
    pid
  end
  
  # Função para demonstrar múltiplos processos
  def multiple_processes do
    processes = for n <- 1..5 do
      spawn(fn -> 
        Process.sleep(:rand.uniform(1000)) # Espera aleatória
        IO.puts("Processo #{n} finalizado")
      end)
    end
    
    # Aguardando todos os processos terminarem
    Process.sleep(2000)
    processes
  end
  
  # Exemplo de servidor simples com estado
  def simple_server do
    # Iniciar o servidor
    server_pid = spawn(fn -> server_loop(0) end)
    
    # Enviando mensagens para incrementar o contador
    send(server_pid, {:increment, self()})
    send(server_pid, {:increment, self()})
    send(server_pid, {:get_count, self()})
    
    receive do
      {:count, count} -> IO.puts("Contador final: #{count}")
    after
      1000 -> IO.puts("Tempo esgotado")
    end
    
    server_pid
  end
  
  # Loop do servidor com estado
  defp server_loop(count) do
    receive do
      {:increment, sender} ->
        send(sender, :incremented)
        server_loop(count + 1)
      {:get_count, sender} ->
        send(sender, {:count, count})
        server_loop(count)
    end
  end
  
  # Exemplo de uso de Tasks para concorrência
  def task_example do
    tasks = for n <- 1..3 do
      Task.async(fn -> 
        Process.sleep(:rand.uniform(1000))
        n * n
      end)
    end
    
    # Coletando os resultados
    results = Task.await_many(tasks)
    IO.inspect(results, label: "Resultados das tarefas")
    
    tasks
  end
  
  # Exemplo de processos que se comunicam entre si
  def process_communication do
    parent = self()
    
    # Criando processo produtor
    producer = spawn(fn ->
      for i <- 1..5 do
        send(parent, {:data, i})
        Process.sleep(200)
      end
      send(parent, :done)
    end)
    
    # Recebendo dados do produtor
    receive_loop()
    
    producer
  end
  
  defp receive_loop do
    receive do
      {:data, value} ->
        IO.puts("Recebido: #{value}")
        receive_loop()
      :done ->
        IO.puts("Recebimento concluído")
    after
      2000 ->
        IO.puts("Tempo esgotado")
    end
  end
end

# Executando os exemplos
IO.puts("=== Exemplo de processo básico ===")
ConcurrencyExample.basic_process()

IO.puts("\n=== Exemplo de múltiplos processos ===")
ConcurrencyExample.multiple_processes()

IO.puts("\n=== Exemplo de servidor simples ===")
ConcurrencyExample.simple_server()

IO.puts("\n=== Exemplo de Tasks ===")
ConcurrencyExample.task_example()

IO.puts("\n=== Exemplo de comunicação entre processos ===")
ConcurrencyExample.process_communication()

IO.puts("\nTodos os exemplos foram executados!")