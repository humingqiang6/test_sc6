# Exemplo de concorrência com processos em Elixir

# Função para simular trabalho em um processo
defmodule Worker do
  def work(name, times) do
    Enum.each(1..times, fn i ->
      IO.puts("#{name} - Tarefa #{i}")
      :timer.sleep(1000)  # Espera 1 segundo
    end)
    IO.puts("#{name} concluído!")
  end
end

# Iniciando múltiplos processos concorrentes
processes = [
  Task.async(fn -> Worker.work("Processo A", 3) end),
  Task.async(fn -> Worker.work("Processo B", 3) end),
  Task.async(fn -> Worker.work("Processo C", 3) end)
]

# Aguardando todos os processos terminarem
Task.await_many(processes)

# Demonstração de envio de mensagens entre processos
IO.puts("\nDemonstração de comunicação entre processos:")
parent = self()

# Criando um novo processo que envia mensagem de volta
spawn(fn ->
  send(parent, {:hello, "Olá do processo filho!"})
end)

# Recebendo a mensagem
receive do
  {:hello, message} ->
    IO.puts(message)
after
  5000 -> # Timeout de 5 segundos
    IO.puts("Nenhuma mensagem recebida")
end

# Exemplo de uso de agentes (processos com estado)
agent = Agent.start_link(fn -> 0 end, name: :counter)

# Incrementando o contador em paralelo
Enum.each(1..5, fn _ ->
  spawn(fn ->
    Agent.update(:counter, &(&1 + 1))
    IO.puts("Contador atual: #{Agent.get(:counter, &(&1))}")
  end)
end)

:timer.sleep(1000) # Espera para garantir que todas as atualizações sejam processadas

IO.puts("Valor final do contador: #{Agent.get(:counter, &(&1))}")

# Finalizando o agente
Agent.stop(:counter)

IO.puts("\nExemplo de concorrência concluído!")
