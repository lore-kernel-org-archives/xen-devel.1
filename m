Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE5D606A327
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=dQa0yr09
Received: from list by lists.xenproject.org with outflank-mailman.1522569.1709692 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhou-0005jK-K3; Thu, 10 Dec 2026 17:20:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522569.1709692; Thu, 10 Dec 2026 17:20:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbhou-0005jD-HT; Thu, 10 Dec 2026 17:20:40 +0000
Received: by outflank-mailman (input) for mailman id 1522569;
 Thu, 10 Dec 2026 17:20:39 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbhot-0005hs-5j
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:20:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbhos-0044Wk-BO
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 18:20:38 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1adf5f-2eae-0a2a0a5409dd-0a2a450bb21e-12
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:20:38 +0100
Received: from [52.101.66.121]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1adf65-b7e8-0a2a450b0019-34654279df1b-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 18:20:38 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AMDPR03MB11196.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 17:20:35 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 17:20:35 +0000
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
 b=gCUC1Vpwio0VIXhDdkyqMfh471Wn9dRMk1cqjwpgprODsfWDrpvmUp87MHRzrcib3UzIV3WGhYIueVpYI8pdHjJnSWUQHP6EgMiZwLg35eXXMF6dsIT47yBe2xYYb1WcLP2ZmLsPSsUqt01FSrZldnAKjXMgYNMrIiLQDuRKG1HLnOqQ5WEAjvGg4hF09B6sefJ024U748qSTIIHcNDDujXT3SKI0fI/FXHv4MAq2aXM27bw+0IjkWKJ/9roOK1eAexMnRfTqjGgotjXxJoB97rUNZ7J0ZxWITWzrUIxPecMxtEin8C9LkcN83bXiH6sm3/z9QgBpRhiJzkTnYd20g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3dYNzfMwCNsnDO7ZrV6R0VLr4+/t2TCq5HP0SebfXW8=;
 b=P9G4BKB3Eqw4aAV8OMsmtShH5Ga1A1OohAd2JqSzUkolFSl8N92H7jI6VuR5quEHD7X0oIJXaPCrXpNsTgUgYROoNUzjkY4JEsNvbz0JEfz41EmwTBq6k29rgJH3LTwzl2XoNyLuawy9nXL7gfMLuvmWsj6TRM2MwJ40Jhr3DRq86asY+uGzLqb/L6F0LUbrcihahGRbLPDhpPain0pM7wMlC4VHxtN8Wneio0NVYbDq0wNo5B5jG/lX32YgpGr5U3USziBDjgZD++cWD/JdRtaQBOnILJIl7bnNINbH7SA6cyLY6irW9B1Y/kNpXl2u9EBhCR83ObeH25T9CnqUgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3dYNzfMwCNsnDO7ZrV6R0VLr4+/t2TCq5HP0SebfXW8=;
 b=dQa0yr097GBnJMVgwSVpOxGYTsqtKWUu+jMNEAVK2oJnogEvYck3p6QY8GlrDaHphxHW/dLCrV/0PeRpXgmni4LG8iDB+OLbDvbCqHmcS3WE8EJBEi2vlmOizBE+Qf7Hi3entQAAOUPBVYVaq9k4Y3SxhKTfVhzqg1CbhKBLGKvoSo/enwgZBdG0xXGPz106S46SlWVjmIi0QuGBj5iI8aEoeZ+2Gv6XWaCHGzSkwLKoetk5mn6cmK5bMr1DY1hlR+FGxf3OoVwlg06TRlTDxHBsSetJ6Bw1K1Pp+wy9t7745GMaaHoD9ARHoybTcvsD8dtfolyj4IiEp9lhjdStuw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: gic-v3: use the LPI index for the allocation hint
Thread-Topic: [PATCH] xen/arm: gic-v3: use the LPI index for the allocation
 hint
