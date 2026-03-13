import Foundation

// MARK: - Deep Dive Question

struct DeepDiveQuestion: Identifiable, Equatable {
    let id = UUID()
    let category: EmailCategory
    let questionText: String
    let options: [String]
    let emoji: String

    static func == (lhs: DeepDiveQuestion, rhs: DeepDiveQuestion) -> Bool {
        lhs.id == rhs.id
    }

    // MARK: - Generate questions from selected categories

    static func questions(for categories: [EmailCategory]) -> [DeepDiveQuestion] {
        var result: [DeepDiveQuestion] = []

        for category in categories {
            result.append(contentsOf: questionsForCategory(category))
        }

        return result
    }

    private static func questionsForCategory(_ category: EmailCategory) -> [DeepDiveQuestion] {
        switch category {
        case .personal:
            return [
                DeepDiveQuestion(
                    category: .personal,
                    questionText: "How should we handle emails from people you know?",
                    options: [
                        "Always show at the top",
                        "Group by conversation",
                        "Show notifications for these",
                        "Treat like everything else"
                    ],
                    emoji: "💌"
                )
            ]

        case .finance:
            return [
                DeepDiveQuestion(
                    category: .finance,
                    questionText: "What matters most for your financial emails?",
                    options: [
                        "Surface bills before they're due",
                        "Highlight unusual transactions",
                        "Group all bank emails together",
                        "Show investment updates prominently"
                    ],
                    emoji: "💰"
                )
            ]

        case .shopping:
            return [
                DeepDiveQuestion(
                    category: .shopping,
                    questionText: "How do you want to see shopping emails?",
                    options: [
                        "Track my packages automatically",
                        "Surface deals & price drops",
                        "Hide promotional emails",
                        "Show order confirmations prominently"
                    ],
                    emoji: "🛍️"
                )
            ]

        case .career:
            return [
                DeepDiveQuestion(
                    category: .career,
                    questionText: "What career emails are most important to you?",
                    options: [
                        "Job application updates",
                        "LinkedIn & networking messages",
                        "Meeting invites & calendar",
                        "Industry news & insights"
                    ],
                    emoji: "💼"
                )
            ]

        case .social:
            return [
                DeepDiveQuestion(
                    category: .social,
                    questionText: "How should we handle social notifications?",
                    options: [
                        "Show DMs, mute the rest",
                        "Batch into a daily digest",
                        "Show everything immediately",
                        "Quietly sort into a folder"
                    ],
                    emoji: "👥"
                )
            ]

        case .newsletters:
            return [
                DeepDiveQuestion(
                    category: .newsletters,
                    questionText: "What's your newsletter reading style?",
                    options: [
                        "Save for weekend reading",
                        "Show me the best ones daily",
                        "Keep them out of my main inbox",
                        "I want to read them as they arrive"
                    ],
                    emoji: "📰"
                )
            ]
        }
    }
}

// MARK: - Deep Dive Answer

struct DeepDiveAnswer: Identifiable, Codable {
    let id: String
    let category: EmailCategory
    let selectedOption: String

    init(category: EmailCategory, selectedOption: String) {
        self.id = "\(category.rawValue)_\(selectedOption)"
        self.category = category
        self.selectedOption = selectedOption
    }
}
