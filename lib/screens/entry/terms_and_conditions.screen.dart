import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leadingWidth: 60,
        title: Text('Terms and Conditions'.tr(ko: '이용약관')),
        titleTextStyle: Theme.of(context).textTheme.titleMedium!.copyWith(
              fontSize: fsLg,
              fontWeight: FontWeight.bold,
            ),
        titleSpacing: -10,
        centerTitle: false,
        shape: Border(
          bottom: BorderSide(
            color: Theme.of(context).colorScheme.onBackground.withAlpha(100),
            width: 1.2,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              context.pop(true);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: sm),
              child: Text(
                'Agree'.tr(ko: '동의하다'),
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      fontSize: fsLg,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              spaceMd,
              Text('Last Updated: October 25, 2023'.tr(ko: '최종 업데이트: 2023년 10월 25일'), style: titleMedium),
              spaceMd,
              Text('Welcome to our social media app! These Terms and Conditions of Use (the "Terms") apply to your access to and use of our social media platform (the "App"). By using the App, you agree to comply with and be bound by these Terms. If you do not agree to these Terms, please do not use the App.'
                  .tr(ko: '저희 소셜 미디어 앱에 오신 것을 환영합니다! 본 이용 약관(이하 "약관")은 당사 소셜 미디어 플랫폼(이하 "앱")에 대한 액세스 및 사용에 적용됩니다. 앱을 사용함으로써 귀하는 본 약관을 준수하고 이에 구속된다는 데 동의하게 됩니다. 본 약관에 동의하지 않는 경우 앱을 사용하지 마십시오.')),
              spaceMd,
              Text('1. Acceptance of Terms'.tr(ko: '1. 이용 약관 동의'), style: titleMedium),
              spaceXs,
              Text('By accessing or using the App, you agree to these Terms and all applicable laws and regulations. If you are using the App on behalf of an organization, you are agreeing to these Terms for that organization and confirming to us that you have the authority to bind that organization to these Terms.'
                  .tr(ko: '"앱에 접속하거나 이를 사용함으로써, 귀하는 이 약관 및 모든 적용 가능한 법률과 규정에 동의하게 됩니다. 만약 귀하가 조직을 대신하여 앱을 사용하는 경우, 그 조직을 위해 이 약관에 동의하며, 그 조직을 이 약관에 구속할 권한이 있다는 것을 우리에게 확인하게 됩니다."')),
              spaceMd,
              Text('2. User Account'.tr(ko: "2. 사용자 계정"), style: titleMedium),
              spaceXs,
              Text('To use certain features of the App, you may be required to create a user account. You are responsible for maintaining the confidentiality of your account information, including your username and password. You agree to accept responsibility for all activities that occur under your account.'
                  .tr(ko: "앱의 특정 기능을 사용하려면 사용자 계정을 생성해야 할 수 있습니다. 귀하는 계정 정보, 사용자 이름 및 비밀번호의 기밀성을 유지하는 책임이 있습니다. 귀하는 귀하의 계정에서 발생하는 모든 활동에 대한 책임을 수락하는 데 동의합니다.")),
              spaceMd,
              Text('3. Content'.tr(ko: "3. 콘텐츠"), style: titleMedium),
              spaceXs,
              Text('You are solely responsible for the content you post on the App. By posting content, you grant us a non-exclusive, worldwide, royalty-free license to use, modify, and distribute your content. You confirm that you own or have the necessary licenses, rights, consents, and permissions to authorize us to use your content.'
                  .tr(ko: "귀하는 앱에 게시하는 콘텐츠에 대해 전적으로 책임을 집니다. 콘텐츠를 게시함으로써, 귀하는 우리에게 비독점적인, 전세계적인, 로열티가 없는 라이선스를 부여하여 귀하의 콘텐츠를 사용, 수정, 배포할 수 있게 합니다. 귀하는 귀하의 콘텐츠를 사용할 수 있도록 우리에게 권한을 부여하는 데 필요한 라이선스, 권리, 동의, 허가를 소유하거나 보유하고 있다는 것을 확인합니다.")),
              spaceMd,
              Text('4. Privacy'.tr(ko: "4. 개인정보 보호"), style: titleMedium),
              spaceXs,
              Text('Your privacy is important to us. Our Privacy Policy explains how we collect, use, and disclose information about you. By using the App, you consent to the collection and use of your information in accordance with our Privacy Policy.'
                  .tr(ko: "귀하의 개인 정보 보호는 저희에게 중요합니다. 저희의 개인 정보 보호 정책은 귀하에 대한 정보를 어떻게 수집, 사용, 공개하는지 설명합니다. 앱을 사용함으로써, 귀하는 저희의 개인 정보 보호 정책에 따른 귀하의 정보의 수집 및 사용에 동의하게 됩니다.")),
              spaceMd,
              Text('5. Prohibited Conduct'.tr(ko: "5. 금지된 행동"), style: titleMedium),
              spaceXs,
              Text('You agree not to engage in any prohibited conduct, including but not limited to: violating any applicable laws; infringing on any intellectual property rights; harassing, abusing, or harming others; and transmitting spam or malicious code.'
                  .tr(ko: '귀하는 다음을 포함하되 이에 국한되지 않는 금지된 행위에 가담하지 않을 것에 동의합니다. 지적 재산권을 침해하는 행위 다른 사람을 괴롭히거나 학대하거나 해를 끼치는 행위 스팸이나 악성코드를 전송하는 행위.')),
              spaceMd,
              Text('6. Termination'.tr(ko: "6. 계약 해지"), style: titleMedium),
              spaceXs,
              Text('We reserve the right to terminate or suspend your account and access to the App at our sole discretion, without notice, for any reason, including if you violate these Terms.'
                  .tr(ko: "저희는 귀하가 이 약관을 위반하는 경우를 포함하여 어떠한 이유로든지, 통지 없이, 귀하의 계정 및 앱에 대한 접근을 종료하거나 일시 중지할 권리를 단독으로 보유하고 있습니다.")),
              spaceMd,
              Text('7. Disclaimers'.tr(ko: "7. 면책 조항"), style: titleMedium),
              spaceXs,
              Text('The App is provided on an "as-is" and "as-available" basis without any warranties, either express or implied, including, but not limited to, the implied warranties of merchantability, fitness for a particular purpose, or non-infringement.'
                  .tr(ko: "앱은 명시적이든 암시적이든 어떠한 보증도 없이 '있는 그대로' 및 '사용 가능한 상태로' 제공됩니다. 이는 상품성, 특정 목적에의 적합성, 또는 비침해에 대한 암시적 보증을 포함하되 이에 국한되지 않습니다.")),
              spaceMd,
              Text('8. Limitation of Liability'.tr(ko: '8. 책임의 제한'), style: titleMedium),
              spaceXs,
              Text('In no event shall we be liable for any indirect, incidental, special, consequential, or punitive damages, or any loss of profits or revenues, whether incurred directly or indirectly, or any loss of data, use, goodwill, or other intangible losses, resulting from your use or inability to use the App.'
                  .tr(ko: '어떤 경우에도 당사는 간접적, 우발적, 특수적, 결과적 또는 징벌적 손해, 직간접적으로 발생하는 이익이나 수익의 손실, 데이터 손실, 사용, 영업권 또는 기타 무형적 손실에 대해 책임을 지지 않습니다. 귀하의 앱 사용 또는 사용 불능으로 인해 발생하는 문제입니다.')),
              spaceMd,
              Text('9. Changes to Terms'.tr(ko: "9. 약관 변경"), style: titleMedium),
              spaceXs,
              Text('We reserve the right to modify these Terms at any time. If we make changes, we will post the updated Terms on the App and update the "Last Updated" date at the top of these Terms. Your continued use of the App after such modifications will constitute your acknowledgment of the modified Terms and agreement to abide and be bound by the modified Terms.'
                  .tr(ko: "저희는 언제든지 이 약관을 수정할 권리를 보유하고 있습니다. 변경 사항이 발생하면, 저희는 앱에 업데이트된 약관을 게시하고 이 약관 상단의 '최종 업데이트' 날짜를 업데이트할 것입니다. 이러한 수정 후 앱을 계속 사용하는 것은 수정된 약관을 인정하고 준수하며 수정된 약관에 구속되는 데 동의하는 것을 의미합니다.")),
              spaceMd,
              Text('10. Contact Information'.tr(ko: "10. 연락처 정보"), style: titleMedium),
              spaceXs,
              Text('If you have any questions about these Terms, please contact us at ${contact.email}.'
                  .tr(ko: "이 약관에 대해 궁금한 점이 있으시면, ${contact.email}로 저희에게 연락해 주십시오.")),
              spaceMd,
              Text('Thank you for using our social media app!'.tr(ko: '저희 소셜 미디어 앱을 사용해 주셔서 감사합니다!'),
                  style: titleMedium),
              spaceLg,
              Center(
                child: ElevatedButton(
                    key: const Key('TermsAndConditionsScreen_AgreeButton'),
                    onPressed: () {
                      context.pop(true);
                    },
                    child: Text('I Agree to the Terms and Conditions'.tr(ko: '이용약관에 동의합니다'))),
              ),
              Center(
                child: TextButton(
                  onPressed: () {
                    context.pop();
                  },
                  child: Text('Cancel'.tr(ko: '취소하기')),
                ),
              ),
              const SafeArea(child: spaceXs),
            ],
          ),
        ),
      ),
    );
  }
}
