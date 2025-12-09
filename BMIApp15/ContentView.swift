//
//  ContentView.swift
//  BMIApp15
//
//  Created by USER922-15 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    @State var weight = ""
    @State var height = ""
    @State var total:Double = 0
    @State var totalText = ""
    func calBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        total = w/(hm*hm)
        if(total < 18.5){
            totalText = ("ผอม")
        }
        else if(total<=22.99){
            totalText = ("ปกติ")
        }
        else if(total<=24.99){
            totalText = ("ท้อม")
        }
        else if(total<=29.99){
            totalText = ("อ้วนมาก")
        }
        else if(total<=39.99){
            totalText = ("อ้วนมาก")
        }
        else{
            totalText = ("อ้วนมากๆ")
        }
    }
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.blue,.green], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack{
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .bold()
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                
                HStack{
                    Text("น้ำหนัก (kg)")
                        .foregroundStyle(.white)
                    TextField("กรุญากรอกน้ำหนัก", text: $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(10)
                }
                HStack{
                    Text("ส่วนสูง (cm)")
                        .foregroundStyle(.white)
                    TextField("กรุญากรอกส่วนสูง", text: $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(10)
                }
                
                Button(action: {
                    calBMI()
                },
                       label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                })
                
                .buttonStyle(.borderedProminent)
                
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(total)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(totalText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.blue)
                .cornerRadius(10)
                
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .foregroundStyle(.white)
                        .font(.title3)
                        .bold()
                    HStack{
                        VStack(alignment: .leading) {
                            Text("< 18.5")
                            Text("18.5-22.99")
                            Text("23-24.99")
                            Text("25-29.99")
                            Text("30-39.99")
                            Text("> 40")
                        }
                        .foregroundStyle(.white)
                        .bold()
                        VStack(alignment: .leading) {
                            Text("ผอม")
                            Text("ปกติ")
                            Text("ท้วม")
                            Text("อ้วน")
                            Text("อ้วนมาก")
                            Text("อ้วนมากๆ")
                        }
                        .foregroundStyle(.white)
                        .bold()
                        VStack(alignment: .leading) {
                            Text("+")
                            Text("น้อย")
                            Text("+")
                            Text("++")
                            Text("+++")
                            Text("++++")
                        }
                        .foregroundStyle(.white)
                        .bold()
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(.white.opacity(0.4))
                .cornerRadius(10)
                
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}
