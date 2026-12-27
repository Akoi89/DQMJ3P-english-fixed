# DQMJ3P_luma_pack.ps1 - Builds the Luma folder that shows the Japanese cartridge of
# Dragon Quest Monsters: Joker 3 Professional in English, from the two patched v2.25 CIAs you made.
# It only reads the CIAs. It writes one new folder and changes nothing else.
# Usage: put it next to the two CIAs, then
#   powershell -ExecutionPolicy Bypass -File .\DQMJ3P_luma_pack.ps1
param(
    [string]$Base,
    [string]$Update,
    [string]$Out,
    [switch]$NoPause
)
$ErrorActionPreference = 'Stop'

$BaseName = 'DQMJ3P-base-fixed-0.1.0.cia'
$BaseSize = [long]1596019712
$BaseSha = '7e0cc8d9f7f8868dafd186633eb9e0313399873e16e7ef571aa61e41c0135255'
$OldBaseSha = @('526c784b94e9a7519adf1babfa7325851efa6eb1358830dbb4e5af8ad4333436', '1d3c9c4038f7c2fc08766c1ebd74f66b912d35b7930da8e2f8fab5134382563b')
$UpdName = 'DQMJ3P-update-fixed-3.4.0.cia'
$UpdSize = [long]24728576
$UpdSha = '9c8e5e0a12f990f86f6b498263c473cd5c459111cc71fd0297b90c8124adba71'
$OldUpdSha = @('5c1f39991fd3aa4bce7e2605214b5960fc3784d93961e11c76759fbae5d76974', 'f13150b0a3c1ccddb56ecd7cd8f5f0c54c1789e2aa5a8a2c93a233e3bd2c8a31', 'd3a0cbfe4552b3a274b91cf7751e0b618b7302cbeac288634842f421dfa85c96', '5aa828ccfd71cf159c1e1783bf56d17112cc7ae83b4708720b2f3d54291808ab')
$FileCount = 907
$ManifestSha = '7e89dfde034e50eedb141b68ed32d1d1d8f363610aa5c6769b49900fb24c5841'
$IpsSha = '7ab83e0a6d8450479635d21d108c9a9c2ffb9d0deb9be485e7a1078173694acf'
$TitleId = '00040000001ACB00'

# my patched words for the update executable
$IpsBase64 = @'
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
bABsAG8AIAB0AGgAZQByAGUAIQBFT0Y=
'@

