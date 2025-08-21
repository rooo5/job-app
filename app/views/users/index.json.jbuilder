json.array! @users do |user|
  json.id user.id
  json.name user.name
  json.email user.email
  json.role user.role.name

  json.job_applications user.job_applications do |app|
    json.id app.id
    json.title app.title
    json.company app.company
  end
end
