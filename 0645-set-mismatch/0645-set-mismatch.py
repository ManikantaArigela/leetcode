class Solution:
    def findErrorNums(self, nums: list[int]) -> list[int]:
        seen = set()
        dup = -1
        for x in nums:
            if x in seen:
                dup = x
            seen.add(x)

        for i in range(1, len(nums) + 1):
            if i not in seen:
                return [dup, i]