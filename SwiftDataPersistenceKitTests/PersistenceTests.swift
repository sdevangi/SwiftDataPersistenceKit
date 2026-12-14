//
//  PersistenceTests.swift
//  SwiftDataPersistenceKit
//
//  Created by Devangi Shah on 12/14/26.
//

import XCTest
import SwiftData

@testable import SwiftDataPersistenceKit

// MARK: - Persistence Tests

@MainActor
final class PersistenceTests: XCTestCase {

    // MARK: - Helper

    /// Creates a fresh in-memory SwiftData store for each test.
    /// This prevents test data from affecting other tests
    /// or the application's actual persistent database.
    private func makeStore() -> SwiftDataStore {

        let persistenceContainer = PersistenceContainer(
            inMemory: true
        )

        let context = ModelContext(
            persistenceContainer.container
        )

        return SwiftDataStore(context: context)
    }

    // MARK: - Favorite Tests

    /// Tests adding a favorite user.
    func testAddFavorite() throws {

        let store = makeStore()

        try store.addFavorite(
            userId: 1,
            name: "John Smith",
            username: "johnsmith",
            email: "john@example.com"
        )

        let favorites = try store.fetchFavorites()

        XCTAssertEqual(favorites.count, 1)
        XCTAssertEqual(favorites.first?.name, "John Smith")
        XCTAssertEqual(favorites.first?.userName, "johnsmith")
        XCTAssertEqual(favorites.first?.email, "john@example.com")
    }

    /// Tests that adding the same favorite does not create a duplicate.
    func testAddDuplicateFavorite() throws {

        let store = makeStore()

        try store.addFavorite(
            userId: 1,
            name: "John Smith",
            username: "johnsmith",
            email: "john@example.com"
        )

        // Add the same user again.
        try store.addFavorite(
            userId: 1,
            name: "John Smith",
            username: "johnsmith",
            email: "john@example.com"
        )

        let favorites = try store.fetchFavorites()

        XCTAssertEqual(favorites.count, 1)
    }

    /// Tests deleting a favorite user.
    func testDeleteFavorite() throws {

        let store = makeStore()

        try store.addFavorite(
            userId: 1,
            name: "John Smith",
            username: "johnsmith",
            email: "john@example.com"
        )

        let favorites = try store.fetchFavorites()

        guard let favorite = favorites.first else {
            XCTFail("Favorite user was not found.")
            return
        }

        try store.deleteFavorite(favoriteUser: favorite)

        let updatedFavorites = try store.fetchFavorites()

        XCTAssertTrue(updatedFavorites.isEmpty)
    }

    // MARK: - Search History Tests

    /// Tests adding a search history record.
    func testAddSearchHistory() throws {

        let store = makeStore()

        try store.addSearch(query: "SwiftData")

        let history = try store.fetchSearchHistory()

        XCTAssertEqual(history.count, 1)
        XCTAssertEqual(history.first?.query, "SwiftData")
    }

    /// Tests that leading and trailing whitespace is removed.
    func testAddSearchTrimsWhitespace() throws {

        let store = makeStore()

        try store.addSearch(query: "  SwiftData  ")

        let history = try store.fetchSearchHistory()

        XCTAssertEqual(history.count, 1)
        XCTAssertEqual(history.first?.query, "SwiftData")
    }

    /// Tests that an empty search query is not saved.
    func testAddEmptySearchDoesNotSaveRecord() throws {

        let store = makeStore()

        try store.addSearch(query: "   ")

        let history = try store.fetchSearchHistory()

        XCTAssertTrue(history.isEmpty)
    }

    /// Tests deleting a search history record.
    func testDeleteSearchHistory() throws {

        let store = makeStore()

        try store.addSearch(query: "SwiftUI")

        let history = try store.fetchSearchHistory()

        guard let search = history.first else {
            XCTFail("Search history record was not found.")
            return
        }

        try store.deleteSearch(item: search)

        let updatedHistory = try store.fetchSearchHistory()

        XCTAssertTrue(updatedHistory.isEmpty)
    }

    /// Tests deleting all search history records.
    func testDeleteAllSearchHistory() throws {

        let store = makeStore()

        try store.addSearch(query: "Swift")
        try store.addSearch(query: "SwiftUI")
        try store.addSearch(query: "SwiftData")

        try store.deleteAllSearchHistory()

        let history = try store.fetchSearchHistory()

        XCTAssertTrue(history.isEmpty)
    }

    // MARK: - User Preference Tests

    /// Tests saving and fetching a user preference.
    func testSetAndFetchPreference() throws {

        let store = makeStore()

        try store.setPreference(
            value: "true",
            key: "isDarkModeEnabled"
        )

        let preference = try store.preference(
            forKey: "isDarkModeEnabled"
        )

        XCTAssertEqual(preference, "true")
    }

    /// Tests updating an existing user preference.
    func testUpdateExistingPreference() throws {

        let store = makeStore()

        try store.setPreference(
            value: "false",
            key: "isDarkModeEnabled"
        )

        // Update the existing preference.
        try store.setPreference(
            value: "true",
            key: "isDarkModeEnabled"
        )

        let preference = try store.preference(
            forKey: "isDarkModeEnabled"
        )

        XCTAssertEqual(preference, "true")
    }
}
