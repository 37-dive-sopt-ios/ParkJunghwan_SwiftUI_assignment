//
//  HomeBottomView.swift
//  Baemin_SwiftUI
//
//  Created by 박정환 on 12/12/25.
//

import SwiftUI

struct HomeBottomView: View {
    var body: some View {
        VStack {
            BrandScrollView
            
            BannerView
            
            RankingScrollView
                .frame(height: 279)
                .padding(.bottom, 40)
        }
    }
    
    private var BrandScrollView: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color("bgWhite"))
                .frame(height: 10)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(BrandModel.mockData, id: \.title) { brand in
                        VStack(spacing: 8) {
                            Image(uiImage: brand.image)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 54, height: 54)
                                .cornerRadius(20)
                            
                            Text(brand.title)
                                .font(.custom("Pretendard-Regular", size: 14))
                                .foregroundColor(Color("baeminBlack"))
                        }
                    }
                }
                .padding(.horizontal, 16)
            }
            .padding(.vertical, 11)
            .background(Color.white)
            
            Rectangle()
                .fill(Color("bgWhite"))
                .frame(height: 10)
        }
    }
    
    private var BannerView: some View {
        TabView {
            ForEach(BannerModel.mockData, id: \.image) { banner in
                VStack {
                    Image(uiImage: banner.image)
                        .resizable()
                        .scaledToFill()
                        .frame(height: 200)
                        .clipped()
                }
            }
        }
        .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
        .frame(height: 200)
    }

    private var RankingScrollView: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(Color.white)
                .frame(height: 20)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(RankingModel.mockData, id: \.title) { ranking in
                        RankingCell(ranking: ranking)
                    }
                }
                .padding(.horizontal, 16)
            }
            .background(Color.white)
            
            Rectangle()
                .fill(Color.white)
                .frame(height: 20)
        }
    }


    private struct RankingCell: View {
        var ranking: RankingModel
        
        var body: some View {
            VStack(alignment: .leading, spacing: 8) {
                Image(uiImage: ranking.image)
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipped()
                    .cornerRadius(8)
                
                HStack {
                    Text(ranking.title)
                        .font(.custom("Pretendard-Bold", size: 16))
                        .foregroundColor(Color("baeminBlack"))
                        .lineLimit(1)
                    
                    Spacer()
                    
                    HStack {
                        Text("⭐ \(String(format: "%.1f", ranking.rating))")
                            .font(.custom("Pretendard-Regular", size: 12))
                            .foregroundColor(Color("gray600"))
                        
                        Text("(\(ranking.reviewCount))")
                            .font(.custom("Pretendard-Regular", size: 12))
                            .foregroundColor(Color("gray600"))
                    }
                }
                
                Text(ranking.menu)
                    .font(.custom("Pretendard-Regular", size: 14))
                    .foregroundColor(Color("gray700"))
                    .lineLimit(1)
                
                HStack {
                    Text(ranking.price)
                        .font(.custom("Pretendard-Bold", size: 14))
                        .foregroundColor(Color("baeminBlack"))
                    
                    Text(ranking.beforePrice)
                        .font(.custom("Pretendard-Regular", size: 12))
                        .foregroundColor(Color("gray500"))
                }
            }
        }
    }
}


#Preview {
    HomeBottomView()
}
