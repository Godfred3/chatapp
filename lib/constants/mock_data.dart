import '../models/chat_item.dart';
import '../models/user.dart';
import '../models/status_item.dart';
import '../models/uni_update.dart';

const currentUser = AppUser(
  name: 'Dr. John Doe',
  email: 'john.doe@university.edu',
  about: 'Professor of Computer Science. Research interests: AI, HCI.',
  avatar: 'JD',
  avatarUrl:
      'https://lh3.googleusercontent.com/aida-public/AB6AXuBrLdgdAeJ29KBEXqhJERgAXo0RjyovdnS05bFGutTNp2N2JpEx7a3elij5iZ8SG4fDAFcj7WHe5MsHqt1E5JHOoCwc1nMVswE91Jbbg3Vqt3aDvb1zBSGLmNN0ksO_q7yVdVOJUPzTCkUJFJpUIgCOmSDxG_9bGWc_K59Xmul4NqiMxPOUqKiX3YQRxCRo-t3klIcyvpcRlgupKToaM9-T2VHHdrLI9vI5ZoyTESAAWx_sB9-Avl2aX5lsSDupLIZvqhk1SWljLvxf',
  department: 'Faculty of Engineering',
  role: 'Faculty',
  isAdmin: true, // to keep the “Post update” FAB in News tab (optional)
);

const List<StatusItem> statuses = [
  StatusItem(
    name: 'My Status',
    time: 'Tap to add status update',
    avatar: 'AM',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAUsdgrO37ZrfoBlOAMwDLAPsmQqvJTHs2SL1F-P2Xs6UzPAWiqnuokozoz4n-muo_WJIbWvK_7Zva1r8xSJYONU9-uuNlcQHla2cOQciCGPy_PCIb0LTatOdQOmV6CVVfPe815nFwKBedQ3a7DhJucP8PuWqRc8IglIQGDvuQrpOVOrXKbjmet17JpHJP_KuDIRyFtjAp8VaJVVKRtO-ZOO-ieYK2YjQj5A1QhbEHRzIVrw1TEYyShltfe8bntYW6Q62J06vHhKH3_',
    isViewed: false,
  ),
  StatusItem(
    name: 'Sarah Jenkins (TA)',
    time: '10 minutes ago',
    avatar: 'SJ',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBe4gbc-zPXK2r31jwNKq9VH90V4rsvZ_RrMk4DhzlxCFZAGqHxmjun9wLC9y7qeKWzl4Y9XRIEcfGSnzS40qU2KDDgDILyy-upPmT76ufVzcRRWUzsdR0jstHaPLcDi7GTkAEomw4smsZbeq--Gpp3Z6uLvQ0SMEmRlUXsN9BKnN7DWSOa_eMkABz_CuAiUF2OTBbOAz1LvppVtU2QBUAltbYKUdtbR1qjK8mT-7wrI_1A0HFppOLjD3KvhftzuBi1rVJ_aXWAQ_4b',
    isViewed: false,
  ),
  StatusItem(
    name: 'Michael Chang',
    time: '45 minutes ago',
    avatar: 'MC',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBpalgk533CWAw69-Eq-zhGpIpNNgAD516dGF_JkhE7lvVvI6N5NUAxZiK6lXXVdOKstE2BNJlOiyhYFzR3MkYPyu4iB88WY1A6_TfpN2LIWV-89nItYzQQWgiNkE1ZhfJTaZ8j4RF63wJl2ciHngxKZYho3jZktDD7AuSC-xHzqAbXeEGPP0-AKML8LPXJGVXjD_dWPxNUsuKvHZFpsfoxLrFo3aRsLqDypNvvuJgCSz5Xzgvy5px9tRJC6jAPNbPleGhzegk73Xfl',
    isViewed: false,
  ),
  StatusItem(
    name: 'Emma Watson Study Group',
    time: 'Today, 10:30 AM',
    avatar: 'EW',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCCOyxxBGoHiuxobaAZ95Esg2v28iJX4F6uyiLcnYllLhdPjvPWDe14Dy2HBdfjrjVmWhVriTabseOFijwCpRi_2JSf3_fFtItAD4sIzqp2AmTVTxenkCSeP2rSeE_kA-PVpPrHd8jgnZQTx8LeggbYNV7uw_V87hZauIlOYSIsPnv5ZEUYCCMQ745bhRG8rM95g0BLZh1u6fm293mYl29MDBQyaGIEyYZ9a5p-5qLO2L98DXLXs1Egb82YJdv7C57Sx71QSZAaicJx',
    isViewed: false,
  ),
  StatusItem(
    name: 'Prof. David Lee',
    time: 'Yesterday, 4:15 PM',
    avatar: 'DL',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAmj_Qmubqz9DvL0fi3iGuiNP1RVSZ8WQhU1IJwx7YUt2kjEFMrBrwn_-TBPYhFRXFxnSsMJztPQj-mxH6Em2zfh-OoxtdpoQwwSOfuCZwPrGctduyzVzkZY9LZIr31gJVjFKv7V6OmkowFGMAwmgYmC1NYrvA-mOrJgNgEkWxGBRoIgMomGdcR70n-SK8WOYMgfwexqxUzVjWVxaNtLrsOb7FmoK40BUN1X3jZE1aOytJToqj1mflYNLO_iKUXYyN7yoGj5nybdlL5',
    isViewed: true,
  ),
];

