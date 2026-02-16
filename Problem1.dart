import 'dart:io';

void main () {
  var inventory = {};
  double totalSale = 0;
 
  while (true) {
    print("---------------------------");
    print("\nInventory System");
    print("---------------------------");
    print("1. Add Product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");

    stdout.write("\nEnter choice: ");
    String? choice = stdin.readLineSync();

    if (choice == "1") {
      stdout.write("Enter product name: ");
      String name = stdin.readLineSync()!;

      stdout.write("Enter price: ");
      double price = double.parse(stdin.readLineSync()!);     

      stdout.write("Enter quantity: ");
      int quantity = int.parse(stdin.readLineSync()!);   

      inventory[name] = {
        "price": price,
        "quantity": quantity };

        print("Product added successfully!");

    }

    else if (choice == "2") {
      print("---------------------------");
      print("\nInventory System");
      print("---------------------------");
      print("\nProduct Name\tPrice\tQuantity");

      if (inventory.isEmpty) {
        print("No products available.");
      } else {
        inventory.forEach((name, details) {
          print("$name\t${details["price"]}\t${details["quantity"]}");
        });
      }

      print("\nTotal Sale: $totalSale");

   


    }


   

     

    }
  }