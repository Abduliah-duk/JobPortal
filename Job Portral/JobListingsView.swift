import SwiftUI

struct JobDetailView: View {
    let job: Job
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Top Card with Title + Company
                VStack(alignment: .leading, spacing: 10) {
                    Text(job.title)
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                    
                    Text(job.company)
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    HStack {
                        Label(job.location, systemImage: "mappin.and.ellipse")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
                        Spacer()
                        
                        Text(job.salary)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundColor(.green)
                    }
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(radius: 5)
                .padding(.horizontal)
                
                // Description Card
                VStack(alignment: .leading, spacing: 12) {
                    Text("Job Description")
                        .font(.headline)
                        .padding(.bottom, 5)
                    
                    Text("""
                    We are looking for a passionate \(job.title) to join our team at \(job.company). 
                    
                    Responsibilities:
                    - Work with a cross-functional team
                    - Build scalable applications
                    - Improve user experience
                    - Write clean and maintainable code
                    
                    Requirements:
                    - 2+ years of experience
                    - Strong skills in Swift/Backend/Design
                    - Great communication skills
                    """)
                    .font(.body)
                    .foregroundColor(.secondary)
                }
                .padding()
                .background(Color(.systemBackground))
                .cornerRadius(16)
                .shadow(radius: 3)
                .padding(.horizontal)
                
                // Apply Button
                Button(action: {
                    // Future: Apply logic here
                }) {
                    Text("Apply Now")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .padding(.bottom, 30)
            }
            .padding(.top)
        }
        .navigationTitle("Job Details")
    }
}

#Preview {
    JobDetailView(job: Job(title: "iOS Developer",
                           company: "TechCorp",
                           location: "Remote",
                           salary: "$90,000"))
}
