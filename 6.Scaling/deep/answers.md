# From the Deep

In this problem, you'll write freeform responses to the questions provided in the specification.

## Random Partitioning

A benefit of random partitioning is that it distributes data evenly across all the boats, preventing any one boat from becoming overloaded while the others mostly idle. However, when querying random partitions, we are forced to search through every partition to find what we're looking for. This slows down queries.

## Partitioning by Hour

Partitioning by hour will speed up query times as we're able to cut down the amount of data we have to search through. However, the data will be distributed unevenly as there are peak times and lulls. This will mean some boats will be overloaded, while others do absolutely nothing, wasting resources.

## Partitioning by Hash Value

Partitioning by hash value is a kind of middle ground between the previous two methods. The hash function will distribute data more or less evenly across the boats, and queries on individual entries will be quick. But when querying a range of entries, we will still likely need to query every partition.
