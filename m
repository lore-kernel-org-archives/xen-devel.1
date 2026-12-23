Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 841F7606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 22:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=WHEsN5nV
Received: from list by lists.xenproject.org with outflank-mailman.1547096.1722108 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgUl0-000109-Gr; Wed, 23 Dec 2026 22:24:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547096.1722108; Wed, 23 Dec 2026 22:24:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgUl0-000102-EF; Wed, 23 Dec 2026 22:24:26 +0000
Received: by outflank-mailman (input) for mailman id 1547096;
 Wed, 23 Dec 2026 22:24:25 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xgUkz-0000zw-Gw
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 22:24:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgUkw-00CJ4B-IS
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 23:24:22 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c49f3-bab6-0a2a0a5309dd-0a2a4501ca04-8
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 23:24:22 +0100
Received: from [52.101.83.131]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b2c4a15-5bcc-0a2a45010019-3465538379cb-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 23:24:22 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by DBBPR03MB6761.eurprd03.prod.outlook.com with HTTP via P2P;
 Wed, 23 Dec 2026 22:24:20 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 22:24:19 +0000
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
 b=HDANsfiM112IluSnRTRfptpf/7rgsX1SQBdi5gfQ/ppso9moULsITKjakr64ej/tGjmKgEzqif+za0qPTQzo0vI8ohVKIx4y9MP0fzBfMczwRH4e56/3gvB4/AlbOvpaonVOW0qDoRuuUzXMLIydUG0we1sdEVBXpB2STGgJRAr2dGFQTER8nn7CPHTvrR5fL3rc2WUl0sGuriZ+ZwdByohkfb3TttfrGGGwyjqksuf89ixkqfwBX6K4LLiYFsSoS2xbhSzx/zNC18ncUc9YIQ+IChbXL6wq9Q7Hs5lE1/pnLFqwShJ90OMXFsfNf2TNq2/D93t7csgduj1dAGEviQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MbNPsntH0soCapLviQdXa/yWKlHJYQ8xjFGXjamO5As=;
 b=Mw8Q4ZMo4/3yTrDO5UogIZBUwzW41o12/8rEg5alGttz9W9yj+MU/tQ79DMIiMaWg2CegcibxFSERSQVMxMn4RNqal2GcJTDwJ8TU3pomMRvd+W4RstdmIJTEAuGU7KmWS6XXYnqjf+Ov5VTV8pcqUbJ9VteNOk8FGklR/q6/lRCShzl4RQZY4UaijCL9Xntumsl1uBSRMHfbLgIbFhQAYaXAWyzRb0da9Lggz/ApD+0o/3SL80DTMrAhbNaSX9IA5V+XF8DxuzCFb1+Eq4+R+tIYZsexThrMStnv9UaJQoZ8Uv7rcKJfqUss4vwrkI+x6hGOKUbf2d6fr3WsXc+3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MbNPsntH0soCapLviQdXa/yWKlHJYQ8xjFGXjamO5As=;
 b=WHEsN5nVqIrDHLT+KRdkifqnEOkQl/IdgeZL+7PtH8SQhwX3lXQ3mMM7ny9ZMGYWfqBimdzpUowG/Czgv8Ll1ewvG7ah3WQoqjWbA0QIR9glB0uhiHy26x/xLrrCMn97ie6cJdyZI/bUvjgtDicHXmpqcwv+NYXKqH4cqoAf/9J+gon8p0++n+m5soInpoRjH6kXqrJdkUGYihmuyGXYdkdYd2KQLscER/8qYIXUMHFnOX3OQCFhtCMGmAgTSsriOSjCkByH3l3lVFXrZWpBVdW5CHwqg/Cc8qBkrBr2TOt3R5Tp2ia+bAEtAyb5KJX/7DsA9W0l7rCJoXhbJilr+Q==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Bertrand Marquis
	<bertrand.marquis@arm.com>, Jens Wiklander <jenswi@kernel.org>, Stefano
 Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>,
	"michal.orzel | Guest" <michal.orzel@amd.com>, Andrew Cooper
	<andrew.cooper3@citrix.com>
