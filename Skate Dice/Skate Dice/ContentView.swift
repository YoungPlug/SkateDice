import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ZStack {
                // Темный фон
                Color(red: 0.08, green: 0.11, blue: 0.16)
                    .ignoresSafeArea()
                
                VStack(spacing: 25) {
                    
                    
                    Text("Skate Dice")
                        .font(.largeTitle.weight(.heavy))
                        .foregroundColor(.white)
                        .padding(.top, 40)
                    
                    Text("Choose tricks type")
                        .font(.headline)
                        .foregroundColor(.gray)
                        .padding(.bottom, 30)
                    
                    VStack(spacing: 20) {
                        NavigationLink(destination: DiceView(diceType: .ramp)) {
                            DiceButton(title: "Ramp", icon: "ramp")
                        }
                        
                        NavigationLink(destination: DiceView(diceType: .railLedge)) {
                            DiceButton(title: "Rail/Ledge", icon: "rail")
                        }
                        
                        NavigationLink(destination: DiceView(diceType: .flatground)) {
                            DiceButton(title: "Flatground", icon: "ground")
                        }
                    }
                    .padding(.horizontal, 30)
                    
                    Spacer()
                    
                    Text("Tap to roll the dice!")
                        .font(.caption)
                        .foregroundColor(.gray.opacity(0.7))
                        .padding(.bottom, 20)
                }
            }
            .navigationBarHidden(true)
        }
        .accentColor(.blue)
        .preferredColorScheme(.dark)
    }
}

struct DiceButton: View {
    let title: String
    let icon: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: getIconName())
                .font(.title2)
                .foregroundColor(.white)
                .frame(width: 30)
            
            Text(title)
                .font(.title3.weight(.semibold))
                .foregroundColor(.white)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(.blue.opacity(0.7))
        }
        .padding(20)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 0.12, green: 0.23, blue: 0.35),
                    Color(red: 0.08, green: 0.18, blue: 0.28)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.blue.opacity(0.3), lineWidth: 1)
        )
        .shadow(color: .blue.opacity(0.2), radius: 10, x: 0, y: 5)
    }
    
    private func getIconName() -> String {
        switch icon {
        case "ramp": return "triangle.fill"
        case "rail": return "line.diagonal"
        case "ground": return "square.fill"
        default: return "dice.fill"
        }
    }
}

// MARK: - Dice Type
enum DiceType {
    case ramp
    case railLedge
    case flatground
    
    var firstDiceOptions: [String] {
        switch self {
        case .ramp:
            return ["Frontside", "Backside", "Switch", "Fakie", "Backside", "Frontside"]
        case .railLedge:
            return ["Frontside", "Backside", "Switch", "Fakie", "Nollie", "Backside"]
        case .flatground:
            return ["Frontside", "Backside", "Switch", "Fakie", "Nollie", "Regular"]
        }
    }
    
    var secondDiceOptions: [String] {
        switch self {
        case .ramp:
            return ["50-50", "Feeble", "Smith", "Disaster", "Rock", "Blunt"]
        case .railLedge:
            return ["50-50", "Feeble", "Smith", "Boardslide", "Lipslide", "Blunt"]
        case .flatground:
            return ["Kickflip", "Shuvit", "Ollie", "Heelflip", "Treflip", "Bigspin"]
        }
    }
    
    var title: String {
        switch self {
        case .ramp: return "Ramp Tricks"
        case .railLedge: return "Rail/Ledge Tricks"
        case .flatground: return "Flatground Tricks"
        }
    }
    
    var icon: String {
        switch self {
        case .ramp: return "triangle.fill"
        case .railLedge: return "line.diagonal"
        case .flatground: return "square.fill"
        }
    }
}

// MARK: - Dice View
struct DiceView: View {
    let diceType: DiceType
    @State private var firstResult: String = "Tap to roll"
    @State private var secondResult: String = "Tap to roll"
    @State private var isRolling = false
    
    var body: some View {
        ZStack {
            // Темный фон
            Color(red: 0.08, green: 0.11, blue: 0.16)
                .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Header
                VStack(spacing: 10) {
                    HStack {
                        Image(systemName: diceType.icon)
                            .font(.title2)
                            .foregroundColor(.blue)
                        
                        Text(diceType.title)
                            .font(.title2.weight(.bold))
                            .foregroundColor(.white)
                    }
                    
                    Text("Tap dice to roll")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                .padding(.top, 20)
                
                // Dice Container
                HStack(spacing: 20) {
                    DiceLabel(text: firstResult, color: .blue, isRolling: isRolling)
                        .onTapGesture(perform: rollDice)
                    
                    DiceLabel(text: secondResult, color: .blue, isRolling: isRolling)
                        .onTapGesture(perform: rollDice)
                }
                
                // Result
                
                
                // Roll Button
                Button(action: rollDice) {
                    HStack {
                        Image(systemName: "dice.fill")
                        Text("Roll Dice")
                    }
                    .font(.title3.weight(.semibold))
                    .foregroundColor(.white)
                    .frame(width: 200, height: 50)
                    .background(
                        LinearGradient(
                            colors: [Color.blue, Color(red: 0.1, green: 0.3, blue: 0.8)],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
                    .cornerRadius(25)
                    .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)
                }
                
                Spacer()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func rollDice() {
        withAnimation(.spring(response: 0.2, dampingFraction: 0.6)) {
            isRolling = true
        }
        
        // Анимация вращения
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            firstResult = diceType.firstDiceOptions.randomElement() ?? ""
            secondResult = diceType.secondDiceOptions.randomElement() ?? ""
            
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isRolling = false
            }
        }
    }
}

// MARK: - Dice Label Component
struct DiceLabel: View {
    let text: String
    let color: Color
    let isRolling: Bool
    
    var body: some View {
        Text(text)
            .font(.system(size: 16, weight: .semibold, design: .rounded))
            .foregroundColor(.white)
            .multilineTextAlignment(.center)
            .frame(width: 140, height: 140)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 0.12, green: 0.23, blue: 0.35),
                        Color(red: 0.08, green: 0.18, blue: 0.28)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            )
            .cornerRadius(20)
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(color.opacity(0.4), lineWidth: 2)
            )
            .shadow(color: color.opacity(0.3), radius: 10, x: 0, y: 5)
            .rotationEffect(.degrees(isRolling ? 360 : 0))
            .scaleEffect(isRolling ? 1.1 : 1.0)
    }
}

// MARK: - Preview
struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
