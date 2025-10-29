namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Определение структуры заказа
struct Order {
  1: i64 id,
  2: string customer_name,
  3: string customer_email,
  4: list<OrderItem> items,
  5: double total_amount,
  6: string status,
  7: string created_at
}

// Определение структуры элемента заказа
struct OrderItem {
  1: i64 product_id,
  2: string product_name,
  3: i32 quantity,
  4: double price
}

// Определение исключения для ошибок
exception OrderException {
  1: string message
}

// Определение сервиса для обработки заказов
service OrderService {
  // Создать новый заказ
  i64 createOrder(1: Order order) throws (1: OrderException ex),
  
  // Получить заказ по ID
  Order getOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Обновить статус заказа
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderException ex),
  
  // Получить все заказы клиента
  list<Order> getOrdersByCustomer(1: string customerEmail) throws (1: OrderException ex),
  
  // Удалить заказ
  bool deleteOrder(1: i64 orderId) throws (1: OrderException ex),
  
  // Получить статистику заказов
  map<string, i32> getOrderStats()
}