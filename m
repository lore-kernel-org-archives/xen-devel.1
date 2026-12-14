Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6089606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=sIWFu9LM
Received: from list by lists.xenproject.org with outflank-mailman.1530654.1713266 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI7-0002GV-3b; Mon, 14 Dec 2026 20:04:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530654.1713266; Mon, 14 Dec 2026 20:04:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI6-0002Ff-Sh; Mon, 14 Dec 2026 20:04:58 +0000
Received: by outflank-mailman (input) for mailman id 1530654;
 Mon, 14 Dec 2026 20:04:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI6-00026n-0J
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI5-00EeII-Cf
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:57 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bdb-e002-0a2a0a5209dd-0a2a4502882e-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:57 +0100
Received: from [52.101.72.111]
 (helo=AM0PR02CU008.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be9-4900-0a2a45020019-3465486ffcea-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:57 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AM0PR03MB729782.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:55 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:55 +0000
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
 b=woYRBn5V2wG7FG5P79jX335tsd3u9MU3oQ3JOjbHlaejPLL1MvnuDC/xlknUfL4EBnbdRk3JCn2sZaY0v+uPg3YphUWTdJRbbunHaJ3vkpxys85+k7HOX7kfvU3U1EMYn9FKY50m0v0s9vR5r+Gi9Op5+CzIv/M59deDc21bwOUuhhGo6XZebwr2B3KJeUW3hlLcQeY32iN1QjYR5VaFEabyRPCoQQHxm43zbY+YUfKncayS43MmitDscxCrcjcLFNmgIBPzShLKbU70Y4NMsTaMFIYFVeOp8lzyG5KL+Nzu6fKomxoK9YDh6xDiOV1TY2fYlMoFRXI4f+SqKG2JRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zpf7171HH3Pk1RFipu3PpYtF6Sx2xH5bwTEri6agYMc=;
 b=sh4ndAJW174/lgo+V8pHKEmmrp49wI+23aFN+7+Hpf8+0LOfekhhgga6Yhri5MP+isbzMrqOG/Yz3KR88bYGDiw61O0yGAOwSTSEMY/kjMn2Nnpyvt7eGzuf4b9k7googastjzcSQAC/SPEA6nX9JLO74efuKpuzq4DjDoTVcPaNaGtUAGFR1HJUfxqmb4Je10LqI4SO9Zw9w95Y1hHiRrUITPqXbqf6AZvy9HwTDouE4bjMX8nHYrDcnj+LJWsrLPqQU9KAZUypxcfBDfV/BOxln3BxggBZk9jRtflaHOrBrdTG3uUT8ma0AgUjRn3RZRgsZL7wJnkQpCU4UkzwUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zpf7171HH3Pk1RFipu3PpYtF6Sx2xH5bwTEri6agYMc=;
 b=sIWFu9LMDOqEL0veBaV/tIkS0UrRts8wWfA7BVoVHvChI7W/TnZkXyXWuVt+YHEMe4MTdKhQ0P3NOWgbEFWfQx3WA2gJOhEXfUCm5red6Rm0Lg21UZSMblYyro4vAYJjmxMqust1Rp7HicUcpZ32ViOGA20jGW3JKrB0mmA83jFhyHMFEacIo8x9JL6De+JuTlbW3NfV0/tDsb18IqeUpwdXC5BcLG72J6DieVw8F6wTjLS3rlHOo/as7Rt0iwLzLlL/utRyK1KO4BAaoKahQLefMoyw0m0p5WmYp3lWgCt4hS40Co7VtDtNl15UQJnfGRK6Tvdk6pqt4rcDxsVP9w==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Nicola Vetrini <nicola.vetrini@bugseng.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>, "michal.orzel | Guest"
	<michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, Julien Grall
	<julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>,
	Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
Subject: [PATCH 05/21] eclair: set the STD.macident limit
Thread-Topic: [PATCH 05/21] eclair: set the STD.macident limit
Thread-Index: AQHdjAZjqFZeHZ561EOF6pZ/yyCVHw==
Date: Mon, 14 Dec 2026 20:04:55 +0000
Message-ID:
 <1e035e95fe5fc2d042bcb4a372f125e65fadd3d3.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AM0PR03MB729782:EE_
x-ms-publictraffictype: Email
client-request-id: 8b30017d-0b7a-481d-a93d-00e2528beb65
request-id: 0de2d557-3a7c-4597-4857-08df5a1d85e4
x-ms-office365-filtering-correlation-id: 0de2d557-3a7c-4597-4857-08df5a1d85e4
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|7416014|1800799024|23010399003|366016|56012099006|11063799006|261009223027099003|38070700021|22082099003|18002099003|261028144727099003|261102123227099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261026121527099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info:
 FnAeUPIICELVHUlH3OzQsRsyb1JJE2VSi1McKFc9qooblO3uTP2vyillNJRUpt1+pnFDNGfNqLRqeT+d4WdW5A+QvfqsoXt2bMmCUXpB5J8gMx+m3D5Jr/6mmPhiZZ/3Ye5Y5S+26P82dC+X9AMkHK8z8p1dehN6RFZOnDTa637l3vBoyolGV4By5tbMQ26ebHMk6ZEcXsPDcSmstOlAcSE/FhrtIcGpqfQ4BN7L2DO92cRJQXG909TsXodPIKTg1h5Lyz3vo9kmpVwEblE8EkyAdGOboXgVGESlIapFf9v62YMi9aGuxWHgSmBNRm/CAq/zQBZyMKhWtONZtgRivZGKtSEv5iRCNfK+78FtoOe9nOfSBkx99hCBtrwXb4/uJ/wCDy8ZAa/a2wH2uhUs+tOP1/9UCjWHb+mf4bk5KP+3fJ/s8CLgp5Qgew+6HtDXzCBGACbNd7KozH4MYk+kQm4Ea2m+8QtQiOOJWV6kLsskv7ZK9huPILZg1IhPkaM2B3WmpWRPrSvBI+/SqX2DLLe39cpelyYdbk0M7hf5W1LzqaPavO+PeI29lNhrdIxOSxnjdhkyEkFoPoLhIg0vOvWcCtuttZEZ1TbgQEbmApAOoTD9O01f/pB4d4loc1OD5aqQrrc6K4D/j0oMJ5rGYV2zCDRoSEf0t2bOr5VXlaZxuzt7JWt5Z10ZatFPuv3Xvz/Nkj7u9lWimN5SWDGZ2uCQPcTzAz2A/uljGjVVn8Y=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(7416014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?QXNLeGl0cmd2K2FJRlRTbUloVVArZGxxR0I1czgwbGdkZ1Z2MHExQ3BTT1Vz?=
 =?utf-8?B?Z3BxcnFPU2NKckcydi9STzROM01NOWlBRnAvZWhaYUpWa1UyUzNkbU1JWlE2?=
 =?utf-8?B?NldsSDVBdzhGMkkrY01DMFYvQTdSL0J4UkZDTE5mRkZHeTVGQ3NpWk9xdnlv?=
 =?utf-8?B?ajVFV3k1Z3RhTksweGR5Uy82bk1vNTV0MG9SU1RweU1FVGZVWnNiUllTd2x2?=
 =?utf-8?B?aHZ5bGJock44aFZIQ29xd085ZGxrZUFRMklhL2s3b2cxZE83QjNQdHBGcFM5?=
 =?utf-8?B?K3U0U3ZJQnFpSzN5NnEvcmV5SlRkM3hSeWRHUkRPeXowQklINWpyaGRPd1lw?=
 =?utf-8?B?Vi9GbFNVZURFdlh5R0lSUW93WjdFRE96eWZETFRNaDI1RFVibWNBMzhlMktt?=
 =?utf-8?B?a3k0Y3htK1p2TFNFN1dhTStaUW16S2tWTm1VVUljSjFKVzIzajUzQityVEsv?=
 =?utf-8?B?dDdRVVUxakpTZi9ZZTRDZ3hMNkJwUGFXRCtlci9hMkhqOEM2d1VaWUtGcXJx?=
 =?utf-8?B?NXVJT1M0V295U3FOVUZNQUdlTWx3ekhORGlNQlBvditPM2lFZG8vWVU0TFBh?=
 =?utf-8?B?M2xubU5PZ1ZiZ21VMCtPT0NGOXBwNUpJbGNNSzNIMTlxeDI3SU93NXV2d1Fv?=
 =?utf-8?B?bXowMFN4NTRQNlpYQkZmTWF1NTdWWmJjTjZra3BlVUlNbWxwVDlLK28rcjFR?=
 =?utf-8?B?WE9DZkhlN2RPOGlodm1OU0llWEZmS2hjZHFoQ0pXVWl1M1lWWStGUFFZUWlH?=
 =?utf-8?B?TUI0UndmdXZrNG5SN1N2M3kyODFpQlJOYkVUL0VYQTVxdFcvSDlSTXhONmp0?=
 =?utf-8?B?eEh1WmdXaVJsSUFxaDlUMTNpZFVwWGZVVEJ1enpPWHRwVldsQmpBU3NMR25x?=
 =?utf-8?B?dmNZVHJmRk0wMUhOZjllT1RjQm43blpKYmlmcEFsS21oRjdyMTRLNUpjZ0Vp?=
 =?utf-8?B?c2t3S0k1R3RtNDdnT0U2KzgzOEh6K1liVWRLalZJRWUvaFg1eExqVUI3ZEM0?=
 =?utf-8?B?bUJwWS9FeTFXNVFXbitZRkVnR2ZsL0l0Q0lSWEFVVXZhQk02cTlma0NCLzlR?=
 =?utf-8?B?RVZCMENBWDl6T3F4ZmlnZWRKQ0hPbFdvd1Vxc093WDA4eXdWK2V2NHhEeFhK?=
 =?utf-8?B?S1BpNVlMNks3ME9kMmtoWVp5QUxuWTBsK0RtSVJDWFIwY01IVnJmZ0oxUlpZ?=
 =?utf-8?B?eEtxYVFxQmp6bEdBdzJWZm1jdS9sWk8remNEbzMwTjNVZk9hZHhUSW1wcXVF?=
 =?utf-8?B?TUp2cVREcWl1elVla2xPV2ovZDQwU1hxOHBEcWJBTno3bzFwS0Y5d08rZmtH?=
 =?utf-8?B?VldRa1F2OFB3NldMRytwRWRMNmtObVl6NUxPK2V4b1RCSDNwd2c1VEd5ckdz?=
 =?utf-8?B?Um1ZaG9mQktrb2FTSmhMNEhqMGdNSjA5K3Y5Lzc5ZmUrK0ZmRzYxZDQxRHh0?=
 =?utf-8?B?cmNxR2VWcVBJY1drYVRST1pCQ24xd1lxM1RybForS3drZWlBNzBRK0w1c05Y?=
 =?utf-8?B?bzFhcVp3ejBjM1ljRW1vRVVDSjBsdWNoTVJJdW95SWt4cGwvZ3o4QnZHcE5m?=
 =?utf-8?B?aER4SmhQV2lvR2hoclNLZFZlbDBOTVVsUkYxbStpWmd5V2NqSHJjV0pZSnZI?=
 =?utf-8?B?RzhoMy9MQXVVc3dBaVZOSzBlRmNTTEVHeGdXZHEvUFNsRW91RG0vUHlLTFB3?=
 =?utf-8?B?eFJrd0toTDdnM3hmV1pPRExKSFVQZ3dFVXVCT2ZsdCtlaWY1SjF3anppT2Rq?=
 =?utf-8?B?QWRITmJ5OUZmbDBTREJRRk9iNk1FYkMrMXVIa3pjbWdzc2lvZDBCN0UrQXlK?=
 =?utf-8?B?TjljcWFjd29YTHRrdjcxYzN6VlArd3A5ZjVXdlA4MlRNZXdqYzZWcDF5V1Z3?=
 =?utf-8?B?YVlwUk9kTWxjZTYvT0RkeDRoNXdOc2pJd0VSZmJ2Z1pQL2l4U1JtWEI0QVcw?=
 =?utf-8?B?TmRNOXRSaktwVllDeHk5aUwvQWVjMHUvTUV0dkRRL2lOcXFHZFlnemg0ekZZ?=
 =?utf-8?B?Ui9YeFBOVlhPRXpwUlp6NlpOWHRqek9VZE9PNFlJOWpsNjdMeVlJdVdkVGpx?=
 =?utf-8?B?TjRtaTd4YzB4N0lGUlRlUG9WMHJ5MXkwV29ROG5tMm1YWU1mUXdhQ09wS1Jj?=
 =?utf-8?B?a0Z2Y1ZuejZaM1VOcmRnaEJ2VHFRS2ppVk41Tnh6N01NaWhuYUxBYVY1NHo5?=
 =?utf-8?B?TFYwTGZhamtGNHp1ak83RFhMYzQvYVZDYzBwSDdKbXJ6RmpDbFR4cFFPT29K?=
 =?utf-8?B?ZGdYdlFYRER2WnRiUHdJdnZWU25RNmIyL2Nod3NQVUdwb1hlbnJwa0JsMmU3?=
 =?utf-8?B?YXUweHVUSTBqNGJDTmZjQS95dEtGRzJVNGYvajhDVDBUMmdtV1U4RWY3SjlY?=
 =?utf-8?Q?l3jvyted/dGF2SzM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0de2d557-3a7c-4597-4857-08df5a1d85e4
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:55.6312
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zra2/64Oq7BUZ9DTH+hGCTYzOR7wLQjhSKdA0Z9UtBqNmt/6oJFaDEldNL8cszdqwcedOvDM3SLS132u+kk2FoHg7PnsENlO5C7yEaSxGQg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR03MB729782
X-purgate-ID: tlsNG-720697/1797278697-333936C6-39D9227B/0/0
X-purgate-type: clean
X-purgate-size: 2690
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTmljb2xhIFZldHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KDQpHaXZl
IEFSTTY0IGFuZCB4ODZfNjQgYW4gODE5MiBsaW1pdCBvbiBtYWNyb3MgZGVmaW5lZCBpbiBvbmUN
CnRyYW5zbGF0aW9uIHVuaXQsIGFuZCBkb2N1bWVudCBpdC4gVGhpcyByZXBsYWNlcyB0aGUgcGxh
Y2Vob2xkZXINClNURC5wcGlmbmVzdCBlbnRyeS4NCg0KU2lnbmVkLW9mZi1ieTogTmljb2xhIFZl
dHJpbmkgPG5pY29sYS52ZXRyaW5pQGJ1Z3NlbmcuY29tPg0KU2lnbmVkLW9mZi1ieTogRG15dHJv
IFByb2tvcGNodWsgPGRteXRyb19wcm9rb3BjaHVrMUBlcGFtLmNvbT4NCi0tLQ0KIGF1dG9tYXRp
b24vZWNsYWlyX2FuYWx5c2lzL0VDTEFJUi90b29sY2hhaW4uZWNsIHwgNSArKystLQ0KIGRvY3Mv
bWlzcmEvQy1sYW5ndWFnZS10b29sY2hhaW4ucnN0ICAgICAgICAgICAgIHwgNSArKysrKw0KIDIg
ZmlsZXMgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0t
Z2l0IGEvYXV0b21hdGlvbi9lY2xhaXJfYW5hbHlzaXMvRUNMQUlSL3Rvb2xjaGFpbi5lY2wgYi9h
dXRvbWF0aW9uL2VjbGFpcl9hbmFseXNpcy9FQ0xBSVIvdG9vbGNoYWluLmVjbA0KaW5kZXggMTUz
ZTk2ZjJiMi4uZTRhNTRiYWM1ZiAxMDA2NDQNCi0tLSBhL2F1dG9tYXRpb24vZWNsYWlyX2FuYWx5
c2lzL0VDTEFJUi90b29sY2hhaW4uZWNsDQorKysgYi9hdXRvbWF0aW9uL2VjbGFpcl9hbmFseXNp
cy9FQ0xBSVIvdG9vbGNoYWluLmVjbA0KQEAgLTE4Niw4ICsxODYsOSBAQCBleHRfc2l6ZW9mX2Fs
aWdub2Zfdm9pZF90eXBlIg0KIC1jb25maWc9U1RELmluY2xuZXN0LGJlaGF2aW9yKz17Yzk5LCBH
Q0NfWDg2XzY0LCAzMn0NCiAtZG9jX2VuZA0KIA0KLS1kb2NfYmVnaW49IkZJWE1FOiB3aHkgaXMg
QzkwIHVzZWQ/Ig0KLS1jb25maWc9U1RELnBwaWZuZXN0LGJlaGF2aW9yKz17YzkwLCBHQ0NfWDg2
XzY0LCAzMn0NCistZG9jX2JlZ2luPSJTZWUgU2VjdGlvbiBcIjExLjIgSW1wbGVtZW50YXRpb24g
bGltaXRzXCIgb2YgIkNQUF9NQU5VQUwiLiINCistY29uZmlnPVNURC5tYWNpZGVudCxiZWhhdmlv
cis9e2M5OSwgR0NDX0FSTTY0LCA4MTkyfQ0KKy1jb25maWc9U1RELm1hY2lkZW50LGJlaGF2aW9y
Kz17Yzk5LCBHQ0NfWDg2XzY0LCA4MTkyfQ0KIC1kb2NfZW5kDQogDQogLWRvY19iZWdpbj0iU2Vl
IFNlY3Rpb24gXCI0LjEyIFN0YXRlbWVudHNcIiBvZiAiR0NDX01BTlVBTCIuIg0KZGlmZiAtLWdp
dCBhL2RvY3MvbWlzcmEvQy1sYW5ndWFnZS10b29sY2hhaW4ucnN0IGIvZG9jcy9taXNyYS9DLWxh
bmd1YWdlLXRvb2xjaGFpbi5yc3QNCmluZGV4IDk4MmM1YzY2NzYuLjZmZmQxMDQ0MzcgMTAwNjQ0
DQotLS0gYS9kb2NzL21pc3JhL0MtbGFuZ3VhZ2UtdG9vbGNoYWluLnJzdA0KKysrIGIvZG9jcy9t
aXNyYS9DLWxhbmd1YWdlLXRvb2xjaGFpbi5yc3QNCkBAIC0yOTgsNiArMjk4LDExIEBAIFRoZSB0
YWJsZSBjb2x1bW5zIGFyZSBhcyBmb2xsb3dzOg0KICAgICAgLSA2Mw0KICAgICAgLSBTZWUgU2Vj
dGlvbiAiNC4zIElkZW50aWZpZXJzIiBvZiBHQ0NfTUFOVUFMLg0KIA0KKyAgICogLSBOdW1iZXIg
b2YgbWFjcm9zIHNpbXVsdGFuZW91c2x5IGRlZmluZWQgaW4gYSBzaW5nbGUgdHJhbnNsYXRpb24g
dW5pdA0KKyAgICAgLSBBUk02NCwgWDg2XzY0DQorICAgICAtIDgxOTINCisgICAgIC0gQXMgc3Rh
dGVkIGluIFNlY3Rpb24gIjExLjIgSW1wbGVtZW50YXRpb24gbGltaXRzIiBvZiBDUFBfTUFOVUFM
IHRoZSBvbmx5IGxpbWl0IGlzIGF2YWlsYWJsZSBtZW1vcnksIGJ1dCBhbiBhcmJpdHJhcnkgdGhy
ZXNob2xkIGlzIGVzdGFibGlzaGVkIHRvIGF2b2lkIHVuY2hlY2tlZCBncm93dGguDQorDQogDQog
SW1wbGVtZW50YXRpb24tRGVmaW5lZCBCZWhhdmlvcnMNCiBfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXw0KLS0gDQoyLjQzLjANCg==

