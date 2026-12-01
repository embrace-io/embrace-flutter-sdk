import Foundation
import EmbraceIO

class EmbraceSpanRepository {

    private var spans: [String : EmbraceSpan] = [:]

    func startSpan(name: String, parentSpanId: String?, startTimeMs: Int?) -> String? {
        if let span = EmbraceIO.shared.createSpan(
            name: name,
            parentSpan: findSpan(id: parentSpanId),
            startTime: createDate(timeMs: startTimeMs) ?? Date()
        ) {
            let spanId = span.context.spanId
            spans[spanId] = span
            return spanId
        }
        return nil
    }

    func stopSpan(spanId: String, endTimeMs: Int?, errorCode: String?) -> Bool {
        if let span = findSpan(id: spanId) {
            endSpan(span: span, endTimeMs: endTimeMs, errorCode: errorCode)
            spans.removeValue(forKey: spanId)
            return true
        }
        return false
    }

    func addSpanEvent(spanId: String, name: String, timestampMs: Int?, attributes: Dictionary<String, String>?) -> Bool {
        if let span = findSpan(id: spanId) {
            let startDate = createDate(timeMs: timestampMs) ?? Date()
            span.addEvent(name: name, type: nil, timestamp: startDate, attributes: attributes ?? [:])
            return true
        }
        return false
    }

    func addSpanAttribute(spanId: String, key: String, value: String) -> Bool {
        if let span = findSpan(id: spanId) {
            span.setAttribute(key: key, value: value)
            return true
        }
        return false
    }

    func recordCompletedSpan(
        name: String,
        startTimeMs: Int,
        endTimeMs: Int,
        errorCode: String?,
        parentSpanId: String?,
        attributes: Dictionary<String, String>?,
        events: Array<Dictionary<String, Any>>) -> Bool {
            if let span = EmbraceIO.shared.createSpan(
                name: name,
                parentSpan: findSpan(id: parentSpanId),
                startTime: createDate(timeMs: startTimeMs) ?? Date(),
                attributes: attributes ?? [:]
            ) {
                events.forEach { (dict: Dictionary<String, Any>) in
                    if let name = dict["name"] as? String,
                       let timestampDate = createDate(timeMs: dict["timestampMs"] as? Int ?? 0),
                       let eventAttrs = dict["attributes"] as? Dictionary<String, String> {
                        span.addEvent(name: name, type: nil, timestamp: timestampDate, attributes: eventAttrs)
                    }
                }

                endSpan(span: span, endTimeMs: endTimeMs, errorCode: errorCode)
                return true
            }
            return false
        }

    private func endSpan(span: EmbraceSpan, endTimeMs: Int?, errorCode: String?) {
        let endDate = createDate(timeMs: endTimeMs) ?? Date()
        let code = mapErrorCode(code: errorCode)

        if (code != nil) {
            span.end(errorCode: code, endTime: endDate)
        } else {
            span.end(endTime: endDate)
        }
    }

    private func mapErrorCode(code: String?) -> EmbraceSpanErrorCode? {
        if (code == "failure") {
            return .failure
        } else if (code == "abandon") {
            return .userAbandon
        } else if (code == "unknown") {
            return .unknown
        } else {
            return nil
        }
    }

    func findSpan(id: String?) -> EmbraceSpan? {
        guard let id = id else {
            return nil
        }
        return spans[id]
    }

    private func createDate(timeMs: Int?) -> Date? {
        if let ms = timeMs {
            return Date(timeIntervalSince1970: TimeInterval(ms) / 1000)
        } else {
            return nil
        }
    }
}
