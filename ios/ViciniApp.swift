import SwiftUI

struct Prenotazione: Identifiable, Codable {
    var id = UUID()
    var obj: String
    var who: String
    var dal: String
    var al: String
    var done: Bool = false
}

final class ViciniStore: ObservableObject {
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
        NavigationView {
            VStack {
                List {
                    ForEach(store.bookings) { b in
                        VStack(alignment: .leading) {
                            Text("\(b.obj) → \(b.who)").font(.headline)
                            Text("\(b.dal)–\(b.al) · \(b.done ? "restituito" : "attiva")").font(.caption)
                        }
                    }
                    .onDelete { idx in store.bookings.remove(atOffsets: idx); store.save() }
                }
                HStack {
                    TextField("Oggetto", text: $obj)
                    TextField("Chi", text: $who)
                    Button("Prenota") {
                        guard !who.isEmpty else { return }
                        store.bookings.append(Prenotazione(obj: obj, who: who, dal: dal, al: al))
                        store.save()
                        who = ""
                    }
                }.padding()
                HStack {
                    TextField("Dal AAAA-MM-GG", text: $dal)
                    TextField("Al AAAA-MM-GG", text: $al)
                }.padding([.leading, .trailing, .bottom])
            }
            .navigationTitle("Prestito vicini")
        }
    }
}
