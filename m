Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFFDA606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 10:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=Qj/5MJkR
Received: from list by lists.xenproject.org with outflank-mailman.1517152.1705913 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWET-000678-IR; Mon, 07 Dec 2026 10:46:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517152.1705913; Mon, 07 Dec 2026 10:46:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWET-000671-Fl; Mon, 07 Dec 2026 10:46:09 +0000
Received: by outflank-mailman (input) for mailman id 1517152;
 Mon, 07 Dec 2026 10:46:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWER-00066v-FQ
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 10:46:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWEQ-001rpo-H8
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:46:06 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b168e6e-e002-0a2a0a5209dd-0a2a4505a0e8-4
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:46:06 +0100
Received: from [52.101.66.119]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b168e6d-4cb1-0a2a45050019-346542775e1b-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 11:46:06 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AS8PR03MB10056.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 10:46:03 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:46:03 +0000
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
 b=tDCH2ZkSCrAqgFmVOCApZl9W10Z6iLrv+BneKqu/zwU5TAJqbmTL09Cq5VpgGp2zrp83bLF+bIY/vJstSmuXCrDmTUoLQj1oW7Ce+3zoZJ7Wl79DsvPTZ3AVJtKi3k2KOCOwjvxstlGTRE/Pi+dd8qB+T8Rk7jADWVlI4lK6vGs1IHCyEpHv+1xQ4nS9cKHfTJcsZKPl5SIUoewG71SQZ1OpIcyiFTRQx0/cr5PQSQNKtgmQzmAY6agpapv/n1fKQzyGS2IlF5ETiGa1bj/t69OD/u19dm95D1tXkwrxWz7+8xOJgAxP2oPNm6I1O29njzhTPzP6jIuE+eF8sJonsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZqQrwQmsIAy0noWhty/Y1CrbmaVxysa4XcmRvzLCl1g=;
 b=MjTMS9EEXxmfffqqsykhZntDkUdvC1oeiZcqg2YP+kyEpL9UG9TC38ew3SP+xeUy4bxEok5cwckjv7MiSdaz2t4D9WWt8Dzc2H/Y9jO42NP1FQU+TsOkv0yf9HvPz5ql5/YF4G1Gy5+gqTtQ/GLqskMamZ+d2h18VzHTk6QZxvWpDLINe9NyF5x9/9lSTUfEIWEy6OaNFmLf2jMEZa+tT69rQKlKA9xy8H9RZE5/bgLw6RK3fewBIFi37O51PMI+v6IkS8J5pT6kE+LGvla3CZeE3XA/GwpcFZV48hKT7qaFTE7cqKzfN2mcLiUnyxUfepFEUfIZWOPPhPbtkM65Ww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZqQrwQmsIAy0noWhty/Y1CrbmaVxysa4XcmRvzLCl1g=;
 b=Qj/5MJkRz4GkiTXtPoqAN3lNEpHyIHfSWx/KWyHDS9xtbU1XI0xhmLRKdmjFlPguNvFE+NxBMCtvPHlJOYdhjfhodPJr1ysvi/22AKjpZYiZk9epuqa3pF8sGvjYtpvSEAt/WUjJhR/N2r3MWUO8hbLMo4Nd3FNVnZMxh2tT5mkDuQn/TfrWh6pczQAfg8JHRgv1GFvRrU1+6431XMpZ8Yx7o6R8NSy19jXeCoAMMBGiKA1XVdNZTU+cgzLLrmObDaqN7fYNy/n7RoUEUpIvlW7Na7ZlYLLpmEvXDas99+SchYSQ02zKYWEqMwLA/BVNVF0MJK2hMXbbZPA7GJt6wg==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Bertrand Marquis <bertrand.marquis@arm.com>, Rahul Singh
	<rahul.singh@arm.com>, Stefano Stabellini <sstabellini@kernel.org>, Julien
 Grall <julien@xen.org>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Oleksandr Tyshchenko
	<Oleksandr_Tyshchenko@epam.com>
