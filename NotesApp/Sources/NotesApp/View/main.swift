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


func showMenu() {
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
}


func allNotes() {
    let notes = manager.allNotes()
    if notes.isEmpty {
        print("\n⚠️ Список заметок пуст.\n")

        // ⏭️ Выбор дальнейшего действия 
        if promptForContinue() { exit = true }
    }
            
    for note in notes {
        print("""
        \n
        ─────────────────────────────
        🆔 Номер: \(note.id)
        📝 Название: \(note.title)
        📄 Текст: \(note.text)
        \n
        """)
    }
    
    // ⏭️ Выбор дальнейшего действия 
    if promptForContinue() { exit = true }
}


var manager = NotesManager()

var exit = false
while !exit {

  // Очищаем меню
  clearScreen()

    // 📋 Отображение главного меню
    showMenu()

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
            manager.addNote(title, text)
            print("""
            \n
            ✅ Заметка успешно создана!
            ─────────────────────────────
            ️Название: \(title)
            Текст: \(text)
            \n
            """)

            // ⏭️ Выбор дальнейшего действия 
            if promptForContinue() { exit = true }
        

        // 📋 Показать список заметок
        case 2: 
            allNotes()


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

                        if let result = manager.findNoteByIndex(index - 1) {
                            print("""
                            \n
                            📄 Найдена заметка:
                            ─────────────────────────────
                            🆔 Номер: \(result.id)
                            📝 Название: \(result.title)
                            📄 Текст: \(result.text)
                            \n
                            """)
                        } else {
                            print("Заметка не найдена")
                        }
                        
                        searchCompleted = true

                    // 🔤 Поиск по слову
                    case "b": 
                        print("Введите слово: ")
                        guard let word = readLine(), !word.isEmpty else {
                            print(Messages.invalidInput)
                            continue
                        }

                        let result = manager.findNoteByWord(word)
                        
                        if result.isEmpty {
                            print("Заметки не найдены")
                        } else {
                            print("\n📄 Найдены заметки:")
                            for note in result {
                                print("""
                                \n
                                ─────────────────────────────
                                🆔 Номер: \(note.id)
                                📝 Название: \(note.title)
                                📄 Текст: \(note.text)
                                \n
                                """)
                            }
                        }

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
            allNotes()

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

                        if manager.editNoteTitle(index - 1, newTitle) {
                            print("""
                            \n
                            ✅ Название заметки успешно изменено!
                            ─────────────────────────────
                            Новое название: \(newTitle)
                            \n
                            """)
                        } else {
                            print("Неверный номер заметки")
                            continue
                        }

                        searchCompleted = true

                    // 📝 Изменение содержания
                    case "b": 
                        print("Введите новый текст заметки: ")
                        guard let newText = readLine(), !newText.isEmpty else {
                            print(Messages.invalidInput)
                            continue
                        }

                        if manager.editNoteText(index - 1, newText) {
                            print("""
                            \n
                            ✅ Текст заметки успешно изменен!
                            ─────────────────────────────
                            Новый текст: \(newText)
                            \n
                            """)
                        } else {
                            print("Неверный номер заметки")
                        }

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
            allNotes()

            print("Выберите номер заметки для удаления: ")
            guard let input = readLine(), let index = Int(input) else {
                print(Messages.invalidInput)
                continue
            }

            if manager.deleteNote(index - 1) {
                print("\n✅ Заметка успешно удалена!\n")
            } else {
                print("\n❌ Неверный номер заметки\n")
            }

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
