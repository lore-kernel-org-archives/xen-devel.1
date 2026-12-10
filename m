Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F37606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=cJiecahN
Received: from list by lists.xenproject.org with outflank-mailman.1521777.1709330 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbfft-0000Pi-2n; Thu, 10 Dec 2026 15:03:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521777.1709330; Thu, 10 Dec 2026 15:03:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbffs-0000Pb-Uq; Thu, 10 Dec 2026 15:03:12 +0000
Received: by outflank-mailman (input) for mailman id 1521777;
 Thu, 10 Dec 2026 15:03:11 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xbffr-0000PV-M7
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 15:03:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbffr-003Ux5-1W
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:03:11 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1abf25-e002-0a2a0a5209dd-0a2a4505ea78-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:03:10 +0100
Received: from [52.101.65.140]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b1abf2e-4cb1-0a2a45050019-3465418ccbd2-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 16:03:10 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AS2PR03MB9418.eurprd03.prod.outlook.com with HTTP
 via P2P; Thu, 10 Dec 2026 15:03:02 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 15:03:00 +0000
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
 b=Fu6OJG8nL8NDenuo3Xce5U/3ss4zS/ARYKErhmcYDpLk9cDBvv9qhrxWjKVzsBA4V7lzrmNVH0dCxT8RyAAmqh/l0E9qVn2IrTGe3JxZdxFwqITirykkoJyaGl6XHeLoz82PkW3k9gu6o5jzPsBDDQ573dqEVGZh9iGoCIcVdOYZ/0Uef44tk2voYFAhPgG0Lpwn1l9Z+HVXAf0uzDYTuIdBqxXdXd11YEyT0l79+tmKykD1iLses3WFb68V2nJrSMhFg78k+zk5DvdspBOHBt8vPGeNbdMRw2bJrNyF0BLGy126HpCqjbgtx6VZxDvQTGD3fySGj87kn3mAoFBDqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2+tHzheUwepoiCpe48viDnkINtYLvp0y1YaUTbiNtfk=;
 b=l3t+oGN3hUhKysiLmTTAa+v8ahioXOpsg49UMR1lY/N0GQhHVYwRqNC+PNfb4XwYr0wKMjc7wmdQTSH/Z1jlSW0r2gNUWSxM4GCM+MKG17KyK+IUcZb1zMqLcxzXEIk+L1ZXIrOo3M9VYG04J6wYCGiZcrXxuYRxba6nvtWFEV5+L+x0jIo2SGw3D8Hjrf41WkNskuABU5TBvVshuyAkNK0b+itq4WnF82eklmZAN6XxubaAzd/YC4jwpcZ2GpqEyodgAL64G2VjFSN0RJE6/JXInQC6DZnKYKE/tTjDxrAHafU31xyW6UlfQ1gGbhbnuOr5CENYQ7OjwHjplZNt7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2+tHzheUwepoiCpe48viDnkINtYLvp0y1YaUTbiNtfk=;
 b=cJiecahNgYpnTD64oowLS4oVVoqBFhOd6URQX14Y22dEQ+VJKVx2ccPNEAVNMeCZOhFz3k0hJkt/dAoOxobtkTEQMVntAcRAe3BPE4XSSpBOAO5LZleZFSITmn1/a0Fxq6zcl/RglWSB8rcINFhve+GMZ9efJAgYuc/2qIwFoAC4ccIxzDokbRhNucmivKpmvaEm0gLgi4psdOemOr64/MWBToeoATpG7WLM8ROEUFBn1HDHe2vVFvDDHDNW2QdEglQ6jo2EcULA0CE8uXh0hUdo3YZZZQYclewVZXYK9jsseCpSgNqg8yilSlk38fqdGL76U5gsfFp5FdsTGjfy6A==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: its: allow the maximum representable event count
Thread-Topic: [PATCH] xen/arm: its: allow the maximum representable event
 count
