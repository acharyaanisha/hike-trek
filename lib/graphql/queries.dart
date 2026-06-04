const String loginMutation = r'''
mutation LoginWithPhone($phone: String!) {
  login(phone: $phone) {
    token
    user {
      id
      phone
      name
      photoUrl
    }
  }
}
''';

const String sendOtpMutation = r'''
mutation SendOtp($phone: String!) {
  sendOtp(phone: $phone) {
    success
    message
  }
}
''';

const String placesQuery = r'''
query GetPlaces($category: String) {
  hikingPlaces(category: $category) {
    id
    name
    description
    category
    difficulty
    duration
    distance
    elevation
    latitude
    longitude
    images
    rating
    isSaved
    isCompleted
  }
}
''';

const String placeDetailsQuery = r'''
query GetPlaceDetails($id: ID!) {
  hikingPlace(id: $id) {
    id
    name
    description
    category
    difficulty
    duration
    distance
    elevation
    latitude
    longitude
    images
    rating
    reviews {
      id
      rating
      comment
      createdAt
      user {
        id
        name
      }
    }
    weather {
      temperature
      condition
      humidity
    }
    isSaved
    isCompleted
  }
}
''';

const String addPlaceMutation = r'''
mutation AddHikingPlace($input: HikingPlaceInput!) {
  addHikingPlace(input: $input) {
    id
    name
    description
    category
    difficulty
    duration
    distance
    elevation
    latitude
    longitude
    images
    rating
  }
}
''';
