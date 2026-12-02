//
//  DetailInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

public protocol DetailUseCase {
    func getDestination(id: Int) -> AnyPublisher<TourismModel, Error>
}

public final class DetailInteractor: DetailUseCase {
    private let repository: TourismRepository

    public init(repository: TourismRepository) {
        self.repository = repository
    }

    public func getDestination(id: Int) -> AnyPublisher<TourismModel, Error> {
        return repository.getDestination(id: id)
    }
}
