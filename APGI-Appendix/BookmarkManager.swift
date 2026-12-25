import Combine
import SwiftUI

@MainActor
protocol BookmarkStorage {
  func loadBookmarks() throws -> [String]?
  func storeBookmarks(_ bookmarks: [String]) -> Bool
  func deleteBookmarks() -> Bool
}

extension KeychainHelper: BookmarkStorage {
  func storeBookmarks(_ bookmarks: [String]) -> Bool {
    self.save(object: bookmarks, for: "APGIBookmarks")
  }

  func deleteBookmarks() -> Bool {
    self.delete(for: "APGIBookmarks")
  }
}

/// Bookmark manager with persistence and feedback
@MainActor
final class BookmarkManager: ObservableObject {
  @Published private(set) var bookmarks: [String] = []
  @Published private(set) var lastAction: BookmarkAction?
  @Published var storageError: String?

  static let shared = BookmarkManager()

  private let storage: any BookmarkStorage
  private let defaults: UserDefaults
  private let notifications: NotificationCenter
  private var needsReload = false
  private var feedbackTask: Task<Void, Never>?

  enum BookmarkAction {
    case added(String)
    case removed(String)

    var message: String {
      switch self {
      case .added(let title): return "Bookmark added: \(title)"
      case .removed(let title): return "Bookmark removed: \(title)"
      }
    }
  }

  init(
    storage: any BookmarkStorage = KeychainHelper.shared,
    defaults: UserDefaults = .standard, notifications: NotificationCenter = .default
  ) {
    self.storage = storage
    self.defaults = defaults
    self.notifications = notifications
    self.loadBookmarks()
    notifications.addObserver(
      self, selector: #selector(self.handleClearAllBookmarks), name: .clearAllBookmarks, object: nil)
  }

  deinit {
    notifications.removeObserver(self)
  }

  func addBookmark(_ tab: Tab) {
    if self.needsReload { self.loadBookmarks() }
    guard !self.needsReload, !self.isBookmarked(tab),
      self.save(self.bookmarks + [tab.id]) else { return }
    self.showFeedback(.added(tab.shortTitle))
  }

  func removeBookmark(_ tab: Tab) {
    if self.needsReload { self.loadBookmarks() }
    guard !self.needsReload, self.isBookmarked(tab),
      self.save(self.bookmarks.filter { $0 != tab.id }) else { return }
    self.showFeedback(.removed(tab.shortTitle))
  }

  func moveBookmarks(from offsets: IndexSet, to destination: Int) {
    var updated = self.bookmarks
    updated.move(fromOffsets: offsets, toOffset: destination)
    _ = self.save(updated)
  }

  func persistCurrentBookmarksIfEnabled() {
    guard self.defaults.object(forKey: "autoSaveBookmarks") as? Bool != false else { return }
    _ = self.save(self.bookmarks)
  }

  private func showFeedback(_ action: BookmarkAction) {
    self.lastAction = action
    self.feedbackTask?.cancel()
    self.feedbackTask = Task { [weak self] in
      try? await Task.sleep(for: .seconds(3))
      guard !Task.isCancelled else { return }
      self?.lastAction = nil
    }
  }

  @objc private func handleClearAllBookmarks() {
    guard self.storage.deleteBookmarks() else {
      self.storageError = "Could not delete saved bookmarks. Please try again."
      return
    }
    self.clearLegacyBookmarks()
    self.bookmarks = []
    self.needsReload = false
    self.storageError = nil
    self.lastAction = nil
  }

  func isBookmarked(_ tab: Tab) -> Bool {
    self.bookmarks.contains(tab.id)
  }

  private func loadBookmarks() {
    do {
      let saved = try self.storage.loadBookmarks()
      self.needsReload = false
      self.storageError = nil
      if let saved {
        self.bookmarks = saved
      } else if let legacy = self.defaults.stringArray(forKey: "APGIBookmarks")
        ?? self.defaults.stringArray(forKey: "bookmarkedTabs") {
        self.bookmarks = legacy
        _ = self.save(legacy)
      }
    } catch {
      // A locked Keychain or a decoding failure is not an empty collection.
      self.needsReload = true
      self.storageError = "Could not read saved bookmarks. Unlock your device and try again."
    }
  }

  private func clearLegacyBookmarks() {
    self.defaults.removeObject(forKey: "APGIBookmarks")
    self.defaults.removeObject(forKey: "bookmarkedTabs")
  }

  private func save(_ bookmarks: [String]) -> Bool {
    guard !self.needsReload else {
      self.lastAction = nil
      self.storageError = "Could not save bookmarks. Please try again."
      return false
    }
    if self.defaults.object(forKey: "autoSaveBookmarks") as? Bool != false,
      !self.storage.storeBookmarks(bookmarks) {
      self.lastAction = nil
      self.storageError = "Could not save bookmarks. Please try again."
      return false
    }
    self.bookmarks = bookmarks
    self.storageError = nil
    self.clearLegacyBookmarks()
    return true
  }
}