# B = copied from the base CIA, U = copied from the update CIA
$List = @'
B data/ExtSaveData/break.icn
B data/Field/Demo/demo001/demo001.mes
B data/Field/Demo/demo007/demo007.mes
B data/Field/Demo/demo009/demo009.mes
B data/Field/Demo/demo010/demo010.mes
B data/Field/Demo/demo011/demo011.mes
B data/Field/Demo/demo012/demo012.mes
B data/Field/Demo/demo014/demo014.mes
B data/Field/Demo/demo015/demo015.mes
B data/Field/Demo/demo016/demo016.mes
B data/Field/Demo/demo017/demo017.mes
B data/Field/Demo/demo018/demo018.mes
B data/Field/Demo/demo019/demo019.mes
B data/Field/Demo/demo020/demo020.mes
B data/Field/Demo/demo021/demo021.mes
B data/Field/Demo/demo022/demo022.mes
B data/Field/Demo/demo025/demo025.mes
B data/Field/Demo/demo032/demo032.mes
B data/Field/Demo/demo033/demo033.mes
B data/Field/Demo/demo034/demo034.mes
B data/Field/Demo/demo037/demo037.mes
B data/Field/Demo/demo041/demo041.mes
B data/Field/Demo/demo042/demo042.mes
B data/Field/Demo/demo047/demo047.mes
B data/Field/Demo/demo048/demo048.mes
B data/Field/Demo/demo050/demo050.mes
B data/Field/Demo/demo101/demo101.mes
B data/Field/Demo/demo102/demo102.mes
B data/Field/Demo/demo103/demo103.mes
B data/Field/Demo/demo104/demo104.mes
B data/Field/Demo/demo105/demo105.mes
B data/Field/Demo/demo108/demo108.mes
B data/Field/Demo/demo109/demo109.mes
B data/Field/Demo/demo110/demo110.mes
B data/Field/Demo/demo111/demo111.mes
B data/Field/Demo/demo113/demo113.mes
B data/Field/Demo/demo114/demo114.mes
B data/Field/Demo/demo115/demo115.mes
B data/Field/Demo/demo116/demo116.mes
B data/Field/Demo/demo120/demo120.mes
B data/Field/Demo/demo122/demo122.mes
B data/Field/Demo/demo123/demo123.mes
B data/Field/Demo/demo124/demo124.mes
B data/Field/Demo/demo127/demo127.mes
B data/Field/Demo/demo130/demo130.mes
B data/Field/Demo/demo132/demo132.mes
B data/Field/Demo/demo202/demo202.mes
B data/Field/Demo/demo203/demo203.mes
B data/Field/Demo/demo204/demo204.mes
B data/Field/Demo/demo206/demo206.mes
B data/Field/Demo/demo207/demo207.mes
B data/Field/Demo/demo208/demo208.mes
B data/Field/Demo/demo210/demo210.mes
B data/Field/Demo/demo211/demo211.mes
B data/Field/Demo/demo212/demo212.mes
B data/Field/Demo/demo213/demo213.mes
B data/Field/Demo/demo214/demo214.mes
B data/Field/Demo/demo219/demo219.mes
B data/Field/Demo/demo220/demo220.mes
B data/Field/Demo/demo301/demo301.mes
B data/Field/Demo/demo302/demo302.mes
B data/Field/Demo/demo304/demo304.mes
B data/Field/Demo/demo306/demo306.mes
B data/Field/Demo/demo311/demo311.mes
B data/Field/Demo/demo312/demo312.mes
B data/Field/Demo/demo313/demo313.mes
B data/Field/Demo/demo314/demo314.mes
B data/Field/Demo/demo315/demo315.mes
B data/Field/Demo/demo316/demo316.mes
B data/Field/Demo/demo317/demo317.mes
B data/Field/Demo/demo318/demo318.mes
B data/Field/Demo/demo319/demo319.mes
B data/Field/Demo/demo320/demo320.mes
B data/Field/Demo/demo321/demo321.mes
B data/Field/Demo/demo322/demo322.mes
B data/Field/Demo/demo323/demo323.mes
B data/Field/Demo/demo325/demo325.mes
B data/Field/Demo/demo330/demo330.mes
B data/Field/Demo/demo402/demo402.mes
B data/Field/Demo/demo403/demo403.mes
B data/Field/Demo/demo404/demo404.mes
B data/Field/Demo/demo407/demo407.mes
B data/Field/Demo/demo408/demo408.mes
B data/Field/Demo/demo410/demo410.mes
B data/Field/Demo/demo411/demo411.mes
B data/Field/Demo/demo412/demo412.mes
B data/Field/Demo/demo414/demo414.mes
B data/Field/Demo/demo415/demo415.mes
B data/Field/Demo/demo416/demo416.mes
B data/Field/Demo/demo417/demo417.mes
B data/Field/Demo/demo420/demo420.mes
B data/Field/Demo/demo421/demo421.mes
B data/Field/Demo/demo422/demo422.mes
B data/Field/Demo/demo423/demo423.mes
B data/Field/Demo/demo424/demo424.mes
B data/Field/Demo/demo425/demo425.mes
B data/Field/Demo/demo430/demo430.mes
B data/Field/Demo/demo501/demo501.mes
B data/Field/Demo/demo502/demo502.mes
B data/Field/Demo/demo503/demo503.mes
B data/Field/Demo/demo504/demo504.mes
B data/Field/Demo/demo505/demo505.mes
B data/Field/Demo/demo507/demo507.mes
B data/Field/Demo/demo509/demo509.mes
B data/Field/Demo/demo514/demo514.mes
B data/Field/Demo/demo515/demo515.mes
B data/Field/Demo/demo516/demo516.mes
B data/Field/Demo/demo517/demo517.mes
B data/Field/Demo/demo518/demo518.mes
B data/Field/Demo/demo519/demo519.mes
B data/Field/Demo/demo520/demo520.mes
B data/Field/Demo/demo522/demo522.mes
B data/Field/Demo/demo523/demo523.mes
B data/Field/Demo/demo524/demo524.mes
B data/Field/Demo/demo526/demo526.mes
B data/Field/Demo/demo527/demo527.mes
B data/Field/Demo/demo528/demo528.mes
B data/Field/Demo/demo529/demo529.mes
B data/Field/Demo/demo532/demo532.mes
B data/Field/Demo/demo600/demo600.mes
B data/Field/Demo/demo602/demo602.mes
B data/Field/Demo/demo606/demo606.mes
B data/Field/Demo/demo608/demo608.mes
B data/Field/Demo/demo610/demo610.mes
B data/Field/Demo/demo611/demo611.mes
B data/Field/Demo/demo612/demo612.mes
B data/Field/Demo/demo613/demo613.mes
B data/Field/Demo/demo615/demo615.mes
B data/Field/Demo/demo616/demo616.mes
B data/Field/Demo/demo617/demo617.mes
B data/Field/Demo/demo618/demo618.mes
B data/Field/Demo/demo622/demo622.mes
B data/Field/Demo/demo623/demo623.mes
B data/Field/Demo/demo624/demo624.mes
B data/Field/Demo/demo625/demo625.mes
B data/Field/Demo/demo626/demo626.mes
B data/Field/Demo/demo628/demo628.mes
B data/Field/Demo/demo631/demo631.mes
B data/Field/Demo/demo632/demo632.mes
B data/Field/Demo/demo635/demo635.mes
B data/Field/Demo/demo637/demo637.mes
B data/Field/Demo/demo638/demo638.mes
B data/Field/Demo/demo639/demo639.mes
B data/Field/Demo/demo641/demo641.mes
B data/Field/Demo/demo642/demo642.mes
B data/Field/Demo/demo646/demo646.mes
B data/Field/Demo/demo652/demo652.mes
B data/Field/Demo/demo800/demo800.mes
B data/Field/Demo/demo801/demo801.mes
B data/Field/Demo/demo802/demo802.mes
B data/Field/Demo/demo803/demo803.mes
B data/Field/Demo/demo804/demo804.mes
B data/Field/Demo/demo805/demo805.mes
B data/Field/Demo/demo807/demo807.mes
B data/Field/Demo/demo809/demo809.mes
B data/Field/Demo/demo810/demo810.mes
B data/Field/Demo/demo811/demo811.mes
B data/Field/Demo/demo812/demo812.mes
B data/Field/Demo/demo814/demo814.mes
B data/Field/Demo/demo816/demo816.mes
B data/Field/Demo/demo818/demo818.mes
B data/Field/Demo/demo819/demo819.mes
B data/Field/Demo/demo820/demo820.mes
B data/Field/Demo/demo821/demo821.mes
B data/Field/Demo/demo824/demo824.mes
B data/Field/Demo/demo825/demo825.mes
B data/Field/Demo/demo826/demo826.mes
B data/Field/Demo/demo827/demo827.mes
B data/Field/Demo/demo828/demo828.mes
B data/Field/Demo/demo829/demo829.mes
B data/Field/Demo/demo831/demo831.mes
B data/Field/Demo/demo833/demo833.mes
B data/Field/Demo/demo835/demo835.mes
B data/Field/Demo/demo850/demo850.mes
B data/Field/Demo/demo851/demo851.mes
B data/Field/Demo/demo900/demo900.mes
B data/Field/Demo/demo901/demo901.mes
B data/Field/Demo/demo903/demo903.mes
B data/Field/Demo/demo905/demo905.mes
B data/Field/Demo/demo906/demo906.mes
B data/Field/Demo/demo907/demo907.mes
B data/Field/Demo/demo908/demo908.mes
B data/Field/Demo/demo909/demo909.mes
B data/Field/Demo/demo910/demo910.mes
B data/Field/Demo/demo911/demo911.mes
B data/Field/Demo/demo912/demo912.mes
B data/Field/Demo/demo914/demo914.mes
B data/Field/Demo/demo915/demo915.mes
B data/Field/Demo/demo918/demo918.mes
B data/Field/Demo/demo919/demo919.mes
B data/Field/Demo/demo920/demo920.mes
B data/Field/Demo/demo921/demo921.mes
B data/Field/Demo/demo923/demo923.mes
B data/Field/Demo/demo926/demo926.mes
B data/Field/Demo/demo928/demo928.mes
B data/Field/Demo/demo930/demo930.mes
B data/Field/Demo/demo932/demo932.mes
B data/Field/Demo/demo933/demo933.mes
B data/Field/Demo/demo934/demo934.mes
B data/Field/Demo/demo935/demo935.mes
B data/Field/Demo/demo936/demo936.mes
B data/Field/Demo/demo937/demo937.mes
B data/Field/Demo/demo938/demo938.mes
B data/Field/Demo/demo939/demo939.mes
B data/Field/Demo/demo940/demo940.mes
B data/Field/Demo/demo941/demo941.mes
B data/Field/Demo/demo942/demo942.mes
B data/Field/Demo/demo943/demo943.mes
B data/Field/Demo/demo944/demo944.mes
B data/Field/Demo/demo945/demo945.mes
B data/Field/Demo/demo946/demo946.mes
B data/Field/Demo/demo947/demo947.mes
B data/Field/Demo/demo949/demo949.mes
B data/Field/Demo/demo951/demo951.mes
B data/Field/Demo/demo957/demo957.mes
B data/Field/Demo/demo958/demo958.mes
B data/Field/Demo/demo976/demo976.mes
B data/Field/Demo/demo977/demo977.mes
B data/Field/Demo/demo980/demo980.mes
U data/Font/break_font.bffnt
U data/Font/break_font_L.bffnt
B data/Layout/NaviMap/A00_00.arc
B data/Layout/NaviMap/A01_00.arc
B data/Layout/NaviMap/A02_00.arc
B data/Layout/NaviMap/G00_00.arc
B data/Layout/NaviMap/G01_00.arc
B data/Layout/NaviMap/G02_00.arc
B data/Layout/NaviMap/H00_00.arc
B data/Layout/NaviMap/H01_00.arc
B data/Layout/NaviMap/H02_00.arc
B data/Layout/NaviMap/I00_00.arc
B data/Layout/NaviMap/I01_00.arc
B data/Layout/NaviMap/I02_00.arc
B data/Layout/NaviMap/S00_00.arc
B data/Layout/NaviMap/S01_00.arc
B data/Layout/NaviMap/S02_03.arc
B data/Layout/NaviMap/S02_04.arc
B data/Layout/NaviMap/V00_00.arc
B data/Layout/NaviMap/V01_00.arc
B data/Layout/NaviMap/V02_00.arc
B data/Layout/NaviMap/Z00_00a.arc
B data/Layout/NaviMap/Z00_00b.arc
B data/Layout/NaviMap/Z01_00.arc
B data/Layout/NaviMap/Z02_02.arc
B data/Layout/NaviMap/Z02_05.arc
B data/Layout/NaviMap/Z03_00.arc
B data/Layout/NaviMap/Z03_01.arc
B data/Layout/NaviMap/Z03_02.arc
B data/Layout/NaviMap/Z03_03.arc
B data/Layout/NaviMap/Z03_04.arc
B data/Layout/NaviMap/Z03_05.arc
B data/Layout/NaviMap/Z04_00.arc
B data/Layout/NaviMap/Z04_01.arc
B data/Layout/NaviMap/Z04_02.arc
B data/Layout/NaviMap/Z04_03.arc
B data/Layout/NaviMap/common.arc
B data/Layout/Parts/ButtonMiddle.arc
B data/Layout/Parts/Button_Long.arc
B data/Layout/Parts/FrameCmnUp.arc
B data/Layout/Parts/GuideFooter.arc
B data/Layout/Parts/RaceRideTab.arc
B data/Layout/Parts/RideTab.arc
B data/Layout/Race/race_upper.arc
B data/Layout/battle/battle_lower/battle_subwindows.arc
B data/Layout/battle/battle_upper/battle_windows.arc
B data/Layout/common/status_common_m.arc
B data/Layout/common/status_coupling.arc
B data/Layout/menu/colosseum_reception/upper/race_monster_info.arc
B data/Layout/menu/field_common_menu.arc
B data/Layout/menu/free_battle.arc
B data/Layout/menu/grand_prix/elimination_round.arc
B data/Layout/menu/library/lib_monster.arc
B data/Layout/menu/name.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_flash_ranking.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_ranking.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_replay_data.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_result.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_select.arc
B data/Layout/menu/wifi_ranking_gcup/upper/gcup_title.arc
B data/Layout/mix/mix_ability_check.arc
B data/Layout/mix/mix_ability_choice.arc
B data/Layout/network_coin_get/network_coin_get.arc
B data/Layout/passing/lower/passing_list.arc
B data/Layout/performance/race_performance.arc
B data/Layout/quest/upper/quest_area_out.arc
B data/Layout/reactor/reactor.arc
B data/Layout/title/lower/title_copyright.arc
B data/Layout/title/lower/title_menu.arc
B data/Layout/title/upper/title_company_logo.arc
U data/Message/ActionFndMessage.mes
U data/Message/ActionHelpMessage.mes
B data/Message/AreaMessage.mes
U data/Message/BattleEventMessage.mes
B data/Message/BattleResultMessage.mes
U data/Message/BossGuideMessage.mes
U data/Message/CharMakeMenuMessage.mes
B data/Message/CouplingSearch.mes
B data/Message/CrackMessage.mes
B data/Message/DiaryMessage.mes
B data/Message/DiscCodeName.mes
B data/Message/DiscMessage.mes
B data/Message/DiscName.mes
B data/Message/DiscQuestResultMessage.mes
B data/Message/DiscUseMenuMessage.mes
U data/Message/FeatFndMessage.mes
U data/Message/FeatHelpMessage.mes
B data/Message/FieldAthleticsMessage.mes
B data/Message/FieldAuraMessage.mes
U data/Message/FieldConnectiveMessage.mes
B data/Message/FieldLuckyMessage.mes
B data/Message/FieldMessage.mes
B data/Message/FlightMessage.mes
B data/Message/GoldBankMessage.mes
B data/Message/HabitatMessage.mes
U data/Message/HelpMessage.mes
B data/Message/Information.mes
B data/Message/ItemGetMessage.mes
U data/Message/ItemHelpMessage.mes
U data/Message/ItemMessage.mes
B data/Message/Layout/MixParents.mes
B data/Message/Layout/field_common_menu.mes
B data/Message/Layout/floating_window.mes
B data/Message/Layout/message_window.mes
B data/Message/Layout/mix_ability_choice.mes
B data/Message/Layout/mix_skill_check.mes
B data/Message/Layout/mix_skill_choice.mes
B data/Message/Layout/saveload.mes
B data/Message/Layout/status_common_m.mes
U data/Message/LayoutMessage.mes
B data/Message/LocationMessage.mes
B data/Message/MapMessage.mes
U data/Message/MenuMessage.mes
U data/Message/MonsterKindMessage.mes
U data/Message/MonsterTriviaMessage.mes
B data/Message/PartnerMessage.mes
B data/Message/ProfileBgName.mes
B data/Message/RaSearchMessage.mes
B data/Message/RaceMessage.mes
B data/Message/ReactorAnalyzeMessage.mes
B data/Message/ReactorFndMessage.mes
B data/Message/RulerPointMessage.mes
U data/Message/SkillHelpMessage.mes
U data/Message/SkillMessage.mes
U data/Message/SortMessage.mes
B data/Message/StateMessage.mes
B data/Message/StealthBoxMessage.mes
U data/Message/TalkNameMessage.mes
U data/Message/TrophyMessage.mes
B data/Message/TrophyName.mes
B data/Parameter/RaceRankParam.tp
B data/Script/Field/Demo/demo001/demo001.mes
B data/Script/Field/Demo/demo006/demo006.mes
B data/Script/Field/Demo/demo007/demo007.mes
B data/Script/Field/Demo/demo009/demo009.mes
B data/Script/Field/Demo/demo010/demo010.mes
B data/Script/Field/Demo/demo011/demo011.mes
B data/Script/Field/Demo/demo012/demo012.mes
B data/Script/Field/Demo/demo014/demo014.mes
B data/Script/Field/Demo/demo015/demo015.mes
B data/Script/Field/Demo/demo016/demo016.mes
B data/Script/Field/Demo/demo017/demo017.mes
B data/Script/Field/Demo/demo018/demo018.mes
B data/Script/Field/Demo/demo019/demo019.mes
B data/Script/Field/Demo/demo020/demo020.mes
B data/Script/Field/Demo/demo021/demo021.mes
B data/Script/Field/Demo/demo022/demo022.mes
B data/Script/Field/Demo/demo024/demo024.mes
B data/Script/Field/Demo/demo025/demo025.mes
B data/Script/Field/Demo/demo026/demo026.mes
B data/Script/Field/Demo/demo028/demo028.mes
B data/Script/Field/Demo/demo032/demo032.mes
B data/Script/Field/Demo/demo033/demo033.mes
B data/Script/Field/Demo/demo034/demo034.mes
B data/Script/Field/Demo/demo037/demo037.mes
B data/Script/Field/Demo/demo038/demo038.mes
B data/Script/Field/Demo/demo040/demo040.mes
B data/Script/Field/Demo/demo041/demo041.mes
B data/Script/Field/Demo/demo042/demo042.mes
B data/Script/Field/Demo/demo047/demo047.mes
B data/Script/Field/Demo/demo048/demo048.mes
B data/Script/Field/Demo/demo049/demo049.mes
B data/Script/Field/Demo/demo050/demo050.mes
B data/Script/Field/Demo/demo101/demo101.mes
B data/Script/Field/Demo/demo102/demo102.mes
B data/Script/Field/Demo/demo103/demo103.mes
B data/Script/Field/Demo/demo104/demo104.mes
B data/Script/Field/Demo/demo105/demo105.mes
B data/Script/Field/Demo/demo107/demo107.mes
B data/Script/Field/Demo/demo108/demo108.mes
B data/Script/Field/Demo/demo109/demo109.mes
B data/Script/Field/Demo/demo110/demo110.mes
B data/Script/Field/Demo/demo111/demo111.mes
B data/Script/Field/Demo/demo112/demo112.mes
B data/Script/Field/Demo/demo113/demo113.mes
B data/Script/Field/Demo/demo114/demo114.mes
B data/Script/Field/Demo/demo115/demo115.mes
B data/Script/Field/Demo/demo116/demo116.mes
B data/Script/Field/Demo/demo117/demo117.mes
B data/Script/Field/Demo/demo120/demo120.mes
B data/Script/Field/Demo/demo122/demo122.mes
B data/Script/Field/Demo/demo123/demo123.mes
B data/Script/Field/Demo/demo124/demo124.mes
B data/Script/Field/Demo/demo126/demo126.mes
B data/Script/Field/Demo/demo127/demo127.mes
B data/Script/Field/Demo/demo128/demo128.mes
B data/Script/Field/Demo/demo129/demo129.mes
B data/Script/Field/Demo/demo130/demo130.mes
B data/Script/Field/Demo/demo132/demo132.mes
B data/Script/Field/Demo/demo133/demo133.mes
B data/Script/Field/Demo/demo202/demo202.mes
B data/Script/Field/Demo/demo203/demo203.mes
B data/Script/Field/Demo/demo204/demo204.mes
B data/Script/Field/Demo/demo206/demo206.mes
B data/Script/Field/Demo/demo207/demo207.mes
B data/Script/Field/Demo/demo208/demo208.mes
B data/Script/Field/Demo/demo209/demo209.mes
B data/Script/Field/Demo/demo210/demo210.mes
B data/Script/Field/Demo/demo211/demo211.mes
B data/Script/Field/Demo/demo212/demo212.mes
B data/Script/Field/Demo/demo213/demo213.mes
B data/Script/Field/Demo/demo214/demo214.mes
B data/Script/Field/Demo/demo219/demo219.mes
B data/Script/Field/Demo/demo220/demo220.mes
B data/Script/Field/Demo/demo301/demo301.mes
B data/Script/Field/Demo/demo302/demo302.mes
B data/Script/Field/Demo/demo304/demo304.mes
B data/Script/Field/Demo/demo305/demo305.mes
B data/Script/Field/Demo/demo306/demo306.mes
B data/Script/Field/Demo/demo307/demo307.mes
B data/Script/Field/Demo/demo308/demo308.mes
B data/Script/Field/Demo/demo311/demo311.mes
B data/Script/Field/Demo/demo312/demo312.mes
B data/Script/Field/Demo/demo313/demo313.mes
B data/Script/Field/Demo/demo314/demo314.mes
B data/Script/Field/Demo/demo315/demo315.mes
B data/Script/Field/Demo/demo316/demo316.mes
B data/Script/Field/Demo/demo317/demo317.mes
B data/Script/Field/Demo/demo318/demo318.mes
B data/Script/Field/Demo/demo319/demo319.mes
B data/Script/Field/Demo/demo320/demo320.mes
B data/Script/Field/Demo/demo321/demo321.mes
B data/Script/Field/Demo/demo322/demo322.mes
B data/Script/Field/Demo/demo323/demo323.mes
B data/Script/Field/Demo/demo325/demo325.mes
B data/Script/Field/Demo/demo330/demo330.mes
B data/Script/Field/Demo/demo402/demo402.mes
B data/Script/Field/Demo/demo403/demo403.mes
B data/Script/Field/Demo/demo404/demo404.mes
B data/Script/Field/Demo/demo405/demo405.mes
B data/Script/Field/Demo/demo407/demo407.mes
B data/Script/Field/Demo/demo408/demo408.mes
B data/Script/Field/Demo/demo409/demo409.mes
B data/Script/Field/Demo/demo410/demo410.mes
B data/Script/Field/Demo/demo411/demo411.mes
B data/Script/Field/Demo/demo412/demo412.mes
B data/Script/Field/Demo/demo413/demo413.mes
B data/Script/Field/Demo/demo414/demo414.mes
B data/Script/Field/Demo/demo415/demo415.mes
B data/Script/Field/Demo/demo416/demo416.mes
B data/Script/Field/Demo/demo417/demo417.mes
B data/Script/Field/Demo/demo419/demo419.mes
B data/Script/Field/Demo/demo420/demo420.mes
B data/Script/Field/Demo/demo421/demo421.mes
B data/Script/Field/Demo/demo422/demo422.mes
B data/Script/Field/Demo/demo423/demo423.mes
B data/Script/Field/Demo/demo424/demo424.mes
B data/Script/Field/Demo/demo425/demo425.mes
B data/Script/Field/Demo/demo430/demo430.mes
B data/Script/Field/Demo/demo501/demo501.mes
B data/Script/Field/Demo/demo502/demo502.mes
B data/Script/Field/Demo/demo503/demo503.mes
B data/Script/Field/Demo/demo504/demo504.mes
B data/Script/Field/Demo/demo505/demo505.mes
B data/Script/Field/Demo/demo507/demo507.mes
B data/Script/Field/Demo/demo508/demo508.mes
B data/Script/Field/Demo/demo509/demo509.mes
B data/Script/Field/Demo/demo510/demo510.mes
B data/Script/Field/Demo/demo512/demo512.mes
B data/Script/Field/Demo/demo514/demo514.mes
B data/Script/Field/Demo/demo515/demo515.mes
B data/Script/Field/Demo/demo516/demo516.mes
B data/Script/Field/Demo/demo517/demo517.mes
B data/Script/Field/Demo/demo518/demo518.mes
B data/Script/Field/Demo/demo519/demo519.mes
B data/Script/Field/Demo/demo520/demo520.mes
B data/Script/Field/Demo/demo522/demo522.mes
B data/Script/Field/Demo/demo523/demo523.mes
B data/Script/Field/Demo/demo524/demo524.mes
B data/Script/Field/Demo/demo525/demo525.mes
B data/Script/Field/Demo/demo526/demo526.mes
B data/Script/Field/Demo/demo527/demo527.mes
B data/Script/Field/Demo/demo528/demo528.mes
B data/Script/Field/Demo/demo529/demo529.mes
B data/Script/Field/Demo/demo532/demo532.mes
B data/Script/Field/Demo/demo600/demo600.mes
B data/Script/Field/Demo/demo602/demo602.mes
B data/Script/Field/Demo/demo606/demo606.mes
B data/Script/Field/Demo/demo608/demo608.mes
B data/Script/Field/Demo/demo609/demo609.mes
B data/Script/Field/Demo/demo610/demo610.mes
B data/Script/Field/Demo/demo611/demo611.mes
B data/Script/Field/Demo/demo612/demo612.mes
B data/Script/Field/Demo/demo613/demo613.mes
B data/Script/Field/Demo/demo615/demo615.mes
B data/Script/Field/Demo/demo616/demo616.mes
B data/Script/Field/Demo/demo617/demo617.mes
B data/Script/Field/Demo/demo618/demo618.mes
B data/Script/Field/Demo/demo619/demo619.mes
B data/Script/Field/Demo/demo620/demo620.mes
B data/Script/Field/Demo/demo621/demo621.mes
B data/Script/Field/Demo/demo622/demo622.mes
B data/Script/Field/Demo/demo623/demo623.mes
B data/Script/Field/Demo/demo624/demo624.mes
B data/Script/Field/Demo/demo625/demo625.mes
B data/Script/Field/Demo/demo626/demo626.mes
B data/Script/Field/Demo/demo628/demo628.mes
B data/Script/Field/Demo/demo629/demo629.mes
B data/Script/Field/Demo/demo631/demo631.mes
B data/Script/Field/Demo/demo632/demo632.mes
B data/Script/Field/Demo/demo634/demo634.mes
B data/Script/Field/Demo/demo635/demo635.mes
B data/Script/Field/Demo/demo637/demo637.mes
B data/Script/Field/Demo/demo638/demo638.mes
B data/Script/Field/Demo/demo639/demo639.mes
B data/Script/Field/Demo/demo641/demo641.mes
B data/Script/Field/Demo/demo642/demo642.mes
B data/Script/Field/Demo/demo646/demo646.mes
B data/Script/Field/Demo/demo652/demo652.mes
B data/Script/Field/Demo/demo800/demo800.mes
B data/Script/Field/Demo/demo801/demo801.mes
B data/Script/Field/Demo/demo802/demo802.mes
B data/Script/Field/Demo/demo803/demo803.mes
B data/Script/Field/Demo/demo804/demo804.mes
B data/Script/Field/Demo/demo805/demo805.mes
B data/Script/Field/Demo/demo807/demo807.mes
B data/Script/Field/Demo/demo809/demo809.mes
B data/Script/Field/Demo/demo810/demo810.mes
B data/Script/Field/Demo/demo811/demo811.mes
B data/Script/Field/Demo/demo812/demo812.mes
B data/Script/Field/Demo/demo814/demo814.mes
B data/Script/Field/Demo/demo816/demo816.mes
B data/Script/Field/Demo/demo818/demo818.mes
B data/Script/Field/Demo/demo819/demo819.mes
B data/Script/Field/Demo/demo820/demo820.mes
B data/Script/Field/Demo/demo821/demo821.mes
B data/Script/Field/Demo/demo824/demo824.mes
B data/Script/Field/Demo/demo825/demo825.mes
B data/Script/Field/Demo/demo826/demo826.mes
B data/Script/Field/Demo/demo827/demo827.mes
B data/Script/Field/Demo/demo828/demo828.mes
B data/Script/Field/Demo/demo829/demo829.mes
B data/Script/Field/Demo/demo831/demo831.mes
B data/Script/Field/Demo/demo833/demo833.mes
B data/Script/Field/Demo/demo835/demo835.mes
B data/Script/Field/Demo/demo850/demo850.mes
B data/Script/Field/Demo/demo851/demo851.mes
B data/Script/Field/Demo/demo900/demo900.mes
B data/Script/Field/Demo/demo901/demo901.mes
B data/Script/Field/Demo/demo902/demo902.mes
B data/Script/Field/Demo/demo903/demo903.mes
B data/Script/Field/Demo/demo904/demo904.mes
B data/Script/Field/Demo/demo905/demo905.mes
B data/Script/Field/Demo/demo906/demo906.mes
B data/Script/Field/Demo/demo907/demo907.mes
B data/Script/Field/Demo/demo908/demo908.mes
B data/Script/Field/Demo/demo909/demo909.mes
B data/Script/Field/Demo/demo910/demo910.mes
B data/Script/Field/Demo/demo911/demo911.mes
B data/Script/Field/Demo/demo912/demo912.mes
B data/Script/Field/Demo/demo913/demo913.mes
B data/Script/Field/Demo/demo914/demo914.mes
B data/Script/Field/Demo/demo915/demo915.mes
B data/Script/Field/Demo/demo916/demo916.mes
B data/Script/Field/Demo/demo917/demo917.mes
B data/Script/Field/Demo/demo918/demo918.mes
B data/Script/Field/Demo/demo919/demo919.mes
B data/Script/Field/Demo/demo920/demo920.mes
B data/Script/Field/Demo/demo921/demo921.mes
B data/Script/Field/Demo/demo922/demo922.mes
B data/Script/Field/Demo/demo923/demo923.mes
B data/Script/Field/Demo/demo925/demo925.mes
B data/Script/Field/Demo/demo926/demo926.mes
B data/Script/Field/Demo/demo927/demo927.mes
B data/Script/Field/Demo/demo928/demo928.mes
B data/Script/Field/Demo/demo929/demo929.mes
B data/Script/Field/Demo/demo930/demo930.mes
B data/Script/Field/Demo/demo931/demo931.mes
B data/Script/Field/Demo/demo932/demo932.mes
B data/Script/Field/Demo/demo933/demo933.mes
B data/Script/Field/Demo/demo934/demo934.mes
B data/Script/Field/Demo/demo935/demo935.mes
B data/Script/Field/Demo/demo936/demo936.mes
B data/Script/Field/Demo/demo937/demo937.mes
B data/Script/Field/Demo/demo938/demo938.mes
B data/Script/Field/Demo/demo939/demo939.mes
B data/Script/Field/Demo/demo940/demo940.mes
B data/Script/Field/Demo/demo941/demo941.mes
B data/Script/Field/Demo/demo942/demo942.mes
B data/Script/Field/Demo/demo943/demo943.mes
B data/Script/Field/Demo/demo944/demo944.mes
B data/Script/Field/Demo/demo945/demo945.mes
B data/Script/Field/Demo/demo946/demo946.mes
B data/Script/Field/Demo/demo947/demo947.mes
B data/Script/Field/Demo/demo948/demo948.mes
B data/Script/Field/Demo/demo949/demo949.mes
B data/Script/Field/Demo/demo951/demo951.mes
B data/Script/Field/Demo/demo952/demo952.mes
B data/Script/Field/Demo/demo953/demo953.mes
B data/Script/Field/Demo/demo954/demo954.mes
B data/Script/Field/Demo/demo955/demo955.mes
B data/Script/Field/Demo/demo956/demo956.mes
B data/Script/Field/Demo/demo957/demo957.mes
B data/Script/Field/Demo/demo958/demo958.mes
B data/Script/Field/Demo/demo959/demo959.mes
B data/Script/Field/Demo/demo960/demo960.mes
B data/Script/Field/Demo/demo961/demo961.mes
B data/Script/Field/Demo/demo970/demo970.mes
B data/Script/Field/Demo/demo971/demo971.mes
B data/Script/Field/Demo/demo972/demo972.mes
B data/Script/Field/Demo/demo973/demo973.mes
B data/Script/Field/Demo/demo974/demo974.mes
B data/Script/Field/Demo/demo975/demo975.mes
B data/Script/Field/Demo/demo976/demo976.mes
B data/Script/Field/Demo/demo977/demo977.mes
B data/Script/Field/Demo/demo980/demo980.mes
B data/Script/Field/Demo/demo990/demo990.mes
B data/Script/Field/Demo/demo991/demo991.mes
B data/Script/Field/Demo/demo992/demo992.mes
B data/Script/Field/Demo/demo993/demo993.mes
U data/Script/Field/Event/A00_00/A00_00.bin
U data/Script/Field/Event/A00_00/A00_00.mes
U data/Script/Field/Event/A00_00/A00_00.nut
U data/Script/Field/Event/A00_00/A00_00_DISC.nut
U data/Script/Field/Event/A01_00/A01_00.mes
U data/Script/Field/Event/A01_01/A01_01.bin
U data/Script/Field/Event/A01_01/A01_01.mes
U data/Script/Field/Event/A01_01/A01_01.nut
U data/Script/Field/Event/A01_02/A01_02.mes
U data/Script/Field/Event/A02_00/A02_00.bin
U data/Script/Field/Event/A02_00/A02_00.mes
U data/Script/Field/Event/A02_00/A02_00.nut
U data/Script/Field/Event/A02_00/A02_00_DISC.nut
U data/Script/Field/Event/A03_00/A03_00.bin
U data/Script/Field/Event/A03_00/A03_00.mes
U data/Script/Field/Event/A03_00/A03_00.nut
U data/Script/Field/Event/A03_00/A03_00_DISC.nut
U data/Script/Field/Event/A03_01/A03_01.bin
U data/Script/Field/Event/A03_01/A03_01.mes
U data/Script/Field/Event/A03_01/A03_01.nut
U data/Script/Field/Event/A03_01/A03_01_DISC.nut
U data/Script/Field/Event/A04_00/A04_00.bin
U data/Script/Field/Event/A04_00/A04_00.mes
U data/Script/Field/Event/A04_00/A04_00.nut
U data/Script/Field/Event/C00_00/C00_00.bin
U data/Script/Field/Event/C00_00/C00_00.mes
U data/Script/Field/Event/C00_00/C00_00.nut
B data/Script/Field/Event/C00_01/C00_01.mes
U data/Script/Field/Event/C00_02/C00_02.bin
U data/Script/Field/Event/C00_02/C00_02.mes
U data/Script/Field/Event/C00_02/C00_02.nut
U data/Script/Field/Event/C00_03/C00_03.bin
U data/Script/Field/Event/C00_03/C00_03.mes
U data/Script/Field/Event/C00_03/C00_03.nut
U data/Script/Field/Event/D00_00/D00_00.bin
U data/Script/Field/Event/D00_00/D00_00.mes
U data/Script/Field/Event/D00_00/D00_00.nut
U data/Script/Field/Event/D01_00/D01_00.bin
U data/Script/Field/Event/D01_00/D01_00.mes
U data/Script/Field/Event/D01_00/D01_00.nut
U data/Script/Field/Event/D02_00/D02_00.bin
U data/Script/Field/Event/D02_00/D02_00.mes
U data/Script/Field/Event/D02_00/D02_00.nut
U data/Script/Field/Event/D02_01/D02_01.bin
U data/Script/Field/Event/D02_01/D02_01.mes
U data/Script/Field/Event/D02_01/D02_01.nut
U data/Script/Field/Event/D02_02/D02_02.bin
U data/Script/Field/Event/D02_02/D02_02.mes
U data/Script/Field/Event/D02_02/D02_02.nut
U data/Script/Field/Event/D02_03/D02_03.bin
U data/Script/Field/Event/D02_03/D02_03.mes
U data/Script/Field/Event/D02_03/D02_03.nut
B data/Script/Field/Event/D02_04/D02_04.mes
B data/Script/Field/Event/D02_05/D02_05.mes
B data/Script/Field/Event/D02_06/D02_06.mes
B data/Script/Field/Event/D02_07/D02_07.mes
U data/Script/Field/Event/D02_08/D02_08.bin
U data/Script/Field/Event/D02_08/D02_08.mes
U data/Script/Field/Event/D02_08/D02_08.nut
B data/Script/Field/Event/D02_09/D02_09.mes
B data/Script/Field/Event/D02_10/D02_10.mes
B data/Script/Field/Event/D02_11/D02_11.mes
U data/Script/Field/Event/D02_12/D02_12.bin
U data/Script/Field/Event/D02_12/D02_12.mes
U data/Script/Field/Event/D02_12/D02_12.nut
B data/Script/Field/Event/D02_13/D02_13.mes
U data/Script/Field/Event/D02_14/D02_14.bin
U data/Script/Field/Event/D02_14/D02_14.mes
U data/Script/Field/Event/D02_14/D02_14.nut
U data/Script/Field/Event/D02_15/D02_15.bin
U data/Script/Field/Event/D02_15/D02_15.mes
U data/Script/Field/Event/D02_15/D02_15.nut
U data/Script/Field/Event/D02_16/D02_16.bin
U data/Script/Field/Event/D02_16/D02_16.mes
U data/Script/Field/Event/D02_16/D02_16.nut
B data/Script/Field/Event/D02_17/D02_17.mes
B data/Script/Field/Event/D02_18/D02_18.mes
B data/Script/Field/Event/D02_19/D02_19.mes
B data/Script/Field/Event/D02_20/D02_20.mes
B data/Script/Field/Event/D02_21/D02_21.mes
B data/Script/Field/Event/D02_22/D02_22.mes
B data/Script/Field/Event/D02_23/D02_23.mes
B data/Script/Field/Event/D02_24/D02_24.mes
B data/Script/Field/Event/D02_25/D02_25.mes
B data/Script/Field/Event/D02_26/D02_26.mes
B data/Script/Field/Event/D02_27/D02_27.mes
B data/Script/Field/Event/D02_28/D02_28.mes
U data/Script/Field/Event/D02_29/D02_29.bin
U data/Script/Field/Event/D02_29/D02_29.mes
U data/Script/Field/Event/D02_29/D02_29.nut
B data/Script/Field/Event/D02_30/D02_30.mes
B data/Script/Field/Event/D02_31/D02_31.mes
B data/Script/Field/Event/D02_32/D02_32.mes
B data/Script/Field/Event/D02_33/D02_33.mes
B data/Script/Field/Event/D02_34/D02_34.mes
U data/Script/Field/Event/D02_35/D02_35.bin
U data/Script/Field/Event/D02_35/D02_35.mes
U data/Script/Field/Event/D02_35/D02_35.nut
U data/Script/Field/Event/D02_36/D02_36.bin
U data/Script/Field/Event/D02_36/D02_36.mes
U data/Script/Field/Event/D02_36/D02_36.nut
U data/Script/Field/Event/E00_00/E00_00.bin
U data/Script/Field/Event/E00_00/E00_00.mes
U data/Script/Field/Event/E00_00/E00_00.nut
U data/Script/Field/Event/E00_01/E00_01.bin
U data/Script/Field/Event/E00_01/E00_01.mes
U data/Script/Field/Event/E00_01/E00_01.nut
U data/Script/Field/Event/EventCommon.mes
U data/Script/Field/Event/G00_00/G00_00.bin
U data/Script/Field/Event/G00_00/G00_00.mes
U data/Script/Field/Event/G00_00/G00_00.nut
U data/Script/Field/Event/G00_00/G00_00_DISC.nut
U data/Script/Field/Event/G01_00/G01_00.bin
U data/Script/Field/Event/G01_00/G01_00.mes
U data/Script/Field/Event/G01_00/G01_00.nut
U data/Script/Field/Event/G02_00/G02_00.bin
U data/Script/Field/Event/G02_00/G02_00.mes
U data/Script/Field/Event/G02_00/G02_00.nut
U data/Script/Field/Event/G02_00/G02_00_DISC.nut
U data/Script/Field/Event/G02_01/G02_01.bin
U data/Script/Field/Event/G02_01/G02_01.mes
U data/Script/Field/Event/G02_01/G02_01.nut
U data/Script/Field/Event/G02_01/G02_01_DISC.nut
U data/Script/Field/Event/G03_00/G03_00.bin
U data/Script/Field/Event/G03_00/G03_00.mes
U data/Script/Field/Event/G03_00/G03_00.nut
U data/Script/Field/Event/H00_00/H00_00.bin
U data/Script/Field/Event/H00_00/H00_00.mes
U data/Script/Field/Event/H00_00/H00_00.nut
U data/Script/Field/Event/H00_00/H00_00_DISC.nut
U data/Script/Field/Event/H01_00/H01_00.bin
U data/Script/Field/Event/H01_00/H01_00.mes
U data/Script/Field/Event/H01_00/H01_00.nut
U data/Script/Field/Event/H02_00/H02_00.bin
U data/Script/Field/Event/H02_00/H02_00.mes
U data/Script/Field/Event/H02_00/H02_00.nut
U data/Script/Field/Event/H03_00/H03_00.bin
U data/Script/Field/Event/H03_00/H03_00.mes
U data/Script/Field/Event/H03_00/H03_00.nut
U data/Script/Field/Event/I00_00/I00_00.mes
U data/Script/Field/Event/I01_00/I01_00.mes
B data/Script/Field/Event/I01_01/I01_01.mes
B data/Script/Field/Event/I02_00/I02_00.mes
U data/Script/Field/Event/I02_02/I02_02.bin
U data/Script/Field/Event/I02_02/I02_02.mes
U data/Script/Field/Event/I02_02/I02_02.nut
U data/Script/Field/Event/I02_02/I02_02_DISC.nut
U data/Script/Field/Event/I03_00/I03_00.bin
U data/Script/Field/Event/I03_00/I03_00.mes
U data/Script/Field/Event/I03_00/I03_00.nut
U data/Script/Field/Event/L00_00/L00_00.bin
U data/Script/Field/Event/L00_00/L00_00.mes
U data/Script/Field/Event/L00_00/L00_00.nut
U data/Script/Field/Event/O00_02/O00_02.bin
U data/Script/Field/Event/O00_02/O00_02.mes
U data/Script/Field/Event/O00_02/O00_02.nut
U data/Script/Field/Event/O00_03/O00_03.bin
U data/Script/Field/Event/O00_03/O00_03.mes
U data/Script/Field/Event/O00_03/O00_03.nut
U data/Script/Field/Event/O00_10/O00_10.bin
U data/Script/Field/Event/O00_10/O00_10.mes
U data/Script/Field/Event/O00_10/O00_10.nut
U data/Script/Field/Event/O00_11/O00_11.bin
U data/Script/Field/Event/O00_11/O00_11.mes
U data/Script/Field/Event/O00_11/O00_11.nut
U data/Script/Field/Event/O00_12/O00_12.bin
U data/Script/Field/Event/O00_12/O00_12.mes
U data/Script/Field/Event/O00_12/O00_12.nut
U data/Script/Field/Event/O01_00/O01_00.bin
U data/Script/Field/Event/O01_00/O01_00.mes
U data/Script/Field/Event/O01_00/O01_00.nut
U data/Script/Field/Event/O04_00/O04_00.bin
U data/Script/Field/Event/O04_00/O04_00.mes
U data/Script/Field/Event/O04_00/O04_00_DISC.nut
U data/Script/Field/Event/S00_00/S00_00.bin
U data/Script/Field/Event/S00_00/S00_00.mes
U data/Script/Field/Event/S00_00/S00_00.nut
U data/Script/Field/Event/S00_00/S00_00_DISC.nut
U data/Script/Field/Event/S01_00/S01_00.bin
U data/Script/Field/Event/S01_00/S01_00.mes
U data/Script/Field/Event/S01_00/S01_00.nut
U data/Script/Field/Event/S02_00/S02_00.bin
U data/Script/Field/Event/S02_00/S02_00.mes
U data/Script/Field/Event/S02_00/S02_00.nut
U data/Script/Field/Event/S02_00/S02_00_DISC.nut
U data/Script/Field/Event/S02_01/S02_01.bin
U data/Script/Field/Event/S02_01/S02_01.mes
U data/Script/Field/Event/S02_01/S02_01.nut
U data/Script/Field/Event/S02_01/S02_01_DISC.nut
U data/Script/Field/Event/S02_02/S02_02.bin
U data/Script/Field/Event/S02_02/S02_02.mes
U data/Script/Field/Event/S02_02/S02_02.nut
U data/Script/Field/Event/S02_02/S02_02_DISC.nut
U data/Script/Field/Event/S02_03/S02_03.bin
U data/Script/Field/Event/S02_03/S02_03.mes
U data/Script/Field/Event/S02_03/S02_03.nut
U data/Script/Field/Event/S02_03/S02_03_DISC.nut
U data/Script/Field/Event/S02_04/S02_04.bin
U data/Script/Field/Event/S02_04/S02_04.mes
U data/Script/Field/Event/S02_04/S02_04.nut
U data/Script/Field/Event/S02_04/S02_04_DISC.nut
U data/Script/Field/Event/S03_00/S03_00.bin
U data/Script/Field/Event/S03_00/S03_00.mes
U data/Script/Field/Event/S03_00/S03_00.nut
B data/Script/Field/Event/T00_00/T00_00.mes
U data/Script/Field/Event/T03_00/T03_00.bin
U data/Script/Field/Event/T03_00/T03_00.mes
U data/Script/Field/Event/T03_00/T03_00.nut
B data/Script/Field/Event/T05_00/T05_00.mes
U data/Script/Field/Event/T06_00/T06_00.bin
U data/Script/Field/Event/T06_00/T06_00.mes
U data/Script/Field/Event/T06_00/T06_00.nut
U data/Script/Field/Event/U00_00/U00_00.bin
U data/Script/Field/Event/U00_00/U00_00.mes
U data/Script/Field/Event/U00_00/U00_00.nut
U data/Script/Field/Event/V00_00/V00_00.bin
U data/Script/Field/Event/V00_00/V00_00.mes
U data/Script/Field/Event/V00_00/V00_00.nut
U data/Script/Field/Event/V00_00/V00_00_DISC.nut
U data/Script/Field/Event/V01_00/V01_00.bin
U data/Script/Field/Event/V01_00/V01_00.mes
U data/Script/Field/Event/V01_00/V01_00.nut
U data/Script/Field/Event/V02_00/V02_00.bin
U data/Script/Field/Event/V02_00/V02_00.mes
U data/Script/Field/Event/V02_00/V02_00.nut
U data/Script/Field/Event/V02_00/V02_00_DISC.nut
U data/Script/Field/Event/V02_01/V02_01.bin
U data/Script/Field/Event/V02_01/V02_01.mes
U data/Script/Field/Event/V02_01/V02_01.nut
U data/Script/Field/Event/V03_00/V03_00.bin
U data/Script/Field/Event/V03_00/V03_00.mes
U data/Script/Field/Event/V03_00/V03_00.nut
U data/Script/Field/Event/W00_00/W00_00.bin
U data/Script/Field/Event/W00_00/W00_00.mes
U data/Script/Field/Event/W00_00/W00_00.nut
U data/Script/Field/Event/Z00_00/Z00_00.bin
U data/Script/Field/Event/Z00_00/Z00_00.mes
U data/Script/Field/Event/Z00_00/Z00_00.nut
U data/Script/Field/Event/Z01_00/Z01_00.mes
U data/Script/Field/Event/Z02_00/Z02_00.bin
U data/Script/Field/Event/Z02_00/Z02_00.mes
U data/Script/Field/Event/Z02_00/Z02_00.nut
U data/Script/Field/Event/Z02_01/Z02_01.bin
U data/Script/Field/Event/Z02_01/Z02_01.mes
U data/Script/Field/Event/Z02_01/Z02_01.nut
U data/Script/Field/Event/Z02_02/Z02_02.bin
U data/Script/Field/Event/Z02_02/Z02_02.mes
U data/Script/Field/Event/Z02_02/Z02_02.nut
U data/Script/Field/Event/Z02_03/Z02_03.bin
U data/Script/Field/Event/Z02_03/Z02_03.mes
U data/Script/Field/Event/Z02_03/Z02_03.nut
U data/Script/Field/Event/Z02_04/Z02_04.bin
U data/Script/Field/Event/Z02_04/Z02_04.mes
U data/Script/Field/Event/Z02_04/Z02_04.nut
U data/Script/Field/Event/Z02_05/Z02_05.bin
U data/Script/Field/Event/Z02_05/Z02_05.mes
U data/Script/Field/Event/Z02_05/Z02_05.nut
U data/Script/Field/Event/Z02_06/Z02_06.bin
U data/Script/Field/Event/Z02_06/Z02_06.mes
U data/Script/Field/Event/Z02_06/Z02_06.nut
B data/Script/Field/Event/Z02_07/Z02_07.mes
B data/Script/Field/Event/Z02_08/Z02_08.mes
U data/Script/Field/Event/Z02_09/Z02_09.bin
U data/Script/Field/Event/Z02_09/Z02_09.mes
U data/Script/Field/Event/Z02_09/Z02_09.nut
U data/Script/Field/Event/Z04_00/Z04_00.bin
U data/Script/Field/Event/Z04_00/Z04_00.mes
U data/Script/Field/Event/Z04_00/Z04_00.nut
U data/Script/Field/Event/Z04_01/Z04_01.bin
U data/Script/Field/Event/Z04_01/Z04_01.mes
U data/Script/Field/Event/Z04_01/Z04_01.nut
U data/Script/Field/Event/Z04_02/Z04_02.bin
U data/Script/Field/Event/Z04_02/Z04_02.mes
U data/Script/Field/Event/Z04_02/Z04_02.nut
U data/Script/Field/Event/Z04_03/Z04_03.bin
U data/Script/Field/Event/Z04_03/Z04_03.mes
U data/Script/Field/Event/Z04_03/Z04_03.nut
B data/Script/Field/Event/Z99_00/Z99_00.mes
'@

