"""Generates lib/shared/icons.dart from Phosphor glyphs.

Run once after changing MAPPING:

    python tool/icons/generate_app_icons.py <path to phosphor_flutter 2.1.0>
    dart format lib/shared/icons.dart

The fonts live in assets/fonts/phosphor/. The codepoints are read from the
phosphor_flutter sources, whose Dart code itself no longer compiles on
current Flutter (IconData became final), so only its tables are used here.
Entries of AppIcons that nothing in lib/ references are dropped.
"""
import os
import re
import subprocess
import sys

# AppIcons name -> Phosphor glyph. A "fill:" prefix draws the filled style.
MAPPING = {
    'bestands': 'usersThree',
    'bestandActive': 'checkCircle',
    'bestandJoin': 'signIn',
    'bestandLeave': 'signOut',
    'bestandMember': 'user',
    'bestandMemberRemove': 'userMinus',
    'bestandInvite': 'userPlus',
    'breedingPairStatusPaused': 'pause',
    'breedingPairStatusFinished': 'stop',
    'breedingPairStatusActive': 'play',
    'breedingPairTabOverview': 'info',
    'breedingPairTabBroods': 'egg',
    'broodStatusInactive': 'pauseCircle',
    'broodStatusActive': 'playCircle',
    'broodStatusCompleted': 'checkCircle',
    'eggStatusLaid': 'egg',
    'eggStatusFertilized': 'checkCircle',
    'eggStatusUnfertilized': 'xCircle',
    'eggStatusDead': 'heartBreak',
    'eggStatusHatched': 'eggCrack',
    'eggStatusFledged': 'feather',
    'eggStatusInStock': 'package',
    'eggStatusUnknown': 'question',
    'birdTabsGeneral': 'identificationCard',
    'birdTabsBreeding': 'treeStructure',
    'birdTabsStatusAndLifeCycle': 'pulse',
    'birdTabsPurchaseAndSale': 'money',
    'birdSectionParent': 'usersThree',
    'birdSectionBreeder': 'user',
    'birdSectionChildren': 'baby',
    'birdSectionIdentification': 'identificationCard',
    'birdSectionKeeping': 'info',
    'birdSectionNotes': 'notepad',
    'birdSectionPurchase': 'shoppingBag',
    'birdSectionSale': 'tag',
    'birdSectionSaleStatus': 'chartLineUp',
    'birdSectionHealth': 'heartbeat',
    'birdSectionLifeStage': 'hourglassMedium',
    'birdAvatar': 'bird',
    'compare': 'columns',
    'breedingPlanner': 'kanban',
    'financesTabIncome': 'arrowCircleUp',
    'financesTabExpense': 'arrowCircleDown',
    'financesTabStats': 'chartBar',
    'contactSectionPersonal': 'user',
    'contactSectionBreederInformation': 'bird',
    'contactSectionContactInformation': 'at',
    'contactSectionAddress': 'mapPin',
    'lifeStageDeceased': 'cross',
    'sexMale': 'genderMale',
    'sexFemale': 'genderFemale',
    'sexUnknown': 'question',
    'firstname': 'user',
    'lastname': 'identificationBadge',
    'breederNumber': 'hash',
    'phone': 'phone',
    'email': 'envelopeSimple',
    'password': 'lock',
    'visibilityOn': 'eye',
    'visibilityOff': 'eyeSlash',
    'website': 'globe',
    'address': 'mapPinLine',
    'postalCode': 'mailbox',
    'city': 'buildings',
    'country': 'globeHemisphereWest',
    'firstName': 'user',
    'lastName': 'user',
    'signIn': 'signIn',
    'password': 'lockKey',
    'signOut': 'signOut',
    'signUp': 'userPlus',
    'save': 'floppyDisk',
    'delete': 'trash',
    'add': 'plus',
    'duplicate': 'copy',
    'edit': 'pencilSimple',
    'editOutlined': 'pencilSimple',
    'birdMove': 'arrowsLeftRight',
    'unknown': 'question',
    'originOther': 'dotsThree',
    'close': 'x',
    'open': 'arrowSquareOut',
    'accept': 'check',
    'status': 'flag',
    'more': 'dotsThreeVertical',
    'clear': 'x',
    'expand': 'caretDown',
    'search': 'magnifyingGlass',
    'searchOff': 'magnifyingGlassMinus',
    'filter': 'funnelSimple',
    'notes': 'notepad',
    'amount': 'coins',
    'egg': 'egg',
    'hatched': 'eggCrack',
    'fledged': 'feather',
    'cage': 'houseLine',
    'sell': 'tag',
    'sold': 'checkCircle',
    'buy': 'shoppingBag',
    'date': 'calendarBlank',
    'ringNumber': 'circleDashed',
    'color': 'palette',
    'species': 'dna',
    'separator': 'fill:circle',
    'income': 'arrowUpRight',
    'expense': 'arrowDownLeft',
    'chevronRight': 'caretRight',
    'chevronLeft': 'caretLeft',
    'arrowForward': 'arrowRight',
    'currentBrood': 'egg',
    'menu': 'list',
    'menuBirds': 'bird',
    'menuContacts': 'addressBook',
    'menuBreedings': 'egg',
    'menuFinances': 'wallet',
    'menuResources': 'folderSimple',
    'menuCsvImport': 'fileArrowUp',
    'menuAccount': 'userCircle',
    'menuHome': 'house',
    'menuMore': 'squaresFour',
    'hatchExpected': 'eggCrack',
    'forSale': 'tag',
    'menuCages': 'houseLine',
    'menuColors': 'palette',
    'menuSpecies': 'dna',
    'menuCategories': 'stack',
    'lightMode': 'sun',
    'darkMode': 'moon',
    'systemMode': 'circleHalf',
    'snackWarning': 'warning',
    'snackError': 'warningCircle',
    'snackInfo': 'info',
    'snackSuccess': 'checkCircle',
    'accountBalanceWalletOutlined': 'wallet',
    'accountCircleOutlined': 'userCircle',
    'arrowBack': 'arrowLeft',
    'backup': 'cloudArrowUp',
    'pedigree': 'treeStructure',
    'depth': 'stack',
    'zoomIn': 'magnifyingGlassPlus',
    'zoomOut': 'magnifyingGlassMinus',
    'fitScreen': 'cornersOut',
    'centerHere': 'crosshair',
    'notOwned': 'userMinus',
    'swipe': 'handSwipeRight',
    'brokenImageOutlined': 'imageBroken',
    'check': 'check',
    'checkCircle': 'checkCircle',
    'circle': 'fill:circle',
    'cleaningServicesOutlined': 'broom',
    'cloud': 'cloud',
    'cloudDone': 'cloudCheck',
    'cloudOff': 'cloudSlash',
    'planUsage': 'bird',
    'merge': 'gitMerge',
    'cloudSync': 'arrowsClockwise',
    'folder': 'folder',
    'folderOpen': 'folderOpen',
    'help': 'question',
    'expandMore': 'caretDown',
    'radioChecked': 'radioButton',
    'radioUnchecked': 'circle',
    'colorize': 'eyedropper',
    'contacts': 'addressBook',
    'cageBreedingBox': 'house',
    'deleteOutline': 'trash',
    'description': 'fileText',
    'diversity3Outlined': 'usersThree',
    'download': 'downloadSimple',
    'browserTabs': 'browsers',
    'resetData': 'arrowCounterClockwise',
    'errorIcon': 'warningCircle',
    'export': 'uploadSimple',
    'exportCsv': 'table',
    'letterhead': 'article',
    'navigationRail': 'sidebarSimple',
    'layoutLogoLeft': 'sidebarSimple',
    'layoutCentered': 'textAlignCenter',
    'layoutAddressLeft': 'layout',
    'errorOutline': 'warningCircle',
    'eventOutlined': 'calendarDots',
    'fileOpen': 'file',
    'filterAltOff': 'funnelX',
    'fingerprint': 'fingerprint',
    'flutterDash': 'bird',
    'cageAviary': 'gridNine',
    'groupsOutlined': 'users',
    'hubOutlined': 'graph',
    'imageOutlined': 'image',
    'camera': 'camera',
    'gallery': 'images',
    'dragHandle': 'dotsSixVertical',
    'addAPhoto': 'cameraPlus',
    'star': 'fill:star',
    'starBorder': 'star',
    'photoLibraryOutlined': 'images',
    'importExport': 'arrowsDownUp',
    'info': 'info',
    'infoOutline': 'info',
    'iosShare': 'export',
    'labelOutline': 'tag',
    'lightbulbOutline': 'lightbulb',
    'list': 'list',
    'currency': 'money',
    'language': 'translate',
    'localShippingOutlined': 'truck',
    'locationOnOutlined': 'mapPin',
    'cageQuarantine': 'firstAidKit',
    'paletteOutlined': 'palette',
    'peopleOutline': 'users',
    'pets': 'bird',
    'phoneAndroid': 'deviceMobile',
    'receiptLongOutlined': 'receipt',
    'redeemOutlined': 'gift',
    'refresh': 'arrowClockwise',
    'removeIcon': 'minus',
    'restaurantOutlined': 'forkKnife',
    'restore': 'clockCounterClockwise',
    'scheduleOutlined': 'clock',
    'scienceOutlined': 'flask',
    'sellOutlined': 'tag',
    'shelves': 'books',
    'showChart': 'chartLine',
    'storage': 'database',
    'storefrontOutlined': 'storefront',
    'tag': 'hash',
    'today': 'calendarCheck',
    'trendingDown': 'trendDown',
    'trendingUp': 'trendUp',
    'upload': 'uploadSimple',
    'uploadFile': 'fileArrowUp',
    'warning': 'warning',
    'workspacePremiumOutlined': 'medal',
    'arrowUp': 'arrowUp',
    'arrowDown': 'arrowDown',
    'sort': 'sortAscending',
    'history': 'clockCounterClockwise',
    'calendarToday': 'calendar',
    'stats': 'chartBar',
    'reminders': 'bell',
    'reminderCandling': 'flashlight',
    'health': 'heartbeat',
    'healthWeight': 'scales',
    'healthMedication': 'pill',
    'healthVaccination': 'syringe',
    'healthIllness': 'thermometer',
    'healthCare': 'sparkle',
    'menuPassportImport': 'package',
    'menuTrash': 'trash',
    'menuDashboard': 'chartLineUp',
    'printCageCards': 'printer',
    'passportHandOver': 'identificationCard',
    'transfers': 'arrowsLeftRight',
    'transferAccept': 'package',
    'copyCode': 'copy',
    'share': 'export',
    'birdExternal': 'package',
    'onlineAccount': 'userCircle',
    'viewTable': 'table',
    'qrScan': 'qrCode',
    'contactCode': 'qrCode',
    'contactLinked': 'linkSimple',
    'contactUnlink': 'linkBreak',
}

