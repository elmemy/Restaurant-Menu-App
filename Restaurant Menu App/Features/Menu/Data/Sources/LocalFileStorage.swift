//
//  LocalFileStorage.swift
//  Restaurant Menu App
//
//  Created by Ahmed Elmemy on 04/08/2025.
//

import Foundation

protocol LocalFileStorage {
    func save<T: Encodable>(_ object: T, to fileName: String) throws
    func load<T: Decodable>(_ type: T.Type, from fileName: String) throws -> T
    func fileExists(_ fileName: String) -> Bool
    func isCacheExpired(for fileName: String, expirationTime: TimeInterval) -> Bool
    func deleteCache(fileName: String) throws
}

final class DefaultLocalFileStorage: LocalFileStorage {
    private func getFileURL(for fileName: String) -> URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
            .appendingPathComponent(fileName)
    }
    
    func save<T: Encodable>(_ object: T, to fileName: String) throws {
        let encoder = JSONEncoder()
        encoder.outputFormatting = .prettyPrinted
        let data = try encoder.encode(object)
        let fileURL = getFileURL(for: fileName)
        try data.write(to: fileURL)
        print("[FileStorage] Saved to: \(fileURL.path)")
    }
    
    func load<T: Decodable>(_ type: T.Type, from fileName: String) throws -> T {
        let fileURL = getFileURL(for: fileName)
        let data = try Data(contentsOf: fileURL)
        let decoded = try JSONDecoder().decode(type, from: data)
        print("[FileStorage] Loaded from file")
        return decoded
    }
    
    func fileExists(_ fileName: String) -> Bool {
        let fileURL = getFileURL(for: fileName)
        return FileManager.default.fileExists(atPath: fileURL.path)
    }
    
    func isCacheExpired(for fileName: String, expirationTime: TimeInterval) -> Bool {
        let fileURL = getFileURL(for: fileName)
        guard let attributes = try? FileManager.default.attributesOfItem(atPath: fileURL.path),
              let modifiedDate = attributes[.modificationDate] as? Date else {
            return true
        }
        return Date().timeIntervalSince(modifiedDate) > expirationTime
    }
    
    func deleteCache(fileName: String) throws {
        let fileURL = getFileURL(for: fileName)
        try FileManager.default.removeItem(at: fileURL)
    }
}
