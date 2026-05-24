// ignore_for_file: avoid_print

/*      

"A man, a plan, a canal: Panama" → true
"race a car" → false
        
*/

int characterReplacement(String s, int k) {
  Map<String, int> freq = {};

  int left = 0;
  int maxFreq = 0;
  int maxLength = 0;

  for (int right = 0; right < s.length; right++) {
    String currentChar = s[right];

    print("currentChar: $currentChar");
    // add current char frequency
    freq[currentChar] = (freq[currentChar] ?? 0) + 1;

    // update max frequency in window
    if (freq[currentChar]! > maxFreq) {
      maxFreq = freq[currentChar]!;
    }
   
   print("Max frequency: $maxFreq");
    // if window invalid -> shrink
    print("Before while: ${(right - left + 1) - maxFreq > k} ");
    while ((right - left + 1) - maxFreq > k) {
      String leftChar = s[left];
      freq[leftChar] = freq[leftChar]! - 1;
      left++;
    }

    // update best answer
    int windowSize = right - left + 1;
    if (windowSize > maxLength) {
      maxLength = windowSize;
    }
  }

  return maxLength;
}

void main() {
  print(characterReplacement("ABAB", 2)); // 4
 // print(characterReplacement("AABABBA", 1)); // 4
}
