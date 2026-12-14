Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A04AF606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=GAcjJpss
Received: from list by lists.xenproject.org with outflank-mailman.1530945.1713519 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-00057B-Gu; Mon, 14 Dec 2026 23:02:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530945.1713519; Mon, 14 Dec 2026 23:02:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdF43-00054v-9i; Mon, 14 Dec 2026 23:02:39 +0000
Received: by outflank-mailman (input) for mailman id 1530945;
 Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdF41-00050G-Ti
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:02:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdF3z-0047ce-Md
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:02:35 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20757d-e002-0a2a0a5209dd-0a2a450ce362-26
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:35 +0100
Received: from [52.101.69.112]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b20758b-f479-0a2a450c0019-346545702350-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:02:35 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by AS2PR03MB9930.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:02:32 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:02:32 +0000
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
 b=RZ3oD0dnupFByig4MkcjCN8hOF8IJZXFPQ9NaILVZ5etsXALBVbSB7V8wvh4X2VF/VK/49+EGlN+mLuhZEdXgy1Gym1kzS8aLxxv9K9m9lxG6To5h3PCuRDHqnIzXnbxKOoULJtMUITGblCo1pEyTu370fbM0HwfsdBlgBXayK5SeQHej2Ncx3H5+MXvU5mh88q1EZauBKEM4Obdiapy8vUU21UahwgQX2xkeIkUovrAu64yV9I6ngSeG+j1Na9vd02wL+0mN/2hhrIz4EuZho/IWz9+ObFVYfcrs+uVoOppwc+0Ilw1DToQgqAodiGY6DtP2xhsLjcE2MwR334fXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DmGYwh6m/rpJ7cbuXiAbIHXt18jXBNu8+lKSgFTa/9s=;
 b=EE4G9gMHTX37BgXN23jbBa44Z6dYeTQs3TDJ8RLby4JqCh/RJJYwSDrlybiZe7yW2OqXX1R3jRsk+E8/Z1JaKYGdxvyJIAqClhKUT5h0S7aaGsixtXRAzmpv3NgRtmkhMSKETWCBxM+8yxIfKo69kPLpDbPrTPIlSAqMPz0ZIDqTA0UaHcXxJNJQ/T2j/CAwJvQgfv5qrnKjF4JpQU/5IGJyUk8h9FdYcT8TmkJy6Ofgmm/ggNFhsHPk44F/0nmstvE7ObhM+x834KRX4RyBdEl2iME15zfxbPGCU/+O3mho1LHKAhTzN+vCSCfLKB5Vh2PB4fGQG+xOLj4DbaYJvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DmGYwh6m/rpJ7cbuXiAbIHXt18jXBNu8+lKSgFTa/9s=;
 b=GAcjJpssWCNA2Pz5tf2B6WfxwnPcnGPw2QjkabfR8+hXPfDfg5+GYBDP6NYxc8nGJpPm6L6CVc12ZYfwpbe6V1XfljRLDP3AclKA1HXhS5451xmXT9yarHwj60SHKO7oTpqKisKZlWH0+o7Usydo6UK0xfno+O9qS5DRcd1OwMiCY2IATvtBlaFLLaYXvoSKxS2jieeCTeaDeQg0fpN6JlQ542vkqxC3kCYmHXo/FN7bB0PKV1Ld8ZLnYloftvaHUezmeVyXx+5n2ZJO/0wRMTXlxgPWvQ5LMysd3l6y5zr/OaKEZOQpYjQ8RSI5QlwWoCSXe3wpEK7NksFEATWCLQ==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Oleksii Kurochko <oleksii.kurochko@gmail.com>, Community Manager
	<community.manager@xenproject.org>, Stefano Stabellini
	<sstabellini@kernel.org>