# Written to run on Windows PowerShell 2.0 (Windows 7) and later: no -shl, no Get-FileHash,
# no $PSScriptRoot, no generic collections, no public Dispose() on hash objects, no Rename-Item -LiteralPath.
$Here = $null
if ($MyInvocation.MyCommand.Path) { $Here = Split-Path -Parent $MyInvocation.MyCommand.Path }
if (-not $Here) { $Here = (Get-Location).ProviderPath }

function Stop-Script {
    param([int]$Code, [string]$Message)
    if ($Message) {
        Write-Host ""
        Write-Host $Message
    }
    if (-not $NoPause) { [void](Read-Host "Press Enter to close") }
    exit $Code
}

function Get-FullPath {
    param([string]$P)
    return $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($P)
}

function Find-Input {
    param([string]$Given, [string]$Name, [string]$What)
    $p = $Given
    if (-not $p) {
        $p = Join-Path $Here $Name
        if (-not (Test-Path -LiteralPath $p)) {
            $p = Read-Host "Drag your patched English $What CIA ($Name) into this window, then press Enter"
        }
    }
    $p = ([string]$p).Trim().Trim('"').Trim("'")
    if (-not $p) { Stop-Script 1 "No $What CIA given." }
    $p = Get-FullPath $p
    if (-not (Test-Path -LiteralPath $p -PathType Leaf)) { Stop-Script 1 "File not found: $p" }
    return $p
}

