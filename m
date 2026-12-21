Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31A9606A334
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 23:53:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=cYt5xrkG
Received: from list by lists.xenproject.org with outflank-mailman.1544621.1719810 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBp-0007qW-LU; Mon, 21 Dec 2026 23:53:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544621.1719810; Mon, 21 Dec 2026 23:53:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfnBp-0007qP-Ic; Mon, 21 Dec 2026 23:53:13 +0000
Received: by outflank-mailman (input) for mailman id 1544621;
 Mon, 21 Dec 2026 23:53:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xfnBn-0007e8-Ie
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 23:53:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfnBm-00597e-Vg
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 00:53:10 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bb82-2eae-0a2a0a5409dd-0a2a450bd2ae-48
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:10 +0100
Received: from [52.101.66.134]
 (helo=DUZPR83CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b29bbe6-b7e8-0a2a450b0019-34654286b807-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 00:53:10 +0100
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com (2603:10a6:10:49d::10)
 by VI1PR03MB10030.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 21 Dec 2026 23:53:07 +0000
Received: from DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f]) by DU2PR03MB10163.eurprd03.prod.outlook.com
 ([fe80::a0a:1c5c:7a65:5d5f%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:53:07 +0000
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
 b=bqMngEXOge9yVR2Q3tPtHsY1uQgznarkEnNXV73/5+Hls/Hzk2CyPp9GzUMDtSv49FOX4SAHY5vUO9wR/8mYzNrdlUIFZIUKZMCZF9+tGFD6kDUA27nbZIkmYUwHUVN6NXnM1oiSM5uBAG6ytGVdO0pnk+YKom9qLi8eAN+q54/XzQEaCU709VlSSmwWEPFz4kAKL+tmSKBN8+1/XeOii0u7gpy9868FAPyI29k5HaYJXL7Bnavh0WyZ8Vw8KclX8zlDJ+DpUQ9YxJfM2WIVv0IWSZ7nOB3wDxgye9rDXYll5Owsx9PsxWeyqxTkHSnxalgLFA6SwKCSO/Q+anb6IA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gu890ca2hMGfEwCUXk6Kj+07jyyoUu5O7KSutuT9fl0=;
 b=mfYAC+MeSwvUkq1JRLNmGbKW9Z9sUGrJ54afefjSK0UksYFF2B7muTw/JDMS8PI6I2TXEJVPb16M4je9OpkQ59zhr868DfkyuVZy+33kfJbikyOEzAUsDYcrPWEuvGkDXH8RUk3p2v8fd4BAuDn0fKGebgvtEVR5FqTj45LXVE7XnckbEHZpZmnAVR4NMro+w+L5bkTcD8hCSDg31zOoCcCjYx+gVP8Js6ov2slC+5aJurl9Vso439WMEiu/pkKGKg8SzA+eFumCUNca2A9QXijhuuMr00EbPyl1eOyWblQPTMnd0PG8qT5ETlV2AGCKzged2cHFrTbpAPU0EX2P+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gu890ca2hMGfEwCUXk6Kj+07jyyoUu5O7KSutuT9fl0=;
 b=cYt5xrkGw/bsEJHke7cy6lMH26ehGJp3GGNNeOt9bJzIFP9snllT97UPWEjyvn7WwjT9E4Cz9iUK5hEKZ+u5Nurt3ooefN5R4FZZHMZfcH7fGkvXYsQs8Vb1GhqhCwovOoHZ2lNcDfbMPjVLS/lE9eHYaVAp8osRU85tt1nO1kGv1AQ8j/wNmMb+4R67CUvrPCvTkMAf7ZuTxevB6XvJDGrXwQjqLw+txBx7FQsycEJvyYLsiYDzsaZ9sI/WELYo8ogYx5iyK/mkx5oISOPg0xeZSxfPEg56WbOQ9hqGJnN6PzVTqNnGxDU38N7vNIg48uOr+hGS0JFaevxJ6wrv4Q==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
	<julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, "michal.orzel
 | Guest" <michal.orzel@amd.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>
Subject: [PATCH 2/2] xen/arm: vgic: set nr_spis after allocating dist->spis
Thread-Topic: [PATCH 2/2] xen/arm: vgic: set nr_spis after allocating
 dist->spis
Thread-Index: AQHdkaZs1ZUUgsz4dEeE9oxl307krg==
Date: Mon, 21 Dec 2026 23:53:07 +0000
Message-ID: <20261221235247.136638-3-mykola_kvach@epam.com>
References: <20261221235247.136638-1-mykola_kvach@epam.com>
In-Reply-To: <20261221235247.136638-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DU2PR03MB10163:EE_|VI1PR03MB10030:EE_
x-ms-publictraffictype: Email
client-request-id: f482ea83-2599-487e-af71-0bd374668ee6
request-id: 3a4fa9aa-a02c-4776-7ca6-08df5fbd8fbb
x-ms-office365-filtering-correlation-id: 3a4fa9aa-a02c-4776-7ca6-08df5fbd8fbb
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|23010399003|376014|366016|1800799024|11063799006|56012099006|38070700021|18002099003|22082099003|261022105027099003|261009223027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 Fwmpe88w2tryrcsZTDNvyqsViRQqI+LO7Qy1C5lMLqHmj1PMc+cY+Rvd5xwt82PzNENb2ih5WiuVx/PlOtsBWc3wZlWh8hn4ue3c/GzP6Is+1dikUN1/WBANiYXG7DyPo5atnurVUNcPkL5UhhVjLb5ZhKpm16LDw4RNICMuSFylvoEQX9CKYMrGhJXKketVXLZTzfvikYfkJjIDxTOp3NZCMzvMolJ1zzG8PW4/2vYLPythhOZ2gzJi8UmwuNwvQ8dXdmpZQllgewZKmSS7c3G42NZ/qXpc+khr0Xmm0MTdFkmLJ468dyzWCJrz0JI2PQTQGCFlyWImgjLQ0tQOe+A1gAYq3gBJ5R7OlKmuJn8yBCmNDARvz74+eH4I6mrPmOosP7qBYJsBc9C5MU7s5vnZkHQ1UWeV78BGPbJD/oWfNXs2MN545cy/oc4THl4fek63Mg8D9cU6ruOuH6qHXyHzFuhtj0SuxbePL/GlxcoURODf9xKNkl34vQsYaIBZx9Y+53HuhjvIeNdNnJs9X1Iqxb0TRDNDvjls1jJu7zLLFqNXI/dWHTaiyCcrsjStfNLiJG6KA7hG70+YWBUK7P7w+hyO5fDnLLCNck23/7rLk2UMc1hMMKj8pMitRfbpLGw4zbcO9KZsmrFf2f0FZ4SRb72IyzlEfLBxEmQ1CJHKFJx0gtHJ7DApiN+33Hmp8kteMldtCJKHCJNjOXv1NYGYfR4S7931OoXaxrS68R0=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(56012099006)(38070700021)(18002099003)(22082099003)(261022105027099003)(261009223027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?b0VvLzg3clphdlU5SndlR2JYNTJ1NExxdHNPZ04wVFpXUm9hR2JBNVlsbmxY?=
 =?utf-8?B?d2xmM1lPc0o0ZGZvTzU4Z2I3RUJTaWNFNUdoZ24wSjhLMitpbU1UUDBhc0x0?=
 =?utf-8?B?Tm9iN0w3eWJQZ3EzaEExOEFxMGV4OFMvV21zc0dYbE1RMFU1OG5yM253bnQ4?=
 =?utf-8?B?MS9BYTc1Y0hIRE94VUVTcldiUHdMbWkzYlFNRmhNMG9ZTThGM2dWK0lLQVRa?=
 =?utf-8?B?Ukwza2lsUjFWVyt2VjYrdXgxSEdWeDAzcEEvbnllUzNWVVMvcmMrY3BQVFRv?=
 =?utf-8?B?K1g5QVk0L2YxVkdwMWN2YTJPMS9PS0dZcWlpMGlhRkVyQjJWT3B6Z2FCM20y?=
 =?utf-8?B?b1FrM1NiWHlNbWFBRXoyZnRVclJ2dTFJZGxTU3BmdHFLWEs4bTlXU29XbFVD?=
 =?utf-8?B?UkdSazViOGhmUk1tUkhNUFN6TjBEL3hRZkVaK0owamdMdVZnSDdZeERlOVF3?=
 =?utf-8?B?bXhVWWdwWmZLRmpNUWZJZ3ZaKzRQeUhPWEppUFl4eTNZajZ0OWhEbm01ZzJ2?=
 =?utf-8?B?aWh1Yml3RGg4M0tXWUxsZUc3c3NwbFgraFQzOE1EdkFza1NrLytUMERPZ2pu?=
 =?utf-8?B?N2lkTlFlRDR1aE9rUEJnOTFodi9RUXdaQ1JwakZ0WFJhcTVmWlFGcFl5SWFj?=
 =?utf-8?B?ZGQxdVZqY3N0MVdpZ05jTnZ6aHRKRUU1UUpnQWYxVWNEL0E1YUVhZnI1VE93?=
 =?utf-8?B?bXBEeDkycjJkWnc4dDA3dXk1WjJKaktqdmhPYWZKTXFtdm9CNnlNQTFmYjRE?=
 =?utf-8?B?NWh0c0p0SGRvRXB0c09pdndFclR1b3NQV0hUSEVlT2dtZXFxd2U4dTliRHFJ?=
 =?utf-8?B?djNIVHdqK1k5TEVSL2pLK1FyQndxeU1JNk50cGRQd29DaW1oY0I3RnNENlJQ?=
 =?utf-8?B?b3FPTGNseVF6UXZMVE5QRml3QlY4dzBPNDZFSzJKdk1DK2I5UWNWMGhrdGJU?=
 =?utf-8?B?NU03UUI0TXhNYnFobElZeEZDTzZHa25wazVOVVlKSy9vVysrN0dpK3RGakNW?=
 =?utf-8?B?VDdFNnVnbHJDNVI5MURkYWt2SEVYWFBYcEFZT2tDWGlNWVNENFh1d2lwZTBT?=
 =?utf-8?B?VjZKRXBVZFYwSDFIdldDc3NESkl3NjdqYjFvM3puZEVlMUZ5QWkvT2VDWmtm?=
 =?utf-8?B?enNONzQ1NkprdzY1dGRCaWwvM3BiaWhsZ0RXYllwNjluVzdtVldTQU5DRTg4?=
 =?utf-8?B?L1d0aFpaclJMd05hakZmNUZRUzVtRHpGcTdpRzJaejVUMjZOTVB0MmFqMnF5?=
 =?utf-8?B?dERoaHZHaEFlREF3L2RuU1M0bHU4K2RCaldXT1lOZ3EvRlc0THFISUQrSzEv?=
 =?utf-8?B?V1NOSmxZY1o4UmhLekhvb2lNLzd2QWwrVDh3YVdYYWdPZlBROEErMnYrbUU0?=
 =?utf-8?B?ekxPRHRPRjJEQnlGK0hTZnJORW9nTnBVL01SWmovVVBpbm1WcVVnWjBSeVdv?=
 =?utf-8?B?MHF6ZjhOVjA1M2pBd0Q3eHpkSWV2VlJTRndPN1A5aWlydjFwb25lYjFBQU5T?=
 =?utf-8?B?Yk95T1MyRit5aTVtSHM2eFgycytQT05kcXBaYXE5MU1mci9SYmxNUUNCSVk5?=
 =?utf-8?B?UGVlZVRSMjNQb1YzVElVTXA2a2lYajNYYzlyeXhnRWZ5NEp3YmY3TzRaYWE1?=
 =?utf-8?B?MENUSjk4Y1ZMY1daY3JXUGpKVkMzcTVsK3A1Umk5MFdzRnhzQ0l4ZmtKY3E4?=
 =?utf-8?B?MnB2djVVQndjNUxZcHRTc0FENlJEdGxBN29UOEdGOEljbWtrUXBTakNVQUlW?=
 =?utf-8?B?eDVJZ05aMW1jckI1ZkhyL0ZYOUpmamk5YjVVS1NSK3RpYTZwNGlLSWFlWG96?=
 =?utf-8?B?cXhvb0JjaUVkOTFOZXlVK0VmcGNtOCtzSS9ReURsNmFjcnBCODg4a09aOXBn?=
 =?utf-8?B?T3V2Rnc0ZHF3Wkpad2RhYi9RNmFTQmtra2YvRGVaWlRBbUdUaEJ3b2ZzQlFC?=
 =?utf-8?B?MGw4SFBGNUplenBuVndqQkh0a0J4WHVINUNZRlhkdWkrWFljZ1I3TDUySmEr?=
 =?utf-8?B?cmZaby9CRmtzUGdBcnlUVytYVjkrTjE0Ykx6K0JkMU9OWGxYRUdaYjZwUXFM?=
 =?utf-8?B?UVB3NmRnaDU4a245MGFhalV3c2ZiQXBCMjgzWmh2YmdpWmhjc01Ed0RVWmFm?=
 =?utf-8?B?MDdsaGtZWHlzeXVmajdpUFpPNldObVpRSFRMU3MxU24wWjhnWEtVY2k2OHlV?=
 =?utf-8?B?d1dCMDFDRlBYOGcyTVg3R240UVRzTk51Y1NVcHF0cnZFU2gwOHUxbTduSVJ1?=
 =?utf-8?B?RThrQzVHVG42LzUxN0ltaFV6d2NXVzkvdVN3akVrVkRtcndJVFIwWWRGcEx0?=
 =?utf-8?Q?ZGpkHR3WEfEm9wXLua?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU2PR03MB10163.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a4fa9aa-a02c-4776-7ca6-08df5fbd8fbb
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 23:53:07.0689
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 11XBIllEjAWBJVfMsVk1IIGnvIsHWtHQeAL0vZ4a9JpA8QATcjdvzqIpEVBqbMND67Ud4RX9qtnUb2kvOM95RQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR03MB10030
X-purgate-ID: tlsNG-42698a/1797897190-AA6DA9EA-81A8CAE5/0/0
X-purgate-type: clean
X-purgate-size: 1716
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

V2hlbiBkb21haW5fdmdpY19pbml0KCkgZmFpbHMsIGFyY2hfZG9tYWluX2Rlc3Ryb3koKSBzdGls
bCBjYWxscw0KZG9tYWluX3ZnaWNfZnJlZSgpLg0KDQpJbiB0aGUgbmV3IHZHSUMsIGRpc3QtPm5y
X3NwaXMgaXMgc2V0IGJlZm9yZSBkaXN0LT5zcGlzIGlzIGFsbG9jYXRlZC4NCklmIHRoaXMgYWxs
b2NhdGlvbiBmYWlscywgZG9tYWluX3ZnaWNfZnJlZSgpIGxvb3BzIG92ZXIgZGlzdC0+bnJfc3Bp
cw0KYW5kIGRlcmVmZXJlbmNlcyBhIE5VTEwgcG9pbnRlciB3aGVuIHJlYWRpbmcgaXJxLT5ody4N
Cg0KU2V0IGRpc3QtPm5yX3NwaXMgb25seSBhZnRlciBkaXN0LT5zcGlzIGlzIGFsbG9jYXRlZC4N
Cg0KRml4ZXM6IGEzNzM2MzU5OTAwNyAoIkFSTTogbmV3IFZHSUM6IHZnaWMtaW5pdDogaW1wbGVt
ZW50IHZnaWNfaW5pdCIpDQpTaWduZWQtb2ZmLWJ5OiBNeWtvbGEgS3ZhY2ggPG15a29sYV9rdmFj
aEBlcGFtLmNvbT4NCi0tLQ0KIHhlbi9hcmNoL2FybS92Z2ljL3ZnaWMtaW5pdC5jIHwgMyArKy0N
CiAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQoNCmRpZmYg
LS1naXQgYS94ZW4vYXJjaC9hcm0vdmdpYy92Z2ljLWluaXQuYyBiL3hlbi9hcmNoL2FybS92Z2lj
L3ZnaWMtaW5pdC5jDQppbmRleCA0ZWI0OWQ5MjI0Li42MjhhYTA1OTgyIDEwMDY0NA0KLS0tIGEv
eGVuL2FyY2gvYXJtL3ZnaWMvdmdpYy1pbml0LmMNCisrKyBiL3hlbi9hcmNoL2FybS92Z2ljL3Zn
aWMtaW5pdC5jDQpAQCAtMTM5LDExICsxMzksMTIgQEAgaW50IGRvbWFpbl92Z2ljX2luaXQoc3Ry
dWN0IGRvbWFpbiAqZCwgdW5zaWduZWQgaW50IG5yX3NwaXMpDQogICAgIGlmICggbnJfc3BpcyA+
ICgxMDIwIC0gTlJfTE9DQUxfSVJRUykgKQ0KICAgICAgICAgcmV0dXJuIC1FSU5WQUw7DQogDQot
ICAgIGRpc3QtPm5yX3NwaXMgPSBucl9zcGlzOw0KICAgICBkaXN0LT5zcGlzID0geHphbGxvY19h
cnJheShzdHJ1Y3QgdmdpY19pcnEsIG5yX3NwaXMpOw0KICAgICBpZiAoICFkaXN0LT5zcGlzICkN
CiAgICAgICAgIHJldHVybiAgLUVOT01FTTsNCiANCisgICAgZGlzdC0+bnJfc3BpcyA9IG5yX3Nw
aXM7DQorDQogICAgIC8qDQogICAgICAqIEluIHRoZSBmb2xsb3dpbmcgY29kZSB3ZSBkbyBub3Qg
dGFrZSB0aGUgaXJxIHN0cnVjdCBsb2NrIHNpbmNlDQogICAgICAqIG5vIG90aGVyIGFjdGlvbiBv
biBpcnEgc3RydWN0cyBjYW4gaGFwcGVuIHdoaWxlIHRoZSBWR0lDIGlzDQotLSANCjIuNTMuMA0K