Subject: [PATCH v2 1/3] CHANGELOG: add Arm Suspend-to-RAM entries
Thread-Topic: [PATCH v2 1/3] CHANGELOG: add Arm Suspend-to-RAM entries
Thread-Index: AQHdjB8xTNKDNVqH1UWnn16GQLVlOg==
Date: Mon, 14 Dec 2026 23:02:29 +0000
Message-ID: <20261214230142.177925-2-mykola_kvach@epam.com>
References: <20261214230142.177925-1-mykola_kvach@epam.com>
In-Reply-To: <20261214230142.177925-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|AS2PR03MB9930:EE_
x-ms-publictraffictype: Email
client-request-id: 26501b24-e714-4191-b551-26c375541a8c
request-id: 794ad867-bb77-4d63-b575-08df5a365604
x-ms-office365-filtering-correlation-id: 794ad867-bb77-4d63-b575-08df5a365604
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|38070700021|18002099003|22082099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003|261102123227099003|10067099003|261028144727099003;
x-microsoft-antispam-message-info:
 shbjZ80cyIli4ipSo1XdC5K/UQioZaNn77RfoPmCJJkSqdhfQ9MHAI+AxzKPF6Q1utKK1glkJfonvwFF05Wlza7KtY6H8nrA7C9W6IhmAI+x0HfrnBbAFsFgpFAwEKBdh1hpPMszvtH8da/11BZR3prD8CmpqyOYcYANdcXgYNBZ+Uyy2Hj08ytRG1QRPHb5dHY6SGxTmhYtRg+GyKA6z30gXifGeJq6eXLHAGYs9ARtzMCw/VU2qoGMhgQrge6PSvJCqQZNlczQbbkQwL4uFqxlha4AM1pf6tplbp0iIuq/4QGp6KdZQcG46zRpQo71RH71vyJmaJZb93zmXLQFZhMNbNsKNa1EFpfNpBwjduW/mIYHc9BGd9TGjRLZMmtB0frD6egwu7NEjljeJmEN7XMZZa/gVg4GHrN1Ukf90o5PDr7b+uonxKEeaWu0dwuwv5/n5GNmIpgJBH17xpigYt6Le8d+19mBVAx3XGXGQZIhE7scbkVjro6ij31u4sjOcvgeJoKUZ8BFcGs9Rz/Dipkam+NqGz0SKy32vvGQjepBToThzM448IFsu6mso+YQy0i3uis2BaveKOKemhEGabiw//pZmTF9EM+wtlNTRLyP6lXE2eSfMcdtYGiNK36f7E/QHA10Qv53jWOeX2mkoUwZItu6SI2M/Zf2MWm7uD0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003)(261028144727099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?OTNFczM5bDR4Qk5qVTFRNGZKdmRoc09zSnFsaHNMcko0TDdrQ1NUQ29MNm55?=
 =?utf-8?B?WlN0UVZGMmFjMmJwL3IyelUyMU9EQnB4YmQzdFdhVFpVZ3liSVJDaUJUblJQ?=
 =?utf-8?B?OUdHamo2aWpVRFNmQzhaa1JhWk8zOTZPUjhpMzRqTmVTenRBQk5zK1VHb05s?=
 =?utf-8?B?NkVQRjR5QnRSaUFlQ0VKWVpST0dicjd0VDRMcEZsbFNMVFV3OGFKSFl6ekNs?=
 =?utf-8?B?d1hoUEhRVEpiU1BueVgwaVFYT0VLMHRZZEV1cTFkOHkrN1VKVE81eEV6K1ZD?=
 =?utf-8?B?aUFWUzZyb09QV3drdlFuUTVpb2FzUm9CVXV0M2tZMUpuM2RtU1p6Qis3bWpF?=
 =?utf-8?B?VXd4V09XNEUrN0M3cUFhd2tOdlJDdHNFQVdQOEEvM0RVWTc3Q2trWTc5RmJa?=
 =?utf-8?B?ZWFTL2liZWlFVmpHRGpGbmwxR0RNbmdOZDFUaUVFQStJMndDTEE3VmJoNy9P?=
 =?utf-8?B?blRPRTE5cnN3M3d0YktkMGFBMndsTHBoTWNDSWtrNUxkbEpaazBOcEl0Q3B2?=
 =?utf-8?B?MGJ6WmNtdFpDOWhPUlZWTzdGQnErb0ZpL3hUWExoWWxHYlEzOEJBRE1IYlhR?=
 =?utf-8?B?M3A2N1ZybEMyb2lpcnFtOUV3K2dCTTcvTzJaRzRNK1dHRXFQeG9EWWk1elBt?=
 =?utf-8?B?Y084ZFNlSkl4VnhyTHpMcGVMODVtdFdEQWhLMzlUd3ZsZmJ5K1VUclhKQzIy?=
 =?utf-8?B?MHZEM3kxaFNzZkN2Yk41MC93RittOEVkb2syRkdTT1dFYUtKZkNLSGovcDF6?=
 =?utf-8?B?STF1TURpcEYwOVpvd0JlajVRM3ljZ2J3TUdmbU9KQXF1WmdOVnp3VE9rR2cv?=
 =?utf-8?B?NlRWSFVBTExHcnFOOTQ3MDRVclJQMXhTMEttbTNmc3FTVmM5ZEtaTTZ5YUVE?=
 =?utf-8?B?bTFGenQrbXJJSENVWkkrQTdYSXU3VGNjblVtN3llMjRjY1J5Sm1IQXE3ZE4z?=
 =?utf-8?B?SmZSNk5uWXpMZnN2VlJ6ZUEvak5jN09WWFJvUnphVUFXekJRZ0RLR3NMN05n?=
 =?utf-8?B?V2VJQS9UTWZLRzhPK3hZTm5PU25sS1VMV0pPdlVLd0Z5NlRuelI0ZG5Yb1Bt?=
 =?utf-8?B?WW1xZEJaOFRUSUNuRFQ3ajV5L3NFTENTSVJYZ2pZTnBtSkJ3M3lBVk5YUXg0?=
 =?utf-8?B?ZGQ5Y3ZsS3lrc3FZcU9tV0ZnZkZvU0tsUVRDSzhIeE1FVXo5bTA2eHp4TWdG?=
 =?utf-8?B?K29nMDMxaEwvWENVNjM4QUZyZmpCRGYzWk1tMWhPSzRVSUhqWndTTnRJRG52?=
 =?utf-8?B?Qm01dU40eDhmaEkzdElNeUxHY3Y2Yzk3RWxsNExiUUQ2dWdvR1RIUTdLVDV6?=
 =?utf-8?B?T2lzM0NIVmp5bHVtRzg3SmpBNWluMDdrdnJxQmFrSkRXY1ZtT1NBVHpEek95?=
 =?utf-8?B?NlYvQWdPRitjaTErRUJ2MEZpRUMxeldQVWlhSmJiajBmeXVEQXVNQVpwWVJQ?=
 =?utf-8?B?RTRlakxNUVBla2hkNUM3VSt4WHo2MTMzOUZNMHk0OU9Ibm0vcVZsMzg2em5L?=
 =?utf-8?B?MVM5K2Z5bHEvelZ4d01NSEZGaVM4QWpTalA1TnlSK05CWlc0OE9XMVRKSFVH?=
 =?utf-8?B?YXlGckV1Y0FZc0crTkExTXJLUVdhUFVjSTB5dUw2VmFVMU53OTNEVHEzamlI?=
 =?utf-8?B?K3UzYUkvV0hZWm1rS0ltK2NESmVsU25YOXV4a0VvekFMOWowUVV1SndOdnJ3?=
 =?utf-8?B?ZDFkaEVYajBQZXMrZDJVQUw1QkNCam5kT012NFJJenM1V2NBcEVWckJYUjZZ?=
 =?utf-8?B?RGZlYW9KbEIvRkVsb3dIY3hvNnJPUlVIQVBac1VKdTRpY2dFeng3MU9XZ2d2?=
 =?utf-8?B?ZWtIdHVSYkVGaklUVmNhSHRMQndzZ2tIMWNVaGNvTkZmSWVqTkVCVDJRSjN4?=
 =?utf-8?B?QkhRYVhCWFZKRWE0cVd6QXBPd1F1c0ZuNzhBK29ob1B5U3l0cVZCcnM3V3Z0?=
 =?utf-8?B?ZTlhNnhzOHN0b1M2OWdGa1JFdUNnSUVnaklvZ3hLY1NuTGN6WW5Hbm1QZFQ5?=
 =?utf-8?B?VmNHQVR6WHVlRXBQU21xZjFrQTRDMVY0bGZjb05ZMHRDTXMvQnIyejcxMkUr?=
 =?utf-8?B?UDVxbjlmMGc5NDJjYk1yeVJoY1I2UkdtRmgzamg3T2JZb0VCdks0d29tbkpa?=
 =?utf-8?B?OHBVTnpURE1WZUl6MmVDa3dIcWcvdGJvNmRtMzBnRTBGOHQyOXN1ODdDaVVB?=
 =?utf-8?B?YVJzNXZMaTNZOG5wVXZmV0IvVXNqTDhPczExUWM2UDZpZWpTN20zNnJobFhl?=
 =?utf-8?B?WmhtbksvaUp6V2o0UWtoWmRXbjRHdW5LRUtUTG85YmI2VlgrMkw5WFBmNXRw?=
 =?utf-8?Q?9LbgnR7P2JCgPW8mse?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 794ad867-bb77-4d63-b575-08df5a365604
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:02:29.6677
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: g/IQywXkrBbUkQcw4Xbniaq0/cZ9aRp/x7I9L0nzKdED4/83lRd3D/JlsumPiKKZxLj9zSvkfdTrUjYityNSAg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR03MB9930
X-purgate-ID: tlsNG-d25034/1797289355-51737A5B-3EDE72CB/0/0
X-purgate-type: clean
X-purgate-size: 1586
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RG9jdW1lbnQgdHdvIGFkZGl0aW9ucyBvbiBBcm06DQotIEhhcmR3YXJlLWRvbWFpbiBzdXNwZW5k
IGFuZCByZXN1bWUgdG8vZnJvbSBSQU0gdmlhIHZQU0NJIG9uIE1NVQ0KICBzeXN0ZW1zLg0KLSBF
eHBlcmltZW50YWwgaG9zdCBTdXNwZW5kLXRvLVJBTSBzdXBwb3J0IG9uIEFybTY0IChndWFyZGVk
IGJ5DQogIENPTkZJR19TWVNURU1fU1VTUEVORCB1bmRlciBVTlNVUFBPUlRFRCksIGluY2x1ZGlu
ZyBHSUN2MiwNCiAgR0lDdjMvZVNQSS9JVFMsIElQTU1VLVZNU0EsIGFuZCBTTU1VdjMgc3VzcGVu
ZC9yZXN1bWUuDQoNClNpZ25lZC1vZmYtYnk6IE15a29sYSBLdmFjaCA8bXlrb2xhX2t2YWNoQGVw
YW0uY29tPg0KQWNrZWQtYnk6IFN0ZWZhbm8gU3RhYmVsbGluaSA8c3N0YWJlbGxpbmlAa2VybmVs
Lm9yZz4NCi0tLQ0KQ2hhbmdlcyBpbiB2MjoNCi0gTm8gY2hhbmdlOyBhZGQgQWNrZWQtYnkgZnJv
bSBTdGVmYW5vIFN0YWJlbGxpbmkuDQotLS0NCiBDSEFOR0VMT0cubWQgfCA1ICsrKysrDQogMSBm
aWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQ0KDQpkaWZmIC0tZ2l0IGEvQ0hBTkdFTE9HLm1k
IGIvQ0hBTkdFTE9HLm1kDQppbmRleCAxMTA5MjViYzc0Li4zYzkwZWFlOTZiIDEwMDY0NA0KLS0t
IGEvQ0hBTkdFTE9HLm1kDQorKysgYi9DSEFOR0VMT0cubWQNCkBAIC0yNSw2ICsyNSwxMSBAQCBU
aGUgZm9ybWF0IGlzIGJhc2VkIG9uIFtLZWVwIGEgQ2hhbmdlbG9nXShodHRwczovL2tlZXBhY2hh
bmdlbG9nLmNvbS9lbi8xLjAuMC8pDQogIyMjIEFkZGVkDQogIC0gT24gQXJtOg0KICAgIC0gUi1D
YXIgR2VuNSBQQ0kgaG9zdCBjb250cm9sbGVyIHN1cHBvcnQuDQorICAgLSBTdXBwb3J0IGZvciBo
YXJkd2FyZS1kb21haW4gc3VzcGVuZCBhbmQgcmVzdW1lIHRvL2Zyb20gUkFNIHZpYSB2UFNDSQ0K
KyAgICAgb24gTU1VIHN5c3RlbXMuDQorICAgLSBFeHBlcmltZW50YWwgaG9zdCBTdXNwZW5kLXRv
LVJBTSBzdXBwb3J0IG9uIEFybTY0IChndWFyZGVkIGJ5DQorICAgICBDT05GSUdfU1lTVEVNX1NV
U1BFTkQpLCBpbmNsdWRpbmcgR0lDdjIsIEdJQ3YzL2VTUEkvSVRTLCBJUE1NVS1WTVNBLA0KKyAg
ICAgYW5kIFNNTVV2MyBzdXNwZW5kL3Jlc3VtZS4NCiANCiAjIyMgUmVtb3ZlZA0KICAtIE9uIEFy
bToNCi0tIA0KMi41My4wDQo=

