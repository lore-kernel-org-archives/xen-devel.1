Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C548606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:16:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Kp7msMaD
Received: from list by lists.xenproject.org with outflank-mailman.1530971.1713545 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFGk-00008f-Vb; Mon, 14 Dec 2026 23:15:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530971.1713545; Mon, 14 Dec 2026 23:15:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFGk-00008Y-Ru; Mon, 14 Dec 2026 23:15:46 +0000
Received: by outflank-mailman (input) for mailman id 1530971;
 Mon, 14 Dec 2026 23:15:46 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdFGj-00008R-QV
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:15:46 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFGi-00Ga7J-MH
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:15:44 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207873-bab6-0a2a0a5309dd-0a2a45029eda-24
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:15:44 +0100
Received: from [40.107.130.81]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2078a0-4900-0a2a45020019-286b8251b4bf-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:15:44 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DB8PR03MB6187.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:15:42 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:15:42 +0000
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
 b=EpoehVXBsYp+V9uImv2TWD/30Oc0Gl4i/fjYbAD4BJ9lzGR2rfhCmh7VNmbmjzEyzt5cYDwpRB0koZXn0B39ahrcqOPM1vm/C18YaCh4Bz/+EnUFCugWu+joVRxXgFDtY/vdGFUH00ZRHEr/Rf3dC4iqFu2mhf+RvjS1BCM1GCV2TiGmBGKm3JV5rO34FROA/gD4T1Iw2rD8RfFw1PLFdxXcj0dGL5B1wjlLziqf6LKnXShqIA0Dw16fH5/W3F0+EjDizKzZ0zmZEMDmLZOSfD0EnY3qKTzZxxxP1KCpeA9fbs36Wme9kIw5I0f2vpK2JikLfDMxwZi+OzXyut5PLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Vv+xWM/y/BrdC1iFtxxeyUQo3miQPkptebUe4RXebfM=;
 b=QtDfcOxqJLjk1uWq+fffSDGkYyWiSAZlDFlDDCyDkpetgUWaIfofXgX2WQAbtOCgBXs8fCqWakB4XxvhOXHQbec/zNhjWYfOrwbCkWMJwRwD+2NKcKnfGh6ek5JUKHxIBzcUVV1pUupKLSii1dwq+7mXVUgvtCe2zhFJQQhLSEd7gOhBiaHNAzXD9wsb0+4MXN2IPYtio7W+M9kFIQgdfSL0Vd/1udbsk3S2g75j+eVnZjPVdCBqzfWzDCGeGWAjQ/AObqXFYEPOfYuHGj7M+fiwuUBv8MwTL/LcfM3O9gOOJxRFAq5Z0TFBx1/TkYVbh6sHrrspS2yHPjuU5aWRow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Vv+xWM/y/BrdC1iFtxxeyUQo3miQPkptebUe4RXebfM=;
 b=Kp7msMaDYQTUH4ouvR1AC50Kajz+xISWBDailSu7TJQhoxMjUc4uT6zwfu7BJwZZe1gYEi3yasALCWy7IKr2VPDm/op/OkiMsFMHP0kxT15k4ztS4+xMXNzkSRfo8fznaxndTnX81qOZOKk8jYGO395/L+4/YJP25z0fjuiRrRyhY7qC+iE8KsSh0P0HOLpLBMdx1mdouDv0KBEjvvobR+7DLmWqBwoWKH82rifOCf8ti2MImIIeg/Fu657MxxD3kdifjXOPtL+0suFR0DYSnYM8NHDia5byecoK5y4ENtXe6lAx4NxjLET4E6nsPI96cOiOpjecYqaFkoBOlX/2yA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH v2] xen/arm: its: allow the maximum representable event count
Thread-Topic: [PATCH v2] xen/arm: its: allow the maximum representable event
 count
Thread-Index: AQHdjCEKGcowz0pq/kW8xUFJvncwsg==
Date: Mon, 14 Dec 2026 23:15:42 +0000
Message-ID: <20261214231530.192611-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DB8PR03MB6187:EE_
x-ms-publictraffictype: Email
client-request-id: 625f00fb-1511-41d0-b2aa-566371493d02
request-id: 2773965e-f41e-4146-df80-08df5a382ca3
x-ms-office365-filtering-correlation-id: 2773965e-f41e-4146-df80-08df5a382ca3
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|38070700021|18002099003|261022075727099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info:
 OIK63jM3SDUH9D+6T+6FFQSSsJcbtc/+1nKvI+OZRLO2C9Hbe1TlLOM8dFRCe7mCWy5yRmDHV+kUoKabwJAZC+wneE/aJeDgpD3VHPc0+NT+nDcgCSiXlOHKdJ8ZvN2yhaG/wLuHMgkSQppIbTn2hWEK9bopPIkDWMw3rEcuLBrAZ78ldcoAo4kCTJ2LM1yO4kAPoM+W/yRgYDqxqJXyOGj8YvNZDtapcft9G2B8NoeuUn5h+24dvm7XAdkhvUC9JiB09vitDQ9rkbojgNxsf/RT5bFoyS+s0lNPuysBx/tw/NVBP3dNJVVAeaQKTwv4oIgF7MUScqrLCwfTbRHGZnryrc9ycfYJnm4qmyJQXWsRA9789UMhgx4gHZDWrSqj1nwENh18wvy7AIzMFkz4B2CiR4mVLJJ4ptubf+59VOZBqYcaikFtM51J2L1a5FWhP8escQ2HXn3F/X0lP0uxiGt/MRgngbeyCJJgK+zsLi5pbTFQcidndAbznw7fXby9xAU6t+jlq6QQKA/6W/PX5qzqwCnrtgPF89P3gJU49RX0zjvBcn+Tq8bhpa4wkitH2rQpocbxvpMePsmRjBMo7CgG4pGxJotEnIMrqDfvFLekGkS/XhE76cmn328TcSRJPShbnNM5qnAzYYBVJ2As9YaLzdLUUp97eNWmIYQT3Z+EE7BxadaymlWmT/HzX4Rw0eHCTnWIW1tJ5WGyJWnwlqUE9wwkuemmyJFvgWSPPQg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(261022075727099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?S1VFcUp0N2V4V2IvclpKRXEyQktBcGNlSFlqbTZBL282TTY4WDkzKytnK29L?=
 =?utf-8?B?OEZJMzdZTmpwMWF1eGpXR3BaSWcweERWdVNHcG1yWWZFMFRCdWk4enNGVUoz?=
 =?utf-8?B?Qk1YcjFMdGpIN3BmWlREbndGYUp6SjFiNnBXaUVnQXFvd1dFUmJsY1RLVkFa?=
 =?utf-8?B?eURSd1pOVW1qRlVkZmNBRU43QVl0Z0hxK3FEZm15ZGVVeWNJVmlLU1lPdEt2?=
 =?utf-8?B?WUYrbnc5d0g2WUVvVXllREp6M0tLU0h3VElxeUhucy9sVXNtVnQ0STB5bXY4?=
 =?utf-8?B?cmJqbHdocE11Z1BLNDdwU1Q2WUo5a1ZDN2NJSk15SGN3RmttT1F2MUpsbGRO?=
 =?utf-8?B?MHcySUxxQk1YUFZVR1hJZUpDdTZIanhSZkxHWEhyMVRVZ2dUNWhsb2thVU9i?=
 =?utf-8?B?aVBuWnI0Z3V3QUtEVVU5R2p5QzJ4cVVVMTNxbzZ2aE9WK3hvdFF6bHVwU2NM?=
 =?utf-8?B?Q2UxN2VUb1crUmlWaUR3VTJqNlRDZFNESFo0K2h3c1krM2lZVlplS1Mra1F6?=
 =?utf-8?B?dUVsUG53VnZjakowTzk5aWxQNW1nT0YydC80bzgxTDZtSFliYjBKWmFCRWNh?=
 =?utf-8?B?d25WWXhtd1JydlVRem10YmtEdFZwUWg0TkQ5anlxWkhWQ2x6SkZFa2R0UWVn?=
 =?utf-8?B?d25wODFRWjRaYUk5cXJXWWNSRURFTzlWaFZ6ekI1V0Zlb3dsbVUzNlJBQUs5?=
 =?utf-8?B?TWZPZVR5NFVpSi9YenkyN2ZzZXNMaHlYZGlvV255L0Vha1hKSUhtazV2YUNa?=
 =?utf-8?B?N3pQakpkYkJ4ZGh4dUl4U0IzNTBCa0ZnYngwRVdqWmwxRzBqOVh6SmRxUzZj?=
 =?utf-8?B?cGpOS1hvcjdXeHNqZUxGS2NhUzhVTVNlbGJ6VVJLdXo0dzRIT0IzY2tsOTBx?=
 =?utf-8?B?QTQ3MHYxSEFZa096THM0SVdtdGx0UEpMTGcxZ2dyLzVveUVrQTdQbnVldmhB?=
 =?utf-8?B?TjRubGI1VllwU3h6OXI0cllkUjdWMjhXbnhxcFJPRTg5Q2tNejZFSXpNMDdV?=
 =?utf-8?B?OUE3enMya1JLRTE1Q3RjSTVTYWNOS2p0QkZqRnBYck1uaU9QRTJNb1dNdEkv?=
 =?utf-8?B?MnNSVi8vUjlFNmE0Rll5ZlR1UVM5V1d1bEhKRmwwQzc3T01WbkdKeU0wWlNJ?=
 =?utf-8?B?ZTZIaytXbTJyZHlEMndodmdKQW1rRmVvQ0c0L1VYRmlvdHh2cHRycjltL0tT?=
 =?utf-8?B?NXVDYUowaGI1alFGa2V0MjRsQzFNQ2JLY29PU3orcEJjQVY2M2tUT0d1Nisy?=
 =?utf-8?B?ZVErS0NmRDdCejRPNkl6dGJTVVRLbmFnaGIxaWxUZHFNandFcFlQRUorNFBI?=
 =?utf-8?B?RnM0RlZ5YXNlYk1WQzgvaXc1M1RBOWtuV0R2RDdpaXZIV2xHaWpDOEFWa1Fv?=
 =?utf-8?B?cU1MQUJXbWpLTGVOeUsxb1QwUHJZOVVYazNrZWlpb2JFQnlueFFraWhSQ3FC?=
 =?utf-8?B?dXRYNjBWTThaVXU1Nk1jSmtQSjlUaFJoYmFjbjlkS0NQUlZhOG4xWTl3bnIx?=
 =?utf-8?B?aFlnNHBRTUR4WVF3Um5MREc3RTFzSEtGWG9yeExUcS82YXJQYWhCemxHOEZv?=
 =?utf-8?B?KzJwcjBzcm9kY3duZmZoMnZLU1VodnhhZWkwSDVIeS9valBQUFIvajhXclRn?=
 =?utf-8?B?SCtjaVpkODNSR2tQb2QvQjhWSWtlQnphaVZ6T0FIRkRvY3ByZlpveEtGaG0y?=
 =?utf-8?B?cklFK0lsOHllZEk5TytWNm8yc01CSzFOSmE4U3haR2loazM2VWZvbmlBc2pi?=
 =?utf-8?B?cVZ2OFJ2bnpDOVQ1MUpZazBGTXc0TkJRa3VNbVlzU2J0cFlJYWdrcitrOTRT?=
 =?utf-8?B?d1FIeXBJcVRSWjFYRGZPVnVVR0Z5Y3hESDFHSEw3R0R6czZYQkZUdFRRdjFD?=
 =?utf-8?B?UFJtcXRKalpqVkZoTzd4WjNaV3lqeS9NeTFoejNJSlFLSnhmVWV0R1plQzlG?=
 =?utf-8?B?b2JOd0gxRWNOTS9jQzY2TlF4MGQ5cS9IQjRJQW5Udmtsbzlpd3J1YlRPdmw0?=
 =?utf-8?B?cXZ3VkR5Y29OalZETzJoQlQvWnRVb0V4MDUwRXBIdnFLdEZxYldpMis0NlJN?=
 =?utf-8?B?cVRJaUhKdDhvU0pvYy9QQm1wUWRRWmVjcWRKMjV3ZlU4L0xnek1jMC9Ra1lj?=
 =?utf-8?B?UEtnc1VacGNCK2VCck1GZlpyZlFYZlNnSUl4Vm9QS1A5ZDhoa1FXZUh6U3Q1?=
 =?utf-8?B?M0pIMHNBNzVjL3g0eFF1SHMxQ0xBeDU3N0w5SFpJVUtMZUdnRmFqMFpCNFJZ?=
 =?utf-8?B?YzhoOEZUdThxZ3JYbzVmd1lXRysySGN1Slg5M2ZMQU9JNkNpOXZmTzE0WDJT?=
 =?utf-8?Q?6ujd9BBX2zEhQfxklY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2773965e-f41e-4146-df80-08df5a382ca3
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:15:42.3280
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: J/qHNyAdkgKlvsi8n6NxGT6/yqxpS2jEmr/Wd6vNhmpxY0HmLrLuZ3lRoOfXBMdjGvrLi2N7+o5ZtMYSGJoeug==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8PR03MB6187
X-purgate-ID: tlsNG-720697/1797290144-F9D296C6-D778141D/0/0
X-purgate-type: clean
X-purgate-size: 2546
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW4gTi1iaXQgRXZlbnRJRCBpbmRleGVzIGEgdGFibGUgb2YgdXAgdG8gMl5OIGVudHJpZXMuIE1B
UEQgdGh1cw0KYWNjZXB0cyBhIFNpemUgdGhhdCBjb3ZlcnMgdGhlIGVudGlyZSBFdmVudElEIHJh
bmdlLiBUaGUgaG9zdCBtYXBwaW5nDQpoZWxwZXIgY3VycmVudGx5IHJlamVjdHMgdGhhdCBjb3Vu
dCwgZXZlbiB3aGVuIGl0IGlzIHJlcHJlc2VudGFibGUuDQoNCkFsbG93IGVxdWFsaXR5IHdpdGgg
dGhlIGhvc3QgbGltaXQuIFZhbGlkYXRlIHRoYXQgbnJfZXZlbnRzIGlzIG5vbi16ZXJvDQphbmQg
cm91bmRzIHRvIGEgMzItYml0IHBvd2VyIG9mIHR3byBiZWZvcmUgY2FsbGluZyBmbHMoKSwgYXZv
aWRpbmcNCnRydW5jYXRpb24gaW4gZmxzKCkgYW5kIG92ZXJmbG93IG9mIGl0c19kZXZpY2UuZXZl
bnRpZHMuDQoNCkZpeGVzOiA2OTA4MmUxYzIxMGQgKCJBUk06IEdJQ3YzIElUUzogaW50cm9kdWNl
IGRldmljZSBtYXBwaW5nIikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2
YWNoQGVwYW0uY29tPg0KUmV2aWV3ZWQtYnk6IE1pY2hhbCBPcnplbCA8bWljaGFsLm9yemVsQGFt
ZC5jb20+DQotLS0NCkNoYW5nZXMgaW4gdjI6DQotIE1vdmUgdGhlIG5yX2V2ZW50cyByYW5nZSBj
aGVjayBhbmQgaXRzIGNvbW1lbnQgYWJvdmUgdGhlDQogIHBvd2VyLW9mLXR3byBjb21tZW50IGJs
b2NrIChNaWNoYWwgT3J6ZWwpLg0KLSBBZGQgUmV2aWV3ZWQtYnkgZnJvbSBNaWNoYWwgT3J6ZWwu
DQotLS0NCiB4ZW4vYXJjaC9hcm0vZ2ljLXYzLWl0cy5jIHwgNiArKysrKy0NCiAxIGZpbGUgY2hh
bmdlZCwgNSBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4v
YXJjaC9hcm0vZ2ljLXYzLWl0cy5jIGIveGVuL2FyY2gvYXJtL2dpYy12My1pdHMuYw0KaW5kZXgg
OTYzNjQ3NTA5ZS4uODJlNTQyNWM5NyAxMDA2NDQNCi0tLSBhL3hlbi9hcmNoL2FybS9naWMtdjMt
aXRzLmMNCisrKyBiL3hlbi9hcmNoL2FybS9naWMtdjMtaXRzLmMNCkBAIC03OTksNiArNzk5LDEw
IEBAIGludCBnaWN2M19pdHNfbWFwX2d1ZXN0X2RldmljZShzdHJ1Y3QgZG9tYWluICpkLA0KICAg
ICBpZiAoIGhvc3RfZGV2aWQgPj0gQklUKGh3X2l0cy0+ZGV2aWRfYml0cywgVUwpICkNCiAgICAg
ICAgIHJldHVybiAtRUlOVkFMOw0KIA0KKyAgICAvKiBUaGUgcm91bmRlZCBwb3dlci1vZi10d28g
Y291bnQgbXVzdCBmaXQgaW4gaXRzX2RldmljZS5ldmVudGlkcy4gKi8NCisgICAgaWYgKCAhbnJf
ZXZlbnRzIHx8IG5yX2V2ZW50cyA+IEJJVCgzMSwgVUwpICkNCisgICAgICAgIHJldHVybiAtRUlO
VkFMOw0KKw0KICAgICAvKg0KICAgICAgKiBUaGUgSVRTIHJlcXVpcmVzIHRoZSBudW1iZXIgb2Yg
ZXZlbnRzIHRvIGJlIGEgcG93ZXIgb2YgMi4gV2UgYWxsb2NhdGUNCiAgICAgICogZXZlbnRzIGFu
ZCBMUElzIGluIGNodW5rcyBvZiBMUElfQkxPQ0sgKD0zMiksIHNvIG1ha2Ugc3VyZSB3ZQ0KQEAg
LTgwOSw3ICs4MTMsNyBAQCBpbnQgZ2ljdjNfaXRzX21hcF9ndWVzdF9kZXZpY2Uoc3RydWN0IGRv
bWFpbiAqZCwNCiAgICAgbnJfZXZlbnRzID0gQklUKGZscyhucl9ldmVudHMgLSAxKSwgVUwpOw0K
ICAgICBpZiAoIG5yX2V2ZW50cyA8IExQSV9CTE9DSyApDQogICAgICAgICBucl9ldmVudHMgPSBM
UElfQkxPQ0s7DQotICAgIGlmICggbnJfZXZlbnRzID49IEJJVChod19pdHMtPmV2aWRfYml0cywg
VUwpICkNCisgICAgaWYgKCBucl9ldmVudHMgPiBCSVQoaHdfaXRzLT5ldmlkX2JpdHMsIFVMKSAp
DQogICAgICAgICByZXR1cm4gLUVJTlZBTDsNCiANCiAgICAgLyogY2hlY2sgZm9yIGFscmVhZHkg
ZXhpc3RpbmcgbWFwcGluZ3MgKi8NCi0tIA0KMi41My4wDQo=

