import Foundation

struct NotesManager {

  private var notes: [Note] = []
  private var nextID = 1
  private static let fileName = "notes.json"

  // Инициализатор - загружаем заметки при создании
  init() {
    self.notes = Self.loadNotesFromFile()
    // Пересчитываем nextID на основе загруженных заметок
    self.nextID = (notes.map { $0.id }.max() ?? 0) + 1
  }

  func allNotes() -> [Note] {
    notes
  }

  mutating func addNote(_ title: String?, _ text: String) {
    let normalTitle = title ?? Messages.emptyTitle
    let note = Note(id: nextID, title: normalTitle, text: text)
    notes.append(note)
    nextID += 1
    saveNotesToFile()
  }
  
  mutating func deleteNote(_ index: Int) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes.remove(at: index)
    saveNotesToFile()
    return true
  }

  mutating func editNoteTitle(_ index: Int, _ newTitle: String) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes[index].title = newTitle
    saveNotesToFile()
    return true
  }

  mutating func editNoteText(_ index: Int, _ newText: String) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes[index].text = newText
    saveNotesToFile()
    return true
  }

  func findNoteByIndex(_ index: Int) -> Note? {
    guard index >= 0 && index < notes.count else { 
      return nil 
    }

    return notes[index]
  }

  func findNoteByWord(_ word: String) -> [Note] {
      guard !word.isEmpty else { return [] }

      var result: [Note] = []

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

      for note in notes {
          let titleContains = containsWord(note.title, word)
          let textContains = containsWord(note.text, word)
          
          if titleContains || textContains {
              result.append(note)
          }
      }
    
      return result
  }

  // Работа с JSON

  private static func getFileURL() -> URL {
    if let doc = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first {
      return doc.appendingPathComponent(Self.fileName)
    } else {
      return URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent(Self.fileName)
    }
  }

  private static func loadNotesFromFile() -> [Note] {
    let fileURL = getFileURL()

    // Проверяем, существует ли файл
    guard FileManager.default.fileExists(atPath: fileURL.path) else {
        print("📄 Файл notes.json не найден, начинаем с чистого листа")
        return []
    }

    do {
      let data = try Data(contentsOf: fileURL)
      let decoder = JSONDecoder()
      let notes = try decoder.decode([Note].self, from: data)
      return notes
    } catch {
        print("❌ Ошибка загрузки JSON: \(error.localizedDescription)")
        return []
    } 
  }

  private func saveNotesToFile() {
    let encoder = JSONEncoder()
    encoder.outputFormatting = .prettyPrinted

    do {
      let data = try encoder.encode(notes)
      try data.write(to: Self.getFileURL())
    } catch { 
        print("Ошибка кодирования: \(error.localizedDescription)") 
    }
  }

}