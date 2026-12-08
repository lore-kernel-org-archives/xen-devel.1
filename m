Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A95B1606A32F
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 09:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=M8yAu41i
Received: from list by lists.xenproject.org with outflank-mailman.1518091.1706909 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar73-0004TY-1t; Tue, 08 Dec 2026 09:03:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518091.1706909; Tue, 08 Dec 2026 09:03:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xar72-0004TR-VP; Tue, 08 Dec 2026 09:03:52 +0000
Received: by outflank-mailman (input) for mailman id 1518091;
 Tue, 08 Dec 2026 09:03:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xar71-0004TL-Qv
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 09:03:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xar71-00D8NI-40
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 10:03:51 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c7ed-2eae-0a2a0a5409dd-0a2a4506bc8c-28
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:03:51 +0100
Received: from [52.101.66.103]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b17c7f6-195a-0a2a45060019-346542672bb5-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 10:03:50 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AMDPR03MB911544.eurprd03.prod.outlook.com with HTTP
 via P2P; Tue, 8 Dec 2026 09:03:48 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 09:03:48 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:x-ms-exchange-senderadcheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9TfrhbzojIAKDGvie9VRzOm5oORDao0NvxJXOdlqeQ70FOS+98AtGBa/TEPyeJLpBVGxpxi3FYOQ6kkMkRiN6i+8rSG33Cnhx5AheBMECU8mgiiTG4ECRNkmiRa/W/6owIHS7iWwHVdYKXWEv/tty3ywp6WqewZsxtlLBtdpC6B0zHaIa7ZxY99dEeZMkwQTSR/tHpX0xXN6aOayCrRzpcfecgxxKA/HqOXLw70i2Oh1O14rbao46kntp8Z0lqzKPPuK4hAYPVBZQ98Sge5UURVMCotl60V3wdTuXAT/uCvennwiIgZ4mpMZUaB1FVV5UCpsSWHf4UZAf2TquOujQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zZB+GGUfNJWv2lBhlDbSvdgCOrWCTViSgB06NH/BrOw=;
 b=fGmPmbNGozVLKL7nMlFzshIHj7/hJMKN7TAcOg8ZmtwxATZWR5aVBmwKjM8AbAm84i4F6WnAbO5YrhN4ckfmzPvroqOV8k7t0qljh3kGomeJyQ6M283a9q9K5UYvFb7nJfk/1qRyHKkPP4Ct1cDHkDa96Qai4RKLsBbgg6YKqqkfKsnHw0Un4OfQoddTW4sokVRPxKhzuEIbE2SCoonFal2yxucGYUPA088MgKoMW0B2ycQYg2BiBasKWJqC+Vyr4pmlPVSfKFa2RHC5e/uVGioJbVV78xYoAu+Vi4vdTgjtT0F7LFBcD2BvN5UoEQs+JvRW/dG/Ve5h5kc/QatmnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zZB+GGUfNJWv2lBhlDbSvdgCOrWCTViSgB06NH/BrOw=;
 b=M8yAu41iiXyQ58i4DoXIC5lguzQjAGYvnHFAdx9m7XZeIeTP7oCbmJcQUKI7BUwBJGB7hnj2PaQsO6zAvGbAQYJmRToYN/3IYTGTq/cDhu2u32lfre/6cWJyhd6mk/gRJdgswc/rjntof4dXr24KYViRqkNQ7RwzyFzrxzMjE7n3tJopNXx2g02xOCXim9ksh5iwRC4G0rhnAwx47YUz7CEgJc6bIglFG+Ew+F+sqf1+El9kUDROUwbV6ZUJurasFjQIbzQvyyvON6g37xTm19EFgaUHBXmyxLufjCB6AM0ZExudOxFOEDuh5kjfl1veSKkXv8WUsbZGh+eWBd/1kQ==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>
