Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8F5606A32F
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 14:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=JYhdegtM
Received: from list by lists.xenproject.org with outflank-mailman.1530103.1712845 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7Qv-00036S-7L; Mon, 14 Dec 2026 14:53:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530103.1712845; Mon, 14 Dec 2026 14:53:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd7Qv-00036J-32; Mon, 14 Dec 2026 14:53:45 +0000
Received: by outflank-mailman (input) for mailman id 1530103;
 Mon, 14 Dec 2026 14:53:43 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>) id 1xd7Qt-00033x-Bq
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:53:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd7Qs-0030Q3-FQ
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 15:53:42 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b2002f1-e002-0a2a0a5209dd-0a2a4508b234-26
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:53:42 +0100
Received: from [52.101.83.122]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Oleksandr_Tyshchenko@epam.com>)
 id 6b2002f5-f659-0a2a45080019-3465537a5253-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 15:53:42 +0100
Received: from BR0PR03MB177214.eurprd03.prod.outlook.com
 (2603:10a6:2c8:63::23) by GVUPR03MB11401.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 14 Dec 2026 14:53:37 +0000
Received: from BR0PR03MB177214.eurprd03.prod.outlook.com
 ([fe80::5a47:cc65:91db:ea54]) by BR0PR03MB177214.eurprd03.prod.outlook.com
 ([fe80::5a47:cc65:91db:ea54%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 14:53:37 +0000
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
 b=CCDHaIbYay2v/mBsjoZiDCUZFEvYqOt7G92iQlqrC1HkfWaE9KoI4A23eIcs4FscQ3gIab3jVNBchVtZp0C6fP9PeQf972uaNEkSnR11c48RCtyjuK6gsXaYzaKNEXDU2WbPigZlhEn54uEB4fOxLsZQi6Ytv8nB2AAUl49KidXrE63IC3DSSl5NShW4/tnWTmH7crn5s2jdAWaYMX6fl6gz5hPXw2+dfnUTFdDDhkK5lqTwaSNDAJrrgkGLVUGVaoIU1epjsVl0O1gEr1dmzFao60TBAP4KbuvPLIspI5tpSXl531guGdosI8Tfe1Fr3EU3BO4f4Ye4pOeZSJP+mA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BS9SSyNgkAj6Q8OTjUtWtsTZiFakEeelvTbbubNyuZ0=;
 b=spRmkt7HaZ3mRsrZsMFP8V3jUM/Nlg7qYGfPbRVBZM0hEP5xKanEttkGOW/ae31xwIbxsTNnsNYahdkiTyV6of+kuW6N2nhwkk6bFxXpYwxQC/MoLeeiI8woGtOTscy3uAzK/5Gtvrgs2fnQ9BSLgH9sazDDHBQgqQx/voenCApzGd97/xiCoaYr+ZFdPN8uNFPkuYoQzcIpnRkYhVGu1Bal+pkd9ha6YeKjYF48NNu+mqsXYPTHZt12ANYzpzExae48bMJb9q+WU8JHPaw2C1DtCKQgsOOBI0W/itW9Jtc3GnLogjWIW3ahi3NGkvCM+OlsbhBCcS5TlEUR2EHHkQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BS9SSyNgkAj6Q8OTjUtWtsTZiFakEeelvTbbubNyuZ0=;
 b=JYhdegtMqFs6hHvs+YUf3diB6WB0dAmyFG8Vxh8G64F5klONvgFibiE5R/Q5NPwWojL+Y46Jnz3B6eDIVjK18AMvqJT3rqIRzw25upB/fl28pfl1tX0izQGx4EPlqt7olZCy2Uw6MnEQoxpjXq4LeNgn1//QPk28aNecq9FIgSoz1fcuBHUy9fT9UFiqYEY56f3xuV+2Y0iHd9E7TxIXVFOJanunMo+thjImL2Nal5tk67rdcFy9YT3VjUoBxIkKnOYL4xiepDPgI4WqZ4IsLMf3v+UsMXnPtjTfqMXiUFKItod/FSeZNQpb9ygfKofanYiN6GHNpebvUQpwBs3Czg==
From: Oleksandr Tyshchenko <Oleksandr_Tyshchenko@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH 0/2] xen/arm: smmuv3: Fix error handling in device probe
Thread-Topic: [PATCH 0/2] xen/arm: smmuv3: Fix error handling in device probe
Thread-Index: AQHdi9rmtMfYmlFGO0ir99JjwUyKEA==
Date: Mon, 14 Dec 2026 14:53:37 +0000
Message-ID: <20261214145336.2173339-1-oleksandr_tyshchenko@epam.com>
Accept-Language: en-US, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: BR0PR03MB177214:EE_|GVUPR03MB11401:EE_
x-ms-publictraffictype: Email
client-request-id: dfab8b6a-7e05-4059-9428-2927bae96f0b
request-id: 60538d72-897b-41c9-a22a-08df59f208b1
x-ms-office365-filtering-correlation-id: 60538d72-897b-41c9-a22a-08df59f208b1
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|42112799006|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|38070700021|18002099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info:
 g/e+PfS60GWA1+qTxVm0thfdjZWEE9xz1uWenZOM1Ypkm+q7xuFl+bCPwRKiKgVCwL01pNo+EbFpGb1caDVQWc0XMyfPILie2FAT5bwiKHkR3C3c6IpsPolw7HntIYCeHQrZDpJm8o42whg/w8RZE4AfjCwaUyHo8qR6hZaadG06r+9KnRkF13coRdeu9ro657ry9dXOsQ4hMVdUXdSHrgtFMzf+xxJdLyl+OCHPBb2umsTcjAhKEKe+YacQWqsVtfZxw6Kq46OcNXT+8mhSiFwBH9dCBMXuk7A0ga78dNtyxCsynR0wRpGV6a/vs7J9v+1Hg6nIlbIV6A+7rRYOCcM37Aqgo9OHsTLBuscIhcEMkr5QcRS/cjXPX0m6BrxjbJEOxaYmenhDiB2cbMdXQ0csE0+Q+OMcJ3fUYINVuI6LZEKq9GZqjJ26IHHiJX38y1/X5ToKhZjXdWQ68Q1fwr18kkzvIxJYY5lg/GaP/mLw8SACU+iUM8rBUDw4SfQr48+67KqzHCWubpblyjuFGFUWltnCucLQ3XM6LuI5cOuGnl/kiwR2IzyB2T6qVbxy81FHinntyYGMlVTpOFZsBt1RE4BYowQ2UYM4majib7e6DMkbMMHYT2RFk6OlNxLZ9o6kE555re17nfAZALLpoBKeWs52y/kQRBKtrVLPF3WJexH4H0AGMmDSveTPPWnhL39v9O5FGFLLNcqxv0eAdJlBUDTZUo73OENH18vg8xU=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(42112799006)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(38070700021)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WmZZdG8rYTdUZHBuN2JBN0U2RDJibWEzSXd2a1llRnFLeldTREZqZmN1MUlx?=
 =?utf-8?B?N3QvWlljQkhiOWpFaStCaFM1ZGZRcFFlbGxTTmdrUG92UDdzcGtWNTBYcTBx?=
 =?utf-8?B?VXhtWFlZM0cvbXUwZ2N2OS8yOTA0Y0JzRXJqbjFBNW9nM29MdjRuOHpGZ1Vk?=
 =?utf-8?B?MEZLc1RPVnBXSEQ4bm5BVTdrZjVXZzRWZ09zZUhnR1AyOE5KNE5neXdnYlRU?=
 =?utf-8?B?S3dCZXRMVTZ5VFo0QitmS1ZoS0JoQ3pMc1FCVWRpWFpPQnJVd2JJYm5mUjdZ?=
 =?utf-8?B?RmFIWHlqRG03WjUxVVBmaG5nTGNFUnZ5b1Q0MWNhRWlMUndzZ1RjYkFpQmcv?=
 =?utf-8?B?WTc0b3A0SDRQMUd6OHptMkQ4OGtDa005b21mZitqWEdaTEVzY2JEYWk0RUZm?=
 =?utf-8?B?ZGo3YjhqRlJCbU92L0lrVXVPTFJhWWRZWTM3Z0F2V1RYQ0FiTTFuMDlPbmpZ?=
 =?utf-8?B?UDF4ODlwdDRDUzc5N3JzNTFOU0lWRld4SGJHYys1T1hmcitKaG0zZ3I1K2w3?=
 =?utf-8?B?eHZLeFhmVUJiMFNpU0N0endOTXFJQkQrZHRyODJFajZkQ3MxdXBQOWJVL3hk?=
 =?utf-8?B?MDRDZU10YXg0WXhscVVtR0VtNllxTXJPVlFPRzFkNUdHTHBXNTRiRmpUb2tY?=
 =?utf-8?B?RUNqZUxFVHBRK09qaWpTK2ZQMXRMNURHbFA3Q0xQMlJwWnZlZE50VkwvYTJN?=
 =?utf-8?B?RFkrbmF3dW5Hd1Z1eGd3MDJTcEtEZUN6andKZlUrNERyYmtIKzUzS2JyYnNs?=
 =?utf-8?B?MDg5V0RKU1JiUVp1cmJLM2U2K04xZnYxM04rbDdWSEJWUThteDF1Ym5qQ0FQ?=
 =?utf-8?B?RDZEU1NEOEI1QVc3YTNyaXNndG5uZHlLVkdnRWl5aUsrckR2TFFqQVJadGRu?=
 =?utf-8?B?cjlSNTNZeDlxN3psMi9weU54bG00MXZWOFE5bkxKQUVwcllOOW1BY0kzNGFj?=
 =?utf-8?B?S29jalBSZ1ZTT0FBZFhadXNBcE1naGtiRmh0NmxWRlFkcGs3MXcvZlg0ZE9q?=
 =?utf-8?B?L0lqelIxSXlTOXpXL2VFbktGQ2UwR3VMLzB4UEZpVWRVWk9ZRlVHZTNkdnl6?=
 =?utf-8?B?TzIxd3R5N3lPQi9IVHExb3FxMWJFU0t3QjkwdzBobFNnTVlxbDM1L1pIYkFF?=
 =?utf-8?B?S0pzQ3RsclhDdmNDRFlQZEFSQS9KeGJCYUJqRHNmaVg5RXZzaW5kSHRaOUhE?=
 =?utf-8?B?N0dCcGN0M3k2d1hQUWR5RkVWYURIcmhZZzdiTWY4emFOUFJ5Y3BpQ1VhbU5E?=
 =?utf-8?B?WWpTY3JWd1JwNlhMbXVvcTBjOTJVRCtMMytPWlhYOTFjV2RWWlovaXVQckJn?=
 =?utf-8?B?VzhsNEx2YXAyYkZSaExOZy9XTFpOTktvRnNkVXVBVGhqcWZlNVQwSVRQWnhz?=
 =?utf-8?B?cmNQTU1VWDB5L0tuNFZSTFRSWmVqdXdDODNEWDM5b1hBN2hLZFI5OTUxSWc5?=
 =?utf-8?B?a0ZWVE00cnZDdzJLTzhBa2FKOHdCVCtjR0VNdllSZ2tQUHNpd3N4TXh6R0FW?=
 =?utf-8?B?b1J2amw1MENtdVJpQzByUG9MMEwvOE9kY0xCK1Q5clFMakkzbUlRODdEcHhI?=
 =?utf-8?B?SnpoajhRZXB0dVJyUzlSTk9BdEx3WXRNQURlbGpNdTZONEpGWjdiKzNpZmp6?=
 =?utf-8?B?WkQ5WjlrRy8zSlpPcVFwTUNieTRoUDdsRVg0M014NktZZ3h4RVFSc0VMSmhQ?=
 =?utf-8?B?cTRFczhMM2JZTXVDQktuZVdpb2wzUGowMHlVcHRWb0VaZy9BY0s2V0Q3bnl0?=
 =?utf-8?B?ZVZWdUt4Um9BWWZuN1gyRStYSit0UndySGJ5T0Z4ZHJOeDczNUgxSzNsK04r?=
 =?utf-8?B?TTRhZnRaMzhiWXJCZFBtUWp0d2VUMjY5eU5HMkNCem9PUUhEMDRyK3I3OWt2?=
 =?utf-8?B?OWFWNCsrTDNnYUs3K0RMbzhVb2Qxb2J5QVQzWGtHZWp3YkhETHZseHZRMUgz?=
 =?utf-8?B?VmtjUWhROGxsV3ZPc0dLeHVOK1AvQ0Rpdm9JRldtc2pMc0dXNHoyeVQ3YmJv?=
 =?utf-8?B?bTNwdkRpdWJYVDd5NU1hYzRSZmpNYlNnVXFxaVNqZ0dRZzFvenBpaFo1dlly?=
 =?utf-8?B?ZjgzMC8xeDJKZXk4R1VjcHpLeWZ4Z1lYSzk3K1dJMFl0NGd5Z3NmUkhDYzZj?=
 =?utf-8?B?WWdZODhQVGxkeFR5MWg3OFVOR1paMklVWUZBMW9Xcnpia05rQ0piOFRhdnZm?=
 =?utf-8?B?a1JyeDRIQ25tOXRMNUdiVTNUMllIRFNGQkY0VEpGbXhuM1FiSUZTay8wVUFi?=
 =?utf-8?B?QjJYSWpVeStCN3gwdFY5UGJrckVyU2Z5MkpBZHlIQ0JHSjU5Y1JKVWlZUDY1?=
 =?utf-8?B?M3RsM2NoRG8vTWN6VWM0MGZHTDRUTTdGcWxFbkQzZm85Nno4WlVIazlZZllO?=
 =?utf-8?Q?eQ4zTxckpM7jnfxbMKN9EynU9lBgO/ggtno2I?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BR0PR03MB177214.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 60538d72-897b-41c9-a22a-08df59f208b1
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 14:53:37.2148
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: A/m7R0tL4490ktxuOL0DpQERUoXBSUNQmZEIcNhU7twLelkGuNbKgCdcxMbKojCzQuKXq9yNvwwC9IdswITUxUTE+a27IwonTkrvvwFxRRU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVUPR03MB11401
X-purgate-ID: tlsNG-c1860d/1797260022-DFAD487B-B2A9543E/0/0
X-purgate-type: clean
X-purgate-size: 698
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGVsbG8gYWxsLA0KDQpUaGVzZSBhcmUgdHdvIHNtYWxsIGZpeGVzIGZvciBwcm9iZSBlcnJvciBw
YXRocy4gSSBub3RpY2VkIHRoZSBmaXJzdCB3aGlsZQ0KcmV2aWV3aW5nIHRoZSAiQWRkIFNNTVV2
MyBTdGFnZSAxIFN1cHBvcnQgZm9yIFhlbiBndWVzdHMiIHNlcmllcywgYW5kIHRoZSBzZWNvbmQN
CndoaWxlIHRlc3RpbmcgZXJyb3IgaGFuZGxpbmcuIFRoZSBwYXRjaGVzIGFyZSBpbmRlcGVuZGVu
dCBvZiBlYWNoIG90aGVyLg0KDQpPbGVrc2FuZHIgVHlzaGNoZW5rbyAoMik6DQogIHhlbi9hcm06
IHNtbXV2MzogRml4IGlvcmVtYXAgZmFpbHVyZSBkZXRlY3Rpb24NCiAgeGVuL2FybTogc21tdXYz
OiBBdm9pZCBkb3VibGUgaW91bm1hcCgpIG9uIHByb2JlIGZhaWx1cmUNCg0KIHhlbi9kcml2ZXJz
L3Bhc3N0aHJvdWdoL2FybS9zbW11LXYzLmMgfCAxMCArKysrKy0tLS0tDQogMSBmaWxlIGNoYW5n
ZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkNCg0KLS0gDQoyLjM0LjENCg==

