//
// SPDX-FileCopyrightText: 2026 Stephen F. Booth <contact@sbooth.dev>
// SPDX-License-Identifier: MIT
//
// Part of https://github.com/sbooth/CAAudioHardware
//

import CoreAudio

extension OSStatus {
	/// Returns the value of `self` as a four character code string if every byte is printable ASCII, and as a decimal string otherwise.
	///
	/// Core Audio errors are usually four character codes but a status may also be a negative value,
	/// such as `kAudio_ParamError` or a Mach error passed through from a failed call to the audio server.
	var statusString: String {
		let value = UInt32(bitPattern: self)
		let isPrintable = (0..<4).allSatisfy { (0x20...0x7e).contains((value >> ($0 * 8)) & 0xff) }
		return isPrintable ? value.fourCC : String(self)
	}
}
