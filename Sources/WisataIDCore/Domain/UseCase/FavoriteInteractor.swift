//
//  FavoriteInteractor.swift
//  WisataID
//
//  Created by ais on 19/11/26.
//

import Combine

public protocol FavoriteUseCase {
    func getFavorites() -> AnyPublisher<[TourismModel], Error>
    func addFavorite(_ destination: TourismModel) -> AnyPublisher<Bool, Error>
    func removeFavorite(id: Int) -> AnyPublisher<Bool, Error>
    func isFavorite(id: Int) -> AnyPublisher<Bool, Error>
}

public final class FavoriteInteractor: FavoriteUseCase {
    private let repository: FavoriteRepository

    public init(repository: FavoriteRepository) {
        self.repository = repository
    }

    public func getFavorites() -> AnyPublisher<[TourismModel], Error> {
        return repository.getFavorites()
    }

    public func addFavorite(
        _ destination: TourismModel
    ) -> AnyPublisher<Bool, Error> {
        return repository.addFavorite(destination)
    }

    public func removeFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return repository.removeFavorite(id: id)
    }

    public func isFavorite(id: Int) -> AnyPublisher<Bool, Error> {
        return repository.isFavorite(id: id)
    }
}