Subject: [PATCH] xen/arm: optee: pass Xen's client ID when probing OP-TEE
Thread-Topic: [PATCH] xen/arm: optee: pass Xen's client ID when probing OP-TEE
Thread-Index: AQHdkyxaYy5cPxwC/kytCJ/7eF2Nwg==
Date: Wed, 23 Dec 2026 22:24:19 +0000
Message-ID: <20261223222412.1055675-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|DBBPR03MB6761:EE_
x-ms-publictraffictype: Email
client-request-id: 0c1233ac-7833-4c79-b58f-9ec7d313e418
request-id: 65690d08-00da-48d3-01d5-08df61437d1b
x-ms-office365-filtering-correlation-id: 65690d08-00da-48d3-01d5-08df61437d1b
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|6133799003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|261021135927099003|261022105027099003|261102123227099003|56012099006|11063799006|38070700021|18002099003;
x-microsoft-antispam-message-info:
 EGL5A1R+zrGuRI+RNzpwnZ6MEpJGxTOa5V4q1Lsmb6dkO2vs3bBQXJ9jnMDvPvTVmD0c0yK1Y47uJ7biysh8rZKmOpUI88ecc/IAAeTXxxeb7XVAgM25n9E+J9XYXD19NpuAiEKGo/BQaX8t/hU3sfNDcye77I6NnpHDModOFoHC0VObCE7HKvqrxU7VlPu1tlU+Krpg2E0mLAjqaLyWgvF+vE+8ol/r4cVI6Xlmk+/sg0Bm96mEqINaYiyIOS+p4RebcMMEj6Hez3dqkUF6DYauCGdxnv2Pvox++b+JkIWOFXJ3RyeiBcNm/UkGcOf07ye99gb8bmTtqpF6loJ+0VphFKTGU2weU3j7GyPvvUm54Jg73Vzt0VorD8O4ZHQGhRNTm0xfX78Ppi7qx8gl8JlzjGNbWmizSioXoT9T9qxFyU0kICiFAXrGQkzmYws6dbRQD8ffHRZz+Rcu8lhe3r5qSt952h+pjcn4xoHNFJQ4yZRlEuTfEcziTkJPD7/gABahSZCD0wiXIc5WocffaarZJqqt1+cDV4crc4YhBRd4fRPrrT5eO6CriBbSxHZtNS+iVRcQ//Slh0YqIcToWtCjqpyu0U6f2j6c8zT1qQtMKNlXaT7nkvof28/+d7yROO9GhGYoTvyd46nsnxV1t/JFJ5U7KCEA+p31PS4e8kZI0vyiKWaszD1An9S3yEUhU1Ahxih4ExNW08RPYyfeTWoRYW/8VxQHNCSf1tytHBI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(6133799003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(261021135927099003)(261022105027099003)(261102123227099003)(56012099006)(11063799006)(38070700021)(18002099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?eWNOTDhQT0E4SmNrRUVUOFdYM0VJODM2NEVZU1hxWCtjU3RUUDEzNXdjeG50?=
 =?utf-8?B?Y3JhaEV1WThJK3AvZDQxbURTT090UkQrVUlxTzNDQ3BSKyttd3dPcmltNkZ4?=
 =?utf-8?B?R3hyY2E3Z1NremlHNzlFRWFYMjZIMWVDS2xhNndZcFJucVlyOEl4Q0lpVi81?=
 =?utf-8?B?cFNJYVMxTFpmNENrcWNHUzQ5Tlpzd2JXY1QzNTJYNlFVRWFrTHlHWjVNSWtC?=
 =?utf-8?B?b0tiei90NmRRY1hwOVpJYXhMemYwMjhvZjVuREZGZ3pxdDdNU2ZaZGZwVnEr?=
 =?utf-8?B?ZS9NNzFBWkxEeUtwU3NWemd4b2NxNHkzejBPc3pLa0Z2UDlQWEJPN0VYSVJX?=
 =?utf-8?B?YzI3dVplV1BJT0lRVkRHWFhhaUdvVXRubzl1ZG5JSjJBQlE2eW01OHlQQWFM?=
 =?utf-8?B?bjZwSmUvYU1PV3R4UFZVYzM2SmxhNXFBTTQwcDJzcmNadjVaTXBiL2VhQUFw?=
 =?utf-8?B?NXVQbm1CZC80cXVVSFNWckxSQ2ZpWkIrYXNYYlNjbHBoalNKK0VEZkkwNG9O?=
 =?utf-8?B?allUSURvQjIwU205Z3owVFl6d3hPWmkwdzF4dlhHdXk2Z0h2NmpESUhVTFRj?=
 =?utf-8?B?bzdsSGlQL21nWHBObFhCdlRXZnN6VXlRUFFjUHlDYjRKbWdWMlh3QWliRlRv?=
 =?utf-8?B?dy8zYkxETW5hend6Szl3aDRJa3A4WHdWcGhIQ0VSQzhzcVFYS0xGcUZKWWRj?=
 =?utf-8?B?QWVlQjlTUE1IbXB4Zkl3clB0bkxCUit0dllqYkkxcTQ3bElMSUNlcXA2eGww?=
 =?utf-8?B?WmxhRktuZW5BMDAyL3d4ZHJhSWlsL3prRWNESG5ZTU51M3B3amdWSitZdjZW?=
 =?utf-8?B?YUExcHpQZVdLV1I4REdabnF1L2E1bFUzeTNWL0UrbVpqYnRRTU4xYlRZMlV3?=
 =?utf-8?B?OEgwVlhveUlIMkM2SHpkZ0RRWE9oRWk5elQ3K2d6RHYrakc0emowTUo0Z0Rm?=
 =?utf-8?B?cTZtek92Z1UzQmtacXVmaVRPYlA2UjkyS2llVDhDRDV0REd4c3M0bmRjOGh6?=
 =?utf-8?B?RDc1RCtDeWV3Y01IUkFmTWRwUklFZml0WFhvcmc4VDNPUDhvOVVFQ3BiVEJp?=
 =?utf-8?B?UmZLVHNRN2Fic0dpVUJReVdId0F2Y0VtdVVJYUJtaVZsc0IrS2pDOXIwejlK?=
 =?utf-8?B?VFdSbFNrRUg1N2JadzFucXMyTEFLMzdCMnlOcmI1emlqbkRCZVlzMzMzTmJL?=
 =?utf-8?B?bnRpZGM4TGxrUHd0SHVWM2w0ZFpyL2hSVjJicjN6OHgySXZjcERYS0VSOWR0?=
 =?utf-8?B?d1NIQWRkL1FxTmliOHpkeHUzblpJdG5IQ0MvaVR4cDZJNkZ2RDBpY1VpOHRC?=
 =?utf-8?B?ZTNPdE1IQlNoQ0ROeHdUSStvRk5ENWxVL011VExOM3l4bDVDZlZ3YUE4UC9I?=
 =?utf-8?B?TG8ycHl3L2hyOGpMdmxDL0pSWnNnSjc1SFpxRVQ1SElvNXQxWXVTUzVubVdT?=
 =?utf-8?B?V1p6SE9DK1RTVjN3TXN3TkowRDFkaUx0M0h2TkEzNnJTeUhoV2p0U0Zpbmhv?=
 =?utf-8?B?QStYQ2FJeFFYUjlhQWFraVE5WXYwaVNwUFBkWFBLYU5qbkdzbEtOQmhNWlUv?=
 =?utf-8?B?WlNVQjZxZE1WUzdtaVVEcTZCbnVKek9WMmUyeldGalB3YVpLU1RBNHNEVTlz?=
 =?utf-8?B?SG1WRS9iUHJvZTd6SWIyc2g5cDM3U1ZEeXloM3RxTGRRbHlBbEJEd2FSYjFu?=
 =?utf-8?B?MTZ3TVRPYW8yWTZTOTRibkE2ejdmRWpwWDc0QTBpUjdsbE03SDJiOEVJZGF4?=
 =?utf-8?B?cUYranhYT0F0YmFTRlhZWVBMUmxDeEg4dkZ1QVVCRW5jaE9wNmE2SXRNQTBZ?=
 =?utf-8?B?SkdXTjE2d2dHVDRJbkozMUUyZ2hvd1FGNVhWbUhNOTVPZ3pNR3VpSWFLQU04?=
 =?utf-8?B?dXptMDFYK0pBanR5NnErN05KNk5jRnEwdWxWR3BPTGxvVG5xMjlBTnpseCtR?=
 =?utf-8?B?QStGb0M1TmxJZi9ndlhKYlo0YWxBN245MFFoOWgxdDhadWc0c01HRjlleVVB?=
 =?utf-8?B?M2RDRTFQWXFKNDExUVlmTWQ0bXJhVW5CK01nK2RQd01vOURySjF4K2hsYzdZ?=
 =?utf-8?B?dWphaml2dFVoVXNWT09tMUVUWU4zcis5WkUrdUNPRjhYWHZ5QkZ3ZG5RbGFH?=
 =?utf-8?B?WVZGNjdMRVROSXdvY3l2eFZmZ3h3NFY1T21CYnhMTVhiVTJyaHJFeU9qWm5a?=
 =?utf-8?B?VEVxb0lrRCs0YkRNdkFRUStISmk4UTN0R1FDNU91RFVLRnExdHF5ZlJLcnpt?=
 =?utf-8?B?OG9VUFBxVzlPSWloWU1oL3FtWjdwTXR4M3VXeFBoV0tZSjFEMW9HZnovLzRh?=
 =?utf-8?Q?oC5d8tiCc3U71/eaut?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 65690d08-00da-48d3-01d5-08df61437d1b
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 22:24:19.9172
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: j/4lxjrFXS4cleSQIYw2SgnKpWDQMFh9OW2VdA9FVmk+uh/T1FuzKmeLDVVhbdPxTGbW/6+hDyafkMpBvUrnEQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR03MB6761
X-purgate-ID: tlsNG-d62444/1798064662-BDEEA5FD-8A4411BB/0/0
X-purgate-type: clean
X-purgate-size: 3350
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2l0aCB2aXJ0dWFsaXphdGlvbiBlbmFibGVkLCBPUC1URUUgY2hlY2tzIHRoZSBjbGllbnQgSUQg
aW4gYTcgZXZlbg0KZm9yIFVJRCBhbmQgdGhyZWFkIGNvdW50IGNhbGxzLiBYZW4ncyBJRCBpcyAw
LiBJZiBhNyBpcyBub24temVybw0KYmVmb3JlIGFueSBndWVzdCBpcyBjcmVhdGVkLCBPUC1URUUg
cmVqZWN0cyB0aGUgY2FsbC4gWGVuIHRoZW4NCmZhaWxzIHRvIGRldGVjdCBPUC1URUUgYW5kIHBh
bmljcyBpZiB0ZWU9b3B0ZWUgaXMgc2V0Lg0KDQpPbiBBcm0zMiwgYXJtX3NtY2NjX3NtYygpIHNl
dHMgb25seSB0aGUgYXJndW1lbnRzIGdpdmVuIGJ5IHRoZQ0KY2FsbGVyLiBPbiBBcm02NCwgb3B0
ZWVfcHJvYmUoKSBydW5zIGJlZm9yZSBhbHRlcm5hdGl2ZXMgYXJlIGFwcGxpZWQuDQpBdCB0aGlz
IHBvaW50LCB0aGUgb2xkIGFybV9zbWNjY19zbWMoKSB1c2VkIHRoZSBTTUNDQyAxLjAgaGVscGVy
LA0Kd2hpY2ggZmlsbGVkIG1pc3NpbmcgYXJndW1lbnRzIHdpdGggemVyb3MuIENvbW1pdCAxYjVm
Zjg5Y2MzM2QNCigieGVuL2FybTogUmV3cml0ZSBhcm1fc21jY2Nfc21jKCkgZm9yIGFybTY0Iikg
cmVtb3ZlZCB0aGF0IGhlbHBlcg0KYW5kIGV4cG9zZWQgdGhlIGJ1ZyBvbiBBcm02NCB0b28uDQoN
ClBhc3MgMCBpbiBhNyBmb3IgYm90aCBjYWxscywgYXMgd2UgYWxyZWFkeSBkbyBmb3INCk9QVEVF
X1NNQ19WTV9ERVNUUk9ZRUQuDQoNCkZpeGVzOiAyZTM1Y2RmOWIyY2EgKCJ4ZW4vYXJtOiBvcHRl
ZTogYWRkIE9QLVRFRSBtZWRpYXRvciBza2VsZXRvbiIpDQpGaXhlczogYzY4OGE4YWZiMjY0ICgi
eGVuL2FybTogb3B0ZWU6IGFkZCBzdGQgY2FsbCBoYW5kbGluZyIpDQpTaWduZWQtb2ZmLWJ5OiBN
eWtvbGEgS3ZhY2ggPG15a29sYV9rdmFjaEBlcGFtLmNvbT4NCi0tLQ0KVGVzdGVkIG9uIEFybSBG
VlAgd2l0aCBURi1BIChvcHRlZWQpLCBPUC1URUUgd2l0aCB2aXJ0dWFsaXphdGlvbg0KZW5hYmxl
ZCBhbmQgdGVlPW9wdGVlLiBUaGUgc2FtZSB0ZXN0IHBhc3NlZCBvbiBYZW4gNC4yMiBhbmQgb24g
dGhlDQpwYXJlbnQgb2YgMWI1ZmY4OWNjMzNkLiBJdCBmYWlsZWQgYXQgdGhlIFVJRCBjaGVjayBv
biAxYjVmZjg5Y2MzM2QNCmFuZCBvbiB4ZW4vbWFzdGVyICg2ZGJlMGY2N2YxY2IpLg0KDQpXaXRo
IHRoaXMgcGF0Y2ggQXJtNjQgYnVpbGRzIGJvb3RlZC4gRG9tMCByZWFkIHRoZSBVSUQsIGV4Y2hh
bmdlZA0KY2FwYWJpbGl0aWVzIGFuZCBvcGVuZWQgYW5kIGNsb3NlZCBhIHNlc3Npb24gd2l0aCBk
ZXZpY2UucHRhLiBBcm0zMg0KYnVpbGRzIHBhc3NlZCB3aXRoIGFuZCB3aXRob3V0IGRlYnVnLg0K
LS0tDQogeGVuL2FyY2gvYXJtL3RlZS9vcHRlZS5jIHwgMTAgKysrKysrKy0tLQ0KIDEgZmlsZSBj
aGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQoNCmRpZmYgLS1naXQgYS94
ZW4vYXJjaC9hcm0vdGVlL29wdGVlLmMgYi94ZW4vYXJjaC9hcm0vdGVlL29wdGVlLmMNCmluZGV4
IDZlMjkwNzRlOGIuLjdmZmMyZTA0ZjMgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vdGVlL29w
dGVlLmMNCisrKyBiL3hlbi9hcmNoL2FybS90ZWUvb3B0ZWUuYw0KQEAgLTE3OCw4ICsxNzgsMTIg
QEAgc3RhdGljIGJvb2wgb3B0ZWVfcHJvYmUodm9pZCkNCiAgICAgaWYgKCAhbm9kZSApDQogICAg
ICAgICByZXR1cm4gZmFsc2U7DQogDQotICAgIC8qIENoZWNrIFVJRCAqLw0KLSAgICByZXNwID0g
YXJtX3NtY2NjX3NtYyhBUk1fU01DQ0NfQ0FMTF9VSURfRklEKFRSVVNURURfT1NfRU5EKSk7DQor
ICAgIC8qDQorICAgICAqIENoZWNrIFVJRC4NCisgICAgICogT1AtVEVFIGV4cGVjdHMgWGVuJ3Mg
Y2xpZW50IElEICgwKSBpbiBhNyBmb3IgYWxsIHByb2JlIGNhbGxzLg0KKyAgICAgKi8NCisgICAg
cmVzcCA9IGFybV9zbWNjY19zbWMoQVJNX1NNQ0NDX0NBTExfVUlEX0ZJRChUUlVTVEVEX09TX0VO
RCksDQorICAgICAgICAgICAgICAgICAgICAgICAgIDAsIDAsIDAsIDAsIDAsIDAsIDApOw0KIA0K
ICAgICBpZiAoICh1aW50MzJfdClyZXNwLmEwICE9IE9QVEVFX01TR19VSURfMCB8fA0KICAgICAg
ICAgICh1aW50MzJfdClyZXNwLmExICE9IE9QVEVFX01TR19VSURfMSB8fA0KQEAgLTE4OCw3ICsx
OTIsNyBAQCBzdGF0aWMgYm9vbCBvcHRlZV9wcm9iZSh2b2lkKQ0KICAgICAgICAgcmV0dXJuIGZh
bHNlOw0KIA0KICAgICAvKiBSZWFkIG51bWJlciBvZiB0aHJlYWRzICovDQotICAgIHJlc3AgPSBh
cm1fc21jY2Nfc21jKE9QVEVFX1NNQ19HRVRfVEhSRUFEX0NPVU5UKTsNCisgICAgcmVzcCA9IGFy
bV9zbWNjY19zbWMoT1BURUVfU01DX0dFVF9USFJFQURfQ09VTlQsIDAsIDAsIDAsIDAsIDAsIDAs
IDApOw0KICAgICBpZiAoIHJlc3AuYTAgPT0gT1BURUVfU01DX1JFVFVSTl9PSyApDQogICAgIHsN
CiAgICAgICAgIG1heF9vcHRlZV90aHJlYWRzID0gcmVzcC5hMTsNCi0tIA0KMi41My4wDQo=

