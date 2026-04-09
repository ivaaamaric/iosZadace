//
//  ContentView.swift
//  zadaca1
//
//  Created by Aki Pandzic on 27.03.2026..
//

import SwiftUI

enum Sadrzaj: Int, Identifiable, CaseIterable {
    case a = 1, b = 2, c = 3, d = 4, e = 5
    var id: Int { rawValue }
    
    var kategorija: String {
        switch self {
        case .a: return "Sport - Nogomet"
        case .b: return "Lifestyle - Putovanje"
        case .c: return "Svijet"
        case .d: return "Lifestyle"
        case .e: return "Kulinarstvo"
        }
    }
        
    var slika: String {
        switch self {
        case .a: return "modric"
        case .b: return "dubrovnik"
        case .c: return "tramvaj"
        case .d: return "ribic"
        case .e: return "osijek"
        }
    }
    
    var autor: String {
        switch self {
        case .a: return "Sportsko urednistvo"
        case .b: return "Urednistvo Dubrovnik"
        case .c: return "ZET info"
        case .d: return "Urednistvo Split"
        case .e: return "Urednistvo Osijek"
        }
    }
    
    var naslov: String {
        switch self {
        case .a: return "Hrvatska osvojila Svjetsko prvenstvo 2026. - Modric(40) zabio odlucujuci gol pa rekao ajde jos cetiri godine"
        case .b: return "Dubrovnik uveo dnevnu kvotu turista - gradonacelnik oso..."
        case .c: return "ZET-ov tramvaj broj 17 stigao tocno na vrijeme - putnici u ..."
        case .d: return "Splitski ribic tvrdi da je ulovio Sigurno metar i pol - video..."
        case .e: return "Osijek proglasen europskom prijestolnicom kave; ajmo ..."
        }
    }
    
    var sazetak: String {
        switch self {
        case .a: return "Nakon finalne pobjede nad Brazilom 3:2, Luka Modric je s tr..."
        case .b: return "Od lipnja 2025. u stari grad Dubrovnika smije uci tocno..."
        case .c: return "Tramvaj je stigao u 06:14, kako je pisalo na rasporedu. Incident se..."
        case .d: return "Toni iz Splita kaze da je ona koja je pobjegla bila jos veca. Svjedo..."
        case .e: return "Istrazivanje 50 europskih gradova utvrdilo da Osjecani popiju prosj..."
        }
    }
    
    var boja: Color {
        switch self {
        case .a: return .orange
        case .b: return .pink
        case .c: return .mint
        case .d: return .pink
        case .e: return .cyan
        }
    }
}

struct Clanak1 : View {
    var neprocitan = false
    let sadrzaj: Sadrzaj
    
    init(neprocitan: Bool, sadrzaj: Sadrzaj) {
        self.neprocitan = neprocitan
        self.sadrzaj = sadrzaj
    }
    
    var body: some View {
        HStack {
            ZStack {
                Image(sadrzaj.slika)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                
                if neprocitan {
                    Text("NEW")
                        .bold()
                        .padding(5)
                        .foregroundStyle(.white)
                        .background(.blue)
                        .cornerRadius(10)
                        .position(x: 30, y: 30)
                }
            }
                
            VStack {
                Text(sadrzaj.kategorija)
                    .foregroundStyle(sadrzaj.boja)
                    .padding(3)
                    .background(sadrzaj.boja.opacity(0.3))
                    .cornerRadius(10)

                Text(sadrzaj.naslov)
                    .font(.title3)
                    .bold()
                    .foregroundStyle(sadrzaj.boja)
                
                Text(sadrzaj.sazetak)
                    .font(.caption)
                    .foregroundStyle(.gray)
            }
        }
        .padding()
    }
}

struct Clanak2 :View {
    let sadrzaj: Sadrzaj
    
    init(sadrzaj: Sadrzaj) {
        self.sadrzaj = sadrzaj
    }
    
    var body: some View {
        ScrollView {
            VStack {
                Image(sadrzaj.slika)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                Text(sadrzaj.kategorija)
                    .foregroundStyle(sadrzaj.boja)
                    .padding(3)
                    .background(sadrzaj.boja.opacity(0.3))
                    .cornerRadius(10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(sadrzaj.naslov)
                    .font(.title3)
                    .bold()
                Text(sadrzaj.autor)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(sadrzaj.sazetak)
                    .font(.caption)
                
            }
            .padding()
        }
        
    }
    
}

struct WordleRed :View {
    var rijec: String
    var tocna: Array<String.Element>
    var boja = [Color.gray, Color.gray, Color.gray, Color.gray, Color.gray]
    
    var jedan: String
    var dva: String
    var tri: String
    var cetiri: String
    var pet: String
    
    
    init(rijec: String, tocna: Array<String.Element>) {
        self.rijec = rijec
        self.tocna = tocna
        
        var index = rijec.index(rijec.startIndex, offsetBy: 0)
        jedan = String(rijec[index])
        if (tocna.contains(jedan)) {
            boja[0] = .yellow
            if (String(tocna[0]) == jedan) {
                boja[0] = .green
            }
        }
        
        index = rijec.index(rijec.startIndex, offsetBy: 1)
        dva = String(rijec[index])
        if (tocna.contains(dva)) {
            boja[1] = .yellow
            if (String(tocna[1]) == dva) {
                boja[1] = .green
            }
        }
        
        index = rijec.index(rijec.startIndex, offsetBy: 2)
        tri = String(rijec[index])
        if (tocna.contains(tri)) {
            boja[2] = .yellow
            if (String(tocna[2]) == tri) {
                boja[2] = .green
            }
        }
        
        index = rijec.index(rijec.startIndex, offsetBy: 3)
        cetiri = String(rijec[index])
        if (tocna.contains(cetiri)) {
            boja[3] = .yellow
            if (String(tocna[3]) == cetiri) {
                boja[3] = .green
            }
        }
        
        index = rijec.index(rijec.startIndex, offsetBy: 4)
        pet = String(rijec[index])
        if (tocna.contains(pet)) {
            boja[4] = .yellow
            if (String(tocna[4]) == pet) {
                boja[4] = .green
            }
        }
    }
    
