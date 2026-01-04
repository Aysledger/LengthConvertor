//
//  ContentView.swift
//  LengthConvertor
//
//  Created by Aytan Gurbanova on 05.01.2026.
//

import SwiftUI

struct ContentView: View {
  @State private var input: Double = 0.0
  
  let inputUnits = ["feet", "miles"]
  let outputUnits = ["kilometers", "meters"]
  
  @State private var selectedUnit: String = "miles"
  @State private var outputUnit: String = "kilometers"
  
  var convertedValue: Double {
    let feet = Measurement(value: input, unit: UnitLength.feet)
    let miles = Measurement(value: input, unit: UnitLength.miles)
    var result: Double = 0.0
    
    switch selectedUnit {
    case "miles":
      if outputUnit == "kilometers" {
        result = miles.converted(to: UnitLength.kilometers).value
      } else if outputUnit == "meters" {
        return miles.converted(to: UnitLength.meters).value
      }
    case "feet":
      if outputUnit == "meters" {
        result = feet.converted(to: UnitLength.meters).value
      } else if outputUnit == "kilometers" {
        result = feet.converted(to: UnitLength.kilometers).value
      }
    default:
      result = 0.0
    }
    return result
  }
  
  var body: some View {
    NavigationStack {
      Form {
        Section("Select value and unit") {
          TextField("Enter value", value: $input, format: .number)
          Picker("Select unit", selection: $selectedUnit) {
            ForEach(inputUnits, id: \.self) {
              Text($0)
            }
          }
        }
        
        Section("Conversion data") {
          Picker("Select unit", selection: $outputUnit) {
            ForEach(outputUnits, id: \.self) {
              Text($0)
            }
          }
          Text("\(convertedValue, specifier: "%.2f")")
        }
      }
      .navigationTitle("Length convertor")
      .navigationBarTitleDisplayMode(.inline)
    }
  }
}

#Preview {
  ContentView()
}
