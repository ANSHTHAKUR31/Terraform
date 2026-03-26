# State Management 
whenever we create any resouces then a file created called as ".tfstate" which contains all the information about the resouces and you aws account info , so for that reason we cant commit it to github .

second state conflict occurs when two or more devops engineer work on the same terraform file, which can delete the resource 

solution 
soln is Remote backend with s3 and dyanodb with lock&release mechanism


--- some commands 
terraform state list 
terraform destory --target=resource-name