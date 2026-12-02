//
//  SearchInteractor.swift
//  WisataID
//
//  Created by ais on 23/11/26.
//
import Combine

public protocol SearchUseCase {
    func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error>
}

public final class SearchInteractor: SearchUseCase {
    private let repository: TourismRepository

    public init(repository: TourismRepository) {
        self.repository = repository
    }

    public func searchDestinations(query: String) -> AnyPublisher<[TourismModel], Error> {
        repository.searchDestinations(query: query)
    }
}
