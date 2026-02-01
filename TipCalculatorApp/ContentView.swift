//
//  ContentView.swift
//  TipCalculatorApp
//
//  Created by Julio Guzman on 2/1/26.
//

import SwiftUI

struct ContentView: View {
    @State private var billAmount: Double = 0.0
    @State private var tipPercentage: Double = 0.15
    @State private var numberOfPeople: Double = 1.0
    @State private var showResults: Bool = false
    
    var tipAmount: Double {
        billAmount * (tipPercentage / 100.0)
    }
    
    var totalAmount: Double {
        billAmount + tipAmount
    }
    
    var amountPerPerson: Double {
        guard numberOfPeople > 0 else {return 0}
        return totalAmount / numberOfPeople
    }
    
    var body: some View {
        VStack(spacing: 20) {
            
            Spacer()
            
            Text("QuickTip")
                .font(.largeTitle)
                .bold()
                .padding(.bottom, 4)
            
            VStack(alignment: .leading, spacing: 16) {
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Bill Amount: \(billAmount, format: .currency(code: "USD"))")
                        .font(.headline)
                    Slider(value: $billAmount, in: 0...500, step: 1)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Tip Percentage: \(Int(tipPercentage))%")
                        .font(.headline)
                    Slider(value: $tipPercentage, in: 0...30, step: 1)
                }
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("Number of People: \(Int(numberOfPeople))")
                        .font(.headline)
                    Slider(value: $numberOfPeople, in: 1...20, step: 1)
                }
            }
            
            .padding()
            .background(Color.gray.opacity(0.12))
            .cornerRadius(12)
            .shadow(radius: 4)
            .padding(.horizontal)
            
            if showResults {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Tip Amount: \(tipAmount, format: .currency(code: "USD"))")
                    Text("Total Amount: \(totalAmount, format: .currency(code: "USD"))")
                    Text("Amount Per Person: \(amountPerPerson, format: .currency(code: "USD"))")
                }
                
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.gray.opacity(0.10))
                .cornerRadius(12)
                .shadow(radius: 6)
                .padding(.horizontal)
            }
            
            Button(action: {
                showResults.toggle()
            }) {
                Text(showResults ? "Hide Results" : "Calculator")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(showResults ? Color.red : Color.red)
                    .cornerRadius(12)
                    .shadow(radius: 6)
            }
            .padding(.horizontal)
            
            Spacer()
        }
        
        .padding()
        .background(Color.gray.opacity(0.06))
    }
}
