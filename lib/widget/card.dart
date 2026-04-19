Card CustomerCard(Customer customer, VoidCallback onDelete, VoidCallback onUpdate){

  return Card(
      child: Container(
        child: Column(
          children: [
            Row(
              children: [
                Text("${customer.name}"),
                Text("${customer.surname}")
              ],
            ),
            Column(
              children: [
                Text("${customer.city}"),
                Text("${customer.age}")
              ],
            )
          ],
        ),
      )
  );
}