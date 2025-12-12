//
//  BaseTabView.swift
//  Baemin_SwiftUI
//
//  Created by 박정환 on 12/12/25.
//

import SwiftUI

struct CustomTabBarView: View {
    @State private var selectedTab = 0

    let tabBarItems = [
        TabItem(title: "홈", icon: "house"),
        TabItem(title: "장보기", icon: "bag"),
        TabItem(title: "찜", icon: "heart"),
        TabItem(title: "주문내역", icon: "doc.plaintext"),
        TabItem(title: "마이배민", icon: "person.circle")
    ]
    
    var body: some View {
        VStack {
            ZStack {
                switch selectedTab {
                case 0: HomeView()
                case 1: Color.red.ignoresSafeArea()
                case 2: Color.yellow.ignoresSafeArea()
                case 3: Color.blue.ignoresSafeArea()
                case 4: Color.black.ignoresSafeArea()
                default: Text("홈 화면")
                }
            }
            
            HStack {
                ForEach(0..<tabBarItems.count, id: \.self) { index in
                    Button(action: {
                        withAnimation {
                            selectedTab = index
                        }
                    }) {
                        VStack {
                            Image(systemName: tabBarItems[index].icon)
                                .resizable()
                                .frame(width: 20, height: 20)
                                .foregroundColor(selectedTab == index ? Color.black : Color.gray)
                                .padding(.bottom, 6)
                            Text(tabBarItems[index].title)
                                .font(.custom("Pretendard-SemiBold", size: 12))
                                .foregroundColor(selectedTab == index ? Color.black : Color.gray)
                        }
                        .padding(.top, 6)
                        .frame(maxWidth: .infinity)
                    }
                }
            }
            .background(Color.white)  // Tab Bar background
        }
    }
}

struct TabItem {
    let title: String
    let icon: String
}

struct CustomTabBarView_Previews: PreviewProvider {
    static var previews: some View {
        CustomTabBarView()
    }
}
