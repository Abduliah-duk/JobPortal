import SwiftUI

struct JobDetailView: View {
    let job: Job
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 15) {
                
                Text(job.title)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text(job.company)
                    .font(.title3)
                    .foregroundColor(.blue)
                
                HStack {
                    Image(systemName: "mappin.and.ellipse")
                    Text(job.location)
                }
                .foregroundColor(.gray)
                
                HStack {
                    Image(systemName: "dollarsign.circle")
                    Text(job.salary)
                }
                .foregroundColor(.green)
                
                Divider()
                
                Text("Job Description")
                    .font(.headline)
                
                Text(job.description)
                    .font(.body)
                    .foregroundColor(.secondary)
                
                Button(action: {
                    print("Apply for \(job.title) at \(job.company)")
                }) {
                    Text("Apply Now")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.top)
                
            }
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: Color.gray.opacity(0.3), radius: 5, x: 0, y: 5)
            .padding()
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle("Job Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    JobDetailView(job: Job(
        title: "Sample Job",
        company: "Sample Company",
        location: "Remote",
        salary: "$100,000 / year",
        description: "This is a sample job description for preview purposes."
    ))
}
