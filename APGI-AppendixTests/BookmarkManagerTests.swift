import XCTest

@testable import APGI_Appendix

// MARK: - Bookmark Manager Tests

@MainActor
final class BookmarkManagerTests: XCTestCase {

  private final class MemoryStore: BookmarkStorage {
    var saved: [String]?
    var readable = true
    var writable = true

    func loadBookmarks() throws -> [String]? {
      guard self.readable else { throw CocoaError(.fileReadNoPermission) }
      return self.saved
    }

    func storeBookmarks(_ bookmarks: [String]) -> Bool {
      guard self.writable else { return false }
      self.saved = bookmarks
      return true
    }

    func deleteBookmarks() -> Bool {
      guard self.writable else { return false }
      self.saved = nil
      return true
    }
  }

  private let storage = MemoryStore()
  private let notifications = NotificationCenter()
  private let suite = "APGI-BookmarkTests-" + UUID().uuidString
  private lazy var defaults: UserDefaults = {
    guard let defaults = UserDefaults(suiteName: self.suite) else {
      preconditionFailure("Cannot create test defaults")
    }
    return defaults
  }()
  private lazy var bookmarkManager = self.makeManager()

  private func makeManager() -> BookmarkManager {
    BookmarkManager(storage: self.storage, defaults: self.defaults, notifications: self.notifications)
  }

  // MARK: - Add Bookmark Tests

  func testAddBookmark() {
    let tab = Tab.methodology

    XCTAssertFalse(bookmarkManager.isBookmarked(tab))

    bookmarkManager.addBookmark(tab)

    XCTAssertTrue(bookmarkManager.isBookmarked(tab))
    XCTAssertEqual(bookmarkManager.bookmarks.count, 1)
    XCTAssertEqual(bookmarkManager.bookmarks.first, tab.id)
  }

  func testAddDuplicateBookmark() {
    let tab = Tab.mathematicalModel

    bookmarkManager.addBookmark(tab)
    XCTAssertEqual(bookmarkManager.bookmarks.count, 1)

    // Try to add the same bookmark again
    bookmarkManager.addBookmark(tab)

    // Should not create duplicate
    XCTAssertEqual(bookmarkManager.bookmarks.count, 1)
  }

  func testAddMultipleBookmarks() {
    let tabs: [Tab] = [.methodology, .mathematicalModel, .biologicalImplementation]

    for tab in tabs {
      bookmarkManager.addBookmark(tab)
    }

    XCTAssertEqual(bookmarkManager.bookmarks.count, 3)

    for tab in tabs {
      XCTAssertTrue(bookmarkManager.isBookmarked(tab))
    }
  }

  func testAddBookmarkActionNotification() {
    let tab = Tab.epistemicStandards
    let expectation = XCTestExpectation(description: "Bookmark action notification")

    bookmarkManager.addBookmark(tab)

    // Verify the lastAction is set correctly
    if let action = bookmarkManager.lastAction {
      switch action {
      case .added(let title):
        XCTAssertEqual(title, tab.shortTitle)
        expectation.fulfill()
      case .removed:
        XCTFail("Should be added action, not removed")
      }
    } else {
      XCTFail("Last action should be set")
    }

    wait(for: [expectation], timeout: 0.1)
  }

  // MARK: - Remove Bookmark Tests

  func testRemoveBookmark() {
    let tab = Tab.lifeStages

    bookmarkManager.addBookmark(tab)
    XCTAssertTrue(bookmarkManager.isBookmarked(tab))

    bookmarkManager.removeBookmark(tab)

    XCTAssertFalse(bookmarkManager.isBookmarked(tab))
    XCTAssertEqual(bookmarkManager.bookmarks.count, 0)
  }

  func testRemoveNonExistentBookmark() {
    let tab = Tab.glossary

    // Try to remove a bookmark that was never added
    bookmarkManager.removeBookmark(tab)

    XCTAssertEqual(bookmarkManager.bookmarks.count, 0)
    // Should not crash or cause issues
  }

  func testRemoveBookmarkActionNotification() {
    let tab = Tab.bibliography

    bookmarkManager.addBookmark(tab)

    let expectation = XCTestExpectation(description: "Bookmark removal notification")

    bookmarkManager.removeBookmark(tab)

    // Verify the lastAction is set correctly
    if let action = bookmarkManager.lastAction {
      switch action {
      case .added:
        XCTFail("Should be removed action, not added")
      case .removed(let title):
        XCTAssertEqual(title, tab.shortTitle)
        expectation.fulfill()
      }
    } else {
      XCTFail("Last action should be set")
    }

    wait(for: [expectation], timeout: 0.1)
  }

  func testRemoveOneOfMultipleBookmarks() {
    let tabs: [Tab] = [.methodology, .mathematicalModel, .biologicalImplementation]

    for tab in tabs {
      bookmarkManager.addBookmark(tab)
    }

    XCTAssertEqual(bookmarkManager.bookmarks.count, 3)

    bookmarkManager.removeBookmark(.mathematicalModel)

    XCTAssertEqual(bookmarkManager.bookmarks.count, 2)
    XCTAssertTrue(bookmarkManager.isBookmarked(.methodology))
    XCTAssertFalse(bookmarkManager.isBookmarked(.mathematicalModel))
    XCTAssertTrue(bookmarkManager.isBookmarked(.biologicalImplementation))
  }

  // MARK: - Clear All Bookmarks Tests

  func testClearAllBookmarks() {
    let tabs: [Tab] = [.methodology, .mathematicalModel, .biologicalImplementation]

    for tab in tabs {
      bookmarkManager.addBookmark(tab)
    }

    XCTAssertEqual(bookmarkManager.bookmarks.count, 3)

    // Post the clear notification
    self.notifications.post(name: .clearAllBookmarks, object: nil)

    // Wait for notification to be processed
    let expectation = XCTestExpectation(description: "Clear bookmarks notification")
    DispatchQueue.main.async {
      expectation.fulfill()
    }
    wait(for: [expectation], timeout: 0.1)

    XCTAssertEqual(bookmarkManager.bookmarks.count, 0)
  }

