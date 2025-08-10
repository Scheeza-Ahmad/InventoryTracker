import 'dart:io';

void main() {
  var list =
      <
        Product
      >[]; //yahan par main na list banai hai aur yeh product type ki hai matlab jo product class main cheezain hai woh sari hongi list main
  int choice;

  do {
    print("\n1. Add Product");
    print("2. Show Products");
    print("3. Delete Product");
    print("4. Clear All");
    print("5. Count Products");
    print("6. Update Products");
    print("7. Exit");
    print("Enter your choice:");
    choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        print("Enter product name:");
        String name = stdin.readLineSync()!;

        print("Enter product price:");
        int price = int.parse(stdin.readLineSync()!);

        print("Enter product quantity:");
        int quantity = int.parse(stdin.readLineSync()!);

        print("Enter product category:");
        String category = stdin.readLineSync()!;

        list.add(Product(name, price, quantity, category));
        print(" Product added!");
        break;

      case 2:
        if (list.isEmpty) {
          print(" The list is empty!");
        } else {
          print("\n Products in list:");
          for (int i = 0; i < list.length; i++) {
            print("[$i] ${list[i]}");
          }
        }
        break;

      case 3:
        if (list.isEmpty) {
          print(" The list is empty!");
        } else {
          print("Enter the product index to delete:");
          int index = int.parse(stdin.readLineSync()!);
          if (index >= 0 && index < list.length) {
            list.removeAt(index);
            print(" Product deleted!");
          } else {
            print(" Invalid index!");
          }
        }
        break;

      case 4:
        list.clear();
        print(" All products cleared!");
        break;

      case 5:
        print(" Total products: ${list.length}");
        break;
      case 6:
        {
          if (list.isEmpty) {
            print("The list is empty!");
          } else {
            print("Enter the product index to update:");
            int index = int.parse(stdin.readLineSync()!);
            if (index >= 0 && index < list.length) {
              print(
                "Enter new product name (leave empty to keep '${list[index].name}'):",
              );
              String name = stdin.readLineSync()!;
              if (name.isNotEmpty) list[index].name = name;

              print(
                "Enter new product price (leave empty to keep '${list[index].price}'):",
              );
              String priceInput = stdin.readLineSync()!;
              if (priceInput.isNotEmpty)
                list[index].price = int.parse(priceInput);

              print(
                "Enter new product quantity (leave empty to keep '${list[index].quantity}'):",
              );
              String quantityInput = stdin.readLineSync()!;
              if (quantityInput.isNotEmpty)
                list[index].quantity = int.parse(quantityInput);

              print(
                "Enter new product category (leave empty to keep '${list[index].category}'):",
              );
              String category = stdin.readLineSync()!;
              if (category.isNotEmpty) list[index].category = category;

              print("Product updated!");
            } else {
              print("Invalid index!");
            }
          }
          break;
        }
      case 7:
        print(" Exiting...");
        break;

      default:
        print(" Invalid choice!");
    }
  } while (choice != 7);
}

class Product {
  String name;
  int price;
  int quantity;
  String category;

  Product(this.name, this.price, this.quantity, this.category);

  //Isko hum string interpolation kehta hain hum -->object ka aik tostring method hota hai jo ka by default instance of class daita hai yahan par hum na usa override kar diya hai
  @override
  String toString() {
    return "Name: $name | Price: $price | Quantity: $quantity | Category: $category";
  }
}
