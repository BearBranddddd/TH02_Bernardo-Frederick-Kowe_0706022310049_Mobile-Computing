//
//  ContentView.swift
//  TH02_Bernardo Frederick Kowe
//
//  Created by student on 22/09/25.
//

import SwiftUI

struct ContentView: View {
    @State private var nyari: String = ""
    @State private var done1 = false
    @State private var done2 = false
    @State private var done3 = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Hey there, Bernard!")
                    .font(.title2)
                Text("Organize your plans for the day")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            HStack {
                TextField("Search Activity", text: $nyari)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                Button("Search") {}
                    .font(.system(size: 12))
                    .padding(.horizontal, 15)
                    .padding(.vertical, 8)
                    .foregroundColor(.white)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            
            Text("Categories")
                .font(.system(size: 14))
            
            VStack {
                HStack(spacing: 20) {
                    VStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.blue)
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "book")
                                    .font(.system(size: 24))
                                    .foregroundColor(.white)
                            )
                        Text("School")
                            .font(.system(size: 14))
                            .foregroundColor(.blue)
                    }

                    VStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.black.opacity(0.2))
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "paintbrush")
                                    .font(.system(size: 24))
                                    .foregroundColor(.black)
                            )
                        Text("Design")
                            .font(.system(size: 14))
                    }

                    VStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.black.opacity(0.2))
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "sportscourt")
                                    .font(.system(size: 24))
                                    .foregroundColor(.black)
                            )
                        Text("Sport")
                            .font(.system(size: 14))
                    }

                    VStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.black.opacity(0.2))
                            .frame(width: 50, height: 50)
                            .overlay(
                                Image(systemName: "briefcase")
                                    .font(.system(size: 24))
                                    .foregroundColor(.black)
                            )
                        Text("Business")
                            .font(.system(size: 14))
                    }
                }
                .padding()
                .frame(width: 350, alignment: .center)
            }

            
            Text("Today's Tasks")
                .font(.system(size: 14))
            
            List {
                        HStack {
                            Toggle("", isOn: $done1)
                                .labelsHidden()
                            VStack(alignment: .leading) {
                                Text("Kelas Database Design")
                                    .strikethrough(done1, color: .black)
                                Text("8am - 9am")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }

                        HStack {
                            Toggle("", isOn: $done2)
                                .labelsHidden()
                            VStack(alignment: .leading) {
                                Text("Meeting Marketing Venture")
                                    .strikethrough(done2, color: .black)
                                Text("12pm - 1pm")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }

                        HStack {
                            Toggle("", isOn: $done3)
                                .labelsHidden()
                            VStack(alignment: .leading) {
                                Text("Kerja Tugas Mobile Computing")
                                    .strikethrough(done3, color: .black)
                                Text("8am - 9am")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                    .listStyle(PlainListStyle())
            
            VStack(alignment: .center){
                Button("+ Add a new task") {}
                    .padding()
                    .frame(width: 370, height: 50)
                    .foregroundStyle(.white)
                    .background(Color.blue)
                    .cornerRadius(12)
            }

        }
        .padding()
    }
}

#Preview {
    ContentView()
}



