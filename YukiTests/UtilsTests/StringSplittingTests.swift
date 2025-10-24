import Testing

@testable import Yuki

@Test
func paragraphs_shouldSplitByNewline() async throws {
    let text = "Hello world.\n\nThis is Swift.\n\nNice to meet you."
    #expect(text.paragraphs == ["Hello world.", "This is Swift.", "Nice to meet you."])
}

@Test
func sentences_shouldSplitByPeriod() async throws {
    let text = "Hello world. This is Swift. Nice to meet you."
    #expect(text.sentences == ["Hello world.", "This is Swift.", "Nice to meet you."])
}

@Test
func paragraphs_shouldIgnoreEmptyLines() async throws {
    let text = "\n\n  Hello.  \n\n"
    #expect(text.paragraphs == ["Hello."])
}

@Test
func sentences_shouldReturnWholeSentenceWithPeriod() async throws {
    let text = "Hello world"
    #expect(text.sentences == ["Hello world."])
}