const List<UniUpdate> updates = [
  UniUpdate(
    id: 'u1',
    title: 'Fall Semester Final Exam Schedule Released',
    body:
        'The finalized exam schedule for the upcoming Fall semester is now available. Please review your specific course timings and locations via the student portal. Ensure you have cleared any outstanding library fees before exam week.',
    time: '2 hours ago',
    tag: 'Academic Affairs',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuB6cVDRhFeIfQFqQjPQq_e9uA8U7xQsDbMl0mjJNawlFaVAO-CvfbAOLPIeDaKgf_KHmJ-CmfcMYUqRBomrQKXKkPOkBo4I6fOtWbM5MyoTTm_kYyK4B07XEtCzgyrZUZr-em9guVV3VIWLJQ3VtohfpeR8xuBj92XBadjn_kxFvApYcJP1RXk_yl_YLXQaFFXM2z5uFws5VtnO-J8fih3m2TfKTWONVd28ge9pyUopggP56IiddwR0-RooBTf3GEjJnR93PHm3FnQB',
    isTextOnly: false,
  ),
  UniUpdate(
    id: 'u2',
    title: 'Extended Library Hours for Midterms',
    body:
        'In preparation for the upcoming midterm examinations, the main campus library will be extending its operating hours. Starting next Monday, the library will remain open until 2:00 AM on weekdays. Late-night shuttle services have been arranged accordingly.',
    time: 'Yesterday',
    tag: 'Campus Facilities',
    imageUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCeGg0Gv_DKQuTO1PVYonpzyo_EMz_YO0FgefoUlZjXCHPzrbygI4QPJqlTtthbPWK6n6LPv6MzQW3yIKpn0YmTqS4-GSLntp8HUzdCsbbehEOaf6_fCScrQmyEAP3EvPme6hkEIo2X07p1_qViQSQXmfeb2RCECvcZ_wRrlNPbugumLQEMAVgYXTWTB4vKcO0whJEmGdI6wxxOdhiXAFCWSLAR-wD_U9rYKW5NyWGdN4IMhsmKC_-sPXeyWsicQiGWknEn9_iJ-oqJ',
    isTextOnly: false,
  ),
  UniUpdate(
    id: 'u3',
    title: 'Scheduled IT Maintenance',
    body:
        'The university network will undergo scheduled maintenance this Sunday from 2:00 AM to 6:00 AM. During this window, access to the student portal and internal email services may be intermittent. We apologize for any inconvenience.',
    time: 'Oct 12, 2023',
    tag: 'IT Announcement',
    isTextOnly: true,
  ),
];

