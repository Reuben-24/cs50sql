# From the Deep

In this problem, you'll write freeform responses to the questions provided in the specification.

## Random Partitioning
FOR
- Distributes the data across multiple boats, means 1 server will not be overloaded with data
- Simple system for partitioning the data
- Data will only be stored once, so this will allow the maximum amount of storage space

AGAINST
- Will need to search through every boat to fulfill any query

## Partitioning by Hour
FOR
- queries will be faster as will already know what boat they are on based on the time they are looking for
- would be a good approach if the time of data collection were roughly random

AGAINST
- less space for the data as the boat with the most common time will fill up first

## Partitioning by Hash Value
FOR
- will spread the data evenly across all the servers
- will know (based on the has value) what server to query for a single value

AGAINST
- still need to search all servers for queries in a range
- could be time inefficient, depending on how long it takes to execute the hash function
- inintuitive for a human to interpret which server the data is on?
