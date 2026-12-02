//
//  TourismModel.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Foundation

public struct TourismModel: Identifiable {
    public let id: Int
    public let name: String
    public let description: String
    public let address: String
    public let longitude: Double
    public let latitude: Double
    public let image: String

    public init(
        id: Int,
        name: String,
        description: String,
        address: String,
        longitude: Double,
        latitude: Double,
        image: String
    ) {
        self.id = id
        self.name = name
        self.description = description
        self.address = address
        self.longitude = longitude
        self.latitude = latitude
        self.image = image
    }
}
