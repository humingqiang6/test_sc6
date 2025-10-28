import pytest

def reverse_string(s):
    """Function to reverse a string."""
    return s[::-1]

def test_string_reversal():
    """Test function for string reversal."""
    # Test with regular string
    assert reverse_string("hello") == "olleh"
    
    # Test with empty string
    assert reverse_string("") == ""
    
    # Test with single character
    assert reverse_string("a") == "a"
    
    # Test with palindrome
    assert reverse_string("racecar") == "racecar"
    
    # Test with numbers
    assert reverse_string("12345") == "54321"
    
    # Test with special characters
    assert reverse_string("!@#$%") == "%$#@!"
    
    # Test with mixed case
    assert reverse_string("PyTest") == "tseTyP"

if __name__ == "__main__":
    pytest.main()