const List<ChatItem> chats = [
  ChatItem(
    id: '1',
    name: 'Computer Science Dept',
    lastMessage: 'Reminder: Midterm project proposals are due this Friday.',
    time: '10:42 AM',
    avatar: 'CS',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBCODdua7U2eZM9ZB7TZ0CvDfIEvn91q4IOrvUHJyQy1cddY5bfUqEGF3j6qR9DjtsEZtPTYo9VlQTMxP6rJxDCx_HM4brdqXrJrsDc2oGsz7Ot5Ut3qTh6d4-FIubSfmkrppHxL3PvCJ5ZAWIvm_cpHm7Snl-26M5k7QpG-sB5rxr96JyCOD96HiQvTeDanmGyaF3y0usioL4unO7N_zqJC5VQbl6uii1E3pmT6gvl00nXojT0X6IM7uRpARkLK-r5dxO_hDgKcBa4',
    unreadCount: 3,
    isGroup: true,
    isPinned: false,
    isTyping: false,
    readStatus: null,
    isOfficial: false,
  ),
  ChatItem(
    id: '2',
    name: 'Study Group 101',
    lastMessage: 'Typing...', // will show animation
    time: 'Yesterday',
    avatar: 'SG',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuDh5jRMoBWLPHjTBh_bRW45YWlDcFG-oxJItHb_6kTkiUVg0g0Y9PgizwjQMMLbqqxmBCmRIc7zZbUvgqE_Y6NW514WL4X__T4RfgRVgQqCFyucYcX_PnsKhbz9r_bIpPb5wJ1ctdvHJgqG53IzSqOvvlTBB0hSEY4ZQwNvh1wff0R5VF-hFjJHJugvWCejO44XfsYBr-sqnp-5Y2BH4Y4wE9hcN5cdGn0dFoa4g7hSJ0b3ZIwPQbhkFBEWeJWgGMTq3BRvlPacD26G',
    unreadCount: 0,
    isGroup: true,
    isPinned: false,
    isTyping: true,
    readStatus: null,
    isOfficial: false,
  ),
  ChatItem(
    id: '3',
    name: 'Prof. Sarah Jenkins',
    lastMessage: 'Thank you, I\'ve received your submission.',
    time: 'Yesterday',
    avatar: 'SJ',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCnhXflkdEqD1pfP9EUOi6Mab6VVfCCsTeKZ1BvRMH2QcZaozMDawlCiOY7h0jU3V2Nry6vQRdm51wKA8FGM3gCq1_sIaVG9FazQ5YSPDo33R2MUPs_ZknTvKSRrKPu_9ENiLZ9e67jfxMMQM2moUq1hnzLfc9KBRiNToqjQcXFRA4c0IQsvAk940yMnQMOsBQJgPJ7OcWGahagKtKzjm5htvNkW_Bd7bABKNEGwTQb_rzI5NxeykdrvjtllvLm8fqTMjXBHwfLFJbz',
    unreadCount: 0,
    isGroup: false,
    isPinned: false,
    isTyping: false,
    readStatus: 'read',
    isOfficial: false,
  ),
  ChatItem(
    id: '4',
    name: 'Campus Announcements',
    lastMessage: 'Library hours extended for finals week.',
    time: 'Tuesday',
    avatar: 'CA',
    avatarUrl: null, // will show icon
    unreadCount: 0,
    isGroup: true,
    isPinned: false,
    isTyping: false,
    readStatus: null,
    isOfficial: true,
  ),
  ChatItem(
    id: '5',
    name: 'David Miller',
    lastMessage: 'Are we still meeting at the union later?',
    time: 'Monday',
    avatar: 'DM',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBgn-NMS_HM3EbBBEf2c21U0iv9E4hdX_oiIw7QT50QbEwnff6M4WkOPmAdl4ScDZfeqwV987ijT3D66Zcx2rQUjQdczvtxXLLAC7dEfHnfdYQFEusveSkmgovOCrOtgEwe2lAVsLuoPhpQMcu7hYPINV3pZ-zAI5C-bQizOrrybM-DqUkeL0CYPfP841Q8JDQHW2MKcAllUPKQFw5HF52TT_3QDoAGOPObbvqscjFjpkvZGXBxS-xsE7_zrlegxmtEw5Nm-sUJcRW1',
    unreadCount: 0,
    isGroup: false,
    isPinned: false,
    isTyping: false,
    readStatus: 'delivered',
    isOfficial: false,
  ),
];

