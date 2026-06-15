import Foundation

final class HelpMockDataSource: Sendable {
    func fetchHelpContent() async -> HelpContent {
        try? await Task.sleep(for: .milliseconds(200))
        return HelpContent(
            contactOptions: Self.contactOptions,
            faqItems: Self.faqItems
        )
    }

    private static let contactOptions: [HelpContactOption] = [
        HelpContactOption(
            id: "help-euro-ia",
            kind: .euroIA,
            title: "EURO IA",
            subtitle: "Asistencia y consultas las 24h",
            schedule: nil,
            iconAssetName: "HelpIconEuroIA"
        ),
        HelpContactOption(
            id: "help-contact-center",
            kind: .contactCenter,
            title: "Contact Center",
            subtitle: "Consulta sobre cotizaciones, servicios de taller y otros",
            schedule: nil,
            iconAssetName: "HelpIconContactCenter"
        ),
        HelpContactOption(
            id: "help-service-manager",
            kind: .serviceManager,
            title: "Gestora de servicio",
            subtitle: "Consulta sobre cotizaciones, servicios de taller y otros",
            schedule: "De 8:30 am hasta 06:00 pm",
            iconAssetName: "HelpIconServiceManager"
        ),
        HelpContactOption(
            id: "help-service-advisor",
            kind: .serviceAdvisor,
            title: "Asesor de servicio",
            subtitle: "Consulta sobre cotizaciones, servicios de taller y otros",
            schedule: "De 8:30 am hasta 06:00 pm",
            iconAssetName: "HelpIconServiceAdvisor"
        ),
    ]

    private static let faqItems: [HelpFaqItem] = [
        HelpFaqItem(
            id: "faq-schedule-appointment",
            question: "¿Cómo agendar una cita?",
            answerBlocks: [
                .paragraph("Para agendar una cita, sigue estos pasos:"),
                .paragraph("Dirígete a la sección \"Citas\" en el menú principal"),
                .bullet("Haz clic en el botón \"Agendar nueva cita\""),
                .bullet("Selecciona el tipo de servicio que necesitas"),
                .bullet("Elige la fecha y hora disponible"),
                .bullet("Confirma tu cita y recibirás una notificación"),
            ]
        ),
        HelpFaqItem(
            id: "faq-coupons",
            question: "¿Cómo utilizo mis cupones o beneficios?",
            answerBlocks: []
        ),
        HelpFaqItem(
            id: "faq-payments",
            question: "¿Cómo realizar mis pagos?",
            answerBlocks: []
        ),
        HelpFaqItem(
            id: "faq-about",
            question: "Acerca de Euroshop y Revoshop",
            answerBlocks: []
        ),
    ]
}
