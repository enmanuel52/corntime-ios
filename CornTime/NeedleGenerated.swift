

import Foundation
import NeedleFoundation

// swiftlint:disable unused_declaration
private let needleDependenciesHash : String? = nil

// MARK: - Traversal Helpers

private func parent1(_ component: NeedleFoundation.Scope) -> NeedleFoundation.Scope {
    return component.parent
}

// MARK: - Providers

#if !NEEDLE_DYNAMIC

private class MoviesDependency4b24739a13b3ceeb0a92Provider: MoviesDependency {
    var movieDS: MoviesDS {
        return rootComponent.movieDS
    }
    private let rootComponent: RootComponent
    init(rootComponent: RootComponent) {
        self.rootComponent = rootComponent
    }
}
/// ^->RootComponent->MoviesComponent
private func factory5055020a2e7bd23cad33b3a8f24c1d289f2c0f2e(_ component: NeedleFoundation.Scope) -> AnyObject {
    return MoviesDependency4b24739a13b3ceeb0a92Provider(rootComponent: parent1(component) as! RootComponent)
}
private class NetworkDependency19f280b8589b52726eefProvider: NetworkDependency {


    init() {

    }
}
/// ^->RootComponent->NetworkComponent
private func factorycbd5d89bce006692a8e0e3b0c44298fc1c149afb(_ component: NeedleFoundation.Scope) -> AnyObject {
    return NetworkDependency19f280b8589b52726eefProvider()
}

#else
extension MoviesComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\MoviesDependency.movieDS] = "movieDS-MoviesDS"
    }
}
extension RootComponent: NeedleFoundation.Registration {
    public func registerItems() {

        localTable["network-Network"] = { [unowned self] in self.network as Any }
        localTable["movieDS-MoviesDS"] = { [unowned self] in self.movieDS as Any }
    }
}
extension NetworkComponent: NeedleFoundation.Registration {
    public func registerItems() {

    }
}


#endif

private func factoryEmptyDependencyProvider(_ component: NeedleFoundation.Scope) -> AnyObject {
    return EmptyDependencyProvider(component: component)
}

// MARK: - Registration
private func registerProviderFactory(_ componentPath: String, _ factory: @escaping (NeedleFoundation.Scope) -> AnyObject) {
    __DependencyProviderRegistry.instance.registerDependencyProviderFactory(for: componentPath, factory)
}

#if !NEEDLE_DYNAMIC

@inline(never) private func register1() {
    registerProviderFactory("^->RootComponent->MoviesComponent", factory5055020a2e7bd23cad33b3a8f24c1d289f2c0f2e)
    registerProviderFactory("^->RootComponent", factoryEmptyDependencyProvider)
    registerProviderFactory("^->RootComponent->NetworkComponent", factorycbd5d89bce006692a8e0e3b0c44298fc1c149afb)
}
#endif

public func registerProviderFactories() {
#if !NEEDLE_DYNAMIC
    register1()
#endif
}