Subject: [PATCH 0/3] Document Arm Suspend-to-RAM support and add reviewer
Thread-Topic: [PATCH 0/3] Document Arm Suspend-to-RAM support and add reviewer
Thread-Index: AQHdhvMJA3k1TEUP2kKJKxTJ4SrOLQ==
Date: Tue, 8 Dec 2026 09:03:48 +0000
Message-ID: <cover.1796719824.git.mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AMDPR03MB911544:EE_
x-ms-publictraffictype: Email
client-request-id: 4a45f257-bdb1-413d-8e47-d175f95e5280
request-id: 3d84b415-690e-4f6f-47d9-08df550a2c10
x-ms-office365-filtering-correlation-id: 3d84b415-690e-4f6f-47d9-08df550a2c10
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|7416014|376014|23010399003|1800799024|11063799006|261021121427099003|18002099003|56012099006|261022105027099003|261026140227099003|261102123227099003|261026121527099003|261028144727099003|10067099003|38070700021;
x-microsoft-antispam-message-info:
 rL3uagiv8j2ThyzxAbX7ljz4Zv7kbZAdIvqLeZVJsD91PCUIugzfVP40wl7QIg44jAZKhUZizKm54yic5gRYNchj4uB4z6clDiNacWzLyojBp3rE+123eCm+Zcq7F964IA+dp7/oFCc+tzAHlErabqrfDiEF80KNKOP3JZBMCD2h5+4x/xuN1L8uAQQjR5FZixeO7MUy+qI+5oGUspuG8MrXuqVumWZdE+MZOHHpnKA93/Df98l3lu7iB7C3HG27Hsv8j6FIR5ZKl/6ffMrogJRTFrjLjsIo0tPEUjeXv6UPxzs0J+Gek3slwTV5Mkaw87o85ndEBPjdruyBVWQhB3oVVjYEGkiMPHxWzZGiAijDzx+HnnJLgUu7kKaAKppn5Yl38eh10OlVWnGh6NQISu0i26dOEywvJeuuPS3kP0BIzrFOSoyE/R5IsDEMmxkRB7lHAXWUy8n/qLSFsSW2x11UnJXqUuWphQhZtOh3ntjYNMa4gbtR/CC1zReildU6E9AnfF+Zry2M+ol2PdNBpQ5R3hcAU2gXoFHt6SX+nk0+eD/Tlm2IwYOusefbLSVslyPEQOVGY2JeQG8mKSLnTFgP8+0i0LIdorbGcffb/WYTE3s2PnD9b4BvPJLGMTq6fTx7Twg4uxjRPz4byabt7wl6GBVFfRZgcEDc9aFjYAB6K73ix3ee6pXYoEhP3uxCxRDqRkKoxUbKrDiC/X2TL0EE1Ph4Nr54b1FBa+pVXas=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(23010399003)(1800799024)(11063799006)(261021121427099003)(18002099003)(56012099006)(261022105027099003)(261026140227099003)(261102123227099003)(261026121527099003)(261028144727099003)(10067099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?aWZHRlZBa0J0QkdJVS80NEk3MmQ3Ry9aT0VSYVZaRzYzYWdWQ2RHMS9NbEpk?=
 =?utf-8?B?SVZ5R09FWG5vY1VjMXpBK2V2amNEWU42YjRDUURXa2Nqa0IxbGZ3OHRkbE5j?=
 =?utf-8?B?MEYyRWltTU0wdlpFMkV4SExXWkZWU1lHUmxqOWJyWm9lRzN5dVVBb0V2RHdj?=
 =?utf-8?B?TllqMkF2T3BNbmNxbm50UjhLMXJMTWU1RXlHN1QwY0NIRi9BMkpXT1k1VzJ2?=
 =?utf-8?B?M2t2MW9EM1luL3crdklSZ2RJelQwa3g1SmtJWkNTQ3IxdHYzRDFjcUxzYW1S?=
 =?utf-8?B?L3ljcU14bU9RMHY4aWpyTjJGNzRiWkNBQ0JyUUVPS0w1eE1CNE1DWWZNcGlk?=
 =?utf-8?B?VnhRalJmaDd1TVEvYTdKZWwxWDU3N1Z4Um9HaGZWdmVyTk9WT0M4Q0lTQXBu?=
 =?utf-8?B?RHhucDAvS1dzdTFWbGs1YmVsVTI3cDhIYzQ5dHVFK2tvNFF3TUI1V21LT1Uy?=
 =?utf-8?B?V3g4OU9NR3RleHNkaDBobWNOMXBiWWZORTkxOTY1dEFxQmNoVzRyUFJ2dXZN?=
 =?utf-8?B?SVIvODRvVlc2Z3BmYmhiWFd0UU9QRFlKMmFRNDRtd0tJMHBmaG11bmN0a3h6?=
 =?utf-8?B?SVJGTXNEaDFlRUpkaThva0dNTHpxM2xDWWlFQjdmeE1mUU1YeE9ESjBwQzMz?=
 =?utf-8?B?d0V1S1FydnFlRHlyTnEzRVVMc0t1Z3l2KzdjQjl5Q1lQcm1jQWRRWklrMFg5?=
 =?utf-8?B?WDhUSnQwc24zaDVRc0o1bEV0MGl1ZHZ5Tzl1a093R003NzMvYWpuWW5Dd0Ra?=
 =?utf-8?B?ZkZCT1ZRc1BnYkplODd3RFhwVEgwb1k2aUZ1UTk3ZnhNNXhpYm5HSVByWlNs?=
 =?utf-8?B?c002ZktJTE41bDQ0UnVIWFJLRzFiQUE5WEVjVitpTFF4Ly9PNnZlQ3BrUDh1?=
 =?utf-8?B?Um9rV1l1dFlxS0xBbVZLcW93RzB1azhFTkZmTm04akJ5d3ZKL040d0Z6MUpU?=
 =?utf-8?B?bXRmSWVUTnVLS1FzeklMWjEvTlhuRHFGbnpBcjM0QVhFK0lBOU9lMUVMdCtl?=
 =?utf-8?B?VEQ2RjNGMXJmbmc4NElZOGorc09jWEtLQkhyclRtN0FCdEtiSFE4dkFxVG0w?=
 =?utf-8?B?Z1VQengvbUo0ankrZmtiUjczUDA2SVE2c3pUWkxuQ3dBdmVEVWFGYk9INElE?=
 =?utf-8?B?eFNGSUkyTlViUUdFUENzbUtaNTF3a25LaFBFam5UdEd5dno2amE0UW9QVmxV?=
 =?utf-8?B?Tm5kZ3NxdHZENlVVbjFTWk1rZnRpY09RWlRVQ0hUZ2VxYW1UY1BYWjRoT2ll?=
 =?utf-8?B?WkZqUTJRbXdzcUJtRExuN2tIVElpc2swSFM1elVyWjNmM0lNNW8rSnNycXlz?=
 =?utf-8?B?cHFuM003RzBtbDdTWkdLMFUwUHJCYUVEMkhRc3FOTHFBbWRzTk5MNCtKMTZY?=
 =?utf-8?B?amxMMDhrOTh4VnlhK2ZhcWZ6KzYrREwvN29TdUdwWUFaV2lnV0FUeUtxQWdR?=
 =?utf-8?B?UkRXRFB3WDRtRFhsN0NOMGl3eVNLNUw1T1J5RzFHWThPUUlmc29PNnFEMXlN?=
 =?utf-8?B?aXlSTDJzTnZMc0c2aW5QcXEyR2NiMFFDdm1kNXFzelVNaGJmZ1hrRkpYWk1X?=
 =?utf-8?B?TU8rU1pvelRBdXNGODkzVXBNYW5BMDgzUHhmQ0FUTEh4ZVhacnRvNzRyRUVa?=
 =?utf-8?B?ZWZOUm5rTTVzYkU1enhVNGFqd0s0YXZLUDhIa3U4dVVMcVBseFhiYVJua1Y0?=
 =?utf-8?B?Q3F2UndCcllOSzVvbVVSQXNIYzd3Z0x0clpuRUZPcWNwWmxNcFR0dm80eHNj?=
 =?utf-8?B?bytvRUh6N2MvLzNEdk5NdktsQ3BMOU9BMllWV3pST3BJN3dlUTZiTFgyVk5x?=
 =?utf-8?B?S3paNTkvbUZycVZJTnltOTVLN1dPVHlWYXpqY05YV3dCTkp0dWlXNTV4MXlX?=
 =?utf-8?B?ZVFkaXFFTHcyM0FRajdncXRuZXBodVN0TjVDUk8zWFlHdEdlSFpRaTRVR1lh?=
 =?utf-8?B?VHg5aXdMdXF5TmxiZzlhR21DQ2Z1UGo4WEJkRmxhem56NW9RN3FFSTFZZGNq?=
 =?utf-8?B?UjBES2gybk5IbitKU1BVNC9Ec2I0NlZRU2ZsYkcyOGdna3JiS1ZTeEs4eXdW?=
 =?utf-8?B?UE9laUgvK21xcUZsZzVJNTlKWVZGSzV3RjZvK2ZscWJORGd0blpCYk5nQnhI?=
 =?utf-8?B?S2dLbXhtU3lkd1VPclExdDc4bzNSWUN5OXZtVkprQU9DU2JtcS9aMkRXeVVw?=
 =?utf-8?B?ekp3OUdKSDgyMFN5L3h5T2FGTlJFWXN4U3lLbXVKTjlEY3JMSUkxUjVGUkVJ?=
 =?utf-8?B?UEE3SG9VYWZVamRsN1pZaENoZU4yWk9NSTl4c2tjY2pmWXQva0xtUzEvdWxw?=
 =?utf-8?Q?mO9HL66+QT7t4dVI+A?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3d84b415-690e-4f6f-47d9-08df550a2c10
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:03:48.6867
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: VSwwwDw2sdmJ9jafjJny6puDnPDxwBVNLtS0W8se0ZGDtF5nW5EpEl1g55LL8WJ2UJhJ3LRKRjCrqWTgOkTW+A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR03MB911544
X-purgate-ID: tlsNG-16d1c6/1796720630-F420077B-D1C895EE/0/0
X-purgate-type: clean
X-purgate-size: 1064
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rm9sbG93LXVwIHBhdGNoZXMgYWZ0ZXIgQXJtNjQgaG9zdCBTdXNwZW5kLXRvLVJBTSBhbmQgaGFy
ZHdhcmUtZG9tYWluDQp2UFNDSSBTWVNURU1fU1VTUEVORCBzdXBwb3J0IGxhbmRlZCBpbiBzdGFn
aW5nOg0KLSBVcGRhdGUgQ0hBTkdFTE9HLm1kIHdpdGggaGFyZHdhcmUtZG9tYWluIHZQU0NJIHN1
c3BlbmQgb24gTU1VIHN5c3RlbXMNCiAgYW5kIGV4cGVyaW1lbnRhbCBBcm02NCBob3N0IFN1c3Bl
bmQtdG8tUkFNIHN1cHBvcnQuDQotIEFkZCBhbiBFeHBlcmltZW50YWwgZW50cnkgZm9yIEFybTY0
IGhvc3QgU3VzcGVuZC10by1SQU0gdG8gU1VQUE9SVC5tZC4NCi0gQWRkIGFuIEFSTSBTWVNURU0g
U1VTUEVORCByZXZpZXdlciBlbnRyeSB0byBNQUlOVEFJTkVSUy4NCg0KQWxsIHRocmVlIHBhdGNo
ZXMgYXJlIGluZGVwZW5kZW50IGFuZCBjYW4gYmUgY29tbWl0dGVkIHNlcGFyYXRlbHkuDQoNCk15
a29sYSBLdmFjaCAoMyk6DQogIENIQU5HRUxPRzogYWRkIEFybSBTdXNwZW5kLXRvLVJBTSBlbnRy
aWVzDQogIFNVUFBPUlQubWQ6IGRvY3VtZW50IEFybTY0IGhvc3QgU3VzcGVuZC10by1SQU0gc3Vw
cG9ydA0KICBNQUlOVEFJTkVSUzogYWRkIG15c2VsZiBhcyByZXZpZXdlciBmb3IgQXJtIHN5c3Rl
bSBzdXNwZW5kDQoNCiBDSEFOR0VMT0cubWQgfCAgNSArKysrKw0KIE1BSU5UQUlORVJTICB8IDEw
ICsrKysrKysrKysNCiBTVVBQT1JULm1kICAgfCAgNiArKysrKysNCiAzIGZpbGVzIGNoYW5nZWQs
IDIxIGluc2VydGlvbnMoKykNCg0KLS0gDQoyLjUzLjANCg==

