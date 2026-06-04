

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

#else
extension MoviesComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\MoviesDependency.movieDS] = "movieDS-MoviesDS"
    }
}
extension ActorComponent: NeedleFoundation.Registration {
    public func registerItems() {
        keyPathToName[\ActorDependency.actorDS] = "actorDS-ActorDS"
    }
}
extension RootComponent: NeedleFoundation.Registration {
    public func registerItems() {

        localTable["movieDS-MoviesDS"] = { [unowned self] in self.movieDS as Any }
        localTable["actorDS-ActorDS"] = { [unowned self] in self.actorDS as Any }
        localTable["preferencesDS-PreferencesDS"] = { [unowned self] in self.preferencesDS as Any }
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
    registerProviderFactory("^->RootComponent->ActorComponent", factoryd0eeb17f4e19da750996b3a8f24c1d289f2c0f2e)
    registerProviderFactory("^->RootComponent", factoryEmptyDependencyProvider)
}
#endif

public func registerProviderFactories() {
#if !NEEDLE_DYNAMIC
    register1()
#endif
}
