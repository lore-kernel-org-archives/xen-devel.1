Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E53C606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 02:52:42 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1513555.1705131 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJPP-0000XU-Ea; Fri, 04 Dec 2026 02:52:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513555.1705131; Fri, 04 Dec 2026 02:52:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZJPP-0000XN-Ax; Fri, 04 Dec 2026 02:52:27 +0000
Received: by outflank-mailman (input) for mailman id 1513555;
 Fri, 04 Dec 2026 02:52:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Anandu.Padinhare@electrifex.com>) id 1xZJPN-0000XH-Iy
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 02:52:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZJPM-00DsOE-PR
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 03:52:24 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122adb-2eae-0a2a0a5409dd-0a2a4502e96e-2
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:52:24 +0100
Received: from [3.110.59.173] (helo=repost.tmes-in.trendmicro.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Anandu.Padinhare@electrifex.com>)
 id 6b122ae7-4900-0a2a45020019-036e3badeb53-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 03:52:24 +0100
Received: from 52.101.227.86_.trendmicro.com (unknown [172.26.33.163])
 by repost.tmes-in.trendmicro.com (Postfix) with SMTP id 5CC5FC000348;
 Fri, 04 Dec 2026 02:52:22 +0000 (UTC)
Received: from MA0PR01CU009.outbound.protection.outlook.com (unknown
 [52.101.227.86])
 by repre.tmes-in.trendmicro.com (Trend Micro Email Security) with ESMTPS id
 5569EC000438; Fri, 04 Dec 2026 02:52:19 +0000 (UTC)
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:cc::6)
 by MAUPR01MB13165.INDPRD01.PROD.OUTLOOK.COM (2603:1096:a01:1ef::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 02:52:17 +0000
Received: from MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3]) by MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
 ([fe80::c284:c893:95b6:d2a3%5]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 02:52:16 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
X-TM-MAIL-RECEIVED-TIME: 1796352739.349000
X-TM-MAIL-UUID: 5c3016c9-30f8-468c-80a3-bc78f50b815b
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TqaKo8ROaDhwVaKYEcCHq3ZmcvU6MDVutnlHK7mkzE40sddJd3Jgdb6fGYx/kVHC8lFQvlnlUzcjzZOPgDMhCzmGnKR+ncpgkSqjc1jlvXUqIEqG93ngBZyJ3i74zgi4IfQ+adXmgZ8CTwk4Q3yL1gBFiTimaLSsTvw03mbBfH6C++ED0qzZ7okIiAhQebDD1gBQECxLSR9e7F3NKaHqEf9jL4VYc0HlG+aAOLYCKglVuWouHs8Nqnk3/ccrZCzyRZZzHkw74xhAv3CWy+HurBKv2XvhFNxSE2xuhoFzVMWwWlxJ5IF9BV77crPAp9IQ39Il6dzYTbCFHgDpQ8X71w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JmX9pMfEDz8lRlpBUdFfwoh+JrSt8czUD7nsVpOkPDo=;
 b=wmQAME6CIdqxGEfHoD3JEmJYWHvXjWuXVsN+WcKKSlXjskvMwV+TwNyBd1NF1T20JMrr/J7EQrZ5Li7YVKjf5R7z3/+klUGKUh0ZKHVwqJHjVD5um50fZBUo0Wd5VckYK53xWx1EWlLhoJN4wjNWuFpqbFzRRqVlhVSI+dS1thX0yoQXLErUTKT4gbRRUd3PTvLau8yr1/FStaq3qNg/diAp/b6T3tCQQbS4nR6JN9pbCLEihZ++qurWpWhGZYOYUCAk87+YD/O781SxVw/qW8XxzQYqvQP1DaMbcsvVGz4VH7V7/OulLYru6BRBHGaGCtJKkSXI8cS1cENNLIueSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=electrifex.com; dmarc=pass action=none
 header.from=electrifex.com; dkim=pass header.d=electrifex.com; arc=none
From: Anandu Padinhare <Anandu.Padinhare@electrifex.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Alistair Francis <alistair.francis@wdc.com>, Baptiste Le Duc
	<baptiste.le-duc@vates.tech>, Connor Davis <connojdavis@gmail.com>, Oleksii
 Kurochko <oleksii.kurochko@gmail.com>, "andrew.cooper3@citrix.com"
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, Julien
 Grall <julien@xen.org>, "roger@xenproject.org" <roger@xenproject.org>,
	Stefano Stabellini <sstabellini@kernel.org>, Doug Goldstein
	<cardoe@cardoe.com>
Subject: [PATCH v3 0/3] xen/riscv: make machine_restart() reboot
Thread-Topic: [PATCH v3 0/3] xen/riscv: make machine_restart() reboot
Thread-Index: AQHdg5mmuw46hOvaBEKvNSEU+XeleA==
Date: Fri, 4 Dec 2026 02:52:16 +0000
Message-ID:
 <MA0PR01MB9217AE7681AC2277736451B9FD4A2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
Accept-Language: en-IN, en-US
Content-Language: en-IN
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=electrifex.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MA0PR01MB9217:EE_|MAUPR01MB13165:EE_
x-ms-office365-filtering-correlation-id: e0352b72-ca14-426c-03f3-08df51b19b74
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|261009223027099003|3023799007|18002099003|56012099006|10067099003|261021123027099003|261022105027099003|261102123227099003|261022075727099003|261028144727099003|261021135927099003|261026121527099003|261021121427099003|261026140227099003|38070700021;
x-microsoft-antispam-message-info:
 QXWRhkLYeGRiia/Sp9Og2aa4FK471iHzGdMiBzIAE+NiD7EazWM2Ti/KXCX2COAOtGX25FG5g9tMHZsYdTU0xmdTKW1SHwG01PBwEfcc6fhKSRVTg3mjOaGd7pio3su7MKhXUPvUr19KP5IWa7LY3VK7wbCJHM8ckYF4ISBSfmT7TPN0c+l/9O00IN33L+zJNirgP0rEOQ/VDEbyfl4G5oqaJBHS3z1cIa3SCXntKlh1YDIiIYC/eCzV1t1k6TX8CkJopTNJ8Vodya5AqzebvXz3XbqEb4YNQCw/kM/P94fJjhHOZbhaX+UcjW/sOqdO7mJDYCq11s7Vu1KiNuHFG4339OSlAPzRszLCgtdBRlNcqXp+cWFrt1fN9jM9oPN0RvGYRLwirCebj7EfUWji2eSzuvPhLbTFd1OxqQsl5EYsAzzr2ndLsthH/+iJZ8+++IH2JBDeYmpJ9cstwJMQNfdr/N4MnzeIQjPTRXOIfCpnuMtDAjoxhUOmub+cwpy3mem36HFL9Rr0P0Uz2kf+kHWE8ey9LlLMnQArNlOPyVo27ZQ1iuTa+s7O/nj6Yki/79lMYHxYM+xIwXvZLNZwdXwl18ys+inDQFkO1mSZl3pZoQHzjDyu2eKBG9NC8MYEBToIiLFOGr6ElfpspNG6tZMH5KLhUVSzlYhVChxLfDU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(261009223027099003)(3023799007)(18002099003)(56012099006)(10067099003)(261021123027099003)(261022105027099003)(261102123227099003)(261022075727099003)(261028144727099003)(261021135927099003)(261026121527099003)(261021121427099003)(261026140227099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?ZhTvKtEm9GzgNuz2i3S6YfxYDeWuMFWUf7+j+cexs0YSuhV3Kh8rmV+eiQ?=
 =?iso-8859-1?Q?9b3sxbA2fhUd5rrAwLId98ZLT1Azjen4IHhOgKWGbxCcAOuVo4BYzH8KFc?=
 =?iso-8859-1?Q?2YHX1T89t7ynyiKEQIujLlH7+5gv6Cc0X8RMhY8jp0eRT3201X+Lg/RenS?=
 =?iso-8859-1?Q?5H98q1JNKFrqpzfqVgFIRM7Oy7VV5RCALciOLY3UHUx3COOvn/hO6D5e9+?=
 =?iso-8859-1?Q?XwBJiVnkIH98oJLpwr3rzGfVIhY4kbrZBHR2F/0LehPpg0h6lcbUp5LQsH?=
 =?iso-8859-1?Q?DNeV67JSAFS+0Ba8M884qEPH2fG/pvkkmI5gGeQ7pFMBSNiT0HdhNLs4+1?=
 =?iso-8859-1?Q?HmhWNgVgfHHSTbjNIoJ9g/Emte9e/NVfz6XwMBMNzViXRjrqW0sKs1UsB3?=
 =?iso-8859-1?Q?bnCyMbNEESe3XrgjwBnQO3u5kHndoojuRhEEB8Y0le/Z8H9AgOIjb6muZ+?=
 =?iso-8859-1?Q?gcHhQnj+KqWrSDZTG2qJuyyy3ZShsVFf0zMkTohnEmUKwjLMIcu08dWm3X?=
 =?iso-8859-1?Q?mp4hxrIzRM41QAggZottCtwg3/9YAX7nz1hf8Oq0R6QgC6oAgcCNtQeaD9?=
 =?iso-8859-1?Q?tAHXxeUJOnrIFF9INHyQXf47dbr7iFac1pc6TMXQ19CyJZsyXC6fO9Yv8c?=
 =?iso-8859-1?Q?QWIlEK85Ggx/VKbB+tvPnkwIlsnurynmKRNEPxwoKkt1fy1A+htKqAQoKJ?=
 =?iso-8859-1?Q?Alnr3lc55RY+vbD9JFXcV8pmw0aQ2QVOfbrkWHkf71xTM/MVfiRFEmXddB?=
 =?iso-8859-1?Q?7Q9GSb2zQJ5zky3OtT8dd1eHuh5qqu0/RWAX0dZU5p/3b9DDVEV855kfe5?=
 =?iso-8859-1?Q?tTtiWyeEsXrPv1qX7qn5o3PzefK+6LjXNO6int9k4me/oTLGMFt8liMA06?=
 =?iso-8859-1?Q?ye8zqkyEJNqgpNtVQzR1/OWAZURFpDTb/fxL9p4weuNGLAdLz3e41lM3Ta?=
 =?iso-8859-1?Q?X9c1tF/vn5Yy9f4zTVAVu22gTAbWa5cPo6eKRw81Ws2mfWryW8gmc/1TqJ?=
 =?iso-8859-1?Q?LiCutCrWetoo3Isbgo/CccYGmWaahNpYuh1mkPMSsKEoBZ8nTF6nHEW3q1?=
 =?iso-8859-1?Q?/m3EEdgFtO3wH7CiqqbDHbOj2QDQB4LX4qcTu+tiiCIYsdZ7gVFjAmkH5o?=
 =?iso-8859-1?Q?e8aNwvChU9ps0GkCVuuZZewFMtHSfpLSrxOqUkW47XRN7EsUmf8vdbFyHj?=
 =?iso-8859-1?Q?34aMsYtNjV429SkN0sp8rVWc4EFCBSXd9BU2WyF6zYhrXO8uiSvF4Pvgih?=
 =?iso-8859-1?Q?z+Powx3am962TRDMW9VXRyxcpvZt0T9narofquMtf6M430nzBrUWfPLTlA?=
 =?iso-8859-1?Q?5YYbTxz0BeIBN0PnpsCkLD6hSfun7Ulmq+QrKfbNU+Jndg40wT9+T30Jwi?=
 =?iso-8859-1?Q?AU6782ZE+BIyWz3MSHoRm/R3gW17caNAkOtbjSLV03gy5/0r+ttj2Rjs20?=
 =?iso-8859-1?Q?jTrwe63U29HhYIhOAGXsfoqYA6WN8w+GHWdlMk0PKHSEAtyPQGC0XPwGsL?=
 =?iso-8859-1?Q?3eVQSz8B0d71Py9GvuV4P7x+JksioMGwRqF9kmwrYGQqRTdpFESrrPjhR1?=
 =?iso-8859-1?Q?iSMkLmJRcDjG4E3G4VAbLpFuhsYxsFhK7Q8hbGm2naP5uzJV4g1rFuisIt?=
 =?iso-8859-1?Q?OpAAPbRZMeWpQzQQuUgtRdEuTFyMkrmsQM+SlfniZRracLWkOK+FbmRO7o?=
 =?iso-8859-1?Q?h0o1Y4eCTvLfB5cVm/xv7y+GczQ7BAR8500D3WU5rgcfzlUdD5YR1Z3OFx?=
 =?iso-8859-1?Q?6cp8HsX0PeCHKKolFpslCHwxSx9mBP27UGj7ZQB8soLBfDsz/1G7ypjSrv?=
 =?iso-8859-1?Q?sJ3tla4iYKvj/PUuWSzL8BMxdbNK53pZGHH4jzVR0fOtzxMYeJ3r?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	TP4eINlSR+guFhvQ8T15EaX2M/b9uu6OJbLNLI3pJwa/g8P8kjWBx3TAtyIsfrIEAMpUtEQUfs4rUnWua/sbmHf+EfpbJ9wBnlC1qK2tcRJnce4gzBVvvT2b/zN3/t8dJkE4mtIm0/8AKpqJarnLI8wSr50zwRozTpDfuFL+Gz70Bi5uXMg3xk9jfLwzxE4VwEXsg0CZg8otAn1Xoplnjs/JLW5JVumIOuB0Ebg0FrSioSMh22xKYjAEjrc4UgPitjgMvN7DeyTQVTY8aH01l9GfHuJsq+ixMpCoCo2vPMVlABmQ0624fN0ibgqquOn0wXtFiSW3PdqtfFiTyTFJsw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	D/iN5TiFG82OFfPMBMD7ACvAq6ucslQ/kkmVjUZpxXop9J3pWWC16qDLoYNtaDGEKVdHmGcQNdpB7hcVBmRacWYSsDV1aR5KtovzcFC9frREWhoJ5szNruTk9zQyBuRDqgbdIu/BeOFCwMzv2W/oKOYsF9YKCv7i3bfiGuSlSltT/8D0pVJ0q/RlFWpxINDaUV4IcQsQORcSAH8MYWPOAXTVOWhqoX/dnZCF1ZTBvpt+DYyGEFPjT14aDKyZLHxCkjLKNLO8Jy9DseGu6fp6+FsSFo3WPf8bJFs9NNn6mN3kc7QiUbZXa1icMeKv9awgXEhedSqV4Wnq5KO+bW/fUjisNhMoJ+PWjs0vx50ybh3ZIO12oYd+GXXV3OUxnDJDrPlWOJwNZfS3IKjjjUzYCdSDZ+g6AlJFOOrin+HkCRgrHXiAgWS0nI44OEKXa3+qBrwGl22v25CYpQFBuFV7CrEToZ8lbzkHB9xxZc/PHHsyQFRtyK6ym7BXtIu/blQCBQIjwzNZAXw9YTBb8v2aq+EParn/zvOtUMp7knXd5yTn+bfUG8xSNknPRmf15VSi+LYZySi563j+M5B3VPiBjND178ryMOF43OFLU8+u5DE=
X-OriginatorOrg: electrifex.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: e0352b72-ca14-426c-03f3-08df51b19b74
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:52:16.8947
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: f2626450-e675-4872-bae6-db17376f7643
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WOlymFQuLcwR+edi6+9CD3u4mbtEh/N3gTXwJkN5HUdSe3br57u5q+lx0Htxcz3xqKqlOveT9cLSNh0t5MSkBXQ2GKDi4MntIw4NTKdtb54=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MAUPR01MB13165
X-TM-AS-ERS: 52.101.227.86-0.0.0.0
X-TMASE-Version: StarCloud-1.3-9.2.1014-30360.004
X-TMASE-Result: 10--21.084300-7.000000
X-TMASE-MatchedRID: GSiycdxM5vuK11wqj6Pyo1OLy7rRXaBmE5QpfytbqHGO06yKU0pqA7IZ
	G8c0DCJeDDbp/UbYJ1MfDOXXRVuDk+yqSEMnDCYinRTJpY7VAKfi8ghUJg9lgYYeyCeJ4Miwn6o
	zg10ezeD4lO2TCbf7qDyazTdxuZuUa50eibWQXx9cYX7dnByQsxxiFja/FdMCE1gA8yAgksVKVF
	8CxfrNtcqMCUsg6zi7L1kBW6HmdeH+nt1v6Hl2KCcOunEIf0eX3B1hSgpgA3Mqp8TfFggz03dQk
	pMxxUGIhuCUFs6dGYosn2i630d8iZIcQBxupqGIpJgUXPcinGTJ+MXwxLqnFUFGZQj4DiD8v6Zh
	lU4huIbYeXOEzfM22RJvRZeTk0AP2GJEezbbj4eiWLhmiI4dPyDilljGyWFts2R4RgZsli4D/dH
	yT/Xh7Q==
X-TMASE-XGENCLOUD: 6a6f03a0-aa29-425b-b1ba-affffa6251d4-0-0-200-0
X-TM-Addin-Auth: bGghiX2gNefFsDo32LQEoDbnZIx6N8qB4xA3WS2FGfn/t33P5cmPazr/2My
	CixJG9WVlO8I/TjmPnjdFPfAF08BB7iOpvONF3lKqVs5pjBZhVlrzL68iIJSq9LBRefrKjObe27
	mgrCWbfhOdLfj+8wEI9TNDvKvdIlLDjKugIDnzxVtX7KQTFZqK2Cl8vv6xqBipNlvH0DucryCRd
	ujNFMji5WaWeJ+CW7sMIzO8c0dqIJVUNY6N+aebU5yjnOKvELexPzDjKTiiuTpmvB3Ivf1Is5qa
	+Eev4JGNAipRzDLy/G/tNkLNnjMLd22ZZdcn2IdNa8/uqs7z6XK36XBb+g==.0mW8cfDzWii2Pt
	3/sYx1pb2l79JlQ1tV8WYxsITwHgAJYsoXKz7oBlBdJw63nDcE/ljcoRLOz5zf0wcqfEJEwLG9r
	SwXs7UT3zmqpJX/iLLQwxquBuLAE8b+WsMNeakvl+uWD6F4nEtkttURzOYjQERaUtOLdWx88dHU
	vjmgDCCzF2Lb9ssqr3RrDr8LHgtB8RNRsh7hCDrUYa2ulcitRLxsDezHSeCvwYMcIcs3Z1dFOot
	Hyuwmq+bYYQYTuxOv1Tg/oi9ojTBe31KTtDK9ozTpuyNNG9n6rT0u9mWlCEkUVr4saEwAGziK/U
	59DqC/JwEykD8rsSISe0kk7iCJdA==
X-TM-Addin-ProductCode: EMS
X-TM-Deliver-Signature: 36F9C94A0803A42E23C5977344A0C43D
X-purgate-ID: tlsNG-720697/1796352744-F1D886C6-A6ECE129/0/0
X-purgate-type: clean
X-purgate-size: 2854
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On RISC-V, machine_restart() ignores its delay and powers off instead=0A=
of rebooting, so a panic's "Reboot in five seconds..." ends in an=0A=
immediate power-off.=0A=
=0A=
Patch 1 implements udelay() using the time CSR, as Linux does. Until=0A=
the timebase frequency is known, it returns without waiting.=0A=
=0A=
Patch 2 uses the SBI SRST extension, when present, to reboot after the=0A=
delay. Without SRST, it falls back to the legacy SHUTDOWN call as=0A=
before, now after the delay. Like Arm and x86, it calls=0A=
console_start_sync() first, so pending console output isn't lost.=0A=
=0A=
Patch 3 passes -no-reboot to QEMU in the RISC-V smoke test. Without=0A=
it, a panic there would now reboot until the test times out, instead=0A=
of failing the job straight away.=0A=
=0A=
A panic that recurs early in every boot (e.g. "-cpu rv64,svpbmt=3Doff"=0A=
on QEMU virt) is now a reboot loop. "noreboot" still powers off.=0A=
machine_halt() still uses the legacy SHUTDOWN call. I intend to switch=0A=
it to SRST in a follow-up.=0A=
=0A=
Tested on QEMU 10.2.1 virt with OpenSBI v1.8: early and late panics,=0A=
"noreboot", SRST missing or failing, timebase-frequency overridden in=0A=
the DT, and the smoke test script with a passing and a panicking Xen.=0A=
Not tested on real hardware.=0A=
=0A=
Changes in v3:=0A=
- Patch 1: move udelay() into time.c (Baptiste).=0A=
- Patch 2: separate the reset type and reason definitions and drop=0A=
  __func__ from the error message (Baptiste).=0A=
- Patch 3: no changes.=0A=
=0A=
Changes in v2:=0A=
- Patch 1: reword the commit message and return early when cpu_khz is=0A=
  0 (Baptiste).=0A=
- Patch 2: call console_start_sync() first and add comments (Baptiste).=0A=
- New patch 3: pass -no-reboot to QEMU in the RISC-V smoke test=0A=
  (Baptiste).=0A=
=0A=
v1: https://lore.kernel.org/xen-devel/MA0PR01MB92178FEAFBB95A225781351CFD41=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
v2: https://lore.kernel.org/xen-devel/MA0PR01MB9217D3268CB5A83F0AB3D6CCFD4C=
2@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM/=0A=
=0A=
Anandu Padinhare (3):=0A=
  xen/riscv: implement udelay()=0A=
  xen/riscv: use the SBI SRST extension to reboot in machine_restart()=0A=
  CI: Pass -no-reboot to QEMU in the RISC-V smoke test=0A=
=0A=
 automation/scripts/qemu-smoke-riscv64.sh |  1 +=0A=
 xen/arch/riscv/include/asm/sbi.h         | 13 +++++++++++++=0A=
 xen/arch/riscv/sbi.c                     | 21 +++++++++++++++++++++=0A=
 xen/arch/riscv/shutdown.c                | 16 +++++++++++-----=0A=
 xen/arch/riscv/stubs.c                   |  7 -------=0A=
 xen/arch/riscv/time.c                    | 16 ++++++++++++++++=0A=
 6 files changed, 62 insertions(+), 12 deletions(-)=0A=
=0A=
=0A=
base-commit: 0f5037b465b647428b66ba2d413f44315d5b97d0=0A=
-- =0A=
2.53.0=0A=
=0A=

