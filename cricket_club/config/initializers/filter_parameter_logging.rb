Rails.application.config.filter_parameters += %i[
  passw token secret _key email date_of_birth phone address postcode
]
