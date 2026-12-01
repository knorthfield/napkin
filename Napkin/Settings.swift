import SwiftUI

enum DecimalPlaces {
    static let key = "DecimalPlaces"
    static let standard = 2
}

struct SettingsView: View {
    let rates: CurrencyRates
    @AppStorage(DecimalPlaces.key) private var decimalPlaces = DecimalPlaces.standard

    var body: some View {
        TabView {
            Form {
                Section {
                    Picker("Decimal places", selection: $decimalPlaces) {
                        ForEach(0...8, id: \.self) { Text("\($0)").tag($0) }
                    }
                } footer: {
                    Text("Money always shows 2 decimal places.")
                        .foregroundStyle(.secondary)
                }
            }
            .settingsPane("Results", systemImage: "number")

            Form {
                Section {
                    LabeledContent("Exchange rates") {
                        Text(rates.date.map { "From \($0)" } ?? "Not available")
                    }
                } footer: {
                    Text("Rates of the European Central Bank, from frankfurter.dev. Napkin gets them when it opens, if its rates are more than 12 hours old.")
                        .foregroundStyle(.secondary)
                }
            }
            .settingsPane("Currencies", systemImage: "dollarsign.circle")

            Form {
                Section {
                    LabeledContent("Notes folder") {
                        Button("Show in Finder") { NSWorkspace.shared.open(NoteStore.defaultFolder) }
                    }
                } footer: {
                    Text("Each note is a Markdown file.")
                        .foregroundStyle(.secondary)
                }
            }
            .settingsPane("Notes", systemImage: "note.text")
        }
    }
}

private extension View {
    /// A tab of the Settings window, as high as its contents.
    func settingsPane(_ title: String, systemImage: String) -> some View {
        formStyle(.grouped)
            .scrollDisabled(true)
            .frame(width: 520)
            .fixedSize(horizontal: false, vertical: true)
            .tabItem { Label(title, systemImage: systemImage) }
    }
}