const List<ChatItem> contacts = [
  ChatItem(
    id: 'c1',
    name: 'Sarah Jenkins (TA)',
    lastMessage: 'Hey there! I am using Uni-Chat.',
    time: '',
    avatar: 'SJ',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBe4gbc-zPXK2r31jwNKq9VH90V4rsvZ_RrMk4DhzlxCFZAGqHxmjun9wLC9y7qeKWzl4Y9XRIEcfGSnzS40qU2KDDgDILyy-upPmT76ufVzcRRWUzsdR0jstHaPLcDi7GTkAEomw4smsZbeq--Gpp3Z6uLvQ0SMEmRlUXsN9BKnN7DWSOa_eMkABz_CuAiUF2OTBbOAz1LvppVtU2QBUAltbYKUdtbR1qjK8mT-7wrI_1A0HFppOLjD3KvhftzuBi1rVJ_aXWAQ_4b',
    unreadCount: 0,
    isGroup: false,
  ),
  ChatItem(
    id: 'c2',
    name: 'Michael Chang',
    lastMessage: 'Hey there! I am using Uni-Chat.',
    time: '',
    avatar: 'MC',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuBpalgk533CWAw69-Eq-zhGpIpNNgAD516dGF_JkhE7lvVvI6N5NUAxZiK6lXXVdOKstE2BNJlOiyhYFzR3MkYPyu4iB88WY1A6_TfpN2LIWV-89nItYzQQWgiNkE1ZhfJTaZ8j4RF63wJl2ciHngxKZYho3jZktDD7AuSC-xHzqAbXeEGPP0-AKML8LPXJGVXjD_dWPxNUsuKvHZFpsfoxLrFo3aRsLqDypNvvuJgCSz5Xzgvy5px9tRJC6jAPNbPleGhzegk73Xfl',
    unreadCount: 0,
    isGroup: false,
  ),
  ChatItem(
    id: 'c3',
    name: 'Emma Watson',
    lastMessage: 'Hey there! I am using Uni-Chat.',
    time: '',
    avatar: 'EW',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuCCOyxxBGoHiuxobaAZ95Esg2v28iJX4F6uyiLcnYllLhdPjvPWDe14Dy2HBdfjrjVmWhVriTabseOFijwCpRi_2JSf3_fFtItAD4sIzqp2AmTVTxenkCSeP2rSeE_kA-PVpPrHd8jgnZQTx8LeggbYNV7uw_V87hZauIlOYSIsPnv5ZEUYCCMQ745bhRG8rM95g0BLZh1u6fm293mYl29MDBQyaGIEyYZ9a5p-5qLO2L98DXLXs1Egb82YJdv7C57Sx71QSZAaicJx',
    unreadCount: 0,
    isGroup: false,
  ),
  ChatItem(
    id: 'c4',
    name: 'Prof. David Lee',
    lastMessage: 'Hey there! I am using Uni-Chat.',
    time: '',
    avatar: 'DL',
    avatarUrl:
        'https://lh3.googleusercontent.com/aida-public/AB6AXuAmj_Qmubqz9DvL0fi3iGuiNP1RVSZ8WQhU1IJwx7YUt2kjEFMrBrwn_-TBPYhFRXFxnSsMJztPQj-mxH6Em2zfh-OoxtdpoQwwSOfuCZwPrGctduyzVzkZY9LZIr31gJVjFKv7V6OmkowFGMAwmgYmC1NYrvA-mOrJgNgEkWxGBRoIgMomGdcR70n-SK8WOYMgfwexqxUzVjWVxaNtLrsOb7FmoK40BUN1X3jZE1aOytJToqj1mflYNLO_iKUXYyN7yoGj5nybdlL5',
    unreadCount: 0,
    isGroup: false,
  ),
];
