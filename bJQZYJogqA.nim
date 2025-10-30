# Процедура для вывода таблицы умножения
proc multiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Определяем ширину самого большого числа для выравнивания
  let maxVal = size * size
  let cellWidth = len($maxVal) + 1
  
  # Вспомогательная функция для создания строки с пробелами
  proc spaces(n: int): string =
    result = ""
    for i in 0..<n:
      result.add(' ')
  
  # Выводим заголовок
  stdout.write(" " & spaces(cellWidth))
  for j in 1..size:
    let s = $j
    let padding = cellWidth - len(s)
    stdout.write(s & spaces(padding))
  stdout.write("\n")
  
  # Разделитель
  stdout.write(" " & spaces(cellWidth))
  for j in 1..size:
    for k in 1..cellWidth:
      stdout.write("-")
  stdout.write("\n")
  
  # Выводим строки таблицы
  for i in 1..size:
    let s = $i
    let padding = cellWidth - len(s)
    stdout.write(s & spaces(padding-1) & "|")
    for j in 1..size:
      let product = $(i * j)
      let padding = cellWidth - len(product)
      stdout.write(product & spaces(padding))
    stdout.write("\n")

# Пример использования
multiplicationTable(10)