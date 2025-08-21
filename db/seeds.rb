admin = Role.find_or_create_by!(name: "Admin")
candidate_role = Role.find_or_create_by!(name: "Candidate")
User.create!(name: "Admin User", email: "admin@example.com", password: "password", role: admin)

2.times do |i|
  candidate = User.create!(
    name: "Candidate #{i+1}",
    email: "candidate#{i+1}@example.com",
    password: "password",
    role: candidate_role
  )

  2.times do |j|
    candidate.job_applications.create!(
      title: "Software Engineer #{j+1}",
      company: "Company #{j+1}"
    )
  end
end
