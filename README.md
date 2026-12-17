# Welcome to Ruby Quest06
***

## Task
The goal of this quest is to practice parsing, transforming, and aggregating CSV data in 
Ruby through three progressive exercises:

- ex00 (`my_csv_parser.rb`): Convert a raw CSV string into a 2D array of rows and columns using a specified separator.

- ex01 (`my_data_transform.rb`): Clean and normalize coffee shop sales data by grouping emails by provider, 
ages into ranges (`1->20`, `21->40`, `41->65`, `66->99`), and timestamps into times of day (`morning`, `afternoon`, `evening`).

- ex02 (`my_data_process.rb`): Aggregate the transformed dataset into a JSON string representing a hash of hashes counting occurrences 
per column and value, discarding unused columns (`FirstName`, `LastName`, `UserName`, and `Coffee Quantity`).

The main challenge is handling string splitting reliably, parsing date/time strings accurately, preserving exact column and 
value insertion order, and ensuring all JSON keys are strings rather than Ruby symbols.


## Description
Each exercise is implemented as a standalone Ruby function using standard library modules:

- `my_csv_parser`: Splits the input CSV string by newline characters (`"\n"`) and then splits each line by the provided separator 
(`param_2`) using `-1` to preserve empty trailing fields, returning a 2D array of strings.

- `my_data_transform`: Uses Ruby's `date` library (`DateTime.strptime`) to parse timestamps into hours, maps hours into `morning`/`afternoon`/`evening`, 
extracts the domain after `@` for emails, and buckets integer ages into the required ranges before re-joining each row as a CSV string.

- `my_data_process`: Uses Ruby's `json` library (`to_json`), filters out discarded column indices from the header row, 
iterates through every row in order to count occurrences inside a nested hash with string keys, and serializes the result to JSON.


## Installation
No external dependencies or build steps are required. You only need Ruby installed on your machine.

Clone the repository and navigate into it:
```bash
git clone <your-repo-url>
cd ruby-quest06

```


## Usage
Each exercise defines a Ruby function that can be loaded and tested directly with ruby or irb:

```
ruby -r ./ex00/my_csv_parser.rb -e 'p my_csv_parser("a,b,c,e\n1,2,3,4\n", ",")'

ruby -r ./ex01/my_data_transform.rb -e 'p my_data_transform("Gender,FirstName,LastName,UserName,Email,Age,City,Device,Coffee Quantity,Order At\nMale,Carl,Wilderman,carl,wilderman_carl@yahoo.com,29,Seattle,Safari iPhone,2,2020-03-06 16:37:56\n")'

ruby -r ./ex02/my_data_process.rb -e 'puts my_data_process(["Gender,FirstName,LastName,UserName,Email,Age,City,Device,Coffee Quantity,Order At", "Male,Carl,Wilderman,carl,yahoo.com,21->40,Seattle,Safari iPhone,2,afternoon"])'

```

### The Core Team
Tessoh Tchinda Raustand (raustand_t)

<span><i>Made at <a href='https://qwasar.io'>Qwasar SV -- Software Engineering School</a></i></span>
<span><img alt='Qwasar SV -- Software Engineering School's Logo' src='https://storage.googleapis.com/qwasar-public/qwasar-logo_50x50.png' width='20px' /></span>
