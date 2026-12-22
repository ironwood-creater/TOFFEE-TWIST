import 'package:flutter/painting.dart';

import 'shop_names.dart';

export 'shop_names.dart';

/// Levels are grouped into sweet shops of 20 levels each on the map.
class Shop {
  const Shop(this.name, this.color, this.accent);
  final String name;
  final Color color;
  final Color accent;
}

const List<Shop> shops = [
  Shop('Toffee Kitchen', Color(0xFFF2C27A), Color(0xFFB86E14)),
  Shop('Cupcake Café', Color(0xFFF9C4D8), Color(0xFFD94A86)),
  Shop('Donut Diner', Color(0xFFB9DBFA), Color(0xFF2F78C9)),
  Shop('Macaron Bakery', Color(0xFFC3F0D8), Color(0xFF2E9E6A)),
  Shop('Chocolate Factory', Color(0xFFD9B79A), Color(0xFF6B3A1E)),
  Shop('Lollipop Lane', Color(0xFFE4CCF7), Color(0xFF8A3FC8)),
  Shop('Caramel Creek', Color(0xFFF7D3A0), Color(0xFFC0761C)),
  Shop('Honey Hollow', Color(0xFFFCE7A2), Color(0xFFC79A0A)),
  Shop('Butterscotch Bay', Color(0xFFF8DDB0), Color(0xFFB8801E)),
  Shop('Praline Plaza', Color(0xFFE8CDB4), Color(0xFF8C5A30)),
  Shop('Fudge Fountain', Color(0xFFD6B9A8), Color(0xFF5C3320)),
  Shop('Marzipan Market', Color(0xFFF5E1C8), Color(0xFFB07A3A)),
  Shop('Nougat Nook', Color(0xFFF1E6D2), Color(0xFF9C7448)),
  Shop('Brittle Bridge', Color(0xFFF3D19A), Color(0xFFA9660E)),
  Shop('Meringue Mill', Color(0xFFF7EEF3), Color(0xFFC07A9E)),
  Shop('Gingerbread Grove', Color(0xFFE2BC92), Color(0xFF8A4E1E)),
  Shop('Sherbet Shore', Color(0xFFFFD9C2), Color(0xFFE8703A)),
  Shop('Truffle Tower', Color(0xFFD3BFB3), Color(0xFF4E2A1C)),
  Shop('Waffle Wharf', Color(0xFFF5D7A0), Color(0xFFB3781C)),
  Shop('Maple Meadow', Color(0xFFF2C9A0), Color(0xFFB4501E)),
  Shop('Cocoa Canyon', Color(0xFFDDB9A0), Color(0xFF7A3E1E)),
  Shop('Sugarplum Square', Color(0xFFE7CDEF), Color(0xFF9A4CB0)),
  Shop('Biscuit Boulevard', Color(0xFFF3DDB8), Color(0xFFA06A2C)),
  Shop('Cinnamon Cottage', Color(0xFFEFC8A8), Color(0xFFA0461E)),
  Shop('Marshmallow Mountain', Color(0xFFF6E7F0), Color(0xFFC86A9A)),
  Shop('Licorice Lighthouse', Color(0xFFE2D4E8), Color(0xFF5A2E6E)),
  Shop('Jellybean Jetty', Color(0xFFD2F0C8), Color(0xFF3E9A3A)),
  Shop('Sorbet Summit', Color(0xFFFFD6D0), Color(0xFFE0524A)),
  Shop('Toffee Apple Orchard', Color(0xFFF8D0A8), Color(0xFFB0401E)),
  Shop('Pancake Parlor', Color(0xFFF6DCA8), Color(0xFFB9741A)),
  Shop('Eclair Avenue', Color(0xFFE6CDB8), Color(0xFF6A3C22)),
  Shop('Strudel Street', Color(0xFFF0D2A6), Color(0xFFA85A1C)),
  Shop('Custard Cove', Color(0xFFFFF0B8), Color(0xFFC9980E)),
  Shop('Pretzel Pier', Color(0xFFE9C49A), Color(0xFF8F4F1A)),
  Shop('Churro Corner', Color(0xFFF5CFA0), Color(0xFFB65E16)),
  Shop('Brownie Barn', Color(0xFFD8B8A4), Color(0xFF5E301A)),
  Shop('Pudding Pond', Color(0xFFF9D3DE), Color(0xFFC94F78)),
  Shop('Muffin Manor', Color(0xFFD6DDF8), Color(0xFF4A5FB8)),
  Shop('Gelato Gardens', Color(0xFFCDEFD9), Color(0xFF2F9464)),
  Shop('Tiramisu Terrace', Color(0xFFE8D8C6), Color(0xFF7A5232)),
  Shop('Cookie Castle', Color(0xFFF1D5B0), Color(0xFF96602A)),
  Shop('Peppermint Park', Color(0xFFCFF3EC), Color(0xFF1E9484)),
  Shop('Vanilla Valley', Color(0xFFFBF1D4), Color(0xFFB08C3C)),
  Shop('Raspberry Ridge', Color(0xFFFACBD6), Color(0xFFC22E5C)),
  Shop('Cannoli Canal', Color(0xFFCFE8F7), Color(0xFF2A7FA8)),
  Shop('Profiterole Peak', Color(0xFFEAD2BE), Color(0xFF84502C)),
  Shop('Parfait Pavilion', Color(0xFFECD3F5), Color(0xFF8E46BE)),
  Shop('Cobbler Crossing', Color(0xFFF9D2B8), Color(0xFFC4552A)),
  Shop('Baklava Bazaar', Color(0xFFE9E2AE), Color(0xFF8C8018)),
  Shop('Popcorn Pass', Color(0xFFFFF3C4), Color(0xFFD2901A)),
  Shop('Scone Station', Color(0xFFEFDFC8), Color(0xFF94683A)),
  Shop('Milkshake Marina', Color(0xFFFBD5E8), Color(0xFFCC4C92)),
  Shop('Sprinkle Springs', Color(0xFFCDE6FF), Color(0xFF3B74D0)),
  Shop('Cheesecake Chateau', Color(0xFFFFE3C8), Color(0xFFC7683A)),
  Shop('Golden Twist Palace', Color(0xFFFFE8A0), Color(0xFFD49A00)),
];

Shop shopForLevel(int level) => shops[shopIndexForLevel(level)];
