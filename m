Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2919E606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 23:46:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=JpJnP+oc
Received: from list by lists.xenproject.org with outflank-mailman.1531013.1713582 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFjr-0007Wg-TF; Mon, 14 Dec 2026 23:45:51 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531013.1713582; Mon, 14 Dec 2026 23:45:51 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdFjr-0007WZ-Ph; Mon, 14 Dec 2026 23:45:51 +0000
Received: by outflank-mailman (input) for mailman id 1531013;
 Mon, 14 Dec 2026 23:45:50 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xdFjq-0007WT-Ku
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 23:45:50 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdFjq-00Gy8u-1Y
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 00:45:50 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207f45-8faa-0a2a0a5109dd-0a2a4502bdae-30
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:45:50 +0100
Received: from [40.107.159.101]
 (helo=OSPPR02CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b207fad-4900-0a2a45020019-286b9f65ceac-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 00:45:49 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DB9PR03MB8799.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 23:45:46 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 23:45:46 +0000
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
 b=MlZoKymsB0hugUI3kTcAYss9RaXWK/XFJuPeY9aISnw8bV6OkMmshMVclWPeDBTIEzq0gn42F+HmdtUA+UYQoDEdbKMfuXzRvEzgrc0VKJA2cJSlYf1+vKlRkcH+JYkqJrK0PV7IoveP6nSdqXWfZ7kw2fkXyWcZWbSNy4IvPI9NJWkVHp4N8Oktsu1eUL6cjpeaybHqTYGBJAqTDqxZpTyQ8bO+SWtUUWwOvPHaSOWR3ZdFs8VvMO7oO68AM11zP+BvYJMpVS3zFex0LAx9groGl1oLo1Ctz0mlDcpdxj22GdVz+TVyqXuCHl6wfW0GGf7lc9+GgeBOOhUNfoStzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rnUxW/E7kWYtH5GGfuhgdjxIi+6t6uxwQykgLClIMuA=;
 b=KEI4sQQmt9uOY41M8BYVbd3IjQQes7r9JQTj0kqs4DdsQrsniL35JU7oveay8R5KPwENosZUOTHG/whUlrDsq0+UfBAV3IBdt3MEnQn8CI1tShNUVE6AS4Uj10exBCxIYonhr+i/5Cl/T8GyVOZucen9fXe5T3gGx3MobTcszW5TeOclMT4boIHh3esMlpIHgvFxGrbDfveVyKFtrN1TXhCigZff7m1+rtBBn2DHPWcCsB/CunjXjYB+oi+7h2BCAIMlgTOh4TIZpUBF105133x28zx8epfhUrr755HrWGR7/mT7vWUsxhZ0CTzQPaOidHq8ZKP9EYbaCj5LHTxImg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rnUxW/E7kWYtH5GGfuhgdjxIi+6t6uxwQykgLClIMuA=;
 b=JpJnP+ocPJeXP/DPtfdNiFD1GckpAYWkvsfGVY+7C7lgevF7tdOZHEuSzWkAbFDPLtso1R8ACMjJcRyFuQHcGdpoQqUtp9DiyEQUNlI2BD00ogNLz67tsF/2i7bp28FWrWJmaa6xbBjNzMnEWD+kDQmneCZ8LVFtTmkBNpN8ZLCXMs1Bom/By2Sf47l86UjmvBiC6MQUHyHEaZPQwNIKKz84hROk75jAPBu8z7bWYmoZzjoG5CPb6KPs7zXsN6VLdPWXsfAmylJJXEH0VSePFwsp7r3UnYfY2AWCAAnznZr7Wbt3ixRPIk/aKQ6dqxHL6n+Kb7K/gDgClW4nZEhV1g==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH v2] xen/arm: its: avoid truncating BASER table sizes
