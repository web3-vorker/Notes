struct NotesManager {

  private var notes: [Note] = []
  private var nextID = 1

  func allNotes() -> [Note] {
    notes
  }

  mutating func addNote(_ title: String?, _ text: String) {
    let normalTitle = title ?? "Без названия"
    let note = Note(id: nextID, title: normalTitle, text: text)
    notes.append(note)
    nextID += 1
  }
  
  mutating func deleteNote(_ index: Int) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes.remove(at: index)
    return true
  }

  mutating func editNoteTitle(_ index: Int, _ newTitle: String) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes[index].title = newTitle
    return true
  }

  mutating func editNoteText(_ index: Int, _ newText: String) -> Bool {
    guard index >= 0 && index < notes.count else { return false }

    notes[index].text = newText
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

}
