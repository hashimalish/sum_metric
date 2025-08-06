# SUM METRIC SERVICE PROBLEM
A metric logging and reporting service that sums metrics by time window for the most recent hour.

# Getting Started
## Prerequisites
1. Ruby 2.5.8
2. Rails 6.1.5
3. Bundler 2.2.24
4. Postman
## Run
```
Add/Copy sum_metric on your system

cd sum_metric

install bundler and ruby

bundle install

rails s
```
## Running Specs
To run Specs use
```
$  bundle exec rspec
```

# Information
## End points
```
1.POST /metric/{key}
  Body:
  {
    "value": 40
  }

2.Get /metric/{key}/sum
  Will return sum of values against provided key that were stored within last hour. If no value is present against provided key, it'll return a 404 error with message
  Expected Response:
  {
    "value": 400
  }
```
## Code base
```
1. End points are present in `MetricsController`
2. Exceptions are being handled using `ExceptionHandler` concern.
3. `CalculateSum` handles calculating sum of values against provided key as well as removes any values that were stored more than an hour ago.
4. Spec/controllers/metric controllers contains test coverage
```

## Rspec test coverage
```
Rspec is used to add tests for this task. These tests covers the following
1. Values must be stored against key in cache
2. Value should be rounded to nearest integer
3. Returns total of values stored within last hour
4. Returns error if key is not present in cache
```

## QA/Manual testing
```
You can test this task using postman by hitting `localhost:3000/{end point}` ( add end point here you want to test). Make sure that rails s is running without any errors
```
