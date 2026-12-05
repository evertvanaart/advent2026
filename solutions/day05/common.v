module day05

import strconv

// Button interface.

interface Button {
	apply(int) int
}

// [A]: Append digit A to current number.

struct AppendButton {
	value int
}

fn AppendButton.parse(button_body string) AppendButton {
	return AppendButton{button_body.int()}
}

fn (button AppendButton) apply(input int) int {
	// Note: This only works if A is a single digit, which is always true for
	// both the sample input and real input. To make it work for multi-digit
	// values of A, we could do '(input.str() + button_value.str()).int()'.
	return input * 10 + button.value
}

// [*A]: Multiply value by A.

struct MultiplyButton {
	value int
}

fn MultiplyButton.parse(button_body string) MultiplyButton {
	return MultiplyButton{button_body[1..].int()}
}

fn (button MultiplyButton) apply(input int) int {
	return input * button.value
}

// [/A]: Divide value by A.

struct DivideButton {
	value int
}

fn DivideButton.parse(button_body string) DivideButton {
	return DivideButton{button_body[1..].int()}
}

fn (button DivideButton) apply(input int) int {
	// Integer division automatically rounds down.
	return input / button.value
}

// [A->B]: Replace digit A by digit B.

struct ReplaceButton {
	digit_a u8
	digit_b u8
}

fn (button ReplaceButton) apply(input int) int {
	// Convert to string and do a string replacement, then convert back to integer.
	return input.str().replace_char(button.digit_a, button.digit_b, 1).int()
}

fn ReplaceButton.parse(button_body string) ReplaceButton {
	return ReplaceButton{button_body[0], button_body#[-1]}
}

// [oct]: Convert to octal, then parse as a decimal.

struct OctalButton {}

fn (_button OctalButton) apply(input int) int {
	return strconv.format_int(input, 8).int()
}

// [bksp]: Remove last digit.

struct BackspaceButton {}

fn (_button BackspaceButton) apply(input int) int {
	// Removing last digit simply means dividing by ten.
	return input / 10
}

// Factory function to determine button type and create Button object.

fn parse_button(button_string string) Button {
	button_body := button_string#[1..-1]

	return match true {
		button_body[0] == u8(`*`) { MultiplyButton.parse(button_body) }
		button_body[0] == u8(`/`) { DivideButton.parse(button_body) }
		button_body.contains('->') { ReplaceButton.parse(button_body) }
		button_body == 'oct' { OctalButton{} }
		button_body == 'bksp' { BackspaceButton{} }
		else { AppendButton.parse(button_body) }
	}
}
