class Solution:
    def hammingWeight(self, n: int) -> int:
        temp = n
        count = 0
        
        while temp > 0:
            remaind = temp % 2
            if remaind == 1:
                count += 1
            temp = temp // 2 
            
        return count