Subject: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent hardware
Thread-Topic: [PATCH v4] arm/smmuv3: clean stream tables for non-coherent
 hardware
Thread-Index: AQHdhjgnlPZLv8Z73kKqpl/ir8bCeQ==
Date: Mon, 7 Dec 2026 10:46:03 +0000
Message-ID: <20261207104523.100753-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AS8PR03MB10056:EE_
x-ms-publictraffictype: Email
client-request-id: 8436ca5a-50fa-4291-a6c5-b4675cd47149
request-id: 82971400-a9a1-460f-f363-08df544f4a4d
x-ms-office365-filtering-correlation-id: 82971400-a9a1-460f-f363-08df544f4a4d
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|38070700021|10067099003|261021121427099003|261021123027099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261028144727099003|261102124527099003|261102123227099003|18002099003|11063799006|6133799003;
x-microsoft-antispam-message-info:
 4wiB1iUyRzKtf2r9nb2f893faGYyO7DnQYq2TlSW0mGncR2MymvLupmdSHy1k5srHZxSGe4Hv0OKkmZXPuvMKeAOXwYQ7jxehe95IJIVUOjoXt2hvNrqWZkdJmulJOsYqDgiFME+muic8/j6W3vgur/WvWJG3dXm9/6WpxbUIuWeJRvJ+5fAwtchGrpH5lAQ5NAY09FVBxydxCWF1PIA9n2z0jAMezb8wHlggk6wJjBdk0RDXKw/fmalGMyoeuwwRuBiQ6GrbrtrP1UlQuqZluz3y68uqgcmzK5JJhv+mOLZ+ynL8ufOGV0xGxCQ+7SEgaHLvrn8Z4BHs9QHkFJT1vbYmQrBLlt/hdIbQXMZQNotenXiVZo+CP7tqbtrvobw6l6jUeJHodoUuefRwagh3mQGIkRVpfLL5h6B9kEE2tgoe6Tv9Z7K0QJRZ2g/nfvmJoNmHdGhMflmpgcK6MTKuRmB3Rn6AlTmrVxYiUslGA95sF2b3SRG7EFaXuPxHMDqflyUkXNb5sIRkyPDVStjE+zYFdpGcN4hTED2zdVBBKWTymsoDFDohKVJlNt1hf+dkLW79nk1vhVXDBhlTiWm5PCaM5C2Wx4JeCM0Dgi2iO/nljZyCEn/KZ51T4ii7WCSJxP2sdp1ltcnXYA2mHF8ENhG448eXKtdY/nYl8r88mYVaiLL3lEfFwojexT42YoloGBA9xQrf2ayVmpACs7Jsgo39yqj+S54SR9iLQq2ivc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102124527099003)(261102123227099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?bVpRenBwbGVwNjBLbTV0bkhYNENmR3VIamRZbzFVRHB5U1FzVEVGR2svQ1pL?=
 =?utf-8?B?OGxXRDlNQTBLd3BiRHMrMG1ZVXhYdGx4TGhqbURpdmtlSWlYKzRiOG9DMFZu?=
 =?utf-8?B?ODZ5MC8yVkJIU3ZYUHlQeEI3SUZnNi8zYkFzWlczU0xNVTU4TzNFVUE2OUo4?=
 =?utf-8?B?aGZ4VERlaGNWa1pZS2ZhbGx2RzEvZVZqVVMrdTh2RU8yOU9pdG02Q00zbHg0?=
 =?utf-8?B?U2dpdjArZHlqUHNENTZ3WU4yZXg4d29HcHZGcFIzRjdTNEVSNUJOYTJ5QkE3?=
 =?utf-8?B?UFpzeTI2WThVd0pMRHJqOTYzVi91czZxbXova08rV2hvYzgxbEl5RnJDMVdt?=
 =?utf-8?B?OHhJVnBXeVdockZyTG9BWWx6VjduL0FjY3BxOUlBQ2NqZ0V5V1NnSzd1SUw1?=
 =?utf-8?B?WktLKzdCT0NIa0JuQU1yN2granZFSW1wakwzQ0tGYW9zdkFGVjBsdXJtKzBO?=
 =?utf-8?B?SXg0cmxmelYycUdTM0NVNVNGU0ZKOWkwbkYzUmdNd3RsaVlRSnAzbEIwRGg5?=
 =?utf-8?B?UTVVclgrSUpoT0R6TVRFblRBemRVTGNsOVA2V1l0MGVtSmVySThXQWhJSC9W?=
 =?utf-8?B?ZnZvWFRYa2tia1BGRjIrOHhvc0NLb1JNM2F4Y0w1WkVscnVxQWpuaDV0Sk5L?=
 =?utf-8?B?VEhTMDZSZTFTbEl4SDBtSUJRSFExaUlKUHJlZHFuc0xjVXp3Uzhsb3RCTVpT?=
 =?utf-8?B?aHZCaUZuVjdodVRCMjhEWnFGQlVtQmJGeStETmNWOVFKUGllVlc0eWF2czFT?=
 =?utf-8?B?WEEyWkpGcVhwaUN6cFZwRWwzSU56anZZUmFndUtsa3dXTHZDTnNnVUpsOVZn?=
 =?utf-8?B?emxvSDhXOHZPSEpUSEpKNFRSczljcjhPelVTTGduTTViUGRuaVIwc2hIZUdq?=
 =?utf-8?B?bnZCWCtIZTRGZ0FCbHhlVk5lc0cwaFB1ZmlaU1R6SkhZMnJYazRQT3RKOU9M?=
 =?utf-8?B?WTlYQ0ROaW0rRHU0dDNna2hyNDREQzA1UGlad1NKeXlDRmFwTHJXZnNwSU4z?=
 =?utf-8?B?RDhPUTl4dWR2MnI2cGxmS0Z2WDJlRzVNY1BXZzJLUER0T1QzOE9SakJSNWVC?=
 =?utf-8?B?U3JlTFNFdHBxeHN4Ri9USW9Jbzh3QUhua2xWcldIdjhVYVM2T0FTMzdJVTRa?=
 =?utf-8?B?NkJ3UUR1MWhDcy82bHJjQUhBRzh1aXVyOWtQYUxjVzRMNVBtaTVtV2ZtSHR0?=
 =?utf-8?B?OVE5ZUs3S25Zd05KVldNUjREMmFkOWJtTFdNRjAxTzR6aWhkUStTenRtcWJY?=
 =?utf-8?B?NktLSkVpSVYwdEZ0NnhVNXVuNjlkbHlDOGwwK2FJaWlMS0g1ekxwY1ROckt4?=
 =?utf-8?B?R3VWUWh5ZXc0eWNZaUZUMVlKcHpLbzBNYTVKSlpyS3N0eUtveWh1TW8zaXJT?=
 =?utf-8?B?ZjNNTlo1VnppL0pjdVVOTVRXbWhlVG5HNzRQcTJuK3VJK3VYTHNiVzN5SjBr?=
 =?utf-8?B?UUNLU2VIMCtiR1R1UEZReW05SFdTSEZWbi85eHErV0NZM01QZUFSbXlYZUN4?=
 =?utf-8?B?WDl2R1BwUkIyaEw0Z3VvbTRXNURzNmNLSFNvakQzRlJGa3lSSGpuNHhxYVRX?=
 =?utf-8?B?MlZYcG1vR0FVMDNZQnMzaTZLSGFvZTFLZFc2aVJYaCtmdTZ0TlkyU3AwaWRD?=
 =?utf-8?B?UGcyRkhPMXUvN0dDcFZSRkdyOVJVclc2ajdXY2U0U1pGbVBVbFR3NVhKL3Jh?=
 =?utf-8?B?T0VPQlRPb0RjYjR1MzBMOC8zWUo2UFZwQWdBTEptMlAxcmF1TUdGaUVNWG9a?=
 =?utf-8?B?Q290b3Zsa3g3SUczK0Q2YTM5ems1RFE5bjJya3drdEhtZEFqaktpQ3JrOHB2?=
 =?utf-8?B?WXdsRVFFdm9BY1o0cEdlZ0dzbjNheDFQenpxeG95b3ZFNHpuNjgvdW04WlZV?=
 =?utf-8?B?dzgrQ3ZzVFRjbS9pTThINDlUODE1MEpldnlNQVRMZ29rU093b2doSlRZdmVu?=
 =?utf-8?B?Zjdyd04vTTdFSGdweVRMc21ZRXZhVVpJNlFsOWxzcVJ2MW1BT0lRRlNzMjc3?=
 =?utf-8?B?Q2lrL21lc0hSbzVqVXdsQTg3MkNOaytUZEVTdHNGMWZMdy9kcUZ1UG84eUJi?=
 =?utf-8?B?cjlSOVo4Qm9iQmREZW1oQU9tMmlvc08zZGlpQTJrbXRBeEgwQjYzK21qK01U?=
 =?utf-8?B?S0ErS0VBdmIrUkJwN1VnaVpZRWNSWE1XU09hb3pvT0NOM0NnK2FBTmRBckEw?=
 =?utf-8?B?eEZQK1pPUWxLZzlYU2s0MmZGanZVZi9lVGNZQ2ZaUW10aVBmTGtKSVZadExk?=
 =?utf-8?B?OEdGLzBycUZaV2hHNG5xYVp1TnczL1B3RXAraFIvb0NsMGNjUWt1dDNDL1c2?=
 =?utf-8?Q?ovxsSSzlMoc4StIawQ?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 82971400-a9a1-460f-f363-08df544f4a4d
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 10:46:03.5425
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: BG7OkV04Td3zo6pIi0FRvL6YyadIixYA5k6oi/3d75rnPuEM8M4ZGpQ2jOGtOdTGcwqYT4ALT5DnDPo42P3WNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB10056
X-purgate-ID: tlsNG-c201ff/1796640366-F64B42A1-AFE8B792/0/0
X-purgate-type: clean
X-purgate-size: 7428
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

WGVuJ3MgZG1hbV9hbGxvY19jb2hlcmVudCgpIHJldHVybnMgY2FjaGVhYmxlIG1lbW9yeS4gQSBu
b24tY29oZXJlbnQNClNNTVUgY2Fubm90IHNlZSB3cml0ZXMgdGhhdCByZW1haW4gaW4gdGhlIENQ
VSBjYWNoZS4NCg0KT24gT3JhbmdlIFBpIDUgKFJLMzU4OFMpLCBOVk1lIGluaXRpYWxpemF0aW9u
IGZhaWxlZCB3aXRoIENfQkFEX1NUUkVBTUlEDQpmb3IgU0lEIDB4NDEwMCB3aGlsZSB0aGUgQ1BV
IHNhdyBhIHBvcHVsYXRlZCBMMSBkZXNjcmlwdG9yLg0KDQpDbGVhbiBuZXcgc3RyZWFtIHRhYmxl
cyBiZWZvcmUgdXNlLiBDbGVhbiB1cGRhdGVkIFNURSBvciBMMSBkZXNjcmlwdG9yDQpkYXRhIGlu
IGFybV9zbW11X3N5bmNfc3RlX2Zvcl9zaWQoKSBiZWZvcmUgaXNzdWluZyBDRkdJX1NURSBhbmQg
Q01EX1NZTkMuDQpLZWVwIGJvdGggc3luYyBwb2ludHMgYXJvdW5kIHRoZSBkc3RbMF0gdXBkYXRl
Lg0KDQpDbGVhbiB0aGUgTDIgdGFibGUgYmVmb3JlIHdyaXRpbmcgaXRzIEwxIHBvaW50ZXIsIHRo
ZW4gY2xlYW4gdGhlIHBvaW50ZXIuDQpTa2lwIHRoZXNlIGNhY2hlIG9wZXJhdGlvbnMgb24gY29o
ZXJlbnQgU01NVXMuDQoNClNlZSBBcm0gSUhJIDAwNzBHLmIsIHNlY3Rpb25zIDMuMTUgYW5kIDMu
MjEuMy4xLg0KDQpGaXhlczogNDUyZGRiZTM1OTJiICgieGVuL2FybTogc21tdXYzOiBBZGQgc3Vw
cG9ydCBmb3IgU01NVXYzIGRyaXZlciIpDQpBc3Npc3RlZC1ieTogQ29kZXg6R1BULTYuMQ0KU2ln
bmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5jb20+DQpSZXZpZXdl
ZC1ieTogT2xla3NhbmRyIFR5c2hjaGVua28gPG9sZWtzYW5kcl90eXNoY2hlbmtvQGVwYW0uY29t
Pg0KLS0tDQpDaGFuZ2VzIGluIHY0Og0KLSBSZWJhc2Ugb250byBmY2U2ZTUwMDI3ICgiYXJtL3Nt
bXV2MzogaW52YWxpZGF0ZSBMMSBkZXNjcmlwdG9ycyBhZnRlcg0KICBwdWJsaXNoaW5nIEwyIHRh
YmxlcyIpIGFuZCBwYXNzIHRoZSBMMSBkZXNjcmlwdG9yIHJhbmdlIHRocm91Z2gNCiAgYXJtX3Nt
bXVfc3luY19zdGVfZm9yX3NpZCgpLiBObyBmdW5jdGlvbmFsIGNoYW5nZS4NCg0KQ2hhbmdlcyBp
biB2MzoNCi0gUmV1c2UgbDFzaXplIGluIGFybV9zbW11X2luaXRfc3RydGFiXzJsdmwoKSB0byBj
bGVhbiB0aGUgTDEgdGFibGUNCiAgYWZ0ZXIgYXJtX3NtbXVfaW5pdF9sMV9zdHJ0YWIoKSBzdWNj
ZWVkcy4NCg0KQ2hhbmdlcyBpbiB2MjoNCi0gUmVuYW1lIGFybV9zbW11X2NsZWFuX3N0cnRhYigp
IHRvIGFybV9zbW11X2NsZWFuX2RjYWNoZSgpLg0KLSBQYXNzIHRoZSBTVEUgcG9pbnRlciBhbmQg
Y2xlYW4gc2l6ZSB0byBhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKCkuDQogIENsZWFuIHRoZSBn
aXZlbiByYW5nZSB0aGVyZSBiZWZvcmUgQ0ZHSV9TVEUgYW5kIENNRF9TWU5DLiBLZWVwIHRoZQ0K
ICBvcmlnaW5hbCBjbGVhbiByYW5nZXMsIGJvdGggc3luYyBwb2ludHMgYXJvdW5kIGRzdFswXSwg
YW5kIHRoZQ0KICBleHBsaWNpdCBjbGVhbmluZyBkdXJpbmcgdGFibGUgaW5pdGlhbGlzYXRpb24u
DQotLS0NCiB4ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9hcm0vc21tdS12My5jIHwgMzIgKysrKysr
KysrKysrKysrKysrKysrKy0tLS0tDQogMSBmaWxlIGNoYW5nZWQsIDI2IGluc2VydGlvbnMoKyks
IDYgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS94ZW4vZHJpdmVycy9wYXNzdGhyb3VnaC9h
cm0vc21tdS12My5jIGIveGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYXJtL3NtbXUtdjMuYw0KaW5k
ZXggOTk2Zjc4ZjgzZS4uNDkyZWMxYmFkMSAxMDA2NDQNCi0tLSBhL3hlbi9kcml2ZXJzL3Bhc3N0
aHJvdWdoL2FybS9zbW11LXYzLmMNCisrKyBiL3hlbi9kcml2ZXJzL3Bhc3N0aHJvdWdoL2FybS9z
bW11LXYzLmMNCkBAIC02MzcsNiArNjM3LDE0IEBAIHN0YXRpYyBpbnQgYXJtX3NtbXVfY21kcV9p
c3N1ZV9zeW5jKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUpDQogfQ0KIA0KIC8qIFN0cmVh
bSB0YWJsZSBtYW5pcHVsYXRpb24gZnVuY3Rpb25zICovDQorc3RhdGljIHZvaWQgYXJtX3NtbXVf
Y2xlYW5fZGNhY2hlKHN0cnVjdCBhcm1fc21tdV9kZXZpY2UgKnNtbXUsDQorCQkJCSAgY29uc3Qg
dm9pZCAqcHRyLCBzaXplX3Qgc2l6ZSkNCit7DQorCS8qIFhlbidzIGRtYW1fYWxsb2NfY29oZXJl
bnQoKSByZXR1cm5zIGNhY2hlYWJsZSBtZW1vcnkuICovDQorCWlmICghKHNtbXUtPmZlYXR1cmVz
ICYgQVJNX1NNTVVfRkVBVF9DT0hFUkVOQ1kpKQ0KKwkJKHZvaWQpY2xlYW5fZGNhY2hlX3ZhX3Jh
bmdlKHB0ciwgc2l6ZSk7DQorfQ0KKw0KIHN0YXRpYyB2b2lkDQogYXJtX3NtbXVfd3JpdGVfc3Ry
dGFiX2wxX2Rlc2MoX19sZTY0ICpkc3QsIHN0cnVjdCBhcm1fc21tdV9zdHJ0YWJfbDFfZGVzYyAq
ZGVzYykNCiB7DQpAQCAtNjUwLDcgKzY1OCw3IEBAIGFybV9zbW11X3dyaXRlX3N0cnRhYl9sMV9k
ZXNjKF9fbGU2NCAqZHN0LCBzdHJ1Y3QgYXJtX3NtbXVfc3RydGFiX2wxX2Rlc2MgKmRlc2MpDQog
fQ0KIA0KIHN0YXRpYyB2b2lkIGFybV9zbW11X3N5bmNfc3RlX2Zvcl9zaWQoc3RydWN0IGFybV9z
bW11X2RldmljZSAqc21tdSwgdTMyIHNpZCwNCi0JCQkJICAgICAgYm9vbCBsZWFmKQ0KKwkJCQkg
ICAgICBib29sIGxlYWYsIGNvbnN0IHZvaWQgKmRzdCwgc2l6ZV90IHNpemUpDQogew0KIAlzdHJ1
Y3QgYXJtX3NtbXVfY21kcV9lbnQgY21kID0gew0KIAkJLm9wY29kZQk9IENNRFFfT1BfQ0ZHSV9T
VEUsDQpAQCAtNjYwLDYgKzY2OCw3IEBAIHN0YXRpYyB2b2lkIGFybV9zbW11X3N5bmNfc3RlX2Zv
cl9zaWQoc3RydWN0IGFybV9zbW11X2RldmljZSAqc21tdSwgdTMyIHNpZCwNCiAJCX0sDQogCX07
DQogDQorCWFybV9zbW11X2NsZWFuX2RjYWNoZShzbW11LCBkc3QsIHNpemUpOw0KIAlhcm1fc21t
dV9jbWRxX2lzc3VlX2NtZChzbW11LCAmY21kKTsNCiAJYXJtX3NtbXVfY21kcV9pc3N1ZV9zeW5j
KHNtbXUpOw0KIH0NCkBAIC03MzcsNyArNzQ2LDggQEAgc3RhdGljIHZvaWQgYXJtX3NtbXVfd3Jp
dGVfc3RydGFiX2VudChzdHJ1Y3QgYXJtX3NtbXVfbWFzdGVyICptYXN0ZXIsIHUzMiBzaWQsDQog
CQkgKiB0aGUgU1RFIHJlZ2FyZGxlc3Mgb2Ygd2hldGhlciB0aGUgb2xkIHZhbHVlIHdhcyBsaXZl
Lg0KIAkJICovDQogCQlpZiAoc21tdSkNCi0JCQlhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lkKHNt
bXUsIHNpZCwgdHJ1ZSk7DQorCQkJYXJtX3NtbXVfc3luY19zdGVfZm9yX3NpZChzbW11LCBzaWQs
IHRydWUsIGRzdCwNCisJCQkJCQkgIFNUUlRBQl9TVEVfRFdPUkRTIDw8IDMpOw0KIAkJcmV0dXJu
Ow0KIAl9DQogDQpAQCAtNzYzLDkgKzc3MywxMCBAQCBzdGF0aWMgdm9pZCBhcm1fc21tdV93cml0
ZV9zdHJ0YWJfZW50KHN0cnVjdCBhcm1fc21tdV9tYXN0ZXIgKm1hc3RlciwgdTMyIHNpZCwNCiAJ
CWRzdFsxXSB8PSBjcHVfdG9fbGU2NChGSUVMRF9QUkVQKFNUUlRBQl9TVEVfMV9FQVRTLA0KIAkJ
CQkJCSBTVFJUQUJfU1RFXzFfRUFUU19UUkFOUykpOw0KIA0KLQlhcm1fc21tdV9zeW5jX3N0ZV9m
b3Jfc2lkKHNtbXUsIHNpZCwgdHJ1ZSk7DQorCWFybV9zbW11X3N5bmNfc3RlX2Zvcl9zaWQoc21t
dSwgc2lkLCB0cnVlLCBkc3QsDQorCQkJCSAgU1RSVEFCX1NURV9EV09SRFMgPDwgMyk7DQogCXdy
aXRlX2F0b21pYygmZHN0WzBdLCBjcHVfdG9fbGU2NCh2YWwpKTsNCi0JYXJtX3NtbXVfc3luY19z
dGVfZm9yX3NpZChzbW11LCBzaWQsIHRydWUpOw0KKwlhcm1fc21tdV9zeW5jX3N0ZV9mb3Jfc2lk
KHNtbXUsIHNpZCwgdHJ1ZSwgZHN0LCBzaXplb2YoKmRzdCkpOw0KIA0KIAkvKiBJdCdzIGxpa2Vs
eSB0aGF0IHdlJ2xsIHdhbnQgdG8gdXNlIHRoZSBuZXcgU1RFIHNvb24gKi8NCiAJaWYgKCEoc21t
dS0+b3B0aW9ucyAmIEFSTV9TTU1VX09QVF9TS0lQX1BSRUZFVENIKSkNCkBAIC04MDYsOSArODE3
LDEyIEBAIHN0YXRpYyBpbnQgYXJtX3NtbXVfaW5pdF9sMl9zdHJ0YWIoc3RydWN0IGFybV9zbW11
X2RldmljZSAqc21tdSwgdTMyIHNpZCkNCiAJfQ0KIA0KIAlhcm1fc21tdV9pbml0X2J5cGFzc19z
dGVzKGRlc2MtPmwycHRyLCAxIDw8IFNUUlRBQl9TUExJVCk7DQorCS8qIENsZWFuIHRoZSBMMiB0
YWJsZSBiZWZvcmUgd3JpdGluZyB0aGUgTDEgcG9pbnRlci4gKi8NCisJYXJtX3NtbXVfY2xlYW5f
ZGNhY2hlKHNtbXUsIGRlc2MtPmwycHRyLCBzaXplKTsNCiAJYXJtX3NtbXVfd3JpdGVfc3RydGFi
X2wxX2Rlc2Moc3RydGFiLCBkZXNjKTsNCiAJLyogSUhJIDAwNzAgRC5hLCBzZWN0aW9uIDUuMTog
TDFTVEQgY2hhbmdlcyBuZWVkIG5vbi1sZWFmIENGR0lfU1RFLiAqLw0KLQlhcm1fc21tdV9zeW5j
X3N0ZV9mb3Jfc2lkKHNtbXUsIHNpZCwgZmFsc2UpOw0KKwlhcm1fc21tdV9zeW5jX3N0ZV9mb3Jf
c2lkKHNtbXUsIHNpZCwgZmFsc2UsIHN0cnRhYiwNCisJCQkJICBTVFJUQUJfTDFfREVTQ19EV09S
RFMgPDwgMyk7DQogCXJldHVybiAwOw0KIH0NCiANCkBAIC0xNzY4LDYgKzE3ODIsNyBAQCBzdGF0
aWMgaW50IGFybV9zbW11X2luaXRfc3RydGFiXzJsdmwoc3RydWN0IGFybV9zbW11X2RldmljZSAq
c21tdSkNCiAJdm9pZCAqc3RydGFiOw0KIAl1NjQgcmVnOw0KIAl1MzIgc2l6ZSwgbDFzaXplOw0K
KwlpbnQgcmV0Ow0KIAlzdHJ1Y3QgYXJtX3NtbXVfc3RydGFiX2NmZyAqY2ZnID0gJnNtbXUtPnN0
cnRhYl9jZmc7DQogDQogCS8qIENhbGN1bGF0ZSB0aGUgTDEgc2l6ZSwgY2FwcGVkIHRvIHRoZSBT
SURTSVpFLiAqLw0KQEAgLTE3OTgsNyArMTgxMywxMSBAQCBzdGF0aWMgaW50IGFybV9zbW11X2lu
aXRfc3RydGFiXzJsdmwoc3RydWN0IGFybV9zbW11X2RldmljZSAqc21tdSkNCiAJcmVnIHw9IEZJ
RUxEX1BSRVAoU1RSVEFCX0JBU0VfQ0ZHX1NQTElULCBTVFJUQUJfU1BMSVQpOw0KIAljZmctPnN0
cnRhYl9iYXNlX2NmZyA9IHJlZzsNCiANCi0JcmV0dXJuIGFybV9zbW11X2luaXRfbDFfc3RydGFi
KHNtbXUpOw0KKwlyZXQgPSBhcm1fc21tdV9pbml0X2wxX3N0cnRhYihzbW11KTsNCisJaWYgKCFy
ZXQpDQorCQlhcm1fc21tdV9jbGVhbl9kY2FjaGUoc21tdSwgc3RydGFiLCBsMXNpemUpOw0KKw0K
KwlyZXR1cm4gcmV0Ow0KIH0NCiANCiBzdGF0aWMgaW50IGFybV9zbW11X2luaXRfc3RydGFiX2xp
bmVhcihzdHJ1Y3QgYXJtX3NtbXVfZGV2aWNlICpzbW11KQ0KQEAgLTE4MjYsNiArMTg0NSw3IEBA
IHN0YXRpYyBpbnQgYXJtX3NtbXVfaW5pdF9zdHJ0YWJfbGluZWFyKHN0cnVjdCBhcm1fc21tdV9k
ZXZpY2UgKnNtbXUpDQogCWNmZy0+c3RydGFiX2Jhc2VfY2ZnID0gcmVnOw0KIA0KIAlhcm1fc21t
dV9pbml0X2J5cGFzc19zdGVzKHN0cnRhYiwgY2ZnLT5udW1fbDFfZW50cyk7DQorCWFybV9zbW11
X2NsZWFuX2RjYWNoZShzbW11LCBzdHJ0YWIsIHNpemUpOw0KIAlyZXR1cm4gMDsNCiB9DQogDQot
LSANCjIuNTMuMA0K

