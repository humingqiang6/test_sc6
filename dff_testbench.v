// Тестовая плата для D-триггера
module dff_testbench;
  
  // Объявление сигналов
  reg clk;
  reg reset;
  reg d;
  wire q, q_bar;
  
  // Инстанс D-триггера (предполагаем, что модуль называется d_flipflop)
  d_flipflop uut (
    .clk(clk),
    .reset(reset),
    .d(d),
    .q(q),
    .q_bar(q_bar)
  );
  
  // Генерация тактового сигнала (период 10 временных единиц)
  initial begin
    clk = 0;
    forever #5 clk = ~clk;  // Переключение каждые 5 единиц
  end
  
  // Тестирование
  initial begin
    // Инициализация сигналов
    reset = 1;
    d = 0;
    
    // Сброс
    #15;
    reset = 0;
    
    // Тестовые векторы
    #10 d = 1;      // Установка D в 1
    #10 d = 0;      // Установка D в 0
    #10 d = 1;      // Установка D в 1
    #10 d = 0;      // Установка D в 0
    
    // Завершение симуляции
    #20 $finish;
  end
  
  // Мониторинг сигналов
  initial begin
    $monitor("Time: %0t | CLK: %b | RESET: %b | D: %b | Q: %b | Q_BAR: %b", 
             $time, clk, reset, d, q, q_bar);
  end

endmodule

// Простой D-триггер для тестирования (если отдельно не определен)
module d_flipflop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_bar
);

  assign q_bar = ~q;

  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule