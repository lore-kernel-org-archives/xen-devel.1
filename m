Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB5E0606A686
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=MQOf09sp
Received: from list by lists.xenproject.org with outflank-mailman.1517377.1706196 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaX4N-0001d2-OG; Mon, 07 Dec 2026 11:39:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517377.1706196; Mon, 07 Dec 2026 11:39:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaX4N-0001cv-LX; Mon, 07 Dec 2026 11:39:47 +0000
Received: by outflank-mailman (input) for mailman id 1517377;
 Mon, 07 Dec 2026 11:39:46 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xaX4L-0001cl-VR
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:39:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaX4L-007dMO-5P
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:39:45 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b169af2-8faa-0a2a0a5109dd-0a2a450b9832-34
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:39:45 +0100
Received: from [52.101.65.138]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b169b00-b7e8-0a2a450b0019-3465418af42b-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:39:44 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by VI1PR03MB6510.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 11:39:36 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:39:36 +0000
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
 b=Qk+8HX7kzRkTklq9UTUpiny085ew/3Oo5D/nFOIosB7xXxnGFA9dA/oXzL1AV1hycJY21h0Vge+e0VnTcZAqmiUTVQlJvclTPL7QxYvhobqu9RwnGLMFXajcpElt21DvAWyU5UIn/Xx0N9fmuFyZophC01EeSyfVyWRc9tcZZt8IvoXeu9xElo99JKcNrHrq51agMeJLwrEaGXZIwhLKdyYpFCtKU53ak2u72iLzssD6JRpLgv9E67PukBOZ0vfPZbbRVTmK2LJGYMz2APSo3uB8lZ5dXAFw11pBwIAE7H7vB69YyHqL+5PEdg9tz1MVFKd3EPfJKCCBg1Q0B9mwjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3wr1cZuE6/RIfV/5cNbuSoQ5+ELHQLGG1/Sh8alrLro=;
 b=RjVv3ZGqJYZd7X+9k32As4D4PMiYaEhp7XWvxslqd4AR3JfiJo9lTv4mlHXcGbggAzHWfNxtydudm1qgosVFMOh+lSs8jTPbL+/eT3P4AAVQLqIyJWaYL01PPHYc/ig4kLJA+IEVX+FIpoECqN8M0h0qzylRHSQSDgoNM4bFbw1UU9dg/MjJgPi1qWH/N7lpeacr47lBqY8LbLw+DjG360ayNTRyMMtzAW35cWsIOVJFVmwb5KHJutrV5oSueMNjFxtoq7LSY6jT5tR09b7R3Fc+gW9WxcG6Lo4GEEbrbdqWEhGbQwAmMCABYoNE9DMu3PIEZS4vi0M9RjMmuVqHuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3wr1cZuE6/RIfV/5cNbuSoQ5+ELHQLGG1/Sh8alrLro=;
 b=MQOf09sp6sY92hxO/Uzd0ouoYQrCdZcjGtt6od5FnoGFRLU2fKcdxPCTMGl1zv+SDlz0h8yJ9CW9m7rzZVkf8J0xwtkL3exyXIM7fqsUh+ffR69/Flni/4TnO3pDmrGFqin3ot6yq8TzynSuXe/D59VAA7fCA8XWsdcZH2L0+rXbcMte+L4eJ5LuAs6/Iamn1Afw3QTswlmr7tG8aDXVbIrpvbM1pN8IIywQq1HqogZqYzSxhPDYLeBJCHRRYFwJVjfyrzWkMdkQb0eJoql1owjriog+HUoRCEfvDOHMzKWKlA51IG6k6kueWkmBOEMnhHbzDoYC0/FXqJ5qw2Pegg==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>, Anthony PERARD <anthony.perard@vates.tech>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Jan Beulich
	<jbeulich@suse.com>, Julien Grall <julien@xen.org>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger@xenproject.org>, Stefano
 Stabellini <sstabellini@kernel.org>
Subject: [PATCH v3] xen: compare addresses as integers in is_kernel*() macros
Thread-Topic: [PATCH v3] xen: compare addresses as integers in is_kernel*()
 macros
Thread-Index: AQHdhj+iCm0ZjHZ7wkuZNPLv+o8/Fg==
Date: Mon, 7 Dec 2026 11:39:36 +0000
Message-ID:
 <b272dd923ebcad6576bc92ba5dd08cfcc1c24eea.1796643354.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|VI1PR03MB6510:EE_
x-ms-publictraffictype: Email
client-request-id: ee5ba20a-03a2-4c96-a184-8ed683baa118
request-id: 776b42fd-3290-4fdf-d339-08df5456c543
x-ms-office365-filtering-correlation-id: 776b42fd-3290-4fdf-d339-08df5456c543
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|42112799006|10067099003|38070700021|260925022911599003|260925021911599003|260925021311599003|56012099006|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261026121527099003|261028144727099003|261102123227099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 x9VeZrM6CE6rVz6lFQ+eJ9jlJY5Wxp8ZuqNomadarMbM+lB5IsXdB9+oVr5YgdjP30osOAe5cxMSLkZgnjvh46lnvmtASR0DKXdBQt00q4iSdq8l8Np0OhT215Kb9a+XeXMaC+xe8tdwFLcEwiaD2NY/7H/DzNueg+OPiZXFp/pcnGsm66YqbWkjySpklpv9EQutMUHZ3JPkCDPBulijHBwWlCWEjELyInPL2uWgyffPWsUP/0WenXnKjAydnHx3Yl9lxBjMKZFX4+BojbnutVpmRprQT2sOpf1grrbA+dc+7KMTDrU1VxE25eIH1DXKDR/KxNWuURf4DusTdLYdFuZKtYhwG6r1Uqiy/DaIE6Tvr07QGFBwk1t9B/V5AT3NRM9rDrLzPNBkgh6xOGfQNljEdB+cYpQzRzGRW2IWOLsb8hawVfsXs+J6waWgRQ8tq7izYl4J5KYdXdA+u+wRPV2DQupG6ScuU3igjHm9HB/3vPUoXNtBtdDpShpVuW6/jWRgs/IOrG+gh+PcNH74GoJ9fC+/vXIifW5dOJQAuksC77EIVc/tW63/oFpm6dOm77vST6lTcI4VzXxweji4vo2YAIk0GuWR4j04tS53Isc79xsMHzsZyQfgOFmavaTPeuX54vu7AV7BfCnf9Vop94Cn/ECVlRuXXuK/BfXWrqr/WZUB5L0qgTp82FL9fB0dSCSJXT8dEVEn+AE15GiPiOy5emORN1oplUAchQfc8OA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(42112799006)(10067099003)(38070700021)(260925022911599003)(260925021911599003)(260925021311599003)(56012099006)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261026121527099003)(261028144727099003)(261102123227099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?NWw2Ylc3NXBpaXZXekJpZzNKanhxelZ3WGRvdUFXM1RuMGVRUUFnTHRxQmR2?=
 =?utf-8?B?K0ZoTnpqc2RCUnB5UVdOTjBSU1RjNXQ5Zjhxd1ovVWJkdEF4c0JOazdUZlRa?=
 =?utf-8?B?WHNON0F5UnNHa3JCNGFZdmpsYko4dTRBU2R2SGIyRWoxYWxUaWErVkcrYVl0?=
 =?utf-8?B?djBvbHNMMk54TkIvMVZScERJUnJTaUt1aG95WkhZUlF6RXJicGtNaHR3Yzh1?=
 =?utf-8?B?Q3FnMThtSStPK3BtWm10UU1sK3o5TmFSMmRKVHAvOWhKVDdKN3pmYSt6SkNE?=
 =?utf-8?B?UUxwYkhEVDBJbU56clhHaU5keS9VNndVMEtHVG1nL2tkRkNSUWQ0SURZdGF2?=
 =?utf-8?B?NkpOWXFOeXpNVzl3V2RsSSt2SWd1bWtRNUJMWU5XTWxjd2lVTFBYam55T2Zu?=
 =?utf-8?B?ZHg3dFFaa0NGU2l0VlhtLzBBQW9OdWlIS3JYeWpQaElnWTN2akNoZ3ZpT2w4?=
 =?utf-8?B?MndjVWcxSWJGUXJjM0pBNk5IK1N5WXB6NUxxdzNObHBtdzdsMk81ZnBuekhh?=
 =?utf-8?B?NFc1YlJqZ3VBLy9kcmJ0TXV6cVNXVmNJNGNmQytqNnRWSUYxcEcvTndtQjlj?=
 =?utf-8?B?RnkrMUNDK0phVVhYYVgzZkw4TFNGblgwVUtBVGpka0pxVk0ydUVnNGlHRzZH?=
 =?utf-8?B?eFNoakd1ankxZ1VTYXBheVBaakJCZjBBeFlvUElJRDlWNUhkaDN1c2EzM3R5?=
 =?utf-8?B?WlUvbmhCYkdtMS9Mckg1enJzOWVmY0tMRnh2M0RKaTR6eDF0d1FBSWxvQ3Ay?=
 =?utf-8?B?dFhSaU9DWFV2cHpTRFJMVTJLQXBxd3IyTGRUaytPRHZjMEVTK2lkVjVGbzNO?=
 =?utf-8?B?WTRQY2h3QVhSUnpabTgrQnRmdnhLT3VYbU9rK0RCQ3ljVlRjRzJaSVZOaWpM?=
 =?utf-8?B?d25DN3QzSmlZVEc4R09XMXNsUjQ5NXgwRFIzUlFod0svZzNTUG1IVGU3L2FE?=
 =?utf-8?B?SEdJZExPUlp0ZktqaXhudDErbUtlRWJsY0Y1bityVWpvSzEzTEZadmJYZ1V1?=
 =?utf-8?B?eHhyUzFzSWFFWmJqQnJONXR6WVRCWkZ4ZzhiRFlHZG9SVUJ2M0xBQXFXU0xT?=
 =?utf-8?B?WmlsZHl2cFo0RmdxQ2dYZHRBWEJ5M1Z5Ym1UZVRsbEdtVS81cG5tMlJHY1pG?=
 =?utf-8?B?Z0ZRcmtabnNRRCtqaDljSkNmcmxxWkoyRlQxNXY1YTlDN0ZvckFsQjI2SGs3?=
 =?utf-8?B?WnI5ZkZlTFROMFBpWjFUNk1TYVpidnFvcXVNUmR2ZldvdGxBYnZJZnFHKzVF?=
 =?utf-8?B?Q01sbk43QVR6Z2M1a285ZHc1NkNhNDluVGlHdkdEc2d0SjlLUUpveUw3L2R1?=
 =?utf-8?B?TjVLQkI5YklnNXBwbzZsbERweVhDV1VMampjR21DTUZBUk82cHh0VzV2cmov?=
 =?utf-8?B?ajNnWStEWUM1ZzJJcTRLQVZJUFUrQTdsNnljTWlCYXZkSVoyUWFPeDA2UEwx?=
 =?utf-8?B?K3BaZjNyb25zTzYxZmY5UjljelVuNDJLRkxZdElFbUNWS3p5RHhFZkx5V0ty?=
 =?utf-8?B?dXpLUGZ6ZTVHZFdEQjV0UnlUdFl5UDJibnVaSkJhY1VEODAzaS9KTDJqN3F4?=
 =?utf-8?B?SlBveXhta1VpcE5zY2hndk1ySTI4TUhkL2pPNGJHaVNHemZRVWd1ZXYrNHAv?=
 =?utf-8?B?Y0RTZE1PMmQ5Uldmb3Rkb005c1B1UzR5VHc4OWFXZzZEMFhld1ROQllidFFW?=
 =?utf-8?B?MmxhRndWT3hNOS9DNzJENUhvV3JUcjRaOVZrNzVXRHBrZXpkUnIvUFBIdGgy?=
 =?utf-8?B?T3NKN1lCb0sxWXFFRElwaEp6MTAyNWt2NmdsUkJJRk14ZkVPbmhTanM3blFB?=
 =?utf-8?B?TnVheEhDMWw1S2tKOEhmMndrZ2VzUmtOa2VIbE9tcHN2cWZsWjBGSXErcGpo?=
 =?utf-8?B?dUhvNkdqLzVieFlhNTJ5bE91MmNEVVhldHJFU01jYWEwTVNXSmhrL3JTOFJR?=
 =?utf-8?B?ekRCZ3AwdWtXNTNHS2c5VCtRN0RMaVNYbUs5UnRrNFlwTTAwTW5rTHVVNHhZ?=
 =?utf-8?B?T3NzL21NTWxsK0ZkVmRpeEFoWUkzM1g3VEZ0YU5oY09xd1crZzZXRlFvbFF3?=
 =?utf-8?B?dG5rSUlwZEM3MWZNS1U2ZkdUMHFNUC95Uktrc3ZaWVA2b1c4dXZsMHlHZDBq?=
 =?utf-8?B?MXFDTDFkSkpvNzNQd01UTG95b3piZEVsWVNJTXpNZG9sb2VNbmc4R3ExeWZ1?=
 =?utf-8?B?NlB0dkFjTE9jVGRNbUdzd0RNek9RbStveGlUbTloeDFiemNjU2JKTmJMajdj?=
 =?utf-8?B?Y21DdUcyVmQrTmF5Skc4eGQvTTh5VzhHYXU1NnZiVFB1M2xmT0ZYWXUwY056?=
 =?utf-8?B?MUJobC83S0M5eWtqa01JeDJPNm5NUkRhaW9sQVNmYVFiMSs2YS9GeklrUk1O?=
 =?utf-8?Q?atO5X7VppzQel8/I=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 776b42fd-3290-4fdf-d339-08df5456c543
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:39:36.2749
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7O1kc49VrzcHaQQA6nUDfp6nXdzVBMgHiMgzXp+RqjdigLnIvjLijxql1q0hgocj9dzeMmriGgPSHHW7VozGn91RqngfjdXBMwMY/zUA8iA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR03MB6510
X-purgate-ID: tlsNG-42698a/1796643585-1A2C49EA-A6AFD285/0/0
X-purgate-type: clean
X-purgate-size: 4566
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUlTUkEgQyBSdWxlIDE4LjMgc3RhdGVzOiAiVGhlIHJlbGF0aW9uYWwgb3BlcmF0b3JzID4sID49
LCA8IGFuZCA8PSBzaGFsbA0Kbm90IGJlIGFwcGxpZWQgdG8gb2JqZWN0cyBvZiBwb2ludGVyIHR5
cGUgZXhjZXB0IHdoZXJlIHRoZXkgcG9pbnQgaW50bw0KdGhlIHNhbWUgb2JqZWN0Ii4NCg0KVGhl
IGlzX2tlcm5lbCgpLCBpc19rZXJuZWxfdGV4dCgpLCBpc19rZXJuZWxfcm9kYXRhKCkgYW5kDQpp
c19rZXJuZWxfaW5pdHRleHQoKSBtYWNyb3MgY2hlY2sgd2hldGhlciBhbiBhcmJpdHJhcnkgYWRk
cmVzcyBsaWVzDQp3aXRoaW4gYSBzZWN0aW9uIG9mIHRoZSBYZW4gaW1hZ2UgYnkgY29tcGFyaW5n
IGl0IGFnYWluc3QgbGlua2VyLWRlZmluZWQNCnNlY3Rpb24gYm91bmRhcmllcy4gQXMgdGhlIGFk
ZHJlc3MgZG9lc24ndCBuZWNlc3NhcmlseSBwb2ludCBpbnRvIHRoZQ0Kc2FtZSBvYmplY3QgYXMg
dGhlc2Ugc3ltYm9scywgdGhlIGNvbXBhcmlzb24gb2YgcG9pbnRlcnMgaXNuJ3QNCmd1YXJhbnRl
ZWQgdG8gaGF2ZSBkZWZpbmVkIGJlaGF2aW91ci4NCg0KRG8gdGhlIGNvbXBhcmlzb25zIG9uIHVu
c2lnbmVkIGxvbmcgaW5zdGVhZCwgcmVseWluZyBvbiB0aGUgY29udmVyc2lvbg0Kb2YgYSBwb2lu
dGVyIHRvIHVuc2lnbmVkIGxvbmcgbm90IGxvc2luZyBpbmZvcm1hdGlvbi4gVGhpcyBhZGRyZXNz
ZXMNCnRoZSB2aW9sYXRpb24gb2YgdGhlIHJ1bGUgYXQgaXRzIHJvb3QsIHJhdGhlciB0aGFuIGRl
dmlhdGluZyBpdC4NCg0KU2lnbmVkLW9mZi1ieTogRG15dHJvIFByb2tvcGNodWsgPGRteXRyb19w
cm9rb3BjaHVrMUBlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MzoNCi0gY29tcGFyZSBhZGRy
ZXNzZXMgYXMgdW5zaWduZWQgbG9uZyBpbiBhbGwgaXNfa2VybmVsKigpIG1hY3JvcyBpbnN0ZWFk
DQogIG9mIGRldmlhdGluZyB0aGUgcnVsZSwgdG8gYXZvaWQgdGhlIHZpb2xhdGlvbiBhdCBpdHMg
cm9vdA0KLSBkcm9wIHRoZSBFQ0xBSVIgZGV2aWF0aW9uIGFuZCBpdHMgZGV2aWF0aW9ucy5yc3Qg
ZW50cnkNCi0gdXBkYXRlIHRoZSBjb21taXQgc3ViamVjdCBhbmQgbWVzc2FnZSBhY2NvcmRpbmds
eQ0KDQpUZXN0IENJIHBpcGVsaW5lOg0KaHR0cHM6Ly9naXRsYWIuY29tL3hlbi1wcm9qZWN0L3Bl
b3BsZS9kaW1hcHJrcDRrL3hlbi8tL3BpcGVsaW5lcy8zMTYzODM0NjQxDQotLS0NCiB4ZW4vaW5j
bHVkZS94ZW4va2VybmVsLmggfCAyNCArKysrKysrKysrKystLS0tLS0tLS0tLS0NCiAxIGZpbGUg
Y2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQg
YS94ZW4vaW5jbHVkZS94ZW4va2VybmVsLmggYi94ZW4vaW5jbHVkZS94ZW4va2VybmVsLmgNCmlu
ZGV4IDM3OGYyMWMyNDcuLjZiYmFjZDBlZTkgMTAwNjQ0DQotLS0gYS94ZW4vaW5jbHVkZS94ZW4v
a2VybmVsLmgNCisrKyBiL3hlbi9pbmNsdWRlL3hlbi9rZXJuZWwuaA0KQEAgLTQyLDMwICs0Miwz
MCBAQA0KIA0KIC8qIFNBRi0wLXNhZmUgKi8NCiBleHRlcm4gY2hhciBfc3RhcnRbXSwgX2VuZFtd
Ow0KLSNkZWZpbmUgaXNfa2VybmVsKHApICh7ICAgICAgICAgICAgICAgICAgICAgICAgIFwNCi0g
ICAgY2hhciAqX19wID0gKGNoYXIgKikodW5zaWduZWQgbG9uZykocCk7ICAgICBcDQotICAgIChf
X3AgPj0gX3N0YXJ0KSAmJiAoX19wIDwgX2VuZCk7ICAgICAgICAgICAgXA0KKyNkZWZpbmUgaXNf
a2VybmVsKHApICh7ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBc
DQorICAgIHVuc2lnbmVkIGxvbmcgX19wID0gKHVuc2lnbmVkIGxvbmcpKHApOyAgICAgICAgICAg
ICAgICAgICAgICAgIFwNCisgICAgKF9fcCA+PSAodW5zaWduZWQgbG9uZylfc3RhcnQpICYmIChf
X3AgPCAodW5zaWduZWQgbG9uZylfZW5kKTsgXA0KIH0pDQogDQogLyogU0FGLTAtc2FmZSAqLw0K
IGV4dGVybiBjaGFyIF9zdGV4dFtdLCBfZXRleHRbXTsNCi0jZGVmaW5lIGlzX2tlcm5lbF90ZXh0
KHApICh7ICAgICAgICAgICAgICAgICAgICBcDQotICAgIGNoYXIgKl9fcCA9IChjaGFyICopKHVu
c2lnbmVkIGxvbmcpKHApOyAgICAgXA0KLSAgICAoX19wID49IF9zdGV4dCkgJiYgKF9fcCA8IF9l
dGV4dCk7ICAgICAgICAgIFwNCisjZGVmaW5lIGlzX2tlcm5lbF90ZXh0KHApICh7ICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcDQorICAgIHVuc2lnbmVkIGxvbmcgX19w
ID0gKHVuc2lnbmVkIGxvbmcpKHApOyAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KKyAgICAo
X19wID49ICh1bnNpZ25lZCBsb25nKV9zdGV4dCkgJiYgKF9fcCA8ICh1bnNpZ25lZCBsb25nKV9l
dGV4dCk7IFwNCiB9KQ0KIA0KIC8qIFNBRi0wLXNhZmUgKi8NCiBleHRlcm4gY29uc3QgY2hhciBf
c3JvZGF0YVtdLCBfZXJvZGF0YVtdOw0KLSNkZWZpbmUgaXNfa2VybmVsX3JvZGF0YShwKSAoeyAg
ICAgICAgICAgICAgICAgIFwNCi0gICAgY29uc3QgY2hhciAqX19wID0gKGNvbnN0IGNoYXIgKiko
dW5zaWduZWQgbG9uZykocCk7ICAgICBcDQotICAgIChfX3AgPj0gX3Nyb2RhdGEpICYmIChfX3Ag
PCBfZXJvZGF0YSk7ICAgICAgXA0KKyNkZWZpbmUgaXNfa2VybmVsX3JvZGF0YShwKSAoeyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBcDQorICAgIHVuc2lnbmVkIGxv
bmcgX19wID0gKHVuc2lnbmVkIGxvbmcpKHApOyAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
IFwNCisgICAgKF9fcCA+PSAodW5zaWduZWQgbG9uZylfc3JvZGF0YSkgJiYgKF9fcCA8ICh1bnNp
Z25lZCBsb25nKV9lcm9kYXRhKTsgXA0KIH0pDQogDQogLyogU0FGLTAtc2FmZSAqLw0KIGV4dGVy
biBjaGFyIF9zaW5pdHRleHRbXSwgX2Vpbml0dGV4dFtdOw0KLSNkZWZpbmUgaXNfa2VybmVsX2lu
aXR0ZXh0KHApICh7ICAgICAgICAgICAgICAgIFwNCi0gICAgY2hhciAqX19wID0gKGNoYXIgKiko
dW5zaWduZWQgbG9uZykocCk7ICAgICBcDQotICAgIChfX3AgPj0gX3Npbml0dGV4dCkgJiYgKF9f
cCA8IF9laW5pdHRleHQpOyAgXA0KKyNkZWZpbmUgaXNfa2VybmVsX2luaXR0ZXh0KHApICh7ICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgXA0KKyAgICB1bnNpZ25l
ZCBsb25nIF9fcCA9ICh1bnNpZ25lZCBsb25nKShwKTsgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgXA0KKyAgICAoX19wID49ICh1bnNpZ25lZCBsb25nKV9zaW5pdHRleHQpICYmIChf
X3AgPCAodW5zaWduZWQgbG9uZylfZWluaXR0ZXh0KTsgXA0KIH0pDQogDQogZXh0ZXJuIGVudW0g
c3lzdGVtX3N0YXRlIHsNCi0tIA0KMi40My4wDQo=

