//
//  Cache.swift
//  macWind
//
//  Created by YUSE Yosihiro on 26/01/24.
//

import Foundation

final class Cache: NSCache<AnyObject, AnyObject> {
    static let shared = Cache()
    private override init() {}
}