  func testClearAllBookmarksWhenEmpty() {
    // Clear when already empty should not cause issues
    self.notifications.post(name: .clearAllBookmarks, object: nil)

    let expectation = XCTestExpectation(description: "Clear empty bookmarks")
    DispatchQueue.main.async {
      expectation.fulfill()
    }
    wait(for: [expectation], timeout: 0.1)

    XCTAssertEqual(bookmarkManager.bookmarks.count, 0)
  }

  // MARK: - Persistence Tests

  func testBookmarkPersistence() {
    let tab = Tab.apgiStatement

    bookmarkManager.addBookmark(tab)

    // Create a new instance to test persistence
    let newManager = self.makeManager()

    XCTAssertTrue(newManager.isBookmarked(tab))
    XCTAssertEqual(newManager.bookmarks.count, 1)
  }

  func testPersistenceAcrossInstances() {
    let tabs: [Tab] = [.ignitionTimeline, .neuromodulatorEffects, .apgiSimulator]

    for tab in tabs {
      bookmarkManager.addBookmark(tab)
    }

    // Create fresh instance
    let newManager = self.makeManager()

    XCTAssertEqual(newManager.bookmarks.count, 3)

    for tab in tabs {
      XCTAssertTrue(newManager.isBookmarked(tab))
    }
  }

  // MARK: - Migration Tests

  func testLegacyMigrationRemovesDefaultsOnlyAfterPersistence() {
    defer { self.defaults.removePersistentDomain(forName: self.suite) }
    for key in ["APGIBookmarks", "bookmarkedTabs"] {
      self.storage.saved = nil
      let ids = [Tab.methodology.id, Tab.glossary.id]
      self.defaults.set(ids, forKey: key)
      self.storage.writable = false
      XCTAssertEqual(self.makeManager().bookmarks, ids)
      XCTAssertEqual(self.defaults.stringArray(forKey: key), ids)
      self.storage.writable = true
      XCTAssertEqual(self.makeManager().bookmarks, ids)
      XCTAssertEqual(self.storage.saved, ids)
      XCTAssertNil(self.defaults.object(forKey: key))
    }
  }

  func testReadFailureCannotOverwriteExistingBookmarks() {
    self.storage.saved = [Tab.glossary.id]
    self.storage.readable = false
    let manager = self.makeManager()
    manager.addBookmark(.methodology)
    XCTAssertNotNil(manager.storageError)
    XCTAssertEqual(self.storage.saved, [Tab.glossary.id])
    self.storage.readable = true
    manager.addBookmark(.methodology)
    XCTAssertEqual(self.storage.saved, [Tab.glossary.id, Tab.methodology.id])
  }

  func testFailedChangesKeepLastSavedState() {
    let manager = self.bookmarkManager
    manager.addBookmark(.glossary)
    manager.addBookmark(.methodology)
    self.storage.writable = false
    manager.removeBookmark(.glossary)
    XCTAssertNil(manager.lastAction)
    manager.moveBookmarks(from: [0], to: 2)
    self.notifications.post(name: .clearAllBookmarks, object: nil)
    XCTAssertNotNil(manager.storageError)
    XCTAssertEqual(manager.bookmarks, [Tab.glossary.id, Tab.methodology.id])
    XCTAssertEqual(manager.bookmarks, self.storage.saved)
  }

  // MARK: - Is Bookmarked Tests

  func testIsBookmarkedWithValidTab() {
    let tab = Tab.mathematicalModel

    XCTAssertFalse(bookmarkManager.isBookmarked(tab))

    bookmarkManager.addBookmark(tab)

    XCTAssertTrue(bookmarkManager.isBookmarked(tab))
  }

  func testIsBookmarkedWithDifferentTabs() {
    let tab1 = Tab.methodology
    let tab2 = Tab.mathematicalModel

    bookmarkManager.addBookmark(tab1)

    XCTAssertTrue(bookmarkManager.isBookmarked(tab1))
    XCTAssertFalse(bookmarkManager.isBookmarked(tab2))
  }

  // MARK: - Edge Cases

  func testBookmarkIdConsistency() {
    // Ensure tab IDs are consistent
    let tab = Tab.apgiStatement

    bookmarkManager.addBookmark(tab)

    // Verify the stored ID matches the tab ID
    XCTAssertEqual(bookmarkManager.bookmarks.first, tab.id)

    // Create new instance and verify
    let newManager = self.makeManager()
    XCTAssertEqual(newManager.bookmarks.first, tab.id)
  }

  func testAllTabsCanBeBookmarked() {
    // Test that all tabs can be bookmarked without issues
    for tab in Tab.allCases {
      bookmarkManager.addBookmark(tab)
      XCTAssertTrue(bookmarkManager.isBookmarked(tab), "Failed to bookmark: \(tab.rawValue)")
    }

    XCTAssertEqual(bookmarkManager.bookmarks.count, Tab.allCases.count)
  }

  func testBookmarkOrderPreserved() {
    let tabs: [Tab] = [.glossary, .methodology, .bibliography]

    for tab in tabs {
      bookmarkManager.addBookmark(tab)
    }

    // Verify order is preserved
    XCTAssertEqual(bookmarkManager.bookmarks[0], tabs[0].id)
    XCTAssertEqual(bookmarkManager.bookmarks[1], tabs[1].id)
    XCTAssertEqual(bookmarkManager.bookmarks[2], tabs[2].id)
  }
}
