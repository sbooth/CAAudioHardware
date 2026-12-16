//
// SPDX-FileCopyrightText: 2020 Stephen F. Booth <contact@sbooth.dev>
// SPDX-License-Identifier: MIT
//
// Part of https://github.com/sbooth/CAAudioHardware
//

import Foundation

extension String {
	/// Creates a string representation of an OSStatus value.
	///
	/// Nonnegative values are represented as a quoted four character code if all four bytes are printable ASCII;
	/// otherwise, they are represented as hexadecimal. Negative values are represented as decimal.
	///
	/// - Parameter status: The OSStatus value.
	init(osStatus status: OSStatus) {
		guard status >= 0 else {
			self.init(status)
			return
		}
		if let fourCC = String(printableFourCC: UInt32(status)) {
			self = "'" + fourCC + "'"
			return
		}
		self = "0x" + String(status, radix: 16, uppercase: true)
	}
}
