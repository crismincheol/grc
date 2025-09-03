import 'package:flutter/material.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';
import 'package:grc/widgets/grc.appbar_title.dart';
import 'package:package_info_plus/package_info_plus.dart';

class AboutScreen extends StatelessWidget {
  static const String routeName = '/about';
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            key: const Key('EntryAboutDialogBackButton'),
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context)),
        title: GrcAppBarTitle(title: '${'About'.tr(ko: '대해')} $appName'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(md),
                child: Column(
                  children: [
                    FutureBuilder<PackageInfo>(
                      future: PackageInfo.fromPlatform(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          final packageInfo = snapshot.data!;
                          return Column(
                            children: [
                              Text(
                                packageInfo.appName,
                                style: Theme.of(context).textTheme.headlineMedium,
                              ),
                              Text(
                                'Version ${packageInfo.version}+${packageInfo.buildNumber}',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            ],
                          );
                        } else {
                          return const SizedBox();
                        }
                      },
                    ),
                    const SizedBox(height: sm),
                    Text(
                      '''IAC is a scouting community platform that connects players with coaches around the world.

The IAC App is a social community platform provided by North American agent IAC that aims to make international scouting more effective by connecting coaches and college teams from leagues around the world with players from Asian leagues. It will allow players to showcase their abilities and capabilities to coaches from all over the world, creating opportunities for themselves and helping coaches to recruit players. As the scouting process to go abroad is complicated and hard to get information, the IAC app provides the following services to solve all the problems.

- Athletes can freely upload performance videos
- Search and message prospective schools
- Request promotions and consultations from IAC scouts
- See which schools and coaches are interested in your athletes
- Search for and message the type of players you want, and more
                    
The IAC App will provide countless opportunities for players and coaches by connecting Asian and international leagues. 
                    '''
                          .tr(ko: '''IAC는 전 세계의 선수들과 코치들을 연결하는 스카우팅 커뮤니티 플랫폼입니다.

IAC 앱은 북미 대리인 IAC가 제공하는 소셜 커뮤니티 플랫폼으로, 전 세계의 리그에서 코치와 대학 팀을 아시아 리그의 선수들과 연결함으로써 국제 스카우팅을 더 효과적으로 만드는 것을 목표로 합니다. 이는 선수들이 전 세계의 코치들에게 자신의 능력과 역량을 보여주게 하여, 자신들에게 기회를 만들고 코치들이 선수들을 모집하는 데 도움을 줄 것입니다. 해외로 가는 스카우팅 과정이 복잡하고 정보를 얻기 어려우므로, IAC 앱은 모든 문제를 해결하기 위해 다음과 같은 서비스를 제공합니다.

- 운동선수들은 자유롭게 성능 비디오를 업로드할 수 있습니다
- 잠재적인 학교를 검색하고 메시지를 보낼 수 있습니다
- IAC 스카우트로부터 프로모션 및 상담을 요청할 수 있습니다
- 어떤 학교와 코치들이 귀하의 운동선수에 관심이 있는지 확인할 수 있습니다
- 원하는 유형의 선수를 검색하고 메시지를 보낼 수 있습니다, 그 외에도 더 많은 기능들이 있습니다
                    
IAC 앱은 아시아와 국제 리그를 연결함으로써 선수들과 코치들에게 무수히 많은 기회를 제공할 것입니다.
'''),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 17,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
