final class ConfigWatcher {
    private var source: DispatchSourceFileSystemObject?
    private var debounce: DispatchWorkItem?
    private let onChange: () -> Void

    init(onChange: @escaping () -> Void) { self.onChange = onChange }

    func start() { /* stage 1 */ }
    func stop()  { /* stage 1 */ }
}
