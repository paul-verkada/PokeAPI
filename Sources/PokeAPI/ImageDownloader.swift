//
//  ImageDownloader.swift
//  
//
//  Created by Paul Wong on 3/19/22.
//

import Foundation
#if canImport(UIKit)
import UIKit
public typealias PlatformImage = UIImage
#elseif canImport(AppKit)
import AppKit
public typealias PlatformImage = NSImage
#endif

public enum ImageError: Error {
  case requestFailed(Error)
  case imageParsingFailed
}

public struct ImageDownloader {
  static public func getImage(withURL url: URL) async throws(ImageError) -> PlatformImage {
    do {
      let (data, _) = try await URLSession.shared.data(from: url)
      if let image = PlatformImage(data: data) {
        return image
      } else {
        throw ImageError.imageParsingFailed
      }
    } catch let error as ImageError {
      throw error
    } catch {
      throw .requestFailed(error)
    }
  }
}