    var body: some View {
        HStack {
            Text(jedan)
                .frame(width: 60, height: 60)
                .background(boja[0])
                .padding(3)
            Text(dva)
                .frame(width: 60, height: 60)
                .background(boja[1])
                .padding(3)
            Text(tri)
                .frame(width: 60, height: 60)
                .background(boja[2])
                .padding(3)
            Text(cetiri)
                .frame(width: 60, height: 60)
                .background(boja[3])
                .padding(3)
            Text(pet)
                .frame(width: 60, height: 60)
                .background(boja[4])
                .padding(3)
        }
    }
}
    
struct ContentView: View {
        
    @State var selected: Sadrzaj?
    @State var neprocitan = [true, true, true, true, true]
        
    @State var rijec = ""
    @State var rijeci = [""]
    let tocne = [Array("ormar"), Array("panda"), Array("patka"), Array("ptica")]
    let trenutna = Int.random(in:0..<4)
    @State var index: String.Index?
    @State var jedan = ""
    @State var dva = ""
    @State var tri = ""
    @State var cetiri = ""
    @State var pet = ""
    
    var body: some View {
        TabView {
            Tab("Vijesti", systemImage: "newspaper") {
                NavigationStack {
                    ScrollView {
                        VStack {
                            ForEach(Sadrzaj.allCases) { clanak in
                                Button {
                                    selected = clanak
                                    neprocitan[clanak.rawValue - 1] = false
                                    
                                } label: {
                                    Clanak1(neprocitan: neprocitan[clanak.rawValue - 1], sadrzaj: clanak)
                                }
                            }
                            .frame(maxHeight: .infinity)
                        }
                        .navigationDestination(item: $selected) { clanak in
                            Clanak2(sadrzaj: clanak)
                        }
                    }
                }
            }
            Tab("Igra", systemImage: "gamecontroller") {
                VStack {
                    ScrollView {
                        VStack {
                            ForEach(rijeci, id: \.self) { word in
                                if (word != "") {
                                    WordleRed(rijec: word, tocna: tocne[trenutna])
                                }
                            }
                            
                            HStack {
                                Button {
                                    if (jedan != "") {
                                        rijec = String(rijec.dropFirst(1))
                                    }
                                } label: {
                                    Text(jedan)
                                        .frame(width: 60, height: 60)
                                        .background(.teal)
                                        .padding(3)
                                }
                                
                                Button {
                                    if (dva != "") {
                                        rijec = String(rijec.prefix(1) + rijec.dropFirst(2))
                                    }
                                } label: {
                                    Text(dva)
                                        .frame(width: 60, height: 60)
                                        .background(.teal)
                                        .padding(3)
                                }
                                
                                Button {
                                    if (tri != "") {
                                        rijec = String(rijec.prefix(2) + rijec.dropFirst(3))
                                    }
                                } label: {
                                    Text(tri)
                                        .frame(width: 60, height: 60)
                                        .background(.teal)
                                        .padding(3)
                                }
                                
                                Button {
                                    if (cetiri != "") {
                                        rijec = String(rijec.prefix(3) + rijec.dropFirst(4))
                                    }
                                } label: {
                                    Text(cetiri)
                                        .frame(width: 60, height: 60)
                                        .background(.teal)
                                        .padding(3)
                                }
                                
                                Button {
                                    if (pet != "") {
                                        rijec = String(rijec.prefix(4) + rijec.dropFirst(5))
                                    }
                                } label: {
                                    Text(pet)
                                        .frame(width: 60, height: 60)
                                        .background(.teal)
                                        .padding(3)
                                }
                            }
                        }
                    }
                }
                
                HStack {
                    TextField("pogodi", text: $rijec)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                        .onChange(of: rijec) {
                            if (rijec.count > 0) {
                                index = rijec.index(rijec.startIndex, offsetBy: 0)
                                jedan = String(rijec[index ?? rijec.startIndex])
                                
                                if (rijec.count > 1) {
                                    index = rijec.index(rijec.startIndex, offsetBy: 1)
                                    dva = String(rijec[index ?? rijec.startIndex])
                                    
                                    if (rijec.count > 2) {
                                        index = rijec.index(rijec.startIndex, offsetBy: 2)
                                        tri = String(rijec[index ?? rijec.startIndex])
                                        
                                        if (rijec.count > 3) {
                                            index = rijec.index(rijec.startIndex, offsetBy: 3)
                                            cetiri = String(rijec[index ?? rijec.startIndex])
                                            
                                            if (rijec.count > 4) {
                                                index = rijec.index(rijec.startIndex, offsetBy: 4)
                                                pet = String(rijec[index ?? rijec.startIndex])
                                            }
                                            else {
                                                pet = ""
                                            }
                                        }
                                        else {
                                            cetiri = ""
                                        }
                                    }
                                    else {
                                        tri = ""
                                    }
                                }
                                else {
                                    dva = ""
                                }
                            }
                            else {
                                jedan = ""
                            }
                        }
                    Button {
                        if (rijec.count == 5) {
                            
                            rijeci.append(rijec)
                        }
                    } label: {
                        Text("Posalji")
                    }
                }
            }
        }
    }
}


#Preview {
    ContentView()
}
