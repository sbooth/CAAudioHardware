//
// SPDX-FileCopyrightText: 2020 Stephen F. Booth <contact@sbooth.dev>
// SPDX-License-Identifier: MIT
//
// Part of https://github.com/sbooth/CAAudioHardware
//

import Foundation

extension String {
	/// Creates a string from a four character code value.
	///
	/// The four bytes are interpreted in big-endian order and must all contain printable ASCII characters (0x20...0x7E).
	///
	/// - Parameter value: The four character code value.
	///
	/// - Returns: A four-character ASCII string, or `nil` if any byte is not printable ASCII.
	init?(printableFourCC value: UInt32) {
		let bytes = [
			UInt8(truncatingIfNeeded: value >> 24),
			UInt8(truncatingIfNeeded: value >> 16),
			UInt8(truncatingIfNeeded: value >> 8),
			UInt8(truncatingIfNeeded: value),
		]
		guard bytes.allSatisfy({ (0x20...0x7e).contains($0) }) else {
			return nil
		}
		self = String(decoding: bytes, as: UTF8.self)
	}

	/// Creates a string from a four character code value.
	///
	/// Each byte becomes the Unicode scalar with the same value, so the result always has four characters
	/// but may contain control or non-ASCII characters. The four bytes are interpreted in big-endian order.
	///
	/// - Parameter value: The four character code value.
	///
	/// - Returns: A four-character string.
	init(fourCC value: UInt32) {
		let bytes = [
			UInt8(truncatingIfNeeded: value >> 24),
			UInt8(truncatingIfNeeded: value >> 16),
			UInt8(truncatingIfNeeded: value >> 8),
			UInt8(truncatingIfNeeded: value),
		]
		self = String(String.UnicodeScalarView(bytes.map { Unicode.Scalar($0) }))
	}

	/// Returns the first four characters of `self` as a four character code value.
	var fourCC: UInt32 {
		prefix(4).unicodeScalars.reduce(0) {
			($0 << 8) | ($1.value & 0xff)
		}
	}
}
