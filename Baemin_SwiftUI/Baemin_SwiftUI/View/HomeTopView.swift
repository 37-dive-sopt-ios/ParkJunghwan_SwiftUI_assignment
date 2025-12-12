//
//  HomeTopView.swift
//  Baemin_SwiftUI
//
//  Created by 박정환 on 12/12/25.
//

import SwiftUI

struct HomeTopView: View {
    var body: some View {
        VStack {
            TopBarView
                .padding(.top, 9)
            
            SearchBarView
                .padding(.horizontal, 16)
                .padding(.top, 10)
            
            HomeADView
                .padding(.top, 24)
                .frame(height: 38)
        }
    }
    
    private var TopBarView: some View {
        HStack {
            Button(action: {
                // 위치 변경
            }) {
                HStack(spacing: 4) {
                    Text("우리집")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(Color("baeminBlack"))
                    
                    Image(systemName: "chevron.down")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(Color("baeminBlack"))
                }
            }
            
            Spacer()
            
            HStack(spacing: 16) {
                Button {
                    // 혜택 버튼
                } label: {
                    Image("ic_sale")
                }
                
                Button {
                    // 알람 버튼
                } label: {
                    Image("ic_alarm")
                }
                
                Button {
                    // 장바구니 버튼
                } label: {
                    Image("ic_cart")
                }
            }
        }
        .padding(.horizontal, 16)
        .frame(height: 44)
    }
    
    private var SearchBarView: some View {
        HStack {
            TextField("찾아라! 맛있는 음식과 맛집", text: .constant(""))
                .font(.custom("Pretendard-Regular", size: 14))
                .foregroundColor(Color("gray300"))
                .padding(.leading, 17)
            
            Spacer()
            
            Image(systemName: "magnifyingglass")
                .resizable()
                .scaledToFit()
                .frame(width: 24, height: 24)
                .foregroundColor(Color("gray700"))
                .padding(.trailing, 17)
        }
        .frame(height: 40)
        .background(Color.white)
        .overlay(
            RoundedRectangle(cornerRadius: 22)
                .stroke(Color("baeminBlack"), lineWidth: 1)
        )
        .cornerRadius(22)
    }
    
    private var HomeADView: some View {
        HStack {
            VStack(alignment: .leading) {
                Image("bmartIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 16)
                
                Text("전상품 쿠폰팩 + 60% 특가 >")
                    .font(.custom("Pretendard-Bold", size: 16))
                    .foregroundColor(Color("baeminBlack"))
            }
            Spacer()
        }
        .padding()
    }
    
}

#Preview {
    HomeTopView()
}