# Navigation destinations get a two-layer glyph when selected.
DUOTONE = {
    'menuHomeSelected': 'house',
    'menuBirdsSelected': 'bird',
    'menuBreedingsSelected': 'egg',
    'menuFinancesSelected': 'wallet',
    'menuDashboardSelected': 'chartLineUp',
    'menuContactsSelected': 'addressBook',
    'menuMasterDataSelected': 'stack',
    'menuPassportImportSelected': 'package',
    'menuTrashSelected': 'trash',
    'menuAccountSelected': 'userCircle',
    'menuMoreSelected': 'squaresFour',
}

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(
    __file__))))
TARGET = os.path.join(ROOT, 'lib', 'shared', 'icons.dart')


def table(src, style):
    path = os.path.join(src, 'lib', 'src', f'phosphor_icons_{style}.dart')
    text = open(path, encoding='utf-8').read()
    return {m.group(1): int(m.group(2), 16) for m in re.finditer(
        r'static const (\w+) = Phosphor\w*IconData\(\s*(0x[0-9a-f]+)', text)}


def used_names():
    out = subprocess.run(
        ['git', 'grep', '-ohE', r'AppIcons\.[a-zA-Z0-9]+', '--', 'lib'],
        cwd=ROOT, capture_output=True, text=True, check=True).stdout
    return {line.split('.', 1)[1] for line in out.split()}


