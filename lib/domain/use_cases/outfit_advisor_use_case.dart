import 'package:weather_outfit_advisor/domain/models/weather_model.dart';

/// Outfit recommendation based on weather conditions
class OutfitRecommendation {
  final String summary;
  final List<ClothingItem> items;
  final List<String> tips;
  final OutfitCategory category;

  const OutfitRecommendation({
    required this.summary,
    required this.items,
    required this.tips,
    required this.category,
  });
}

enum OutfitCategory {
  veryCold,
  cold,
  cool,
  mild,
  warm,
  hot,
  rainy,
  stormy,
  snowy,
}

class ClothingItem {
  final String name;
  final String emoji;
  final String description;

  const ClothingItem({
    required this.name,
    required this.emoji,
    required this.description,
  });
}

/// Business logic for outfit recommendations with ru/kk/en localization
class OutfitAdvisorUseCase {
  OutfitRecommendation getRecommendation(
    WeatherModel weather, {
    String language = 'ru',
  }) {
    final lang = (language == 'en' || language == 'kk') ? language : 'ru';
    final temp = weather.temperature;
    final condition = weather.weatherMain.toLowerCase();
    final windSpeed = weather.windSpeed;

    // Priority: precipitation conditions first
    if (condition.contains('thunderstorm') || condition.contains('storm')) {
      return _stormyOutfit(lang);
    }
    if (condition.contains('snow') || condition.contains('blizzard')) {
      return _snowyOutfit(lang);
    }
    if (condition.contains('rain') || condition.contains('drizzle')) {
      return _rainyOutfit(temp, lang);
    }

    // Temperature-based with wind chill consideration
    final effectiveTemp = temp - (windSpeed > 5 ? (windSpeed - 5) * 0.5 : 0);

    if (effectiveTemp < -15) return _veryColdOutfit(lang);
    if (effectiveTemp < 0) return _coldOutfit(lang);
    if (effectiveTemp < 10) return _coolOutfit(lang);
    if (effectiveTemp < 18) return _mildOutfit(lang);
    if (effectiveTemp < 25) return _warmOutfit(lang);
    return _hotOutfit(lang);
  }

  static String _t(String lang, String ru, String en, String kk) =>
      switch (lang) {
        'en' => en,
        'kk' => kk,
        _ => ru,
      };