Thread-Index: AQHdiMrEJtmbMaeCk06928IMk3Nh1w==
Date: Thu, 10 Dec 2026 17:20:35 +0000
Message-ID: <20261210172019.221332-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AMDPR03MB11196:EE_
x-ms-publictraffictype: Email
client-request-id: 86504319-65b9-4200-afad-366ea3a90c9c
request-id: 5a214392-07fe-47f7-3693-08df56e1e71e
x-ms-office365-filtering-correlation-id: 5a214392-07fe-47f7-3693-08df56e1e71e
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|11063799006|261009223027099003|38070700021|56012099006|18002099003|261102123227099003|261021121427099003|261026121527099003|261022075727099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 jyapFdd+2xmqI5CI4A4vOSg4Cp3HE4PO5UdXzkrHU1A7zSc9kkD2V/0dWRBISr8BGdWhbfjO6eIKkUIr5Vkau7xrAGIyD3RY5fpDDQ98I3zTukmwCkeaAjRFNxs3DWEAGOE8Z0BwaAmH3BQmT0K5u/CBCYTmQKIu2eQg2FTayqyfkk1qJGNirez/WROaUxAYchLBpwkmQ8Q162JqvBIZh+ry0P8fE3AQdYmiDsZ/L1iBBauSnZsatPBqkc0qcB9gyh5L8RR8uKfMmI9Tfj/cF2f3rSncroc7ICXptJNGO4RGOdxxMna3j8dwQU+5cRub4jm5xJjO5cU0lcgf4KR790gDLgifTfMsVX1uvymgd+kjzwxwvTMksGC75UW8Z5RX6QJF3O3z3snyhW8N/cLhSxu4zvC9r4Sjd+TYdq9KGPNUu/MzBqIB6Bzwqd0ZpUoxXrBmLrnymMSf3mSv2YQaxdQcGOaR1H42OHBLX84WIp9swDX7PPe+Yw2RsOUGR2eg6DDwqkMq/OTL3YzJLrU3i0vqRo90kI7YGfQKxSFWEaRAKx/hQlvMlFNYE16thu0RFcwViOGftEz4g2a0v97W4Yma7YDofSHlS044BUNKAJFKIegNbbH/SkELavy8AJMuk7gUm8V3SrRbgfIxQvFyOfwLwg4SNyx53Beeg9RISYHTVkOb5wENMFr20Eu3CPKhGz+tm2NOfR61QHBorOKAtlbSP4XbK8NpQO3ZzN1T7SU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(11063799006)(261009223027099003)(38070700021)(56012099006)(18002099003)(261102123227099003)(261021121427099003)(261026121527099003)(261022075727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VnBSYlcrSlR5U1FxTFNFRHFwM096VDlselo4YzBWWGFpUjZTam8xUVdLU1RF?=
 =?utf-8?B?SERjcE01T09NeitjTVBhdnhFTzlBTXRDZFZuNTluSnFnbVNLMFBLSVZ3dzFV?=
 =?utf-8?B?bGErZFJxT20rRnRkYVVkQzFKenpnMmRIVHZrWTZmK0p1ZzhCY3gwVFVSR3Vk?=
 =?utf-8?B?ZVRvUU51SEQ5UFhZWW1CaFpTZHU0WGtJNHhQblc1TllSNWpDNEd0UXgyQzZR?=
 =?utf-8?B?eXF4SDVCZ2ZBRlVUbTdQZkVJcnA1Y0lHQ0ZqU0ZMTVREamxaNGNKNjI5ZjMz?=
 =?utf-8?B?MCtqaElIeXdGVGl6M3NaRDdHTDI0YjdvdzlDQS9sN056alkzNk9jMHlBb2Vi?=
 =?utf-8?B?Uk92U0RaUzFtT0JKY1pleWRlSDFFZ09aWVJDQmFSdlFNcnhjMUtlbkdBNWpa?=
 =?utf-8?B?ak9OL1QrZmlaWU4ydERHM1Jqa3ZkMmJHcXJVR3JwQ254NTN5N2NyNVRtWklq?=
 =?utf-8?B?ZjMrTGM4aGhuS0Iyc2NORHFENVJGNlBPLzU1SmxOM2hkeGs2eXhkUHR3bWZC?=
 =?utf-8?B?UjdBTFU0U1pYc0REUkZzbkNsdUFFaGdvVC9MaDVEekJQUlFTczEzZ0NlVlpr?=
 =?utf-8?B?UUVQQW9YcWFGeldYbVJ1d0FldmxTSmlKZ25MeUlwaG9MQzA5Y0tIak9GNjJT?=
 =?utf-8?B?YmdCcVluajBaQXpjdXlPTkNsaSs4VGdqWjdZd2txbHhNVHZPYjFrRHF1a2Ns?=
 =?utf-8?B?VkgwNWlwdjdzR0tLY0hZZFFQZG0yQXdPUTV3MVdFZDJuK2dONkFCU2FqSSs4?=
 =?utf-8?B?a1grZHJ0aGtxSHhleERrT25ZZExlZ005VzZZNjdnTytuaHUrbUpza0dyV3gr?=
 =?utf-8?B?YXcrZzVxTG9hcXg1YUpqWm9pV0MveldibGpDaXllRFAvREFydjBIZWVadysz?=
 =?utf-8?B?WjFmM01Xb0YzV21Cb0d0L0N4bGZiZjd2bnlnK2NTS1c0b1V5YUo5M0VvUEgw?=
 =?utf-8?B?cldOdjUrVDI4WHE5WEJZUENEQ1dBWHlTSisvcGV1Q2tTOUgzaVpVTHcxQml5?=
 =?utf-8?B?RDhTNE5FNVFIYzFWOUlRZThkVVRubkZkUyt4djdEdklobHZReURQWG53SnFG?=
 =?utf-8?B?dmF5U3hVcWR2T0FIUHBJQW1xeFNXeFdPNDhVY2QvaytZWFJXZWdFWHVsNlcy?=
 =?utf-8?B?NFptVFJ2QTQzSEtzT2VkZTA2UFpZbldaQ1BpazZndndoeUI0RDhBN09ld1Rv?=
 =?utf-8?B?N1RNY1o5d1p4cENHVEk1LzY0UlczVjFYSjdUWm1VYUZLWVQ5anVSd2JXSEQz?=
 =?utf-8?B?b1R0blpGZ2dpY3FjMm5ZdGRodEErd3ZnNGxTMWQzVTVDOTNmc3lrRGJjdVVv?=
 =?utf-8?B?Ukt0eVBIcEhQcUlDWGdjdE14cFhmRFB3YWdUWi9zRTdOTDBENlpxOVRJQTk0?=
 =?utf-8?B?aTVGQ1d0V28rWUJkRjFiY2cyWmRRWE5uN1BpVkUyN1BoTFJJZGM1c1JSRHl3?=
 =?utf-8?B?dUZnWDRRcXg1OEc2RnE3V1FCbi82cGN5SzI1REhLMi9HRGNvU002S0VKVE9X?=
 =?utf-8?B?TkhnWTRWMURxd3ZKRzUwUmZ6OE0wYmM1a2NuSmV6U21yMzBqWFQ3WElqdXRW?=
 =?utf-8?B?bk9LQlN5V3VCRjhCZTJrZXZxcWlQYU0wd3hxaUpBSU82aUt2aUVuVlY5d3RL?=
 =?utf-8?B?L0pEeW1xcHMwRHgwbVJQNjZ1NjhLSnJGVXlrb1M0bmxGL0laMllvd2VvdTBT?=
 =?utf-8?B?VTJHVG1aeDgyTGtOTDdUZkNTWFp0a0h4RFg4d3hOcnNqRW43MFlId2VZVkNk?=
 =?utf-8?B?cVlVMEpCOVErZ0ExR3A2WmxtRTdZZ09zdGR2SXN4bEN2TWJKSUxMY3RkYXJw?=
 =?utf-8?B?cVg0WXphdzF6SVFNVWNTaUE3NEVUSnlCcWF6QmM2aGdSZ2dUMFlxa2Fld2NU?=
 =?utf-8?B?b0k4dFpyZVROZTM4Z2VnK3FDWFZTc25RYkk0UXEwOTRMMDMwUENLTnJDeTFC?=
 =?utf-8?B?ejFUcCtDbnk1eEl4MXlpNUV2d09jZXZiYkxVU0U1UWMrTXVXZXNRQ1JtRCtQ?=
 =?utf-8?B?bkt6ckIxMjZ5NUxhTExrSU1abE5xdUs2bHpqZFNDMGQ1UHl5N0w1Rm5ubTBN?=
 =?utf-8?B?TEJmTjk3NTQxc3MwUUdqZ3NQYUNXaklXKytFU2lmejJNZkJnVFcrOHJmeHVW?=
 =?utf-8?B?L1g0RytKRnk3aG9PTTJ4VkNXSUxHbENyTzlZTHM3NDlBck51ZzhPdTZMZEgx?=
 =?utf-8?B?Q2U2RDQ3VHRWNFExY1Zyb3o0VE0wbFArUWJmd3hLd3Iyclk1b0tNQ2xuMWxn?=
 =?utf-8?B?K3NQdDZmMDNQdEpvMExDRGVPZmZaZ1RsSjZWeDJzT01YQTZBL0NjazBGVGFs?=
 =?utf-8?B?K2hSZTNhYWFLejk4Z0tWM0NSU0J2Y2t2U3NRamhLVS85WUtuREZQQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a214392-07fe-47f7-3693-08df56e1e71e
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 17:20:35.4828
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: paNAjFKwRjc3x0R1U2rgl+Z/jWss6etffnk8X3XiY2O/P94CBPvu71482JF/RKttowTR2Nvys9sH+7nFb/FY/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR03MB11196
X-purgate-ID: tlsNG-42698a/1796923238-184CB9EA-65C870A6/0/0
X-purgate-type: clean
X-purgate-size: 1988
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGhvc3QgYWxsb2NhdG9yIHNlYXJjaGVzIGEgdGFibGUgaW5kZXhlZCBmcm9tIHplcm8uIFRo
ZSBmcmVlIHBhdGgNCmNvbXBhcmVzIGl0cyBoaW50IHdpdGggYW4gYXJjaGl0ZWN0dXJhbCBJTlRJ
RCwgd2hpY2ggaW5jbHVkZXMgTFBJX09GRlNFVC4NClRoaXMgY2FuIHNraXAgdGhlIGZyZWVkIGJs
b2NrIHVudGlsIHRoZSBhbGxvY2F0b3Igc2NhbnMgZnJvbSB0aGUgc3RhcnQuDQoNCkNvbnZlcnQg
dGhlIGZpcnN0IElOVElEIGJhY2sgaW50byBhIHRhYmxlIGluZGV4IHdoZW4gdXBkYXRpbmcgdGhl
IGhpbnQuDQoNCkZpeGVzOiBkY2I2Y2IyNjM2ODkgKCJBUk06IEdJQ3YzIElUUzogaW50cm9kdWNl
IGhvc3QgTFBJIGFycmF5IikNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2
YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL2dpYy12My1scGkuYyB8IDYgKysrLS0t
DQogMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCg0KZGlm
ZiAtLWdpdCBhL3hlbi9hcmNoL2FybS9naWMtdjMtbHBpLmMgYi94ZW4vYXJjaC9hcm0vZ2ljLXYz
LWxwaS5jDQppbmRleCAzZGQwN2RiMDA3Li5hMzIyZDZhMGU1IDEwMDY0NA0KLS0tIGEveGVuL2Fy
Y2gvYXJtL2dpYy12My1scGkuYw0KKysrIGIveGVuL2FyY2gvYXJtL2dpYy12My1scGkuYw0KQEAg
LTY5LDcgKzY5LDcgQEAgc3RhdGljIHN0cnVjdCB7DQogICAgICAqIGJ1dCBub3QgdGhlIGFjdHVh
bCBkYXRhIHN0b3JlZCBpbiB0aGUgaG9zdF9scGkgZW50cnkuDQogICAgICAqLw0KICAgICBzcGlu
bG9ja190IGhvc3RfbHBpc19sb2NrOw0KLSAgICB1aW50MzJfdCBuZXh0X2ZyZWVfbHBpOw0KKyAg
ICB1aW50MzJfdCBuZXh0X2ZyZWVfbHBpOyAvKiBJbmRleCByZWxhdGl2ZSB0byBMUElfT0ZGU0VU
LiAqLw0KICAgICB1bnNpZ25lZCBpbnQgZmxhZ3M7DQogfSBscGlfZGF0YTsNCiANCkBAIC03Mzks
OCArNzM5LDggQEAgdm9pZCBnaWN2M19mcmVlX2hvc3RfbHBpX2Jsb2NrKHVpbnQzMl90IGZpcnN0
X2xwaSkNCiAgICAgICogTWFrZSBzdXJlIHRoZSBuZXh0IGFsbG9jYXRpb24gY2FuIHJldXNlIHRo
aXMgYmxvY2ssIGFzIHdlIGRvIG9ubHkNCiAgICAgICogZm9yd2FyZCBzY2FubmluZyB3aGVuIGZp
bmRpbmcgYW4gdW51c2VkIGJsb2NrLg0KICAgICAgKi8NCi0gICAgaWYgKCBscGlfZGF0YS5uZXh0
X2ZyZWVfbHBpID4gZmlyc3RfbHBpICkNCi0gICAgICAgIGxwaV9kYXRhLm5leHRfZnJlZV9scGkg
PSBmaXJzdF9scGk7DQorICAgIGxwaV9kYXRhLm5leHRfZnJlZV9scGkgPSBtaW4obHBpX2RhdGEu
bmV4dF9mcmVlX2xwaSwNCisgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBmaXJzdF9s
cGkgLSBMUElfT0ZGU0VUKTsNCiANCiAgICAgc3Bpbl91bmxvY2soJmxwaV9kYXRhLmhvc3RfbHBp
c19sb2NrKTsNCiANCi0tIA0KMi41My4wDQo=