def glyph_name(glyph):
    return glyph.split(':')[-1]


def field(glyph):
    style, name = glyph.split(':') if ':' in glyph else ('regular', glyph)
    prefix = '_PhosphorFill' if style == 'fill' else '_Phosphor'
    return f'{prefix}.{name}'


def main(src):
    regular, fill, duotone = (table(src, s)
                              for s in ('regular', 'fill', 'duotone'))
    used = used_names()
    entries = {k: v for k, v in MAPPING.items() if k in used}
    missing = sorted(used - entries.keys() - DUOTONE.keys())
    if missing:
        sys.exit(f'No mapping for: {missing}')
    plain = sorted({glyph_name(g) for g in entries.values()
                    if not g.startswith('fill:')})
    filled = sorted({glyph_name(g) for g in entries.values()
                     if g.startswith('fill:')})
    lines = [
        '// GENERATED by tool/icons/generate_app_icons.py. Do not edit by hand.',
        "import 'package:flutter/widgets.dart';",
        '',
        '/// The app\'s icons, drawn from the Phosphor set (MIT) in',
        '/// assets/fonts/phosphor/.',
        '///',
        '/// Widgets use these semantic names and never a glyph directly, so a',
        '/// glyph can be swapped here without touching feature code.',
        'abstract final class AppIcons {',
    ]
    for name, glyph in entries.items():
        lines.append(f'  static const IconData {name} = {field(glyph)};')
    lines.append('')
    lines.append('  // Selected navigation destinations, see DuotoneIcon.')
    for name, glyph in DUOTONE.items():
        # The duotone table names the outline; its fill sits one below.
        code = duotone[glyph]
        lines.append(f'  static const DuotoneIconData {name} = (')
        lines.append(
            f'    fill: IconData(0x{code - 1:x}, fontFamily: _duotone),')
        lines.append(f'    outline: IconData(0x{code:x}, fontFamily: _duotone),')
        lines.append('  );')
    lines += [
        '',
        "  static const _duotone = 'PhosphorDuotone';",
        '}',
        '',
        '/// A two-layer Phosphor glyph: a tinted `fill` behind an `outline`.',
        'typedef DuotoneIconData = ({IconData fill, IconData outline});',
        '',
        'abstract final class _Phosphor {',
    ]
    for name in plain:
        lines.append(f'  static const {name} =')
        lines.append(
            f"      IconData(0x{regular[name]:x}, fontFamily: 'PhosphorRegular');")
    lines += ['}', '', 'abstract final class _PhosphorFill {']
    for name in filled:
        lines.append(f'  static const {name} =')
        lines.append(
            f"      IconData(0x{fill[name]:x}, fontFamily: 'PhosphorFill');")
    lines += ['}', '']
    with open(TARGET, 'w', encoding='utf-8', newline='\n') as f:
        f.write('\n'.join(lines))
    print(f'{len(entries)} icons, {len(plain)} regular glyphs, '
          f'{len(filled)} filled glyphs')


if __name__ == '__main__':
    main(sys.argv[1])
