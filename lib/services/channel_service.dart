import '../models/channel.dart';

class ChannelService {
  // Lista de canales (copiada de la web actual)
  static final List<Channel> channels = [
    Channel(name: 'ESPN', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN 2', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN Premium', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN 3', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN 4', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN 5', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'ESPN 6', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Premiere', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'TUDN', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Fox Sports', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Fox Sports 2', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Fox Sports 3', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'DAZN 1', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'DAZN 2', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Win Sports', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Win Sports+', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'TyC Sports', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'TNT Sports', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'beIN Sports', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'TNT Sports Chile', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Fox Deportes', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Liga1 Peru', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'Sportv', type: 'Deportes', status: 'online', logo: ''),
    Channel(name: 'MLS', type: 'Deportes', status: 'online', logo: ''),
  ];

  // Lista de eventos destacados
  static final List<FeaturedEvent> featuredEvents = [
    FeaturedEvent(
      home: 'Atletico Nacional',
      away: 'Deportes Tolima',
      time: '18:00',
      channel: 'Win Sport+',
      image: 'https://blogger.googleusercontent.com/img/a/AVvXsEjAjZYlG9hnD4I37SPvWFDPy0VvlVExLT-jnBYAoa3MgkedgW5nuULunTLD23eVObddnmIlXlVqDWDL3SKQHiBCKRc4omczBWjpTo8N1ByNuxWWvxFnyPBqYQR8KiL_LB1jSBRGDsrrUX6Ca4glJzFR3DKsF8UCMTGJsUAeDAgnOdHA6XspMAByMFdeRkLg',
    ),
    FeaturedEvent(
      home: 'Valencia',
      away: 'Barcelona',
      time: '14:00',
      channel: 'ESPN 3',
      image: 'https://blogger.googleusercontent.com/img/a/AVvXsEj0yh5_WmBOdR__04mEnqKAD069TWTlTKlCZCNGT-_3EltkwNhfVXpdub9yshBXEZR-k-Ru_MoDgF9QUX6W7Jy1Od21IrjV33UBEcea5dId82iaY1GNkoMwoOnv08Xn827csBbx16ets30W6ZzLW3tIZ6NRNHBjhUIr4ppGN7lE_BvgRz6j1lgsPC5Mpj0i',
      tempStreamUrl: 'https://la14hd.com/vivo/canal.php?stream=disney8',
    ),
    FeaturedEvent(
      home: 'Real Madrid',
      away: 'Athletic Club',
      time: '14:00',
      channel: 'ESPN+',
      image: 'https://blogger.googleusercontent.com/img/a/AVvXsEgUfZficz4XzHHMvzF1-KbinmNZ2QfsW_-6EZ_0ZwnDKSmS0dWFwjQ0dE0Hxp7HXu0GWfbNMuK_SxdChdgl-kM7YmthV88lxrIFjsqbsdYBvQzEFN0kbW9FIZyRAYvTuBTluR_7HjDVKFQsm1oZdc2Lul9zKCaq8HurESaH-_eqCfsx7bjGguZqM8ojMhnj',
      tempStreamUrl: 'https://la14hd.com/vivo/canal.php?stream=espnplus13',
    ),
    FeaturedEvent(
      home: 'Sao Paulo',
      away: 'Botafogo',
      time: '15:00',
      channel: 'Premiere',
      image: 'https://blogger.googleusercontent.com/img/a/AVvXsEjZcfJ3qMc4-Dry9Drnh18hhZfuhHTHZxNzp9lSiypjiMKBkYG_jypNYk-8qo7Z80fJe7yeCiLPjEinHmjRolwZf1fcUtKhr3ftsrbj50-9knPkm8dNn2TiDO_ormu1rCiOJaklUDRnX7FCgKoBZWBwYvRmGjbHjDVWrCLiYoXvxHJJxZadSpJqDc9EXCtK',
    ),
  ];

  // Mapeo de nombres de canales a los del JSON de la14hd.com
  static const Map<String, String> channelNameMap = {
    'ESPN': 'ESPN',
    'ESPN 2': 'ESPN 2',
    'ESPN Premium': 'ESPN Premium',
    'ESPN 3': 'ESPN 3',
    'ESPN 4': 'ESPN 4',
    'ESPN 5': 'ESPN 5',
    'ESPN 6': 'ESPN 6',
    'Premiere': 'Premiere 1',
    'TUDN': 'TUDN',
    'Fox Sports': 'Fox Sports',
    'Fox Sports 2': 'Fox Sports 2',
    'Fox Sports 3': 'Fox Sports 3',
    'DAZN 1': 'DAZN 1',
    'DAZN 2': 'DAZN 2',
    'Win Sports': 'Win Sports',
    'Win Sports+': 'Win Sports Plus',
    'TyC Sports': 'TyC Sports',
    'TNT Sports': 'TNT Sports',
    'beIN Sports': 'BeIN Sports Español',
    'TNT Sports Chile': 'TNT Sports Chile',
    'Fox Deportes': 'Fox Deportes',
    'Liga1 Peru': 'Liga1 MAX',
    'Sportv': 'Sportv',
    'MLS': 'MLS',
  };

  // Mapeo de URLs de canales (copiado de la web actual)
  static const Map<String, String> channelMap = {
    'espn': 'espn',
    'espn2': 'espn2',
    'espnpremium': 'espnpremium',
    'espn3': 'https://la14hd.com/vivo/canal.php?stream=espn3',
    'espn4': 'espn4',
    'espn5': 'https://la14hd.com/vivo/pl.php?stream=disney2pl',
    'espn6': 'espn6',
    'premiere': 'https://la14hd.com/vivo/canales.php?stream=premiere1',
    'tudn': 'https://la14hd.com/vivo/canales.php?stream=tudn',
    'foxsports': 'foxsports',
    'foxsports2': 'foxsports2',
    'foxsports3': 'foxsports3',
    'dazn1': 'dazn1',
    'dazn2': 'dazn2',
    'winsports': 'https://la14hd.com/vivo/canales.php?stream=winsportsplus',
    'winsportsplus': 'https://la14hd.com/vivo/canales.php?stream=winsportsplus',
    'tyc': 'tycinternacional',
    'tycinternacional': 'tycinternacional',
    'tntsports': 'tntsports',
    'beinsports': 'https://la14hd.com/vivo/canales.php?stream=beinsportes',
    'tntsportschile': 'https://la14hd.com/vivo/canales.php?stream=tntsportschile',
    'foxdeportes': 'https://la14hd.com/vivo/canales.php?stream=foxdeportes',
    'liga1peru': 'https://la14hd.com/vivo/canales.php?stream=liga1max',
    'sportv': 'https://tvtvhd.com/vivo/canales.php?stream=sportv',
    'mls': 'https://la14hd.com/vivo/canal.php?stream=mls1en',
  };

  static String getStreamUrl(String channelName) {
    final clean = channelName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    final mapped = channelMap[clean] ?? clean;
    if (mapped.startsWith('http')) {
      return mapped;
    }
    return 'https://la14hd.com/vivo/canales.php?stream=$mapped';
  }
}
