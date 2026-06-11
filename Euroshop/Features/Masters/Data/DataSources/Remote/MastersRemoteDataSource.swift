//
//  MastersRemoteDataSource.swift
//  Euroshop
//
//  Created by Dennis Torres Wong on 10/06/26.
//

import Networking
import DeviceInfo

protocol MastersRemoteDataSourceProtocol: Sendable {
    func getTypes() async throws -> [MasterTypeResponseDTO]
    func getList(guidTypeMaster: String) async throws -> [MasterItemResponseDTO]
}

final class MastersRemoteDataSource: MastersRemoteDataSourceProtocol, @unchecked Sendable {
    private let api: APIClient
  
    init(api: APIClient) {
        self.api = api
    }
  
    func getTypes() async throws -> [MasterTypeResponseDTO] {
        return try await api.request(MastersEndpoint.getTypes, response: [MasterTypeResponseDTO].self)
    }

    func getList(guidTypeMaster: String) async throws -> [MasterItemResponseDTO] {
        return try await api.request(MastersEndpoint.getList(guidTypeMaster), response: [MasterItemResponseDTO].self)
    }
}
