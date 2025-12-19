import 'package:flutter/material.dart';
import 'package:flutter_pr10/screens/plant_list_by_type_screen.dart';


class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Каталог растений'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: ListView(
        children: [
          _buildPlantTypeTile(
            context,
            'Комнатные растения',
            'Растения для дома и офиса',
            Icons.home,
            Colors.green,
            [
              'Фикус',
              'Монстера',
              'Спатифиллум',
              'Замиокулькас',
              'Хлорофитум'
            ],
          ),
          _buildPlantTypeTile(
            context,
            'Кактусы и суккуленты',
            'Растения, не требующие частого полива',
            Icons.eco,
            Colors.blue,
            [
              'Кактус',
              'Алоэ',
              'Толстянка',
              'Эхеверия',
              'Хавортия'
            ],
          ),
          _buildPlantTypeTile(
            context,
            'Цветущие растения',
            'Растения с красивыми цветами',
            Icons.local_florist,
            Colors.pink,
            [
              'Орхидея',
              'Герань',
              'Фиалка',
              'Бегония',
              'Антуриум'
            ],
          ),
          _buildPlantTypeTile(
            context,
            'Травы и пряности',
            'Пряные травы для кухни',
            Icons.restaurant,
            Colors.orange,
            [
              'Базилик',
              'Мята',
              'Розмарин',
              'Петрушка',
              'Укроп'
            ],
          ),
          _buildPlantTypeTile(
            context,
            'Овощные культуры',
            'Овощи для выращивания в огороде',
            Icons.grass,
            Colors.brown,
            [
              'Помидор',
              'Огурец',
              'Перец',
              'Баклажан',
              'Кабачок'
            ],
          ),
          _buildPlantTypeTile(
            context,
            'Лекарственные растения',
            'Растения с лечебными свойствами',
            Icons.medical_services,
            Colors.red,
            [
              'Ромашка',
              'Календула',
              'Шалфей',
              'Мелисса',
              'Зверобой'
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPlantTypeTile(
      BuildContext context,
      String title,
      String subtitle,
      IconData icon,
      Color color,
      List<String> plants,
      ) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PlantListByTypeScreen(
                typeName: title,
                plants: plants,
                icon: icon,
                color: color,
              ),
            ),
          );
        },
      ),
    );
  }
}