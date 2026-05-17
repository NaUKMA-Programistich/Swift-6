import Foundation

class AstrologyApi {
    let apiUrl = "https://aztro.sameerkumar.website?"
    let dateFormat = "dd-MM-yyyy"
    let decoder = JSONDecoder()

    init() {
        decoder.keyDecodingStrategy = .convertFromSnakeCase
    }

    func getForesight(birthday: String, day: String) -> ForesightDto? {
        guard let sign = parseSign(birthday: birthday) else { return nil }
        let baseUrl = apiUrl + "sign=\(sign.rawValue)" + "&" + "day=\(day)"

        guard let data = postRequest(url: baseUrl) else { return nil }

        decoder.keyDecodingStrategy = .convertFromSnakeCase
        guard let astrologyResponse = try? decoder.decode(AstrologyDto.self, from: data) else { return nil }

        return parseAstrologyDto(response: astrologyResponse, sign: sign.rawValue)
    }

    private func parseSign(birthday: String) -> Sign? {
        guard let dataOfBirthday = parseDate(from: birthday) else { return nil }

        let calendarComponent = Calendar.current.dateComponents([.day, .month], from: dataOfBirthday)
        guard let mouth = calendarComponent.month else { return nil }
        guard let day = calendarComponent.day else { return nil }

        switch (mouth, day) {
        case (12, 22...31), (1, 1...20): return .capricorn
        case (11, 23...30), (12, 1...21): return .sagittarius
        case (10, 24...31), (11, 1...22): return .scorpio
        case (9, 24...30), (10, 1...23): return .libra
        case (8, 23...31), (9, 1...23): return .virgo
        case (7, 23...31), (8, 1...22): return .leo
        case (6, 22...30), (7, 1...22): return .cancer
        case (5, 22...31), (6, 1...21): return .gemini
        case (4, 21...31), (5, 1...21): return .taurus
        case (3, 21...31), (4, 1...20): return .aries
        case (2, 20...29), (3, 1...20): return .pisces
        case (1, 21...31), (2, 1...19): return .aquarius
        default: return nil
        }
    }

    private func postRequest(url: String) -> Data? {
        guard let url = URL(string: url) else { return nil }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let (data, _, _) = URLSession.shared.synchronousDataTask(urlRequest: request)
        return data
    }

    private func parseDate(from birthday: String) -> Date? {
        let dateFormatter = DateFormatter()
        dateFormatter.timeZone = TimeZone.init(secondsFromGMT: 0)
        dateFormatter.dateFormat = dateFormat

        return dateFormatter.date(from: birthday)
    }

    private func parseAstrologyDto(response: AstrologyDto, sign: String) -> ForesightDto {
        ForesightDto(sign: sign, prediction: response.description)
    }
}

extension URLSession {
    func synchronousDataTask(urlRequest: URLRequest) -> (data: Data?, response: URLResponse?, error: Error?) {
        var data: Data?
        var response: URLResponse?
        var error: Error?

        let semaphore = DispatchSemaphore(value: 0)

        let dataTask = self.dataTask(with: urlRequest) {
            data = $0
            response = $1
            error = $2

            semaphore.signal()
        }
        dataTask.resume()

        _ = semaphore.wait(timeout: .distantFuture)

        return (data, response, error)
    }
}