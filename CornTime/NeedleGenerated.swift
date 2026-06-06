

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

private class AuthDependency72382e2b19321dcd0a99Provider: AuthDependency {
    var preferencesDS: PreferencesDS {
        return rootComponent.preferencesDS
    }
    var authDS: AuthDS {
        return rootComponent.authDS
    }
    private let rootComponent: RootComponent
    init(rootComponent: RootComponent) {
        self.rootComponent = rootComponent
    }
}
/// ^->RootComponent->AuthComponent
private func factoryfef8ce3e5d7a6687fadeb3a8f24c1d289f2c0f2e(_ component: NeedleFoundation.Scope) -> AnyObject {
    return AuthDependency72382e2b19321dcd0a99Provider(rootComponent: parent1(component) as! RootComponent)
}
private class MoviesDependency4b24739a13b3ceeb0a92Provider: MoviesDependency {
    var movieDS: MoviesDS {
        return rootComponent.movieDS
    }
    var userMoviesDS: UserMoviesDS {
        return rootComponent.userMoviesDS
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
private class ActorDependency726ea65091b44ea857e0Provider: ActorDependency {
    var actorDS: ActorDS {
        return rootComponent.actorDS
    }
    private let rootComponent: RootComponent
    init(rootComponent: RootComponent) {
        self.rootComponent = rootComponent
    }
}
/// ^->RootComponent->ActorComponent
private func factoryd0eeb17f4e19da750996b3a8f24c1d289f2c0f2e(_ component: NeedleFoundation.Scope) -> AnyObject {
    return ActorDependency726ea65091b44ea857e0Provider(rootComponent: parent1(component) as! RootComponent)
}
private class NetworkDependency19f280b8589b52726eefProvider: NetworkDependency {
    var preferencesDS: PreferencesDS {
        return rootComponent.preferencesDS
    }
    private let rootComponent: RootComponent
    init(rootComponent: RootComponent) {
        self.rootComponent = rootComponent
    }
}
/// ^->RootComponent->NetworkComponent
private func factorycbd5d89bce006692a8e0b3a8f24c1d289f2c0f2e(_ component: NeedleFoundation.Scope) -> AnyObject {
    return NetworkDependency19f280b8589b52726eefProvider(rootComponent: parent1(component) as! RootComponent)
}

#else
extension AuthComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\AuthDependency.preferencesDS] = "preferencesDS-PreferencesDS"
        keyPathToName[\AuthDependency.authDS] = "authDS-AuthDS"
    }
}
extension MoviesComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\MoviesDependency.movieDS] = "movieDS-MoviesDS"
        keyPathToName[\MoviesDependency.userMoviesDS] = "userMoviesDS-UserMoviesDS"
    }
}
extension ActorComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\ActorDependency.actorDS] = "actorDS-ActorDS"
    }
}
extension RootComponent: NeedleFoundation.Registration {
    public func registerItems() {

        localTable["preferencesDS-PreferencesDS"] = { [unowned self] in self.preferencesDS as Any }
        localTable["networkComponent-NetworkComponent"] = { [unowned self] in self.networkComponent as Any }
        localTable["movieDS-MoviesDS"] = { [unowned self] in self.movieDS as Any }
        localTable["actorDS-ActorDS"] = { [unowned self] in self.actorDS as Any }
        localTable["authDS-AuthDS"] = { [unowned self] in self.authDS as Any }
        localTable["userMoviesDS-UserMoviesDS"] = { [unowned self] in self.userMoviesDS as Any }
    }
}
extension NetworkComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\NetworkDependency.preferencesDS] = "preferencesDS-PreferencesDS"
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
    registerProviderFactory("^->RootComponent->AuthComponent", factoryfef8ce3e5d7a6687fadeb3a8f24c1d289f2c0f2e)
    registerProviderFactory("^->RootComponent->MoviesComponent", factory5055020a2e7bd23cad33b3a8f24c1d289f2c0f2e)
    registerProviderFactory("^->RootComponent->ActorComponent", factoryd0eeb17f4e19da750996b3a8f24c1d289f2c0f2e)
    registerProviderFactory("^->RootComponent", factoryEmptyDependencyProvider)
    registerProviderFactory("^->RootComponent->NetworkComponent", factorycbd5d89bce006692a8e0b3a8f24c1d289f2c0f2e)
}
#endif

public func registerProviderFactories() {
#if !NEEDLE_DYNAMIC
    register1()
#endif
}
