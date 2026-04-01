//
//  ContentView.swift
//  WeSplit
//
//  Created by Alysson Almeida Machado on 31/3/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var checkAmount = 0.0
    @State private var numberOfPeople = 2
    @State private var tipPercentage = 20
    @FocusState private var amountIsFocused: Bool
    
    let tipPercetages = [10, 15, 20, 25, 0]
    var totalPerPerson: Double {
        let peopleCount = Double(numberOfPeople + 2)
        let tipSelection = Double(tipPercentage)
        let tipValue = checkAmount * (tipSelection / 100)
        let amountPerPerson = (checkAmount + tipValue) / peopleCount
        
        return amountPerPerson
        
    }
    var body: some View {
        NavigationStack{
            Form{
                Section(header: Text("Check Amount")){
                    TextField("Amount", value: $checkAmount, format: .currency(code: Locale.current.currency?.identifier ?? "AUD"))
                        .keyboardType(.decimalPad)
                        .focused($amountIsFocused)
                    
                    Picker("Number of people", selection: $numberOfPeople){
                        ForEach(2..<100){
                            Text("\($0) people")
                        }
                    }

                }
                Section("How much do you want to tip?"){
                    Picker("Tip percetage", selection: $tipPercentage){
                        ForEach(tipPercetages, id: \.self){
                            Text($0, format: .percent)
                        }
                    }
                    .pickerStyle(SegmentedPickerStyle())
                }
                Section {
                    Text(totalPerPerson, format: .currency(code: Locale.current.currency?.identifier ?? "AUD"))
                }
            }
            .navigationTitle(Text("WeSplit"))
            .toolbar {
                if amountIsFocused {
                    Button("Done"){
                        amountIsFocused = false
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
