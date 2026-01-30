struct Note {
  let id: Int
  var title: String
  var text: String
}

enum Messages {
  static let invalidChoice = "❌ Неверный выбор. Введите число от 1 до"
  static let invalidInput = "❌ Ошибка: введите корректное значение"
  static let emptyTitle = "Без названия"
}

struct NotesManager {

  private var notes: [Note] = []
  private var nextID = 1

  func showAllNotes() {
    if notes.isEmpty {
      print("Список задач пуст")
      return
    }

    print("📋 Все заметки (\(notes.count)):\n")
    for (index, note) in notes.enumerated() {
      print("""
      \(index + 1). Название: \(note.title)
        Содеражание: \(note.text)
      """)
    }
  }

  mutating func addNote(_ title: String?, _ text: String) -> String {
    let normalTitle = title ?? "Без названия"
    let note = Note(id: nextID, title: normalTitle, text: text)
    let currentID = nextID
    notes.append(note)
    nextID += 1
    return """
    📝 Добавлена заметка #\(currentID)
    Название: \(normalTitle)
    Содержание: \(text)
    """
  }
  
  mutating func deleteNote(_ index: Int) -> String {
    guard index >= 0 && index < notes.count else { 
      return "Задача не найдена" 
    }

    let note = notes[index]
    notes.remove(at: index)
    return """
    Удалена заметка:
    Название: \(note.title)
    Содержание: \(note.text)
    """
  }

  mutating func editNoteTitle(_ index: Int, _ newTitle: String) -> String {
    guard index >= 0 && index < notes.count else { 
      return "Задача не найдена" 
    }

    notes[index].title = newTitle
    return """
    Название заметки номер \(index + 1) изменено ✅
    Новое название: \(newTitle)
    """
  }

  mutating func editNoteText(_ index: Int, _ newText: String) -> String {
    guard index >= 0 && index < notes.count else { 
      return "Задача не найдена" 
    }

    notes[index].text = newText
    return """
    Содержание заметки номер \(index + 1) изменено ✅
    Новое содержание: \(newText)
    """
  }

  func findNoteByIndex(_ index: Int) -> String {
    guard index >= 0 && index < notes.count else { 
      return "Задача не найдена" 
    }

    let note = notes[index]
    return """
    Заметка \(index + 1)
    Название: \(note.title)
    Содержание: \(note.text)
    """ 
  }

  func findNoteByWord(_ word: String) -> String {
      guard !word.isEmpty else { return "Введите слово для поиска" }

      var result = "🔍 Результаты поиска \"\(word)\":\n"
      var foundCount = 0
      
      // Своя простая функция поиска
      func containsWord(_ text: String, _ word: String) -> Bool {
          let lowerText = text.lowercased()
          let lowerWord = word.lowercased()
          
          // Простой поиск подстроки
          if lowerText.count < lowerWord.count { return false }
          
          for i in 0...(lowerText.count - lowerWord.count) {
              let start = lowerText.index(lowerText.startIndex, offsetBy: i)
              let end = lowerText.index(start, offsetBy: lowerWord.count)
              let substring = lowerText[start..<end]
              
              if substring == lowerWord {
                  return true
              }
          }
          return false
      }

      for (index, note) in notes.enumerated() {
          let titleContains = containsWord(note.title, word)
          let textContains = containsWord(note.text, word)
          
          if titleContains || textContains {
              foundCount += 1
              result += """
              
              \(foundCount). Заметка #\(index + 1) [ID: \(note.id)]
              📌 Название: \(note.title)
              📝 Содержание: \(note.text)
              ---
              """
          }
      }
      
      if foundCount == 0 {
          return "😞 По запросу \"\(word)\" ничего не найдено"
      }
    
      return result + "\n✅ Найдено заметок: \(foundCount)"
  }

}


// Очистка консоли
func clearScreen() {
    print("\u{001B}[2J\u{001B}[H]")
}


func promptForContinue() -> Bool {
    while true {
        print("""
        
        ─────────────────────────────
        Выберите действие:
        1. Вернуться в меню
        2. Выйти
        ─────────────────────────────
        """)
        
        guard let input = readLine(), let choice = Int(input) else {
            print("\n\(Messages.invalidInput)")
            continue
        }
        
        switch choice {
        case 1:
          clearScreen() // Очистка
          return false // Продолжить программу
        case 2:
          clearScreen() // Очистка
          print("\n👋 Выход...")
          return true // Завершить программу
        default:
            print("\n\(Messages.invalidInput)")
        }
    }
}


var manager = NotesManager()