  OutfitRecommendation _veryColdOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.veryCold,
        summary: _t(
          lang,
          'Экстремальный мороз! Одевайтесь как в Арктику',
          'Extreme cold! Dress for Arctic weather',
          'Қатты аяз! Арктикаға шыққандай жылы киініңіз',
        ),
        items: [
          ClothingItem(
            name: _t(lang, 'Термобельё', 'Thermal underwear', 'Термоішкі киім'),
            emoji: '🧣',
            description: _t(
              lang,
              'Базовый слой из шерсти или синтетики',
              'Wool or synthetic base layer',
              'Жүн немесе синтетикалық негізгі қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Свитер', 'Heavy sweater', 'Қалың жемпір'),
            emoji: '🧶',
            description: _t(
              lang,
              'Толстый шерстяной свитер',
              'Thick wool sweater',
              'Қалың жүн жемпір',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Пуховик', 'Down parka', 'Мамық күрте'),
            emoji: '🧥',
            description: _t(
              lang,
              'Очень тёплый пуховик или парка -30°C',
              'Extra warm down jacket rated for -30°C',
              '-30°C-қа арналған өте жылы мамық күрте',
            ),
          ),
          ClothingItem(
            name: _t(
                lang, 'Шапка-ушанка', 'Fur hat / beanie', 'Құлақшын бас киім'),
            emoji: '🎿',
            description: _t(
              lang,
              'Закрывает уши и лоб',
              'Covers ears and forehead',
              'Құлақ пен маңдайды жабады',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Шарф', 'Scarf', 'Шарф'),
            emoji: '🧣',
            description: _t(
              lang,
              'Обмотайте лицо',
              'Wrap around neck and face',
              'Мойын мен бетті ораңыз',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Варежки', 'Mittens', 'Қолғап'),
            emoji: '🧤',
            description: _t(
              lang,
              'Варежки теплее перчаток',
              'Mittens keep hands warmer than gloves',
              'Тұтас қолғап саусақты қолғаптан жылырақ',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Валенки или унты', 'Insulated boots', 'Жылы етік'),
            emoji: '👢',
            description: _t(
              lang,
              'Утеплённая обувь',
              'Heavy winter boots',
              'Жылы қысқы аяқ киім',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Термоноски', 'Thermal socks', 'Термошұлық'),
            emoji: '🧦',
            description: _t(
              lang,
              'Шерстяные термоноски',
              'Wool thermal socks',
              'Жүн термошұлық',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Не выходите без крайней необходимости',
            'Avoid going outside unless necessary',
            'Қажеттілік болмаса, далаға шықпаңыз',
          ),
          _t(
            lang,
            'Закрывайте открытые участки кожи',
            'Cover all exposed skin',
            'Дененің ашық жерлерін жабыңыз',
          ),
          _t(
            lang,
            'Одевайтесь слоями — это эффективнее',
            'Dress in layers to trap heat',
            'Қабаттап киініңіз — бұл тиімдірек',
          ),
          _t(
            lang,
            'Возьмите термос с горячим напитком',
            'Bring a thermos with a hot drink',
            'Ыстық сусын құйылған термос алыңыз',
          ),
        ],
      );

  OutfitRecommendation _coldOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.cold,
        summary: _t(
          lang,
          'Сильный мороз — одевайтесь тепло',
          'Freezing cold — dress warmly',
          'Қатты суық — жылы киініңіз',
        ),
        items: [
          ClothingItem(
            name:
                _t(lang, 'Термобельё', 'Thermal base layer', 'Термоішкі киім'),
            emoji: '🩲',
            description: _t(
              lang,
              'Тёплое нижнее бельё',
              'Warm base layer',
              'Жылы ішкі қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Флисовый свитер', 'Fleece sweater', 'Флис жемпір'),
            emoji: '🧶',
            description: _t(
              lang,
              'Промежуточный утепляющий слой',
              'Insulating mid layer',
              'Жылу сақтайтын ортаңғы қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зимняя куртка', 'Winter coat', 'Қысқы күрте'),
            emoji: '🧥',
            description: _t(
              lang,
              'Тёплая куртка с наполнителем',
              'Insulated winter jacket',
              'Жылы толтырғышы бар күрте',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зимняя шапка', 'Winter hat', 'Қысқы бас киім'),
            emoji: '🎩',
            description: _t(
              lang,
              'Обязательно покрывайте голову',
              'Keep your head covered',
              'Басыңызды міндетті түрде жабыңыз',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Перчатки', 'Gloves', 'Қолғап'),
            emoji: '🧤',
            description: _t(
              lang,
              'Тёплые перчатки или варежки',
              'Warm gloves or mittens',
              'Жылы қолғап',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зимние ботинки', 'Winter boots', 'Қысқы бәтеңке'),
            emoji: '👢',
            description: _t(
              lang,
              'Утеплённая непромокаемая обувь',
              'Insulated waterproof boots',
              'Жылы әрі су өткізбейтін аяқ киім',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Тёплые брюки', 'Warm pants', 'Жылы шалбар'),
            emoji: '👖',
            description: _t(
              lang,
              'Утеплённые штаны',
              'Insulated trousers',
              'Жылытылған шалбар',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Надевайте шапку — через голову уходит 30% тепла',
            'Wear a hat — significant heat escapes from your head',
            'Бас киім киіңіз — жылудың көп бөлігі бастан кетеді',
          ),
          _t(
            lang,
            'Избегайте хлопка — он удерживает влагу',
            'Avoid cotton — it retains moisture',
            'Мақтадан аулақ болыңыз — ол ылғалды сақтайды',
          ),
          _t(
            lang,
            'Шарф поможет защитить горло',
            'A scarf helps protect your throat',
            'Шарф тамақты суықтан қорғайды',
          ),
        ],
      );

  OutfitRecommendation _coolOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.cool,
        summary: _t(
          lang,
          'Прохладно — нужна куртка',
          'Chilly — grab a jacket',
          'Салқын — күрте қажет',
        ),
        items: [
          ClothingItem(
            name: _t(lang, 'Свитер или толстовка', 'Sweater or hoodie',
                'Жемпір немесе худи'),
            emoji: '👕',
            description: _t(
              lang,
              'Плотный верхний слой',
              'Warm mid layer',
              'Қалың үстіңгі қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Лёгкая куртка', 'Light jacket', 'Жеңіл күрте'),
            emoji: '🧥',
            description: _t(
              lang,
              'Ветровка или демисезонная куртка',
              'Windbreaker or mid-season jacket',
              'Желден қорғайтын немесе маусымаралық күрте',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Лёгкая шапка', 'Light beanie', 'Жеңіл бас киім'),
            emoji: '🧢',
            description: _t(
              lang,
              'По желанию, если ветрено',
              'Optional if windy',
              'Жел болса киюге болады',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Джинсы или брюки', 'Jeans or pants',
                'Джинсы немесе шалбар'),
            emoji: '👖',
            description: _t(
              lang,
              'Плотные брюки',
              'Full-length trousers',
              'Қалың шалбар',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Кроссовки или ботинки', 'Sneakers or boots',
                'Кроссовка немесе бәтеңке'),
            emoji: '👟',
            description: _t(
              lang,
              'Закрытая обувь',
              'Closed-toe shoes',
              'Жабық аяқ киім',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Возьмите куртку на случай похолодания',
            'Bring a jacket in case it gets colder',
            'Күн суып кетсе, күрте алыңыз',
          ),
          _t(
            lang,
            'Вечером будет холоднее',
            'It will be cooler in the evening',
            'Кешке салқынырақ болады',
          ),
        ],
      );

  OutfitRecommendation _mildOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.mild,
        summary: _t(
          lang,
          'Комфортная температура',
          'Comfortable mild weather',
          'Жайлы ауа райы',
        ),
        items: [
          ClothingItem(
            name: _t(lang, 'Футболка или рубашка', 'T-shirt or shirt',
                'Футболка немесе көйлек'),
            emoji: '👕',
            description: _t(
              lang,
              'Лёгкий верхний слой',
              'Light base top',
              'Жеңіл үстіңгі киім',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Лёгкая кофта', 'Light cardigan', 'Жеңіл кофта'),
            emoji: '🧣',
            description: _t(
              lang,
              'На случай если прохладно',
              'In case of a cool breeze',
              'Салқын жел соқса киюге',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Джинсы или брюки', 'Jeans or pants',
                'Джинсы немесе шалбар'),
            emoji: '👖',
            description: _t(
              lang,
              'Обычные брюки',
              'Casual trousers',
              'Күнделікті шалбар',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Кроссовки', 'Sneakers', 'Кроссовка'),
            emoji: '👟',
            description: _t(
              lang,
              'Удобная обувь',
              'Comfortable walking shoes',
              'Ыңғайлы аяқ киім',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Идеальная погода для прогулок',
            'Ideal weather for a walk',
            'Серуендеуге тамаша ауа райы',
          ),
          _t(
            lang,
            'Возьмите лёгкую кофту на вечер',
            'Pack a light layer for the evening',
            'Кешке жеңіл кофта ала шығыңыз',
          ),
        ],
      );

  OutfitRecommendation _warmOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.warm,
        summary: _t(
          lang,
          'Тепло и приятно',
          'Warm and pleasant',
          'Жылы әрі жайлы',
        ),
        items: [
          ClothingItem(
            name: _t(lang, 'Футболка', 'T-shirt', 'Футболка'),
            emoji: '👕',
            description: _t(
              lang,
              'Лёгкая хлопковая футболка',
              'Light cotton T-shirt',
              'Жеңіл мақта футболка',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Лёгкие брюки или шорты', 'Light pants or shorts',
                'Жеңіл шалбар немесе шорт'),
            emoji: '🩳',
            description: _t(
              lang,
              'По настроению',
              'Choose what feels comfy',
              'Өз қалауыңызша',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Кроссовки или сандалии', 'Sneakers or sandals',
                'Кроссовка немесе сандал'),
            emoji: '👟',
            description: _t(
              lang,
              'Лёгкая обувь',
              'Breathable footwear',
              'Жеңіл аяқ киім',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Солнцезащитные очки', 'Sunglasses',
                'Күннен қорғайтын көзілдірік'),
            emoji: '😎',
            description: _t(
              lang,
              'Защита от солнца',
              'UV eye protection',
              'Күн сәулесінен қорғаныс',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Используйте солнцезащитный крем',
            'Apply sunscreen',
            'Күннен қорғайтын крем жағыңыз',
          ),
          _t(
            lang,
            'Носите головной убор в солнечную погоду',
            'Wear a cap in direct sunlight',
            'Күн ашық кезде бас киім киіңіз',
          ),
          _t(
            lang,
            'Пейте больше воды',
            'Stay hydrated',
            'Көбірек су ішіңіз',
          ),
        ],
      );

  OutfitRecommendation _hotOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.hot,
        summary: _t(
          lang,
          'Жарко! Одевайтесь легко',
          'Hot! Dress light and stay cool',
          'Ыстық! Жеңіл киініңіз',
        ),
        items: [
          ClothingItem(
            name:
                _t(lang, 'Лёгкая футболка', 'Light T-shirt', 'Жеңіл футболка'),
            emoji: '👕',
            description: _t(
              lang,
              'Дышащая ткань',
              'Breathable fabric',
              'Ауа өткізетін мата',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Шорты', 'Shorts', 'Шорт'),
            emoji: '🩳',
            description: _t(
              lang,
              'Лёгкие шорты',
              'Light summer shorts',
              'Жеңіл жазғы шорт',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Сандалии или шлёпанцы', 'Sandals or flip-flops',
                'Сандал немесе сүйретпе'),
            emoji: '🩴',
            description: _t(
              lang,
              'Открытая обувь',
              'Open footwear',
              'Ашық аяқ киім',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Шляпа или кепка', 'Sun hat or cap',
                'Қалпақ немесе кепка'),
            emoji: '🧢',
            description: _t(
              lang,
              'Защита от солнца',
              'Sun protection',
              'Күннен қорғаныс',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Солнцезащитные очки', 'Sunglasses',
                'Күннен қорғайтын көзілдірік'),
            emoji: '😎',
            description: _t(
              lang,
              'Обязательно!',
              'Essential!',
              'Міндетті түрде!',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Носите светлую одежду — она отражает солнце',
            'Wear light colors to reflect sunlight',
            'Ашық түсті киім киіңіз — ол күн сәулесін шағылыстырады',
          ),
          _t(
            lang,
            'Пейте воду каждые 20–30 минут',
            'Drink water every 20–30 minutes',
            'Әр 20–30 минут сайын су ішіңіз',
          ),
          _t(
            lang,
            'Используйте крем SPF 50+',
            'Use SPF 50+ sunscreen',
            'SPF 50+ кремін қолданыңыз',
          ),
          _t(
            lang,
            'Избегайте прямых солнечных лучей в 12–15 ч',
            'Avoid direct sun between 12 PM and 3 PM',
            '12:00–15:00 аралығында тікелей күн сәулесінен сақтаныңыз',
          ),
        ],
      );

  OutfitRecommendation _rainyOutfit(double temp, String lang) =>
      OutfitRecommendation(
        category: OutfitCategory.rainy,
        summary: _t(
          lang,
          'Дождь — берите зонт!',
          'Rainy — take an umbrella!',
          'Жаңбыр — қолшатыр алыңыз!',
        ),
        items: [
          ClothingItem(
            name: temp < 10
                ? _t(lang, 'Тёплая куртка-дождевик', 'Warm rain jacket',
                    'Жылы жаңбырлық күрте')
                : _t(lang, 'Лёгкий дождевик', 'Light raincoat',
                    'Жеңіл жаңбырлық'),
            emoji: '🧥',
            description: _t(
              lang,
              'Водонепроницаемый верхний слой',
              'Waterproof outer layer',
              'Су өткізбейтін сыртқы қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зонт', 'Umbrella', 'Қолшатыр'),
            emoji: '☂️',
            description: _t(
              lang,
              'Компактный или складной',
              'Compact or folding umbrella',
              'Ықшам немесе жиналмалы',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Водонепроницаемая обувь', 'Waterproof shoes',
                'Су өткізбейтін аяқ киім'),
            emoji: '👢',
            description: _t(
              lang,
              'Резиновые сапоги или влагостойкие ботинки',
              'Rain boots or water-resistant shoes',
              'Резеңке етік немесе суға төзімді бәтеңке',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Запасные носки', 'Spare socks', 'Қосалқы шұлық'),
            emoji: '🧦',
            description: _t(
              lang,
              'На случай промокания',
              'In case your feet get wet',
              'Су болған жағдайда',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Промокшая одежда охлаждает быстрее — будьте осторожны',
            'Wet clothes cool your body faster — stay dry',
            'Су киім денені тез суытады — абай болыңыз',
          ),
          _t(
            lang,
            'Носите яркий дождевик — водители лучше видят',
            'Wear a bright raincoat so drivers can see you',
            'Жарқын жаңбырлық киіңіз — жүргізушілер жақсы көреді',
          ),
          _t(
            lang,
            'Проверьте прогноз — может просто небольшой дождик',
            'Check the forecast — it may just be light drizzle',
            'Болжамды тексеріңіз — жай ғана өткінші жаңбыр болуы мүмкін',
          ),
        ],
      );

  OutfitRecommendation _snowyOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.snowy,
        summary: _t(
          lang,
          'Снегопад — одевайтесь тепло и непромокаемо',
          'Snowfall — dress warm and waterproof',
          'Қар жауып тұр — жылы әрі су өткізбейтін киім киіңіз',
        ),
        items: [
          ClothingItem(
            name: _t(lang, 'Термобельё', 'Thermal underwear', 'Термоішкі киім'),
            emoji: '🩲',
            description: _t(
              lang,
              'Базовый тёплый слой',
              'Warm base layer',
              'Негізгі жылы қабат',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зимняя куртка', 'Winter jacket', 'Қысқы күрте'),
            emoji: '🧥',
            description: _t(
              lang,
              'Тёплая и водонепроницаемая',
              'Warm and waterproof',
              'Жылы әрі су өткізбейтін',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зимние сапоги', 'Snow boots', 'Қысқы етік'),
            emoji: '👢',
            description: _t(
              lang,
              'Высокие непромокаемые сапоги',
              'Tall waterproof boots',
              'Биік су өткізбейтін етік',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Шапка', 'Warm hat', 'Бас киім'),
            emoji: '🎩',
            description: _t(lang, 'Обязательно', 'Essential', 'Міндетті'),
          ),
          ClothingItem(
            name: _t(
                lang, 'Перчатки', 'Waterproof gloves', 'Су өткізбейтін қолғап'),
            emoji: '🧤',
            description: _t(
              lang,
              'Непромокаемые перчатки',
              'Water-resistant gloves',
              'Су өткізбейтін қолғап',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Зонт или капюшон', 'Umbrella or hood',
                'Қолшатыр немесе капюшон'),
            emoji: '☂️',
            description: _t(
              lang,
              'Защита от снега сверху',
              'Protection from falling snow',
              'Қардан қорғану үшін',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'Осторожно — скользко!',
            'Watch out — roads and sidewalks may be slippery!',
            'Абайлаңыз — тайғақ!',
          ),
          _t(
            lang,
            'Выберите обувь с хорошим протектором',
            'Wear boots with good traction',
            'Табаны таймайтын аяқ киім таңдаңыз',
          ),
          _t(
            lang,
            'Снег на одежде тает — используйте влагозащитную пропитку',
            'Melting snow can soak fabric — use water-repellent outerwear',
            'Киімдегі қар ериді — су өткізбейтін сырт киім киіңіз',
          ),
        ],
      );

  OutfitRecommendation _stormyOutfit(String lang) => OutfitRecommendation(
        category: OutfitCategory.stormy,
        summary: _t(
          lang,
          'Гроза! Лучше остаться дома',
          'Thunderstorm! Better stay indoors',
          'Найзағай! Үйде қалған дұрыс',
        ),
        items: [
          ClothingItem(
            name: _t(
                lang, 'Надёжный дождевик', 'Heavy raincoat', 'Мықты жаңбырлық'),
            emoji: '🧥',
            description: _t(
              lang,
              'Полностью водонепроницаемый',
              'Fully waterproof',
              'Толық су өткізбейтін',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Резиновые сапоги', 'Rubber boots', 'Резеңке етік'),
            emoji: '👢',
            description: _t(
              lang,
              'Высокие, непромокаемые',
              'High waterproof boots',
              'Биік, су өткізбейтін',
            ),
          ),
          ClothingItem(
            name: _t(lang, 'Плотная одежда', 'Layered clothing', 'Қалың киім'),
            emoji: '👕',
            description: _t(
              lang,
              'Несколько слоёв',
              'Multiple protective layers',
              'Бірнеше қабат',
            ),
          ),
        ],
        tips: [
          _t(
            lang,
            'По возможности оставайтесь дома',
            'Stay indoors if possible',
            'Мүмкіндігінше үйде болыңыз',
          ),
          _t(
            lang,
            'Не пользуйтесь зонтом при грозе!',
            'Do not use an umbrella during a thunderstorm!',
            'Найзағай кезінде қолшатыр қолданбаңыз!',
          ),
          _t(
            lang,
            'Избегайте высоких мест и деревьев',
            'Avoid high ground and tall trees',
            'Биік жерлер мен ағаштардан аулақ болыңыз',
          ),
          _t(
            lang,
            'Держитесь подальше от воды',
            'Stay away from bodies of water',
            'Су қоймаларынан алыс жүріңіз',
          ),
        ],
      );
}
