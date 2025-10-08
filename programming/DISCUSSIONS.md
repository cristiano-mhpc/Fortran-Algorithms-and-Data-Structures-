**Presentation of Results and Discussions**

Prepared by:  __TICA, Christian__

##### 1. Sorting Algorithms

![2OK](sorting_times_20k.png)

<figcaption>Fig 1. Performance comparison of various sorting algorithms for sorting an array of 200k real elements.</figcaption>

![2k](sorting_times_2k.png)

Fig 2. Performance comparison of various sorting algorithms for sorting an array of 2k real elements.

Figure 1 and 2 summarize the performance of various sorting algorithms when used to sort an array consisting REAL elements of varying initial conditions (i.e. mostly sorted, already sorted, and unsorted). A few general observations can be made: 

* For a **large** problem size, **mergesort** generally outperforms the rest except for the insertionsort especially for the cases when the  array is mostly sorted or already sorted.

* Bubble sort consistently takes the longest time for all initial conditions. 

* For a  __small__ sized array, figure 2 shows that the insertion sort and the hybrid(merge + insertion sort) algorithms both outperform the mergesort regardless of the initial state of the array to be sorted . 

###### Perf Statistics

More insight can be gained by comparing the Perf statistics between implementations of the two algorithms at the opposite ends of the performance spectrum: **merge sort** vs  **bubble sort**. 

```
# started on Tue Nov 19 08:32:56 2024
 Performance counter stats for './13_mergesort':

       170,175,860      cpu_atom/cycles/                                                        (3.12%)
       211,168,960      cpu_core/cycles/                                                        (96.88%)
       201,648,506      cpu_atom/instructions/           #    1.18  insn per cycle              (3.12%)
       559,267,254      cpu_core/instructions/           #    3.29  insn per cycle              (96.88%)
        36,972,252      cpu_atom/branch-instructions/                                           (3.12%)
       103,765,585      cpu_core/branch-instructions/                                           (96.88%)
         1,538,229      cpu_atom/branch-misses/          #    4.16% of all branches             (3.12%)
         3,116,532      cpu_core/branch-misses/          #    8.43% of all branches             (96.88%)
         1,245,703      cpu_atom/cache-references/                                              (3.12%)
         1,889,405      cpu_core/cache-references/                                              (96.88%)
           492,371      cpu_atom/cache-misses/           #   39.53% of all cache refs           (3.12%)
            65,231      cpu_core/cache-misses/           #    5.24% of all cache refs           (96.88%)

       0.046972543 seconds time elapsed

       0.043183000 seconds user
       0.003701000 seconds sys
```

    # started on Tue Nov 19 08:30:45 2024
     Performance counter stats for './10_bubblesort':
    
       446,941,895,312      cpu_atom/cycles/                                                        (0.05%)
       565,026,219,375      cpu_core/cycles/                                                        (99.95%)
       552,853,121,584      cpu_atom/instructions/           #    1.24  insn per cycle              (0.05%)
       797,078,764,904      cpu_core/instructions/           #    1.78  insn per cycle              (99.95%)
       110,532,017,966      cpu_atom/branch-instructions/                                           (0.05%)
       159,370,213,735      cpu_core/branch-instructions/                                           (99.95%)
             7,600,361      cpu_atom/branch-misses/          #    0.01% of all branches             (0.05%)
             2,182,129      cpu_core/branch-misses/          #    0.00% of all branches             (99.95%)
           583,926,195      cpu_atom/cache-references/                                              (0.05%)
           265,450,986      cpu_core/cache-references/                                              (99.95%)
            26,307,507      cpu_atom/cache-misses/           #    4.51% of all cache refs           (0.05%)
             1,107,091      cpu_core/cache-misses/           #    0.19% of all cache refs           (99.95%)
    
         121.566033873 seconds time elapsed
    
         121.559264000 seconds user
           0.001039000 seconds sys

##### 1. CPU Cycles

* merge sort : 381, 344, 820 cycles

* bubble sort:  1,011,968,114,687 cycles

* Comparison : Bubble sort takes vastly more cpu cycles than mergesort(2.7E9 times more) which reflects its $O(n^2)$ scaling as compared to that of the $O(n\log(n))$ for the  merge sort.

#### 2. Instructions

* mergesort: **Total**: 760,915,760 instructions

* bubblesort: **Total**: 1,349,931,886,488 instructions

* Comparison: bubble sort algorithm executes significantly more instructions. This reflectst the fact that the number of comparisons and swaps grow quadratically with the size. 

#### 3. Branch Instructions

* mergesort: 140,737,837 branches

* bubblesort: 269,902,231,701 branches

* Comparison: Bubble sort has vastly more branch instructions than merge sort which reflects the fact that bubble sort evaluates more conditional logic from making the comparisons.

#### 4. Branch misses

* mergesort: 4,654,761 branch misses

* bubblesort: 9,782,490 branch misses

* Comparison:  The difference in the branch misses for the bubble sort results from the large number of comparisons which are not very predictable leading to increased number of branch mispredictions. This causes instruction pipelines to  flush which impose severe performance penalty. 

#### 5. Cache references and cache misses

* mergesort: **Total**: 3,135,108 cache references,  557,602 cache misses

* bubblesort: **Total**: 849,377,181 cache references,  27,414,598 cache misses

* Comparison: Both implementations have significant number of cache misses although the bubble sort implementation vastly exceeds that of the mergesort. Bubble sort is not cache friendly since for larger sizes, the array will not fit in the CPU's L1 and L2 so that data might be frequently evicted which leads to cache misses. By construction, merge sort processes elements in a more predictable, sequential order which leads to more cache hits.

### 2.  Lookup performance of data structures

![lookup](lookuptimes.png)

<figcaption>Figure 3. The performance of lookup functionalities
for various data structures </figcaption>

#### General Observations:

* The order from the  **most performant**  to the **least performant** data structure in terms of lookup time when the input data is **UNSORTED** ( i.e. for d3_5.dat and d3_6.dat): Hash table, rebalanced BST, BST, array and linked list. 

* The look up functionality for BST performs well when the data input is unsorted( d3_5.dat and d3_6.dat) \. Otherwise, the BST degenerates to a linked list and becomes the least performant.  

* The rebalancing procedure in the **rebalanced BST**  solves this problem. The procedures makes the data in this case is more evenly distributed thereby reducing the lookup time (shown in orange.)

#### Rebalanced vs unbalanced BST

* The lookup performance of BST is reflective of the the structure of the tree. Two indicators of the performant lookup functionality are the number of nodes with a single leaf and the depth of the tree. Both figures measure how well data is evenly distributed along the structure. The following plots show how the rebalancing dramatically alters the structure of the tree and consequently improves performance of the lookup functionality. 
  
  ![singleaf](/home/christian/Desktop/MHPC_LECTURES/10_weeks*/P1.6_fortran_24/programming/singleleaf.png) 

<figcaption> Figure 4. Number of nodes with a single leaf for BST before and after rebalancing for different data </figcaption>



![depth](/home/christian/Desktop/MHPC_LECTURES/10_weeks*/P1.6_fortran_24/programming/depths.png)



<figcaption> The depth of BST before and after rebalancing for different data.</figcaption>

One sees that the benefit of rebalancing is most relevant when the data stored was sorted, which is the case when the tree is a linked list.
