import 'package:flutter/material.dart';
import 'package:youkeep/models/NavItem.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({
    super.key,
    required this.items,
    required this.currnetItem,
    required this.onTap,
  });
  final List<NavItem> items;
  final int currnetItem;
  final onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 75,
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: theme.canvasColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (i) => Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => onTap(i),
            customBorder: CircleBorder(),
            splashColor: Color(0xFF002B33),
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Column(
                children: [
                  Icon(items[i].icon, color: currnetItem == i ? theme.primaryColor : Colors.white, size: 30),
                  Text(items[i].title, style: currnetItem == i 
                    ? theme.textTheme.labelSmall?.copyWith(color: theme.primaryColor, fontSize: 10)
                    : theme.textTheme.labelSmall?.copyWith(fontSize: 10)
                  )
                ],
              )
              )
            )
          )
        )
      )
    );
  }
}
