
# Cafeteria Management System

The Cafeteria Management System is a C-based console application designed to manage cafeteria operations such as food inventory, customer orders, billing, and daily sales reports efficiently. It uses Singly Linked Lists for dynamic food inventory management and File Handling for maintaining product and billing records permanently. The project follows a modular structure and uses a Makefile for compilation and Ctags for easy source code navigation.

## Features

* **View Food Menu**: Display available food items with Food ID, name, category, price, and quantity.
* **Place Orders**: Select multiple food items using Food ID and specify the required quantities.
* **Modify Orders**: Add items, update quantities, or remove items before confirming the order.
* **Generate Bills**: Generate bills with unique bill numbers, date, time, item details, and total amount.
* **Discount Calculation**: Apply automatic discounts of 5% for bills of ₹500 and above and 10% for bills of ₹1000 and above.
* **Bill Cancellation**: Cancel previously generated bills and automatically restore the corresponding food quantities to inventory.
* **Admin Authentication**: Restrict administrative operations using login authentication.
* **Add Food Items**: Add new food items with unique Food ID, name, category, price, and quantity.
* **Update Food Items**: Modify the available quantity of existing food items.
* **Daily Sales Report**: Generate reports containing total bills, completed bills, cancelled bills, items sold, gross sales, discounts, and net sales.
* **File Storage**: Save and retrieve food inventory and billing records using binary files.
* **Makefile Support**: Simplify compilation and execution using Makefile commands.
* **Ctags Support**: Navigate between functions, structures, and variable definitions easily.

## Prerequisites

* GCC Compiler
* GNU Make
* Universal Ctags
* Linux Environment
* Vim Editor (optional, for Ctags navigation)

## Installation

1. **Clone the Repository:**

```bash
git clone https://github.com/MuthuGokulM/Cafeteria-Management-System.git
```

2. **Navigate to the Project Directory:**

```bash
cd Cafeteria-Management-System
```

3. **Compile the Source Code:**

```bash
make all
```

This command compiles the source files and creates the executable inside the `bin/` directory.

4. **Run the Application:**

```bash
make run
```

This command builds the executable if required and runs `./bin/main`.

## Usage

1. Build and run the application using the Makefile commands.
2. Select the required option from the main menu.
3. Customers can view the food menu, place orders, modify their orders, and generate bills.
4. Admin users can manage food inventory, cancel bills, and generate daily sales reports.
5. Product and billing data will be saved into binary files for future use.
6. Daily sales reports will be generated and saved as text files.

## Project Structure

```text
Cafeteria-Management-System/
│
├── src/
│   ├── main.c
│   ├── product.c
│   └── file.c
│
├── lib/
│   ├── product.h
│   └── file.h
│
├── bin/
│   └── main
│
├── Makefile
├── tags
└── README.md
```

## Makefile Commands

| Command | Description |
|---|---|
| `make all` | Compiles the project and creates the executable inside `bin/`. |
| `make run` | Builds the executable if required and runs `./bin/main`. |
| `make clean` | Removes generated build files and application data files. |

## Ctags Usage

Ctags is used to navigate through the source code easily. The `tags` file contains references to functions, structures, variables, and other symbols in the project.

### Open the Project in Vim

```bash
vim src/main.c
```

### Navigate to a Function or Variable

Place the cursor on a function or variable name and press:

- `Ctrl + ]` – Jump to its definition.
- `Ctrl + T` – Return to the previous location.

### Search for a Specific Function

```vim
:tag functionName
```

### View Available Tags

```vim
:tags
```

## Data Structure Used

### Singly Linked List

Food items are maintained using a singly linked list for dynamic memory management.

```c
struct Food {
    int id;
    char name[50];
    char category[30];
    float price;
    int quantity;
    struct Food *next;
};
```

## Concepts Implemented

* Singly Linked Lists
* Dynamic Memory Allocation
* Structures
* Pointers
* Arrays
* Searching
* File Handling
* Binary File Operations
* Function Pointers
* External Variables (`extern`)
* String Handling
* Date and Time Handling
* Modular Programming
* Build Automation using Makefile
* Source Code Navigation using Ctags

## Files Used

| File Name | Purpose |
|---|---|
| `products.dat` | Stores food inventory details. |
| `bills.dat` | Stores generated billing information. |
| `daily_report_DD-MM-YYYY.txt` | Stores daily sales summaries. |
| `temp.dat` | Temporary file used during bill cancellation. |

## Sample Menu

```text
Main Menu

1. View Food Menu
2. Place Order
3. Admin Login
4. Exit
```

## Contributing

Contributions are welcome! Feel free to fork the repository and submit pull requests for improvements.

## License

This project is open-source and free to use for learning purposes.

## Author

Developed by **Muthu Gokul**

GitHub: [MuthuGokulM](https://github.com/MuthuGokulM)
