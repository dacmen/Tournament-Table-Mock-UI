import SwiftUI

struct Team: Identifiable {
    let id = UUID()
    let position: Int
    let club: String
    let matchesPlayed: Int
    let wins: Int
    let draws: Int
    let losses: Int
    let goalsScored: Int
    let goalsAgainst: Int
    let goalDifference: Int
    let points: Int
    let last5: [String]
}

struct TableView: View {
    let teams: [Team] = [
        Team(position: 1, club: "Liverpool", matchesPlayed: 25, wins: 18, draws: 6, losses: 1, goalsScored: 60, goalsAgainst: 24, goalDifference: 36, points: 60, last5: ["Win", "Win", "Win", "Draw", "Win"]),
        Team(position: 2, club: "Arsenal", matchesPlayed: 25, wins: 15, draws: 8, losses: 2, goalsScored: 51, goalsAgainst: 22, goalDifference: 29, points: 53, last5: ["Win", "Draw", "Win", "Win", "Win"])
        Team(position: 3, club: "Nottm Forest", matchesPlayed: 25, wins: 14, draws: 5, losses: 6, goalsScored: 41, goalsAgainst: 29, goalDifference: 12, points: 47, last5: ["Win", "Draw", "Win", "Win", "Win"]),
        Team(position: 4, club: "Man City", matchesPlayed: 25, wins: 14, draws: 7, losses: 4, goalsScored: 48, goalsAgainst: 28, goalDifference: 20, points: 49, last5: ["Win", "Win", "Draw", "Loss", "Win"]),
        Team(position: 5, club: "Bournemouth", matchesPlayed: 25, wins: 13, draws: 6, losses: 6, goalsScored: 45, goalsAgainst: 35, goalDifference: 10, points: 45, last5: ["Loss", "Win", "Win", "Draw", "Win"]),
        Team(position: 6, club: "Chelsea", matchesPlayed: 25, wins: 12, draws: 7, losses: 6, goalsScored: 40, goalsAgainst: 32, goalDifference: 8, points: 43, last5: ["Win", "Draw", "Loss", "Win", "Win"]),
        Team(position: 7, club: "Newcastle", matchesPlayed: 25, wins: 11, draws: 8, losses: 6, goalsScored: 38, goalsAgainst: 34, goalDifference: 4, points: 41, last5: ["Draw", "Win", "Win", "Loss", "Draw"]),
        Team(position: 8, club: "Fulham", matchesPlayed: 25, wins: 10, draws: 9, losses: 6, goalsScored: 36, goalsAgainst: 33, goalDifference: 3, points: 39, last5: ["Win", "Draw", "Loss", "Win", "Draw"]),
        Team(position: 9, club: "Aston Villa", matchesPlayed: 25, wins: 9, draws: 8, losses: 8, goalsScored: 34, goalsAgainst: 36, goalDifference: -2, points: 35, last5: ["Loss", "Win", "Draw", "Loss", "Win"]),
        Team(position: 10, club: "Brighton", matchesPlayed: 25, wins: 8, draws: 9, losses: 8, goalsScored: 30, goalsAgainst: 35, goalDifference: -5, points: 33, last5: ["Draw", "Loss", "Win", "Draw", "Loss"])
    ]

    @State private var scrollOffset: CGFloat = 0
    
    var body: some View {
        ScrollView(.vertical) {

            LazyVStack(pinnedViews: .sectionHeaders) {
                Section {
                    // Scrollable table Rows
                    VStack {
                        teamResults
                    }
                } header: {
                    // Sticky header row
                    HStack {
                    Text("Position")
                    Text("Club")
                    // Horizontal scrollable stats header
                    ScrollView(.horizontal, showsIndicators: false) {
                        statHeader
                    }
                    .scrollOffset(x: scrollOffset.x)
                    }
                }
            }
        }
    }

    var statHeader: some View {
        HStack {
            Text("Matches played")
            Text("Wins")
            Text("Draws")
            Text("Losses")
            Text("Goals Scored")
            Text("Goals Against")
            Text("Goal Difference")
            Text("Points")
            Text("Last 5")
        }
    }

    var teamResults: some View {
        ForEach(teams) { team in
            HStack {
                Text("\(team.position)").frame(width: 80)
                Text(team.club).frame(width: 140, alignment: .leading)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        Text("\(team.matchesPlayed)")
                        Text("\(team.wins)")
                        Text("\(team.draws)")
                        Text("\(team.losses)")
                        Text("\(team.goalsScored)")
                        Text("\(team.goalsAgainst)")
                        Text("\(team.goalDifference)")
                        Text("\(team.points)")
                        HStack {
                            ForEach(team.last5, id: \.self) { result in
                                Text(result)
                            }
                        }
                    }
                    .background( GeometryReader { geo in
                        Color.clear
                            .preference(key: ScrollOffsetKey.self, value: geo.frame(in: .global).minX)
                    })
                    .onPreferenceChange(ScrollOffsetKey.self) { value in
                        scrollOffset = value
                    }
                }
                .scrollOffset(x: scrollOffset.x)
            }
        }
    }

}

struct ScrollOffsetKey: PreferenceKey {
    static var defaultValue = CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}
