import 'package:flutter/material.dart';
import 'package:np2026fe/widgets/dataTableWidgets/intensionDataTable.dart';

class ProductImpl extends StatefulWidget {
  const ProductImpl({super.key});

  @override
  State<ProductImpl> createState() => _ProductImplState();
}

class _ProductImplState extends State<ProductImpl> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        intensionDataTable(title: 'Prodotti')
      ],
    );
  }
}