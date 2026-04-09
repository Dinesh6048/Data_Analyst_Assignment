# Remove duplicate characters using loop

def remove_duplicates(text):

    result = ""

    for char in text:

        if char not in result:
            result += char

    return result
# Test input
text = input("Enter string: ")

unique_text = remove_duplicates(text)

print(unique_text)