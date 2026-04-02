import SwiftUI

struct EditApplicationView: View {
    @EnvironmentObject var jobVM: JobViewModel
    @Environment(\.dismiss) private var dismiss

    let application: JobApplication

    @State private var companyName: String
    @State private var position:    String
    @State private var status:      ApplicationStatus
    @State private var date:        Date
    @State private var notes:       String
    @State private var jobURL:      String
    @State private var salary:      String
    @State private var location:    String

    init(application: JobApplication) {
        self.application  = application
        _companyName = State(initialValue: application.companyName)
        _position    = State(initialValue: application.position)
        _status      = State(initialValue: application.status)
        _date        = State(initialValue: application.dateApplied)
        _notes       = State(initialValue: application.notes    ?? "")
        _jobURL      = State(initialValue: application.jobURL   ?? "")
        _salary      = State(initialValue: application.salary   ?? "")
        _location    = State(initialValue: application.location ?? "")
    }

    private var canSave: Bool {
        !companyName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !position.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Job Info") {
                    TextField("Company Name", text: $companyName)
                    TextField("Position / Role", text: $position)
                    TextField("Location (optional)", text: $location)
                }

                Section("Status") {
                    Picker("Status", selection: $status) {
                        ForEach(ApplicationStatus.allCases) { s in
                            Text(s.displayLabel).tag(s)
                        }
                    }
                    .pickerStyle(.menu)
                }

                Section("Date Applied") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                        .datePickerStyle(.compact)
                }

                Section("Additional Details") {
                    TextField("Salary / Compensation (optional)", text: $salary)
                    TextField("Job URL (optional)", text: $jobURL)
                        .keyboardType(.URL)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                }

                Section("Notes") {
                    TextField("Optional notes...", text: $notes, axis: .vertical)
                        .lineLimit(4, reservesSpace: true)
                }
            }
            .navigationTitle("Edit Application")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .fontWeight(.semibold)
                        .disabled(!canSave)
                }
            }
        }
    }

    private func save() {
        var updated          = application
        updated.companyName  = companyName.trimmingCharacters(in: .whitespaces)
        updated.position     = position.trimmingCharacters(in: .whitespaces)
        updated.status       = status
        updated.dateApplied  = date
        updated.notes        = notes.isEmpty    ? nil : notes
        updated.jobURL       = jobURL.isEmpty   ? nil : jobURL
        updated.salary       = salary.isEmpty   ? nil : salary
        updated.location     = location.isEmpty ? nil : location
        jobVM.update(updated)
        dismiss()
    }
}

#Preview {
    EditApplicationView(
        application: JobApplication(
            companyName: "Google",
            position: "Software Engineer",
            dateApplied: Date(),
            status: .interview
        )
    )
    .environmentObject(JobViewModel())
}
