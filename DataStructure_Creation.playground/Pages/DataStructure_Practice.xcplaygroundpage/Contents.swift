import Foundation

var greeting = "Welcome to iMRhb 👋 code playground"

// MARK: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========

print("TWO SUM: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========")

// MARK: TWO SUM

/*
 Brute force: Complexity: O(n²)
 Two for loops
 */

func twoSum_Complex(_ arr: [Int], _ target: Int) -> [Int] {
    var resultArrayOfIndex = [Int]()
    for i in 0...(arr.count - 2) {
        if resultArrayOfIndex.count > 0 {
            break
        }
        for j in (i + 1)...(arr.count - 1) {
            let firstElement = arr[i]
            let secondElement = arr[j]
            if (firstElement + secondElement) == target {
                resultArrayOfIndex.append(i)
                resultArrayOfIndex.append(j)
                break
            }
        }
    }
    return resultArrayOfIndex
}

let sampleArray_Complex = [5, 3, 2, 10, 9, 7]
let sampleTragetNo_Complex = 16
print("Indexes of sum of target no: ", twoSum_Complex(sampleArray_Complex, sampleTragetNo_Complex))



/*
 Approach: Dictionary of number to index. For each number, check the complement first,
    then store the current number.
 Time: O(n). Space: O(n).
 Example: [3, 5, 6, 7], target 10 gives [0, 3].
 */

func twoSum_Optimized(_ arr: [Int], _ target: Int) -> [Int] {
    var tempDict = [Int: Int]()
    var resultArrayOfIndex = [Int]()

    for (index, element) in arr.enumerated() {
        let complement = target - element
        if let precedingIndex = tempDict[complement] {
            resultArrayOfIndex.append(precedingIndex)
            resultArrayOfIndex.append(index)
            break
        } else {
            tempDict[element] = index
        }
    }
    return resultArrayOfIndex
}

let sampleArray_Optimized = [5, 3, 2, 10, 9, 7]
let sampleTragetNo_Optimized = 10
print("Indexes of sum of target no: ", twoSum_Optimized(sampleArray_Optimized, sampleTragetNo_Optimized))

// MARK: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========

print("Contains Duplicate: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========")

// MARK: Contains Duplicate

/*
 Approach: Set of seen numbers. Set.insert returns whether the value was newly inserted,
    so it checks and adds in one step.
 Time: O(n). Space: O(n).
 Example: [3, 1, 4, 1, 5] gives true.
 */

func doesContainsDuplicate(_ nums: [Int]) -> Bool {
    var seen = Set<Int>()
    for num in nums {
        let result = seen.insert(num) //This will provide you whether no. is inserted or not along with the no. which is inserted (Tuple)
        if !result.inserted {
            return true
        }
    }
    return false
}

let sampleArray_ContainsDuplicate = [2, 3, 5, 10, 11, 33, 10, 9]
print("Does array contains Duplicate: ", doesContainsDuplicate(sampleArray_ContainsDuplicate))

let sampleArray_DoesNotContainsDuplicate = [2, 3, 5, 10, 11, 33, 9]
print("Does array contains Duplicate: ", doesContainsDuplicate(sampleArray_DoesNotContainsDuplicate))


// MARK: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========

print("Count Frequency of Each Number: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========")

// MARK: Count Frequency of Each Number

/*
 Brute force: Complexity O(n²)
 */

func frequencyOfNumbers_Complex(_ nums: [Int]) -> [Int: Int] {
    var resultDict: [Int: Int] = [:]
    for num in nums {
        var count = 0
        for other in nums {
            if num == other {
                count += 1
            }
        }
        resultDict[num] = count
    }
    return resultDict
}

let sampleArray_FrequencyOfNoComplex = [2, 3, 5, 3, 2, 33, 10, 3]
print("Frequency of Numbers are: ", frequencyOfNumbers_Complex(sampleArray_FrequencyOfNoComplex))

/*
 Optimized: one loop with a Dictionary, O(n)
 */

func frequencyOfNumbers_Optimized(_ nums: [Int]) -> [Int: Int] {
    var resultDict: [Int: Int] = [:]
//    for num in nums {
//        var count = 1
//        if let existingCount = resultDict[num] {
//            count += existingCount
//        }
//        resultDict[num] = count
//    }
    
    // replace with this new code that will work as it is
    //called: Default Values for Dictionary Subscripts
    
    /// It does two things:
    ///      1. If the key doesn't exist, it inserts that key with value 0.
    ///      2. It increments the value by 1.
    for num in nums {
        resultDict[num, default: 0] += 1
    }
    return resultDict
}

let sampleArray_FrequencyOfNoOptimized = [2, 3, 5, 3, 2, 33, 10, 3]
print("Frequency of Numbers are: ", frequencyOfNumbers_Optimized(sampleArray_FrequencyOfNoOptimized))


// MARK: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========

print("Most Frequent Number: ========== 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 🧑‍💻 ==========")

// MARK: Most Frequent Number