var exit = false
while !exit {

  // Очищаем меню
  clearScreen()

    // 📋 Отображение главного меню
    print("""
    ┌─────────────────────────────────────────────┐
    │            📓 NOTES MANAGER 📓              │
    ├─────────────────────────────────────────────┤
    │                                             │
    │  Добро пожаловать в управление заметками!   │
    │                                             │
    ├─────────────────────────────────────────────┤
    │  🆕 1. Создать заметку                      │
    │  📜 2. Список заметок                       │
    │  🔍 3. Поиск                                │
    │  ✏️ 4. Изменить                             │
    │  ❌ 5. Удалить                              │
    │  🚪 6. Выйти                                │
    └─────────────────────────────────────────────┘
    """)

    // 📥 Получение выбора пользователя
    guard let input = readLine(), let choise = Int(input) else {
        print(Messages.invalidInput)
        continue
    }

    // 🔀 Обработка выбора пользователя
    switch choise {
        // 📝 Создание новой заметки
        case 1: 
            // Ввод названия заметки
            print("Введите название заметки (необязятельно): ")
            guard let title = readLine() else {
                print(Messages.invalidInput)
                continue
            }

            // Ввод текста заметки
            print("Введите текст заметки (обязательно): ")
            guard let text = readLine(), !text.isEmpty else {
                print(Messages.invalidInput)
                continue
            }

            // Добавление заметки и вывод результата
            let result = manager.addNote(title, text)
            print(result)

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }
        
        // 📋 Показать список заметок
        case 2: 
            manager.showAllNotes()

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }

        // 🔍 Поиск заметки
        case 3: 
            var searchCompleted = false
            while !searchCompleted {
                // Выбор метода поиска
                print("""
                Поиск заметки (выберите a или b)
                a. Поиск по номеру 
                b. Поиск по слову
                """)

                guard let choice = readLine(), !choice.isEmpty else {
                    print(Messages.invalidInput)
                    continue
                }

                switch choice {
                    // 🔢 Поиск по номеру
                    case "a": 
                        print("Введите номер заметки: ")
                        guard let input = readLine(), let index = Int(input) else {
                            print(Messages.invalidInput)
                            continue
                        }

                        let result = manager.findNoteByIndex(index - 1)
                        print(result)
                        searchCompleted = true

                    // 🔤 Поиск по слову
                    case "b": 
                        print("Введите слово: ")
                        guard let word = readLine(), !word.isEmpty else {
                            print(Messages.invalidInput)
                            continue
                        }

                        let result = manager.findNoteByWord(word)
                        print(result)
                        searchCompleted = true

                    default: 
                        print(Messages.invalidInput)
                        continue 
                }
            }

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }

        // ✏️ Изменение заметки
        case 4: 
            manager.showAllNotes()

            var searchCompleted = false
            while !searchCompleted {
                // Выбор заметки для изменения
                print("\nВыберите номер заметки, которую хотите изменить: ")
                guard let input = readLine(), let index = Int(input) else {
                    print(Messages.invalidInput)
                    continue    
                }

                // Выбор что изменить
                print("""
                Выберите что хотите изменить: 
                a. Название
                b. Содержание 
                """)
                guard let choice = readLine(), !choice.isEmpty else {
                    print(Messages.invalidInput)
                    continue
                }

                switch choice {
                    // 📝 Изменение названия
                    case "a": 
                        print("Введите новое название заметки: ")
                        guard let newTitle = readLine(), !newTitle.isEmpty else {
                            print(Messages.invalidInput)
                            continue
                        }

                        let result = manager.editNoteTitle(index - 1, newTitle)
                        print(result)
                        searchCompleted = true

                    // 📝 Изменение содержания
                    case "b": 
                        print("Введите новый текст заметки: ")
                        guard let newText = readLine(), !newText.isEmpty else {
                            print(Messages.invalidInput)
                            continue
                        }

                        let result = manager.editNoteText(index - 1, newText)
                        print(result)
                        searchCompleted = true

                    default:
                        print(Messages.invalidInput)
                        continue
                }
            }

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }

        // ❌ Удаление заметки
        case 5: 
            manager.showAllNotes()

            print("Выберите номер заметки для удаления: ")
            guard let input = readLine(), let index = Int(input) else {
                print(Messages.invalidInput)
                continue
            }

            let result = manager.deleteNote(index - 1)
            print(result)

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }

        // 🚪 Выход из программы
        case 6:
            print("Выход...")
            exit = true

        // ⚠️ Неверный выбор
        default:
            print(Messages.invalidChoice)
            continue
    }
}