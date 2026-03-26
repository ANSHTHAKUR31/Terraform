META ARGUMENTS 
1. user_data = file("file-path)
- it is used for to run the script 
will install the nginx in 3 instances 

2. count = n where n is a number 
- to create n number of instance or resource
- problem in this is , the instance or resource will create by same name 

3. for_each = tomap({})
- it elimantes the problem of count 

4. depends_on 
- it will help in to not create the infra until the conditions met.

## Conditional Expressions

in Day6 we will do " STATE MANAGEMENT "
