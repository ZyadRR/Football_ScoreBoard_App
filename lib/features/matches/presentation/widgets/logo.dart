
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Logo extends StatelessWidget {
  const Logo({super.key ,  this.size = 48,required this.url1,});
   final String? url1;
   
  final double size;
  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    Widget  placeholder()=> Icon(Icons.person,  size:size*0.5 , color: color.onSurfaceVariant);
    return Container(
          width: size,
          height: size,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.surfaceContainerHighest
          ),
          
          
            child:   url1==null? Center(child: placeholder()) : Image.network(
                url1!,
                fit: BoxFit.cover,
                   errorBuilder: (context, error, stackTrace) => Center(child: placeholder()),
              ),
            
          
    );
  }
}