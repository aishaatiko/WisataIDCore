//
//  HomeInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

public protocol HomeUseCase {
    func getDestinations() -> AnyPublisher<[TourismModel], Error>
}

public class HomeInteractor: HomeUseCase {
    private let repository: TourismRepository

    public init(repository: TourismRepository) {
        self.repository = repository
    }

    public func getDestinations() -> AnyPublisher<[TourismModel], Error> {
        repository.getDestinations()
    }
}
