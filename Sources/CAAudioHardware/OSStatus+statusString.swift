//
// SPDX-FileCopyrightText: 2026 Stephen F. Booth <contact@sbooth.dev>
// SPDX-License-Identifier: MIT
//
// Part of https://github.com/sbooth/CAAudioHardware
//

import CoreFoundation

extension OSStatus {
	/// Returns the value of `self` as a four character code string if every byte is printable ASCII,
	/// otherwise as a decimal string for negative values or a hexadecimal string for positive values.
	///
	/// Core Audio errors are usually four character codes but a status may also be a plain integer,
	/// such as `kAudio_ParamError` (-50) or a Mach error passed through from the audio server.
	var statusString: String {
		let value = UInt32(bitPattern: self)
		let isPrintable = (0..<4).allSatisfy { (0x20...0x7e).contains((value >> ($0 * 8)) & 0xff) }
		if isPrintable { return "'\(value.fourCC)'" }
		return self < 0 ? String(self) : "0x" + String(value, radix: 16)
	}
}
