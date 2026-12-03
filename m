Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB31606A33F
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 23:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=IVx+2zt5
Received: from list by lists.xenproject.org with outflank-mailman.1513314.1704986 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZG03-0003dC-3q; Thu, 03 Dec 2026 23:14:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513314.1704986; Thu, 03 Dec 2026 23:14:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZG03-0003d5-16; Thu, 03 Dec 2026 23:14:03 +0000
Received: by outflank-mailman (input) for mailman id 1513314;
 Thu, 03 Dec 2026 23:14:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xZG01-0003cg-Jd
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 23:14:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZG01-00DXZD-0R
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 00:14:01 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b11f783-bab6-0a2a0a5309dd-0a2a4506db6c-16
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 00:14:00 +0100
Received: from [40.107.162.113]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b11f7b8-195a-0a2a45060019-286ba27118a1-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 00:14:00 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by AS8PR03MB9960.eurprd03.prod.outlook.com
 (2603:10a6:20b:628::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 23:13:54 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 23:13:54 +0000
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
 b=E2W0fy2XALpVlM9uuBOSGjtgQpiVpz0lc7HyQLxpxAhBA0nvCHJQa6GbwPBmXE0g3lZIIbS7BvSN1SvPJce1uvCnIXtfIEvclrN27C8F1zIv851Iy6bgY4gm+EUFyBCWfHYbLgRXsP72XN4AtC+atsTvBRKqEuU20HazCT623qwFhH4Yom34IE/OF8HDme7kldDUFHNBajturlCIyOqWCvMudgPIZntsrD0y562l6EV2JI3xseFFgZTWcjq0HUmTn/n4ythJpUnnyVbvwZ0U/ib7yHBf4w6ywMYH+/j3U4/UzfdcU3Fo0bh/JZ6KH2jGkGsuQtn440bmqScyO0SL8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oxbGx92KgauOf1xb+1nN02fuzJWNd82jgUJWY54ebnM=;
 b=tetqW54yI5+QzIlE1b2HRJLwUm5IoUdUGdjuH8/oO9TNhF4JHNVzddvYl/HpNyGNzQHxInvP3CG/oZUZw7iV+nOKgsCHz0q7sefy0XTF1efmstb0Zz9+kcJDuXBgrwhdSBc9VvPiid49zBOINATkpYQCIJosQ5uNpCGib/8nGl3n02bMa9PsLGflWIiuZkBLer4yxFeF5uiUqVxlC6dY6ouQpBbhLJUd3UW8UVRT+eD1tsNi0z7Z7+QkHXftPBAWVAO274zt09lS6NeDgUsvN1NBx5wLRdRHxEZIgLdCjABpiDbq9zy38nIDqh6phDAPSp9d2a5PofYoU4+fP9nhmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oxbGx92KgauOf1xb+1nN02fuzJWNd82jgUJWY54ebnM=;
 b=IVx+2zt5EhTUsuf9U7Jhux5DoFRJ1ZBgc34MS6S506g+S8iq1vqJ8hxNBsP7L5GOznl9Sca/0u8qm36cxTAzSNs2H6eKfzIoTd/UdwV0H4QmVcklcCS/rDhlPzlkrG+EkG9p3F9hx14iYTQls4N6/PU3WEuHtqDS9LOdFDpsGgqt0aV8b2LBa7VrneR5PWoGHC8TlgPbB8+Ai0/y9vVfYhNW4cV8tt4t6qFwSXrZSJcS0FzTWUu4jr/jWdWf+EPS0JPpPERZxYppb57HrGSlXXMzrONKUFyMmwXyLxLP3dh2U1ijylRcX/ALCk/VA12+zi7BMTH5oCgJXlwGuNQxtw==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel
	<michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Topic: [PATCH] xen/arm: vITS: ignore CLEAR for an unbound event
Thread-Index: AQHdg3v3KVKDQl8bs0yyJClwupyYUg==
Date: Thu, 3 Dec 2026 23:13:54 +0000
Message-ID: <20261203231314.165183-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|AS8PR03MB9960:EE_
x-ms-office365-filtering-correlation-id: 146b90c5-91a7-4165-af83-08df5193199c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|261026140227099003|56012099006|10067099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026121527099003|261021121427099003|261009223027099003|18002099003|11063799006;
x-microsoft-antispam-message-info:
 w/Z+rwv30CO7NfQkVwhmGFB2eLEqX94pX0O8c6XPwjzvR6UmRhdpaCPMSiqVUfmkrtC7GQDSnp7KqTgCrIP/27C/Whzr9mXhNiL7+wgcp5lx/VPRLfWrvOc+VyXTmRdVOvOyBnmMT7xUviElJSILDbVbYvzyHNHM63a/oZ2zProI0u1WhBAtVRjssMW2j9TWwYR0BQ2fgerM1vscsO5p1AeNqgE/cvYe4YpX0XBnqC//tK470xFdm1+5XGCYutxD2J8eut/kcWk4vOMddmbq0DRT+C5R8VBLKtbwkngDm7WMRvm9yJHR5UeDz8obJHx82WRBkWJk3PtiRKaK3DGVoniwJUx0sbkUWsEN2+BTZKGUjEj14+FgO9X3PORe46i6h2yA16HihHtahAI04w84cGecltAy5ifDfhc3JHyrE7XNpuo/HXdXChh1Qnxuuib0pCOslqwGY3deVek7DfY47oXCDXkISm+mzlvBnplh56P/ysDZLO6X51dVOQjMUQpQOcbbktjqQ1P8gPhUXvZMmsSyBw8ckvyBbNqsIl0mnO/ukL/neo2+GEHeun2suUdqYflRK4OGcFuNiunJdRkqKizbyhh9ztWiJXeeOv5K5b/qZca3a5QFlnQSBIcHao2WJ/xfoetLGTGm5s8DmNt6HcN/oH0cJNbrdYNF3ql4585qRoiSYB91evawm/vU4Qf6I7mSnJsTEUKMpPtyOO4sAgdfJ07z63jPNJ4hp0ueBRw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB3PR0302MB9208.eurprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(261026140227099003)(56012099006)(10067099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026121527099003)(261021121427099003)(261009223027099003)(18002099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?RGx6a2c4MENDcTFHTGE0dmp3aUtWcWl4N3pieGx3VFBFeUpnUTU1MklwY0Vu?=
 =?utf-8?B?WGFVN0VYTk9jK1owTEFLZFlidFE4cXloWGp3MFFJbzJtQ0FvSld6UjRjeWpT?=
 =?utf-8?B?ZFBDTWEraWlUaks0MERmVzdZU1Z6aklwdTdUblRMMXZpV05qajF2aDVSWGhS?=
 =?utf-8?B?Skc4NGI5cjhxR3RnOGxVTVdLNklmRjg2ZjVXZWovS1BrNEJoRkQraTdVK1pv?=
 =?utf-8?B?aUhlUEhvZlc2VjhEcGNPREtENlk5WnpDTmdXQmVxUVdwY1lpM28rdm90QWFz?=
 =?utf-8?B?QnQxZlZyUW9JR0pZZTAvWUMxYnFvL3FyeFBtd0pHeEtoVTJEOHBjZmZFUUI1?=
 =?utf-8?B?Sm1wL3pBdEMxc1huNXdRMHdzQ1Q1bXlRODZtL2pkemtuVlFZTDV1WlYzMkFi?=
 =?utf-8?B?YStyZUdyL3VsU2pYL1F2TWVwc1NCVDdiWmZTNExaVzg2eTRPS0EwNXEyaWF0?=
 =?utf-8?B?Rmt5aVYvdFBVQlFXdndzdTVvbUJoSXRsdXA1YzNpbkREYkpkYlowek5qdk1P?=
 =?utf-8?B?aDNCN2xWdE1rdzhHU1RRaFhlY2l0RFVpK2F1eWZONHVOdjJOTVNLU2N4M2FH?=
 =?utf-8?B?ZS9HS29hS3VKSkxIa3g3ZG1BTGpSNGhjZ1BXcU9jM29EemkwRUcwa0FERjIx?=
 =?utf-8?B?SUxldG1ESG5PTVZQem9Ia2ZqK3JWb3BRWXBqK2t1czFsNVhBUVBjNy9Wako5?=
 =?utf-8?B?TllKekpYRjQ3OU9QR296SjVSTGV3RU14NnQ4TGZEVGVlMWh4Ui9uRjBCQ0pK?=
 =?utf-8?B?TnZRS1dYTlBtaS9meGxqRDRwL0ljN25sTTNrQ0dzazRvbVFMbVRMbkpuU1Zy?=
 =?utf-8?B?bGphdHplK3FyN280cDhlQ1FtajEzMWIwV3VhQ1NaTHpjdGpkSzVTeFJEMVZs?=
 =?utf-8?B?NlRPYTJ6bVd0d0x2cTBvdUN6bmwvRThZaUt0Q0l3Ky9iaHdFV2Irc21jMU5E?=
 =?utf-8?B?RWdOQVFyYnhLbk9samptLzRUREFiRGNBSFRPQkdPYzdrT3VyWTZ4NmFuaDN5?=
 =?utf-8?B?WFE0U09CVEh1RTlSK2RKdUNHV3ZPbVdJZXd6ek1BQ0NRSDI4bk1MdWZXRDJ6?=
 =?utf-8?B?NlpGNzNualFBVUY0Wmg3MWl1Z0ZJY2NjRkVhbEdoZVRJdEh1YUowdmtsZ0RX?=
 =?utf-8?B?ZG4zUHVXWTExODlCS0s4TUp2SVJjK2NwdzZEMEhJbzNpeVRIMG85d3IxYnVZ?=
 =?utf-8?B?YlVRTXVkZ2xNaEJKWUc3c2diSVg1VnhhRXBGNVY4OE9ISkFFNVAzVTNicDBs?=
 =?utf-8?B?cm1mTzIwWkhGTWUyOFdDUTJhRmxzUVRWNnVZYzV3WkJsTkw5K2pTYWVuaGEx?=
 =?utf-8?B?YmduNGtuSDNuTldFVVNHRTUzSjV3eDY5bkFkMlhHckphekl1WTBlN3cvcldH?=
 =?utf-8?B?M055eENpWGI4b2dtZndMZ0h6dzZCSi9FQ2x1SU1idG14T0V4bmxJSDVENmNY?=
 =?utf-8?B?cWZiQ2RYS3BQN1cxTFdqZWJRR2pPREkxTHNsd3ptL0xBbkpuZmpXNmFtYTJE?=
 =?utf-8?B?L0Z2K2Y2ZXBtOHkxWFpqSDZUd3hmczJGVzU4c0RnenFjeS90WFNQNDZlMFNJ?=
 =?utf-8?B?QXUyUER1bW1TR0Nhd0VSYXgwM1Y2cjFneW1HZVBiS2MrWlpVdW5yY216R3FI?=
 =?utf-8?B?OG9USThmTWYrdW9oWk15RE8ybmRPaDE5QXp2UGNrYjVFZXgxaUdQbHNuUFkr?=
 =?utf-8?B?bTVPU0RNbWo5MG9HN3k1eFdYUENmRk43b3pVQmVONmNOblE2R3RqOU1KUnE0?=
 =?utf-8?B?UlI3Y3hNYVVRSStPVUlleDRwSVZsendwTHFzMng0K1ltcDc4MWlncGk2Z3cw?=
 =?utf-8?B?dXdXS1F3RzdmVitwSnZ2ZkRoMUFmOHVDM0k1QzNmMzNhbFFiaEgrUU9lTi9F?=
 =?utf-8?B?TGRhTFlpbDlNMTFVcGlMMTgycHlEdFhuUzFUb0VpNkJNSE1PSHNRSEk4NVJz?=
 =?utf-8?B?djJlVjZTRWY1VW1sSnpqdmpQeFdXTkZ6WFF3RzVVV3FoTzVtdFk1amxtOElO?=
 =?utf-8?B?ckYvdHRUYWZLTUgwZzEreCtocWk2UzlGZkYrVndoTnhrTVdOemREL05VMksz?=
 =?utf-8?B?bWowS2Jxc1o4eXQrbTk4bVNCYkxtQ1EzWU5XTVl5U2NIMjhid1c3OG5TT1do?=
 =?utf-8?B?Tkh3R2RxMEdHZGJNNzQ5dE5JR1Zwd3NoRzBtWlUvQ1dROGsvQ0ZrcktDUzF2?=
 =?utf-8?B?Y1BYQXlRbXNXSWRJV3Z4OWhGdmVtOXNGSW1vTDREcFVFSFlteW9PcUR3b2FP?=
 =?utf-8?B?cllKbkp1cEoramFMSE1GTTJNUzlwZUgxcEJadm53UG1LRzhPNyt2d0FwOTFC?=
 =?utf-8?Q?VR05UyCVMTYJaaGR5w?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 146b90c5-91a7-4165-af83-08df5193199c
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 23:13:54.1609
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Ymo5mM+dFgIfgB31n2dKUHyyx73n2EwG68ufhlqow0F7ziEqjE+Mjzacg+wZ+8fnBkmVcLDJUu3sb+EP0izVKw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB9960
X-purgate-ID: tlsNG-16d1c6/1796339640-F460277B-A21A2578/0/0
X-purgate-type: clean
X-purgate-size: 2480
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TUFQRCBhbGxvY2F0ZXMgemVyb2VkIHBlbmRpbmdfaXJxIHN0b3JhZ2UgZm9yIGV2ZXJ5IGV2ZW50
IG9mIGEgZGV2aWNlLA0KbGVhdmluZyB0aGUgaW5mbGlnaHQgYW5kIGxyX3F1ZXVlIGxpc3QgaGVh
ZHMgYXMgTlVMTCBwb2ludGVycyB1bnRpbA0KTUFQVEkgb3IgTUFQSSBpbml0aWFsaXplcyB0aGUg
c2xvdCBhbmQgYXNzaWducyBhbiBMUEkuIElmIGNvbGxlY3Rpb24gMA0KaXMgbWFwcGVkLCBhIENM
RUFSIGZvciBhbiB1bmJvdW5kIGV2ZW50IHBhc3NlcyByZWFkX2l0dGUoKSB3aXRoDQpJTlZBTElE
X0xQSSAoMCkgYW5kIGRlcmVmZXJlbmNlcyBOVUxMIGluIHZnaWNfcmVtb3ZlX2lycV9mcm9tX3F1
ZXVlcygpDQoodmlhIGxpc3RfZGVsX2luaXQoKSksIGNyYXNoaW5nIHRoZSBoeXBlcnZpc29yLg0K
DQpDaGVjayB0aGF0IHRoZSB0YWJsZSBlbnRyeSBjb250YWlucyBhbiBMUEkgYW5kIHRoYXQgdGhl
IHNsb3QgYmVsb25ncyB0bw0KdGhhdCBzYW1lIExQSSBiZWZvcmUgYWNjZXNzaW5nIGl0cyBxdWV1
ZSBzdGF0ZS4gVGhpcyBhbHNvIGNvdmVycyBhIHNsb3QNCnRoYXQgaGFzIGJlZW4gcmVzZXQgYnkg
RElTQ0FSRC4gQXJtIElISSAwMDY5SC5iIHNlY3Rpb24gNS4zLjMgc3BlY2lmaWVzDQphIGNvbW1h
bmQgZXJyb3IgZm9yIGFuIHVubWFwcGVkIGV2ZW50Lg0KDQpGaXhlczogNzBhN2ZlM2E1NWRhICgi
QVJNOiB2SVRTOiBoYW5kbGUgQ0xFQVIgY29tbWFuZCIpDQpBc3Npc3RlZC1ieTogQ29kZXg6Z3B0
LTYuMi1hc3RyYQ0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBh
bS5jb20+DQotLS0NCiB4ZW4vYXJjaC9hcm0vdmdpYy12My1pdHMuYyB8IDYgKysrLS0tDQogMSBm
aWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCg0KZGlmZiAtLWdp
dCBhL3hlbi9hcmNoL2FybS92Z2ljLXYzLWl0cy5jIGIveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRz
LmMNCmluZGV4IGIyMTAzZDgyMGQuLmIyNzc0ZWRiMTEgMTAwNjQ0DQotLS0gYS94ZW4vYXJjaC9h
cm0vdmdpYy12My1pdHMuYw0KKysrIGIveGVuL2FyY2gvYXJtL3ZnaWMtdjMtaXRzLmMNCkBAIC0z
NDYsMTMgKzM0NiwxMyBAQCBzdGF0aWMgaW50IGl0c19oYW5kbGVfY2xlYXIoc3RydWN0IHZpcnRf
aXRzICppdHMsIHVpbnQ2NF90ICpjbWRwdHIpDQogICAgIHNwaW5fbG9jaygmaXRzLT5pdHNfbG9j
ayk7DQogDQogICAgIC8qIFRyYW5zbGF0ZSB0aGUgRGV2SUQvRXZJRCBwYWlyIGludG8gYSB2Q1BV
L3ZMUEkgcGFpci4gKi8NCi0gICAgaWYgKCAhcmVhZF9pdHRlKGl0cywgZGV2aWQsIGV2ZW50aWQs
ICZ2Y3B1LCAmdmxwaSkgKQ0KKyAgICBpZiAoICFyZWFkX2l0dGUoaXRzLCBkZXZpZCwgZXZlbnRp
ZCwgJnZjcHUsICZ2bHBpKSB8fCAhaXNfbHBpKHZscGkpICkNCiAgICAgICAgIGdvdG8gb3V0X3Vu
bG9jazsNCiANCiAgICAgcCA9IGdpY3YzX2l0c19nZXRfZXZlbnRfcGVuZGluZ19pcnEoaXRzLT5k
LCBpdHMtPmRvb3JiZWxsX2FkZHJlc3MsDQogICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIGRldmlkLCBldmVudGlkKTsNCi0gICAgLyogUHJvdGVjdCBhZ2FpbnN0IGFuIGlu
dmFsaWQgTFBJIG51bWJlci4gKi8NCi0gICAgaWYgKCB1bmxpa2VseSghcCkgKQ0KKyAgICAvKiBN
QVBEIGFsbG9jYXRlcyBhIHNsb3QgZm9yIGVhY2ggZXZlbnQ7IE1BUFRJL01BUEkgYmluZHMgaXQg
dG8gYW4gTFBJLiAqLw0KKyAgICBpZiAoICFwIHx8IHAtPmlycSAhPSB2bHBpICkNCiAgICAgICAg
IGdvdG8gb3V0X3VubG9jazsNCiANCiAgICAgLyoNCi0tIA0KMi41My4wDQo=