Thread-Index: AQHdiLeMq6rRmHeVvEC0o/np2axtFQ==
Date: Thu, 10 Dec 2026 15:03:00 +0000
Message-ID: <20261210150243.146180-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AS2PR03MB9418:EE_
x-ms-publictraffictype: Email
client-request-id: 60b04644-30d5-46bb-a460-41535bf6fbe0
request-id: 4b0209b0-61ee-40a5-11d1-08df56ceaeb5
x-ms-office365-filtering-correlation-id: 4b0209b0-61ee-40a5-11d1-08df56ceaeb5
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261009223027099003|38070700021|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261021121427099003|261022113327099003|261022075727099003|261022105027099003;
x-microsoft-antispam-message-info:
 mOYMznIyIU8ehcHs3P2jpLX0U2dvoMpZwuDipDNOMR0L5gl8XtZgumahkFkH7jzHrBK94M5tq7KjfqkuUDVFLmaS2ssTdskmX4qnpwp7RSyg+kLCJpt0Blcw1p3alyfxVQpZe4XNwKLWUl2VFVEZy8UAX8+ZNdvHOaCgS7Yw0Cm7JVSWoMNNIr7Gx0lo1exMCQIVyig4clDgzhe/M9jaeENp3H2DonCa3ytj5vhZ6okykvlUSypFjAJ5ANBw1ZOfc+ZwDc3xJ0UM4/K+8PI2iAKK+GedlOczEXCzQKCTcHqo9jD6j94SjJ8hI70zXbCi9c/JDgN5gQlSrmMk5pAI1HGkS40GW8ybgN/o4bxhaAyxGMmAzp8JV+Q/l36/d8gy+ZaanrsYm8vjJz31YvMpxIcipb1TK1XFs3d42nzT88vGsMSA+cCg3RjMSdJtZpmU/OODgmcF3AP3HKxfZbs9xMceIvjgkjoy7wajCr7zfoKtiQLnvQyuV8W2GxrYafh90yvR54Z+9v1RJAl1xXj4AuDrEQtlhrleLLlWZYAbf02NH/QEhwsWSj7875T379EySzLAXKIQNUWKVtRUIHJw+OdRDzDYgMLb75b1OeC+RTwzOaB3B+4IpqPMM/5d5Lc6T+rr+fr17lWeSjTYzf1YIFfKD3j8RrG/dQl8zXvuSUl53f3PgpN+rwlT+brULY/s43vW8QMmw8DB2Fq4zZcyNIxojdg7GBljh3gIaBry7Ic=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261009223027099003)(38070700021)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022113327099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?WWltYzYyb25xTG1PRVEzTk40N1BBRFA2c3VMNVd5S2dwb0l6VW84TWpqZVc0?=
 =?utf-8?B?a2cyNlBybWtDZmhVTityZkozZEdUWUtVR3Jkai83eWsveE51SXVIemdaaDhy?=
 =?utf-8?B?d2ZYZVdMUWMrcWg5YnpaQlFxRkdObWhxbUtMT2lSY3BDUjlQNWxZMXYvclR0?=
 =?utf-8?B?MVR6ZTYxdzZLZ3pNR2lSdlNKTjVBUVh1NlhWRThTT0t6eHVOMU5rUnhrL0k0?=
 =?utf-8?B?SXhreDdWRzlqR1pLaXdKTE5RQkNFVjlJSHdSVExObUQxckVqUzRVcHR5RzUz?=
 =?utf-8?B?MGwxMmxjck0vZ203RGNKbmxla0dhTzI2Z1F3dDF1eklpcW9ZbXo3YktFTVIr?=
 =?utf-8?B?NFFCVml1Nk1tTjduNW43cWtxSU5UT1NjOG1sb0VsbDdaeER3Q0Fzc1RxdTB5?=
 =?utf-8?B?eFZZemNid2FmaVZIRXVGNXk1WTVlZWc0SVFCKzNQWDExT3VhS1ZqMEZxSG93?=
 =?utf-8?B?cEhJUXJDSVJHUDRVMU0vckpjYXBjd1h0Tm1tWnJ3M25VaWhYY3hRUlhQdVAx?=
 =?utf-8?B?dXp5bXprRTZncEkxNGRaRDdtYlRQVnZ0TnBvQ05YcWFnbnFreC8wbUJSRkFJ?=
 =?utf-8?B?amFBY2VLZU5tbnlBaEQybHNDT3kyT05YV3hiQjQ0WXpEanhtblBBVnJsZmRz?=
 =?utf-8?B?YnpIVU00dXQ0QTE5blBHa3AyYTh5WlgrdVN2U0dUSFZYeGdtMEx2RkdtUjFl?=
 =?utf-8?B?eExnTVM0WE51OTZYdjZrdE1ySkxhdFdCTXZrODdycys3cXpiUllkd1hWMVVB?=
 =?utf-8?B?Zkhaa09CY2RTbUtKRHlmVVFlM3c0Q292NFJXZWp4ZWNXSFFSZ1V2NUFwWjFX?=
 =?utf-8?B?TXJxTW16NkxUYk5aQlc2N04xVGM1V2p4U05pSzNyTzJLS21vVys3dXBRcFVl?=
 =?utf-8?B?bnFRNk1KcEowZjdNbnhEcU94K2xQK1BMdFozRVdwSitnc3dUN3MzaWZjQUJ4?=
 =?utf-8?B?S0RTd2J3VG9FNDBiZGlCbms0MGRUOE0rcWxzakxYWlZlV29WYmh0cTdmYmFW?=
 =?utf-8?B?ZlJvVndzSi94Mk51V1RyWHlSZUV3akk0NGVYb3ZUQUsrT2w1TnZ6d2lMWDZz?=
 =?utf-8?B?TFZ3akRrbHZKN2YvREg2Yk5RdGw4MkVDWENDbEFRZnJJSFE5Rms3RnJqeUF0?=
 =?utf-8?B?NFZFQzRQS21NeXNMczJMQ25HeUQ3TnV5Q1JIeEk3N0NxcGhWbmJ2ZkgrTjFR?=
 =?utf-8?B?bEJkQ2pTbFJiQm5DWXV5eXd2QkJ6azU5ZzlHTE5RbzU0Umw1OWd4T3VsSGhT?=
 =?utf-8?B?aDRieGF0aU14b2lOOHNhbGdCQUt1bWk5WVlZb2hOc25TL3BUVmt0djRLME5D?=
 =?utf-8?B?bisvc0U5UkNqdytaYXFjUkFTampXWm5aUEQwNjAxdWJLQW04b2FrRGdmY3pK?=
 =?utf-8?B?UkpMTWY3SGNlazRLVnRCdmsyZ3VDSzlQMjl5R3BETDZTLy9DUkNJMmhMRERh?=
 =?utf-8?B?QmZENDloeFU3NWJQaWpXM1pnbFNLRlc4N201NDNBY21FSVg3bU5uZ2dXaWt0?=
 =?utf-8?B?NnVQaGxJbXQ5QXlxYlMxNlBUYkUxSElaOHFoQmhkRzJVQ1NGTlhxd2UxNzR4?=
 =?utf-8?B?YlJlZDBLZnRZSStCQkFTZmtuS3NHRjExbWZ3VHpWNnlJVm5qaDBQZi9wRlh0?=
 =?utf-8?B?Qnd5TGNXRkwvbmxzTDN6RWRmVWhNWS9UN0MrZW85NDZjY3Y3akJ2L2h1WnRl?=
 =?utf-8?B?V3lyTkppdGVqWThZSXVlbzYxY2NwNEZEOUFQTXZxMjlBd29IMmFrV0lUVWts?=
 =?utf-8?B?Mk9HTFJETFFSUUxzWk9qdU9XVmtrczZ4b05zTXJSVVF4ZjhnN3N3dno5ZURl?=
 =?utf-8?B?UTJTeDZFQW1CaEVxZDZDbDBqV21FV2dTcWtVUEhIK29yM0xUUm5vUTBJYm1B?=
 =?utf-8?B?a1RrRVdLcDZWY1NmUTRsNTIrVVIrV3hwbzQ1NlFMZHVIandSMXdNeVFpZ0pu?=
 =?utf-8?B?azliL2hpMlhtdTVSRzM4TzVtTWJ3bVk0ZmFnbXZqZlRtZWdSSjZsZ1prZDBS?=
 =?utf-8?B?bmU5UDZDNFh6ayt0eG1KUThmbWNkNFM4MUJhbXhKR0QrdXY4OEM3a1o4MFdW?=
 =?utf-8?B?OTd1WWlEdUhUbzAycHZPY1RWYVFSSVFHc1hYVlJxZkpwdlF2dlc1SUlla1Nm?=
 =?utf-8?B?S09EbFB2eHR6NGM1RFFQZGx6Tmd1RkFsdFBVSWJ4S21OV0l1MHNtNUJtSVJ5?=
 =?utf-8?B?V3FpcngyRVAwTk5YVURDUkRTNnlabVE5dXRQRUxTQjJiM0xVTjl2RHFaMWl4?=
 =?utf-8?B?eGh6VXhhRVhMSm9CMDExZ3ExR0s4N0p4bGZyOHk5NDZxMXRKbGQ0d2N2UVRX?=
 =?utf-8?B?UHN0THYybjNBT3Y2TW9QZVZLcVpkdzN1T3JhS2x6UytsS3l2alp0Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b0209b0-61ee-40a5-11d1-08df56ceaeb5
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 15:03:00.3963
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ez7RECDKVZ1RpNtyAgr60RgFUPKtT1F+efJ9uPFKmcusMfVEsmqXgLkrtdtTbCAZKztpgYEf9141d3mPCrUwfQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR03MB9418
X-purgate-ID: tlsNG-c201ff/1796914990-2551A2A1-2485DAA9/0/0
X-purgate-type: clean
X-purgate-size: 2016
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
YWNoQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gvYXJtL2dpYy12My1pdHMuYyB8IDUgKysrKy0N
CiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYg
LS1naXQgYS94ZW4vYXJjaC9hcm0vZ2ljLXYzLWl0cy5jIGIveGVuL2FyY2gvYXJtL2dpYy12My1p
dHMuYw0KaW5kZXggOTYzNjQ3NTA5ZS4uZTg2NGI3NjkwZSAxMDA2NDQNCi0tLSBhL3hlbi9hcmNo
L2FybS9naWMtdjMtaXRzLmMNCisrKyBiL3hlbi9hcmNoL2FybS9naWMtdjMtaXRzLmMNCkBAIC04
MDYsMTAgKzgwNiwxMyBAQCBpbnQgZ2ljdjNfaXRzX21hcF9ndWVzdF9kZXZpY2Uoc3RydWN0IGRv
bWFpbiAqZCwNCiAgICAgICogVE9ETzogSW52ZXN0aWdhdGUgaWYgdGhlIG51bWJlciBvZiBldmVu
dHMgY2FuIGJlIGxpbWl0ZWQgdG8gc21hbGxlcg0KICAgICAgKiB2YWx1ZXMgaWYgdGhlIGd1ZXN0
IGRvZXMgbm90IHJlcXVpcmUgdGhhdCBtYW55Lg0KICAgICAgKi8NCisgICAgLyogVGhlIHJvdW5k
ZWQgcG93ZXItb2YtdHdvIGNvdW50IG11c3QgZml0IGluIGl0c19kZXZpY2UuZXZlbnRpZHMuICov
DQorICAgIGlmICggIW5yX2V2ZW50cyB8fCBucl9ldmVudHMgPiBCSVQoMzEsIFVMKSApDQorICAg
ICAgICByZXR1cm4gLUVJTlZBTDsNCiAgICAgbnJfZXZlbnRzID0gQklUKGZscyhucl9ldmVudHMg
LSAxKSwgVUwpOw0KICAgICBpZiAoIG5yX2V2ZW50cyA8IExQSV9CTE9DSyApDQogICAgICAgICBu
cl9ldmVudHMgPSBMUElfQkxPQ0s7DQotICAgIGlmICggbnJfZXZlbnRzID49IEJJVChod19pdHMt
PmV2aWRfYml0cywgVUwpICkNCisgICAgaWYgKCBucl9ldmVudHMgPiBCSVQoaHdfaXRzLT5ldmlk
X2JpdHMsIFVMKSApDQogICAgICAgICByZXR1cm4gLUVJTlZBTDsNCiANCiAgICAgLyogY2hlY2sg
Zm9yIGFscmVhZHkgZXhpc3RpbmcgbWFwcGluZ3MgKi8NCi0tIA0KMi41My4wDQo=

