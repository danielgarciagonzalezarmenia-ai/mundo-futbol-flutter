class Channel {
  final String name;
  final String type;
  final String status;
  final String logo;
  final String? streamUrl;

  Channel({
    required this.name,
    required this.type,
    required this.status,
    required this.logo,
    this.streamUrl,
  });

  factory Channel.fromJson(Map<String, dynamic> json) {
    return Channel(
      name: json['name'] ?? '',
      type: json['type'] ?? 'Deportes',
      status: json['status'] ?? 'online',
      logo: json['logo'] ?? '',
      streamUrl: json['streamUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'type': type,
      'status': status,
      'logo': logo,
      'streamUrl': streamUrl,
    };
  }
}

class FeaturedEvent {
  final String home;
  final String away;
  final String time;
  final String channel;
  final String image;
  final String? tempStreamUrl;

  FeaturedEvent({
    required this.home,
    required this.away,
    required this.time,
    required this.channel,
    required this.image,
    this.tempStreamUrl,
  });

  factory FeaturedEvent.fromJson(Map<String, dynamic> json) {
    return FeaturedEvent(
      home: json['home'] ?? '',
      away: json['away'] ?? '',
      time: json['time'] ?? '',
      channel: json['channel'] ?? '',
      image: json['image'] ?? '',
      tempStreamUrl: json['tempStreamUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'home': home,
      'away': away,
      'time': time,
      'channel': channel,
      'image': image,
      'tempStreamUrl': tempStreamUrl,
    };
  }
}
