//
//  ContentView.swift
//  WeSplit
//
//  Created by Peter Gabriel on 15.12.25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 0 // Muss 0 sein, da die Schleife bei 2 beginnt und 2 als Stelle 0 angesehen wird.
    @State private var tipPercentage = 20
    @FocusState private var rechnungImFokus: Bool // In dieser var wird ein Fokus gespeichert.
    
    let tipPercentages = [10, 15, 20, 25, 0]
    
    var totalPerPerson: Double {
        
        let peopleCount = Double(numberOfPeople + 2) // Hier muss man 2 addieren, da ansonten durch 0 dividiert wird.
        let tips = Double(tipPercentage)
        let trinkgeld = checkAmount * (tips / 100)
        let amountPerPerson = (checkAmount + trinkgeld) / peopleCount
        return amountPerPerson
        
        
    }
    
    var totalAmount: Double {
        let tips = Double(tipPercentage)
        let trinkgeld = checkAmount * (tips / 100)
        let total = (checkAmount + trinkgeld)
        return total
    }
    
    var body: some View {
        NavigationStack {
            
            Form {
                Section("Rechnung") {
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                        .keyboardType(.decimalPad)
                        .focused($rechnungImFokus) // Hier wird die Fokus var mit dem UI verknüpft.
                }
                
                Section {
                    Picker("Anzahl der Gäste", selection: $numberOfPeople) {
                        ForEach(2..<100) {
                            Text($0, format: .number)
                        }
                    }
                }
                
                
                Section("Trinkgeld") {
                    Picker("Tip percentage", selection: $tipPercentage) {
                        ForEach(tipPercentages, id: \.self) {
                        Text($0, format: .percent)
                        }
                    }
                    
                }
                .pickerStyle(.segmented) //Dadurch werden die Prozent horizontal dargestellt.
                //.pickerStyle(.navigationLink)
                
                
                Section("Jeder zahlt") {
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "EUR"))
                }
                
                Section("Total") {
                    Text(totalAmount, format:
                            .currency(code:
                                        Locale.current.currency?.identifier ?? "EUR")).foregroundStyle(tipPercentage == 0 ? .red : .black )
                }
            }
            
            
            
            .navigationTitle("WeSplit")
            //Der Fokus ist true wenn das TextField "Amount" vom User ausgewählt wird. Sobald der Button gedrückt wird, ist das Feld nicht mehr im Fokus da es auf false gesetzt wird und somit ist es auch nicht mehr ausgewählt.
            .toolbar {
                if rechnungImFokus {
                    Button("Fertig") {
                        rechnungImFokus = false
                    }
                }
            }
            
        }
    }
}

#Preview {
    ContentView()
}
