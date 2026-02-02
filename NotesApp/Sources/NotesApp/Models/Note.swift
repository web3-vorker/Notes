import Foundation

struct Note: Codable {
  let id: Int
  var title: String
  var text: String
}

enum Messages {
  static let invalidChoice = "❌ Неверный выбор. Введите число от 1 до"
  static let invalidInput = "❌ Ошибка: введите корректное значение"
  static let emptyTitle = "Без названия"
}