Thread-Topic: [PATCH v2] xen/arm: its: avoid truncating BASER table sizes
Thread-Index: AQHdjCU9WeNJ9LxsYUeCxAbuitkyNw==
Date: Mon, 14 Dec 2026 23:45:46 +0000
Message-ID: <20261214234532.216831-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DB9PR03MB8799:EE_
x-ms-publictraffictype: Email
client-request-id: a0965d63-4738-4708-b0d4-785030173d47
request-id: ec6b2143-68e7-4af4-c880-08df5a3c602f
x-ms-office365-filtering-correlation-id: ec6b2143-68e7-4af4-c880-08df5a3c602f
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|38070700021|10067099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 3u+t/s3IRE5l58FiEvucCRHFj1J50S5D4sCTLbIL2sjhcvW7U7otjmxxP0+X1rFPTxOcDSo5jbXs/CS/PeA1geTBsau4d5F8gyzowvCbOopbHvajHtJ8xHrddcw9VT5Y4jrz2hPmTe0KNdLkuRcrW/kRi7rpJbzvRg7pS0OXePeLeWhqGBRoBWavHppDV5L/8HQzGbG3ExuiKMP+YaWkt8JEmkzNC/MXwDbN/ZF3PGyjAcgFf1C65kiPRy8UZbFPTXE24FrT//N0WhS/AQUzmQpBXwS7ImF5pR7Fw3bDQ69w6U8VFaItQizZYuUj2HxR+xJ0TCxe9rZMWuRCwuwbXlkHeUw6iaCSRYy+wOj8wlO9DTzAjWWwxBjZ7nY3eO/VZAaIcRiWhAjBqAsYYNDGaAnP3MwgCbRgF7dMyhFg4IMMTQR5W7xgUsWaS1gDQ1Qck+PTEvM6xMEkvrpoG2X32d9aDRmou1oGdxau1yPaxzAT7m2RPnEJ0RYlTPXi5NKynJtaH4U3pmBrgWj3nYtdbhryUXYtJoP5F002B42r/1hmFaO0mxK3h8eTe6ht7yimdON2RGSHQXnEDsrZZ5vz494tEC+c3EuBdZrZVy/oYzIaO9KyFcc3Khu/AUWqubl0dDFXoLJUiO3SeIigsizvxlNUovAqIiHBY7SKS5Kq0r55VxteibNaYHywMWaGdsfGlXfuy18EOgWf0qfur2A35c/6Ra08dELOPYvVv657qz0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(38070700021)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eDdyUWVLODduRUtOc3hteE9oejVKTUJUWGZiVW1xbU5ZQjJmSjM3MXF2R1F4?=
 =?utf-8?B?dE1kcXg3S3F5YkFQWGpFazlrMk5uWnUvUHF6QXNFdDd2SGdqN3NOUjhrOW9h?=
 =?utf-8?B?R0tFTjlEMVNqK1Q3c21oSXVaOHVFenpVQnkwWXlZMkdjSTNLZ3V3MGlkREJw?=
 =?utf-8?B?cFlwK1lTaCtTKzI5dGRHL1ZkYmJPT0pSS3hpTGdra3RWK3VGbmtUaVlkOVV0?=
 =?utf-8?B?eUJ4TEhEQ0taVEVCYlE5alBqMEd3RGpKZkNTQzQwbTJYQVRKZDNJL3VUOE93?=
 =?utf-8?B?aHRwdnJlVjRBMkszdnNWaWtFQjhrNS9SZHBHZlg0VGZXdUhzMDRpRXRuQW1G?=
 =?utf-8?B?QlppL3RrY1g3YXBISm1FZTRSNmxMYTUwY0l0QUJSb0UwYlZKS3RwaUlSb3dx?=
 =?utf-8?B?VG5HU3VCaysyb0w4NWN0eHhXeTRIVnJkQTJId2dpWjRRdlVoUHVsYUtYVVlj?=
 =?utf-8?B?bGJiSVZ0U3ZvQkFGdzdTcWNYK3RpRVJkRmxZYjNoVkY5L3U2Um8ydlZidzF6?=
 =?utf-8?B?SVJOZlRnMUpsbnE4eGFsOVNCUDJLakJGNmhyRUFNeXFjNFFTY0NDRUVsUzYv?=
 =?utf-8?B?Z3BzcjltZmp5clAxYjM0Wk9rZC9Ick9NcVVkV0Z5NWN0VXdZMkNQS285a3RG?=
 =?utf-8?B?ckx2ZzFSclRLU2dyZlYvKzMvWUx5S3RGZXpHZWZ5WU5PNktPR29TcDRVaGRi?=
 =?utf-8?B?MkIrZU5NVlo1TzZIbGwwOFNubjNQUHliMlQxb0JQZDZzUlQxWjhXWTF6ekJz?=
 =?utf-8?B?WFJsRkgwR25PQzN5WnZZeE9rS1dLZU4rODRMRmF1d29VUkVSM1VjWExveWRJ?=
 =?utf-8?B?NGVGVjN1RnpSZnpxMjV0K3BMUkpBYmROOHc0MzVkd3NwYVBFZDkwSk1JK29j?=
 =?utf-8?B?eDR6NXNqaGt6RGZJRW15dmV0NXY3b3dPbW9GQXd2Nll0VDNVUVgzRktQbWpF?=
 =?utf-8?B?cUJRK3lCOGxDU3k1V3JFUW9sZEwxaThSaWNrbUtvNjRwMlN6UEtUYmdNR1FN?=
 =?utf-8?B?cE01U0JRVHduVzhTTnRNWnRaMG1RakpFWXhOd0dTRnJCQWR0WVNYQTZtSDN3?=
 =?utf-8?B?SnNrbzE0YmRYWk1hU2lrd1JkQWdVZ0RJR3dQa0Q1Um9sZjFXa0U5b3ZoU2xV?=
 =?utf-8?B?S0xKcUxmTUM1OTFPU0lBVHBaMDZqMGUyOG45a2tzVW1SSFVvRHJlRThGdGJr?=
 =?utf-8?B?cWc3Z1p0ZzA1bnZOSjZkTEwySTc0VHoxc0x6Y3kwZkExNlNodi8xSCs1ZjBw?=
 =?utf-8?B?M1lVQ1NPc3lNYklSRHNBdlZWbHMrV01TZzVlbXo2S1V5UlNTZjZxMVNMWXU5?=
 =?utf-8?B?Q0VMbm8zamQ3T2h5YmJyWUZjaldObjd5ZGE0c2ZHVTZZL1drQzVwbHpvRld0?=
 =?utf-8?B?WDZ5RmZRQ1FNRWgrckhER2pNZnl1NVBnS0lxekY2MjhlZkV1T3V2L0pOVTd1?=
 =?utf-8?B?ZnhHTEwwZ3BKMkxydGNkWE93a05kZTRqYlRHZEwxa2YxN0lqRWs5WGhEeGtY?=
 =?utf-8?B?b1ZOajNsWmxWSVBtNFlKUXo0b04yY0RuemFSNmVXS0hnQzFxTGRxejJzMG11?=
 =?utf-8?B?QTRoK0tkNVM4Y3JVV2k3bDhRZVl0cVhBcFpTYjlwRXppc20xdmdkY1ljNm11?=
 =?utf-8?B?MjZPUTVZek4vR0dvTFRxL0IzNEdxUlJ3aDU1MTNWZkg5aFoyVHF6enI0enVP?=
 =?utf-8?B?VzhzdDZySmdKU0UxcUcyNUg0WXhOSldNVDZLSWN2cnJkdTNHMTcyZ3QzVGpR?=
 =?utf-8?B?Vko1NTNrL1JobUs1YStxQlNxa0ZPVDhLNW9EVWlhSVFmT0grcnVnTDBJK2xM?=
 =?utf-8?B?RDdCWVBJQ0VnMUdpeGVML05VK2p6dENVQnB6Slc1RXl5SHZGVjU0RVdJK1Iw?=
 =?utf-8?B?cUVCaG0rQnhvR1FWN1RwelVjbjBlOEFkT1VnMWJ2bVc4dm8yTjBkYWQrZnlM?=
 =?utf-8?B?OU1aVGVtV0lkYkVnL08vbmcxM2tqWHRLL1A0bFFNRnRNVGxRZlA1Nk1zR0l6?=
 =?utf-8?B?NXRPVzAwVnlGMGtxbkRyMGFqbjlGcHNlQU0vQUFWNEZJRm9FUUROMGFOejZl?=
 =?utf-8?B?WWVrMCtaSElSRnZRTWlwUHZuZW5pT0lGS2dReXRvWTVkeE9aUUg5UlhwaGZT?=
 =?utf-8?B?VkJxVTBuOGZEeUlPQzNUejhSVWtrSG5Oa1NNMTlGcE51cVhMckNoTHhseG85?=
 =?utf-8?B?R2Y5VzVxeWV6enAwMFRObm9mWDdxWEZrMXpibzRlN013WG1Fei9oYXhRYmdS?=
 =?utf-8?B?dUh2QTFBR2s2OGFOQ09QSFk4ZXpXM3JuTXpIVVJTaTFkaXVXbUpBdWFUbFRv?=
 =?utf-8?Q?5Cy/Y1H2FlcrU1a8wY?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec6b2143-68e7-4af4-c880-08df5a3c602f
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 23:45:46.7934
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FRp/KdRdSLM3M6bqrxsb/lEN9r9HJl01pFvPckGHoLFbn8hqMyGNbDB5E2OGDlY+UAgEjXoxKCZwZ9WRxJ+W0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB8799
X-purgate-ID: tlsNG-720697/1797291950-F992F6C6-CFAAEEA9/0/0
X-purgate-type: clean
X-purgate-size: 3420
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW4gSVRTIGNhbiBhZHZlcnRpc2UgdXAgdG8gMzIgRGV2aWNlSUQgYml0cyBhbmQgZW50cnkgc2l6
ZXMgdXAgdG8gMzINCmJ5dGVzLiBTdG9yaW5nIHRoZSBlbnRyeSBjb3VudCBhbmQgYnl0ZSBzaXpl
IGluIHVuc2lnbmVkIGludCBjYW4NCm92ZXJmbG93IGJlZm9yZSB0aGUgMjU2LXBhZ2UgR0lUU19C
QVNFUjxuPiBjYXAgaXMgYXBwbGllZC4NCg0KV2hlbiB0aGUgdHJ1bmNhdGVkIHRhYmxlX3NpemUg
d3JhcHMgdG8gMCwgb25seSBvbmUgcGFnZSBpcyBhbGxvY2F0ZWQsDQpidXQgKHRhYmxlX3NpemUg
Pj4gQkFTRVJfUEFHRV9CSVRTKHBhZ2VzeikpIC0gMSBldmFsdWF0ZXMgdG8gMHhmZmZmZmZmZlUN
CmFuZCBzZXRzIGJpdHMgWzMxOjBdIG9mIEdJVFNfQkFTRVI8bj4sIGNvcnJ1cHRpbmcgU2l6ZSwg
UGFnZV9TaXplLA0KU2hhcmVhYmlsaXR5LCBhbmQgUGh5c2ljYWxfQWRkcmVzc1szMToxMl0uDQoN
ClVzZSB1bnNpZ25lZCBsb25nIGZvciBucl9pdGVtcyBhbmQgdGFibGVfc2l6ZSwgYW5kIGEgVUwg
Y29uc3RhbnQgaW4NCm1pbigpLiBUaGUgQXJtNjQtb25seSBJVFMgZHJpdmVyIGNhbiB0aGVuIHJl
cHJlc2VudCB1cCB0byAyXjMyIGVudHJpZXMNCm9mIDMyIGJ5dGVzIGFuZCByb3VuZCB0aGUgc2l6
ZSB1cCB0byBhbiBJVFMgcGFnZSBiZWZvcmUgY2FwcGluZyBpdCBhdA0KMjU2IHBhZ2VzLiBBbHNv
IGRyb3AgdGhlIG5vdy1yZWR1bmRhbnQgbWF4KCkgYXJvdW5kIHRhYmxlX3NpemUgaW4gdGhlDQpn
ZXRfb3JkZXJfZnJvbV9ieXRlcygpIGNhbGwsIHNpbmNlIG5yX2l0ZW1zIGFuZCBlbnRyeV9zaXpl
IGFyZSBub24temVybw0KYW5kIFJPVU5EVVAoKSBhbHJlYWR5IGd1YXJhbnRlZXMgYXQgbGVhc3Qg
b25lIElUUyBwYWdlLg0KDQpGaXhlczogMDUyMzgwMTJiODZkICgiQVJNOiBHSUN2MyBJVFM6IGFs
bG9jYXRlIGRldmljZSBhbmQgY29sbGVjdGlvbiB0YWJsZSIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtv
bGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KQ2hhbmdlcyBpbiB2MjoNCi0g
RHJvcCB0aGUgcmVkdW5kYW50IG1heCgpIGluIGdldF9vcmRlcl9mcm9tX2J5dGVzKCkgYW5kIHVw
ZGF0ZSB0aGUNCiAgY29tbWl0IG1lc3NhZ2UgYWNjb3JkaW5nbHkgKEFuZHJldyBDb29wZXIpLg0K
LS0tDQogeGVuL2FyY2gvYXJtL2dpYy12My1pdHMuYyB8IDggKysrKy0tLS0NCiAxIGZpbGUgY2hh
bmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQ0KDQpkaWZmIC0tZ2l0IGEveGVu
L2FyY2gvYXJtL2dpYy12My1pdHMuYyBiL3hlbi9hcmNoL2FybS9naWMtdjMtaXRzLmMNCmluZGV4
IDk2MzY0NzUwOWUuLmNhNmFjZGNlZTcgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vZ2ljLXYz
LWl0cy5jDQorKysgYi94ZW4vYXJjaC9hcm0vZ2ljLXYzLWl0cy5jDQpAQCAtNDk0LDggKzQ5NCw4
IEBAIHN0YXRpYyBpbnQgaXRzX21hcF9iYXNlcihjb25zdCBzdHJ1Y3QgaG9zdF9pdHMgKml0cywg
dm9pZCBfX2lvbWVtICpiYXNlcmVnLA0KICAgICB1aW50NjRfdCBhdHRyLCByZWc7DQogICAgIHVu
c2lnbmVkIGludCBlbnRyeV9zaXplID0gR0lUU19CQVNFUl9FTlRSWV9TSVpFKHJlZ2MpOw0KICAg
ICB1bnNpZ25lZCBpbnQgcGFnZXN6ID0gMjsgICAgLyogdHJ5IDY0SyBwYWdlcyBmaXJzdCwgdGhl
biBnbyBkb3duLiAqLw0KLSAgICB1bnNpZ25lZCBpbnQgbnJfaXRlbXM7DQotICAgIHVuc2lnbmVk
IGludCB0YWJsZV9zaXplOw0KKyAgICB1bnNpZ25lZCBsb25nIG5yX2l0ZW1zOw0KKyAgICB1bnNp
Z25lZCBsb25nIHRhYmxlX3NpemU7DQogICAgIHVuc2lnbmVkIGludCBvcmRlcjsNCiAgICAgdm9p
ZCAqYnVmZmVyOw0KICAgICB1aW50NjRfdCBjYWNoZWFiaWxpdHkgPSBnaWN2M19tZW1fZ2V0X2Nh
Y2hlYWJpbGl0eShpdHMtPnF1aXJrX2ZsYWdzKTsNCkBAIC01MzMsOSArNTMzLDkgQEAgcmV0cnk6
DQogICAgIHRhYmxlX3NpemUgPSBST1VORFVQKG5yX2l0ZW1zICogZW50cnlfc2l6ZSwNCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgQklUKEJBU0VSX1BBR0VfQklUUyhwYWdlc3opLCBVTCkpOw0K
ICAgICAvKiBUaGUgQkFTRSByZWdpc3RlcnMgc3VwcG9ydCBhdCBtb3N0IDI1NiBwYWdlcy4gKi8N
Ci0gICAgdGFibGVfc2l6ZSA9IG1pbih0YWJsZV9zaXplLCAyNTZVIDw8IEJBU0VSX1BBR0VfQklU
UyhwYWdlc3opKTsNCisgICAgdGFibGVfc2l6ZSA9IG1pbih0YWJsZV9zaXplLCAyNTZVTCA8PCBC
QVNFUl9QQUdFX0JJVFMocGFnZXN6KSk7DQogDQotICAgIG9yZGVyID0gZ2V0X29yZGVyX2Zyb21f
Ynl0ZXMobWF4KHRhYmxlX3NpemUsIEJJVChCQVNFUl9QQUdFX0JJVFMocGFnZXN6KSwgVSkpKTsN
CisgICAgb3JkZXIgPSBnZXRfb3JkZXJfZnJvbV9ieXRlcyh0YWJsZV9zaXplKTsNCiAgICAgYnVm
ZmVyID0gYWxsb2NfeGVuaGVhcF9wYWdlcyhvcmRlciwgbWVtZmxhZ3MpOw0KICAgICBpZiAoICFi
dWZmZXIgKQ0KICAgICAgICAgcmV0dXJuIC1FTk9NRU07DQotLSANCjIuNTMuMA0K