function Get-FileSha {
    param([string]$P)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $fs = [System.IO.File]::OpenRead($P)
    try { $d = $sha.ComputeHash($fs) } finally { $fs.Close(); $sha.Clear() }
    return [BitConverter]::ToString($d).Replace('-', '').ToLower()
}

function Get-BytesSha {
    param([byte[]]$Bytes)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    try { $d = $sha.ComputeHash($Bytes) } finally { $sha.Clear() }
    return [BitConverter]::ToString($d).Replace('-', '').ToLower()
}

function Read-Bytes {
    param([System.IO.FileStream]$S, [long]$Off, [long]$Count)
    $buf = New-Object byte[] ([int]$Count)
    [void]$S.Seek($Off, [System.IO.SeekOrigin]::Begin)
    $got = 0
    while ($got -lt $Count) {
        $n = $S.Read($buf, $got, [int]($Count - $got))
        if ($n -le 0) { throw "Unexpected end of file in $($S.Name)" }
        $got += $n
    }
    return , $buf
}

function Get-A64 {
    param([long]$X)
    return [long]([Math]::Floor(($X + 63) / 64) * 64)
}

# Returns a table: path -> (file offset, length) for every file in content 0's RomFS
function Get-RomFsIndex {
    param([System.IO.FileStream]$S)
    $h = Read-Bytes $S 0 0x20
    $content = (Get-A64 ([BitConverter]::ToUInt32($h, 0))) + (Get-A64 ([BitConverter]::ToUInt32($h, 8))) +
        (Get-A64 ([BitConverter]::ToUInt32($h, 12))) + (Get-A64 ([BitConverter]::ToUInt32($h, 16)))
    $ncch = Read-Bytes $S $content 0x200
    if ([System.Text.Encoding]::ASCII.GetString($ncch, 0x100, 4) -ne 'NCCH') { throw "No NCCH found in $($S.Name)" }
    $romfs = $content + [long][BitConverter]::ToUInt32($ncch, 0x1B0) * 512
    $ivfc = Read-Bytes $S $romfs 0x60
    if ([System.Text.Encoding]::ASCII.GetString($ivfc, 0, 4) -ne 'IVFC') { throw "No RomFS found in $($S.Name)" }
    $master = [BitConverter]::ToUInt32($ivfc, 8)
    $block = [long]1
    for ($i = [BitConverter]::ToInt32($ivfc, 0x4C); $i -gt 0; $i--) { $block = $block * 2 }
    $l3 = $romfs + [long]([Math]::Floor((0x60 + $master + $block - 1) / $block) * $block)
    $hdr = Read-Bytes $S $l3 0x28
    if ([BitConverter]::ToUInt32($hdr, 0) -ne 0x28) { throw "Unexpected RomFS layout in $($S.Name)" }
    $dirs = Read-Bytes $S ($l3 + [BitConverter]::ToUInt32($hdr, 0x0C)) ([BitConverter]::ToUInt32($hdr, 0x10))
    $files = Read-Bytes $S ($l3 + [BitConverter]::ToUInt32($hdr, 0x1C)) ([BitConverter]::ToUInt32($hdr, 0x20))
    $data = $l3 + [BitConverter]::ToUInt32($hdr, 0x24)

    $utf16 = [System.Text.Encoding]::Unicode
    $index = New-Object System.Collections.Hashtable -ArgumentList ([System.StringComparer]::Ordinal)
    $stack = New-Object System.Collections.Stack
    $stack.Push(@([long]0, ''))
    $none = [BitConverter]::ToUInt32([byte[]](255, 255, 255, 255), 0)
    while ($stack.Count -gt 0) {
        $item = $stack.Pop()
        $p = [int]$item[0]
        $prefix = [string]$item[1]
        $f = [BitConverter]::ToUInt32($dirs, $p + 0x0C)
        while ($f -ne $none) {
            $q = [int]$f
            $name = $utf16.GetString($files, $q + 0x20, [BitConverter]::ToInt32($files, $q + 0x1C))
            $index[$prefix + $name] = [long[]]@(($data + [BitConverter]::ToInt64($files, $q + 0x08)), [BitConverter]::ToInt64($files, $q + 0x10))
            $f = [BitConverter]::ToUInt32($files, $q + 0x04)
        }
        $c = [BitConverter]::ToUInt32($dirs, $p + 0x08)
        while ($c -ne $none) {
            $r = [int]$c
            $name = $utf16.GetString($dirs, $r + 0x18, [BitConverter]::ToInt32($dirs, $r + 0x14))
            $stack.Push(@([long]$r, ($prefix + $name + '/')))
            $c = [BitConverter]::ToUInt32($dirs, $r + 0x04)
        }
    }
    return , $index
}

