import SwiftUI

struct Oggetto: Identifiable, Codable {
    var id: String
    var name: String
    var owner: String
    var identifiedID: String { id }
}

struct Prenotazione: Identifiable, Codable {
    var id = UUID()
    var obj: String
    var who: String
    var dal: String
    var al: String
    var done: Bool = false
}

final class ViciniStore: ObservableObject {
    @Published var objects: [Oggetto] = [
        Oggetto(id: "trapano", name: "Trapano avvitatore", owner: "Scala B"),
        Oggetto(id: "scala", name: "Scala 5 gradini", owner: "Marco")
    ]
    @Published var bookings: [Prenotazione] = []
    private var url: URL {
        FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("vicini.json")
    }
    init() { load() }
    func load() {
        guard let d = try? Data(contentsOf: url),
              let v = try? JSONDecoder().decode([Prenotazione].self, from: d) else { return }
        bookings = v
    }
    func save() {
        if let d = try? JSONEncoder().encode(bookings) { try? d.write(to: url) }
    }
}

@main
struct ViciniApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @StateObject private var store = ViciniStore()
    @State private var obj = "trapano"
    @State private var who = ""
    @State private var dal = ""
    @State private var al = ""
    var body: some View {
        VStack {
            List {
                ForEach(store.bookings) { b in
                    HStack {
                        Text("\(b.obj) → \(b.who) (\(b.dal)–\(b.al))")
                        Spacer()
                        Text(b.done ? "✓" : "attiva")
                    }
                }
            }
            HStack {
                TextField("Oggetto", text: $obj)
                TextField("Chi", text: $who)
                TextField("Dal", text: $dal)
                TextField("Al", text: $al)
                Button("Prenota") {
                    guard !who.isEmpty else { return }
                    store.bookings.append(Prenotazione(obj: obj, who: who, dal: dal, al: al))
                    store.save()
                    who = ""; dal = ""; al = ""
                }
            }.padding()
        }.frame(minWidth: 560, minHeight: 380)
    }
}
