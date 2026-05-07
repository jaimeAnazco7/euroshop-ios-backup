import SwiftUI
import DesignSystem

struct TermsAndConditionsView: View {
    @Binding var isPresented: Bool
    @Environment(\.theme) private var theme

    var body: some View {
        NavigationStack {
            ScrollView {
                Text(termsText)
                    .font(theme.typography.bodyMedium)
                    .foregroundStyle(theme.colors.textPrimary)
                    .padding(theme.spacing.lg)
            }
            .background(theme.colors.background)
            .navigationTitle("Términos y condiciones")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cerrar") { isPresented = false }
                        .foregroundStyle(theme.colors.textPrimary)
                }
            }
        }
    }

    private var termsText: String {
        """
        Términos y Condiciones de Uso

        Última actualización: mayo 2026

        1. Aceptación de los términos

        Al registrarte y utilizar la aplicación Euroshop, aceptas quedar vinculado por estos Términos y Condiciones. Si no estás de acuerdo con alguno de estos términos, no podrás utilizar nuestros servicios.

        2. Descripción del servicio

        Euroshop es una plataforma de gestión de servicios y comercio electrónico para vehículos. A través de la aplicación podrás gestionar citas de servicio, seguimiento de órdenes, accesorios y más.

        3. Registro y cuenta de usuario

        Para acceder a los servicios debes registrarte con una dirección de correo electrónico válida y una contraseña segura. Eres responsable de mantener la confidencialidad de tus credenciales de acceso.

        4. Privacidad y protección de datos

        Tus datos personales serán tratados conforme a nuestra Política de Privacidad. No compartiremos tu información con terceros sin tu consentimiento, excepto cuando sea requerido por ley.

        5. Uso aceptable

        Te comprometes a utilizar la aplicación únicamente para fines lícitos y de manera que no infrinja los derechos de terceros ni restrinja o inhiba el uso de la aplicación por parte de otros usuarios.

        6. Limitación de responsabilidad

        Euroshop no será responsable de daños indirectos, incidentales o consecuentes derivados del uso o la imposibilidad de uso de la aplicación.

        7. Modificaciones

        Nos reservamos el derecho de modificar estos términos en cualquier momento. Te notificaremos de cambios significativos a través de la aplicación.

        8. Contacto

        Para cualquier consulta sobre estos términos, puedes contactarnos en soporte@euroshop.com.
        """
    }
}

#Preview {
    TermsAndConditionsView(isPresented: .constant(true))
        .applyTheme(.euroshop)
}