$Created = $null
try {
    Write-Host "DQMJ3P Luma folder builder (v2.25)"
    $Base = Find-Input $Base $BaseName 'base'
    $Update = Find-Input $Update $UpdName 'update'
    if (-not $Out) { $Out = Join-Path $Here 'DQMJ3P_luma' }
    $Out = Get-FullPath $Out.Trim().Trim('"').Trim("'")
    if (Test-Path -LiteralPath $Out -PathType Leaf) { Stop-Script 1 "$Out is a file. The output has to be a folder." }
    $LumaDir = Join-Path $Out 'luma'
    if (Test-Path -LiteralPath $LumaDir) { Stop-Script 1 "$LumaDir already exists, and this script never writes into an existing luma folder. Choose a new, empty output folder. If it is left over from an earlier run, rename the DQMJ3P_luma folder and run this again." }
    if ($Out.Length -gt 150) { Stop-Script 1 "The output folder path is too long. Move this script and the CIAs somewhere shorter, such as C:\dqm." }

    Write-Host "Checking the base CIA (1.6 GB, this can take a minute)..."
    $len = (Get-Item -LiteralPath $Base).Length
    if ($len -ne $BaseSize) { Stop-Script 1 ("Wrong base file: it is {0:N0} bytes, the patched English base CIA is {1:N0}." -f $len, $BaseSize) }
    $sha = Get-FileSha $Base
    if ($OldBaseSha -contains $sha) { Stop-Script 1 "That is an older base (v2.21 to v2.24). Patch the base again with v2.25, then use that CIA here." }
    if ($sha -ne $BaseSha) { Stop-Script 1 "Wrong base file: SHA-256 does not match the v2.25 base CIA. Patch it again from your decrypted cartridge dump." }
    Write-Host "Checking the update CIA..."
    $len = (Get-Item -LiteralPath $Update).Length
    if ($len -ne $UpdSize) { Stop-Script 1 ("Wrong update file: it is {0:N0} bytes, the patched v2.25 update CIA is {1:N0}. If it is from an older version, patch the update again with v2.25." -f $len, $UpdSize) }
    $sha = Get-FileSha $Update
    if ($OldUpdSha -contains $sha) { Stop-Script 1 "That is an older update (v2.21 to v2.24). Patch the update again with v2.25, install it, then use that CIA here." }
    if ($sha -ne $UpdSha) { Stop-Script 1 "Wrong update file: SHA-256 does not match the v2.25 update CIA." }

    $ips = [Convert]::FromBase64String($IpsBase64)
    if ((Get-BytesSha $ips) -ne $IpsSha) { Stop-Script 1 "This script is damaged (code patch check failed). Download it again." }
    $wanted = @($List -split "`n" | ForEach-Object { $_.Trim() } | Where-Object { $_ })
    if ($wanted.Count -ne $FileCount) { Stop-Script 1 "This script is damaged (file list is incomplete). Download it again." }

    $title = Join-Path $LumaDir "titles\$TitleId"
    $romfsOut = Join-Path $title 'romfs'
    $Created = $LumaDir
    [void][System.IO.Directory]::CreateDirectory($romfsOut)

    $streams = @{}
    $index = @{}
    $manifest = New-Object System.Text.StringBuilder
    try {
        Write-Host "Reading the file tables..."
        $streams['B'] = [System.IO.File]::OpenRead($Base)
        $streams['U'] = [System.IO.File]::OpenRead($Update)
        foreach ($k in 'B', 'U') { $index[$k] = Get-RomFsIndex $streams[$k] }

        Write-Host "Copying $FileCount files..."
        foreach ($line in $wanted) {
            $src = $line.Substring(0, 1)
            $path = $line.Substring(2)
            if (-not $index[$src].ContainsKey($path)) { throw "Missing from the CIA: $path" }
            $where = $index[$src][$path]
            $bytes = Read-Bytes $streams[$src] $where[0] $where[1]
            $dest = Join-Path $romfsOut $path.Replace('/', '\')
            [void][System.IO.Directory]::CreateDirectory([System.IO.Path]::GetDirectoryName($dest))
            [System.IO.File]::WriteAllBytes($dest, $bytes)
            # hash what landed on disk, not what was meant to
            $back = [System.IO.File]::ReadAllBytes($dest)
            [void]$manifest.Append((Get-BytesSha $back) + '  ' + $path + "`n")
        }
    } finally {
        foreach ($s in $streams.Values) { $s.Close() }
    }

    $ipsPath = Join-Path $title 'code.ips'
    [System.IO.File]::WriteAllBytes($ipsPath, $ips)
    if ((Get-BytesSha ([System.IO.File]::ReadAllBytes($ipsPath))) -ne $IpsSha) { throw "code.ips did not write correctly." }

    $got = Get-BytesSha ([System.Text.Encoding]::ASCII.GetBytes($manifest.ToString()))
    if ($got -ne $ManifestSha) { throw "The copied files do not match the tested set. Do not use this folder." }

    Write-Host ""
    Write-Host "DONE: $FileCount files and code.ips, all checked."
    Write-Host "Copy the 'luma' folder inside"
    Write-Host "  $Out"
    Write-Host "to the root of your SD card (merge it with the luma folder already there)."
    Stop-Script 0
} catch {
    $msg = "ERROR: " + $_.Exception.Message
    # a half-built folder must not look like a finished one
    if ($Created -and (Test-Path -LiteralPath $Created)) {
        $bad = 'luma_FAILED_' + (Get-Date -Format 'yyyyMMdd_HHmmss')
        try {
            [System.IO.Directory]::Move($Created, (Join-Path (Split-Path -Parent $Created) $bad))
            $msg += "`nThe unfinished folder was renamed to $bad. Do not copy it to the SD card."
        } catch {
            $msg += "`nDo not copy $Created to the SD card. It is unfinished: delete it."
        }
    }
    Stop-Script 1 $msg
}
