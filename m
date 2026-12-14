Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 883A0606A322
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=o/9uBPyM
Received: from list by lists.xenproject.org with outflank-mailman.1530694.1713350 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIV-0005vg-GQ; Mon, 14 Dec 2026 20:05:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530694.1713350; Mon, 14 Dec 2026 20:05:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCIV-0005uw-0V; Mon, 14 Dec 2026 20:05:23 +0000
Received: by outflank-mailman (input) for mailman id 1530694;
 Mon, 14 Dec 2026 20:05:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCIS-0005TD-Pr
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:05:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCIS-003mAz-6m
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:05:20 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bfc-2eae-0a2a0a5409dd-0a2a4502d7c2-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:20 +0100
Received: from [40.107.130.81]
 (helo=MRWPR03CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bff-4900-0a2a45020019-286b82516fae-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:05:20 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AM5PR03MB559118.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:05:18 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:05:18 +0000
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
 b=LpP1hlWyEHf6VBjwFTkb2KdZHpvpObHMu4MFWf2YsaZRdU0bAftoa6u0RIws87PpEyNdMvRY+pA8k5O4UbXy48WfFGZhsvW7UQNYumH3vVxk9LRB7/4otmcXqyFrIxLwIzzHfiQKbBcKV/XI+EdXrSjS1J889qVkhNcgh1ZQ6P+zTcwYhO/zBDwYHzpOT45ght8G81e0YZcNvz4WhBgHKL1R8r/KZyS8ASmJtful3LS3HbPb/KfdlCko2QveObAwvbR+ky+OAvjN4Zt04Yscp1imCLh7gG+4pFl5MdxQ4tPBM+6bCVzYRTZL5ljRyMv4m3k1e5vdJvcRZPMOUCXwuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1MUqazfTlB1eH+7HvKqIqTryXCYku0Il5MYhkKInZ8A=;
 b=tYnj3kZPrFqNz0NVQOF/+N1OTE8f1JxLKOHLqCWgVemTy7YQYjkh6aVc64RwcOWJ8JUcbp6eq7/DnNg0IgQdPKPN/cMCPBVULym3SdxPYqcrJ5OaJI9cJB4H2M/O+/6daPtNlGx3Mr+fdUAVSoSbULxHshf9FmSwnD7g2QTOHRxAjvUl6LK+jndymKgZjpyE/BEIGN5Z9rm41ekBc9+lFTTp2mbK7lHQCFcNGjFNfp3i36u9qmWFFW3lke3Vd7AGViN++C/ABy6/MtmB4tburH2fwCJsuCTgCKCStMsNTlFjVsFeZr9f1vMXOOa1VB6IR177xfRZ1DTX7V6lgMNYHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1MUqazfTlB1eH+7HvKqIqTryXCYku0Il5MYhkKInZ8A=;
 b=o/9uBPyMBa+VSE8vuvzdVFvtO/tTPwAPlDZP34/fteODs9Bj8lj8uaHX/qj5lPa6X30DrDyajTiYc8rb6zigwEEhi0Nmp8NXBJWdKdVI0gHtiSkf87hTUAzElFa/OI6TP7X0WnkLCEhtNbi1zOctZFigC9yG4XoEIlmNtw6Fktrr465sU1OA/7fimGGiuuSj4FFfFCzNGhtGecicvBruqa0bQTNacsTj/R+n2lIpYuCI4LiyGQzZKJWPAG23zcWKa9oc5HVsUHVlYP0SpeYJNvBBmZbNvYUttxylAef1me/hMJBCHBn8vdD8N9j0r3jmnaW0FLrQDZhHZXMDRxjQLA==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Jan Beulich
	<jan@xenproject.org>, Andrew Cooper <andrew.cooper3@citrix.com>,
	=?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH 15/21] x86: address Misra C:2012 rule 13.1 for APIC reads
Thread-Topic: [PATCH 15/21] x86: address Misra C:2012 rule 13.1 for APIC reads
Thread-Index: AQHdjAZq2EKz4uPYh0G5wNhXcZVG/Q==
Date: Mon, 14 Dec 2026 20:05:07 +0000
Message-ID:
 <e1e0a912567ed63a32a19b63b771afe191dffed9.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AM5PR03MB559118:EE_
x-ms-publictraffictype: Email
client-request-id: 3ef35e41-ccf9-49e3-a98e-ff4f670c10d9
request-id: c6a86606-cbaf-4635-3974-08df5a1d9396
x-ms-office365-filtering-correlation-id: c6a86606-cbaf-4635-3974-08df5a1d9396
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|42112799006|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|38070700021|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261022105027099003|261021123027099003|10067099003;
x-microsoft-antispam-message-info:
 Q0pRsjir/KxUPO9tZxsPI3xEHGf5PAhe1uIyOTymup3LeqWrgSTNlZs7HkIN9Qv4FH2Tjdj5d9bxgTid87FguPbolbT6nLKIBRZNA++Vq4UC+mfFOlbbli5RY4EV44fbsEAqnzNKZqn8WxKwyARYkib2EQa0FaQSJYz9R0hLOuxb29syLWpRGuBfsSo3LJeH1gyKNRn1Jx99y1TVbyQ7T6pXbGWo6cQRHiDW3gJgwjEs9LKFfPREUb5enQQZG3j1mOwi6MlDOTuiugRsoJSrWoqO5T1NSZ3EzqqxcK7MloDK0zw9lxa6SWGBo7hvb4x7ApGXT5AREtHVvlg4CfdLC3NkBVXoPmpZtgbJScWUSBOLZMSs8KBHIHsv8h6HgnJM1b03qrnapYRr2ZTSwKZ042jgPUjUDiJzdRC5aNgJhmfzQUQTgk3MKR8RJObszkw5tAPajAsw4VO0GmrnrbHomDCAgMhzGH7L7D93COv3F/NnusNTf1i0fMlIC9c3e/MkRocnuWXHyDNVMpq7SQYrP37qU6DjgenaHIsDEsnETNQyMFtuaxtZNUfGPgp9z2t6RTtBu4xb2ksrQIkoZdEJH+PYFkTkjcfQtBU1NqyZebqeb1j3KEH2k3aT4tmqq+ZvMheufaoZYLIQcWTqNGqvDcXfNQ4GTfO7n9U5qDhmmoU/kP2wiZML9nWsPyrPAYzFjvqbkyP+3gft8njWTBVzN/vQSNh6YYIz87G2kgJfFrs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(42112799006)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261022105027099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?TVdNK2RDamdUbGtoRDBpczRvSVJaTWIxTlBzQURSeVJoL2ZXSXJOQVc1NUZW?=
 =?utf-8?B?b1A2RnR5NDBxWWpPbkQwaUNacXFVT2lNOGRXcmVOdURocXoyVDdjOGROeFM4?=
 =?utf-8?B?NWdmTTZ0TjFoeFRPbXE3YTlqaFpWSnZRdDdIakNOTUV4N3NEbkJtVi9hdk4x?=
 =?utf-8?B?ZHdNbnQvL2JMQjUvc3FnZGxXd1Y3eTdSU2pCNDB0eVFTbUkwZzh6L0F2Z3Ny?=
 =?utf-8?B?eFArdDJNeEt0cmx1SSsxNElESnlyR1BKQ1lxaGt4elVyZ1VlT1VIcGgrSDV0?=
 =?utf-8?B?KzRVdFlHT0lBaFJHYkJMMEJNZUtRNnE3U2o5NzJXY0pIdkFTU2xVbjNRcng1?=
 =?utf-8?B?aTRGU0xqVW9yb25IdndxQlBDMXNhN294SmMrOTVCNmRNbkhlSFY4MXNMbnVX?=
 =?utf-8?B?aDVqcDF2Sk1UYlR0c2ZHaTJzZmFKMmdyWGcxWkNGTkl3NXdwT2Fjb3lWUHZa?=
 =?utf-8?B?eHQ4eG0wUTllOVZiVVJqMlhLbDVHai9aYy9ocDJVOWZZZzViTlZyc1cxMkJI?=
 =?utf-8?B?N1pBMG5nYnZacUZQcFUzU2pSd3RlRFJTQ1ZGdk1HT3BsUzFZdGpoTnpFcjQw?=
 =?utf-8?B?dE0xNU9FWUlrQUl6NC8zY0R4ZTVSSE1DSTBWYnJrbnZEL3A5Z2NxSkZ5Mjdk?=
 =?utf-8?B?dzBnaGVYdzlEMEo5QmpYbkJHaUNEMHAvUTljcnEyMzY4VWNTamsvR1BEOEwz?=
 =?utf-8?B?T0NXNFVadUNYclIyV2YzbWRBbUZCQWtJd3k4NmFTdGppYk9RUlNlMjJDWGh3?=
 =?utf-8?B?ckp3Y2YzUXYvOEw0TnY3dTQ4aUp1NitmdDcxQVVQS2xubDRKNUFmcDVYN0Qz?=
 =?utf-8?B?Qmh6WEQ1WTNUQnhGK1FxUU5DRHFHUk1idUUzUVZ0RTYvM3BhdjRibU96Ujk5?=
 =?utf-8?B?MXNZZlArQkFib1YwTGFYNHVxbFNxTlU5azkya0I1RUwzNFM0TDJKWlNvZ0xC?=
 =?utf-8?B?U0tTZzVZeUkvejlPU1lGcUpqQ3k3VEwvb3pZNVY4M213QkNpY1RNemdMaDMw?=
 =?utf-8?B?M3pISUhlbnphRDNtQU9WR2Q0TjZKeVcwTUF6MzdWU2hOWlgrL0tEUmpBLzV3?=
 =?utf-8?B?TElYMVkxc29UVWQvdVRLeFVscWl2R0MvWHVvNHo2dHJmcWVqYTc2SnFKeVJk?=
 =?utf-8?B?VXFLYTVNdG5UOFg4STg3MHQwanc1Z1lhMkhBSStHa2k0SXFyRmNreVUxK3lP?=
 =?utf-8?B?Yy90YjRvbUlZbFBLT2VxT0Q3NXhpazk5V28zL2k5alN6dGwvMk4zcVNRZ3RT?=
 =?utf-8?B?OUNFQjJFTS9aZ0NmUHovRnhCRVAyL1o0M0V2YzdZQVRPbS9qMlY2OWR0SnNq?=
 =?utf-8?B?VE9DOXJIc0w4TjlxUmc0K0tHL2ZMUUNJSktEL0dEQnptei9NYVZsY29jMlhJ?=
 =?utf-8?B?SjdEZFZMVWx6OTRSdTlOMDIya3M4bU5zQVJibWlsV1NBSmNrZ09wODlvWitE?=
 =?utf-8?B?ZHZmcU5MS2FuTXVPdUN3bVJtUi9YWmtRSVZQeEhEYlhhOE5nSXp2WW5PQTNQ?=
 =?utf-8?B?Y1pNWGNHRHZZRE9WZjlYMll1aUFvSWV6dTU5K25YUHZ0NG1yZFZpVWhsU2Zt?=
 =?utf-8?B?MmpDc0pqeHg5YjlEa3VRMUFRTnRxSlJJS2tnQ1R5Wk9MODQ5dTVCNkhjTWRE?=
 =?utf-8?B?MmJCQ2lxYVoyTzVJM2ZxU2RDbmEyZXBwMkoyVkJFNFJyRnlzWDg0Z29tK0lP?=
 =?utf-8?B?eE1nK0VINkNsTGdqRysxeG0yTElYenk5YUpjVkZ0Nk5Cbk9KSlJCZGdXOUVJ?=
 =?utf-8?B?b0k3S005Rkw2MzZsYU02TlpuU3E3OWdBck9oVU1NdlVzMVNWUWtnMHFKcGRk?=
 =?utf-8?B?SFdmVU85T0FhNUQ2R3VGYmxxeXZ6VU0xRURVQmdXd0JPSUxNRG01UVRLNGxH?=
 =?utf-8?B?UXUzZDBlVkh4aTV6eDhlY3NpaU9lcHVFazl6QldGZ3dZekdDN0p2UVFOSTR2?=
 =?utf-8?B?YnVKMGNVUDhrbjNuby8xT2QyTVgrNDh2MEJRdUNUS0ZEVFBzWG8vR1J0VUtE?=
 =?utf-8?B?M29aSDU4Ym1YamRQU2c0KzRhaWxZS0xTVGNZVU9aRjdNREtYMElKMXpDL3ZT?=
 =?utf-8?B?QnF3RXZualpsNmd3MWRhTnFYYjRtNEVOcnU1Nk5hK1kvUGc1WVREdkZpNXZ0?=
 =?utf-8?B?d3BIeU92L3JoZTlaNkVqVytrS0kzV0ptMkEvQjMyTzJUL1ZDdkNJMkxuVGg3?=
 =?utf-8?B?SkdaMy9RTTlhaVc4TmduZWk5M1BTM2JUN0FUalE1WlpFQ2Zab2lubDdsTFdE?=
 =?utf-8?B?ZHlSRk41K1Nxdk5HeUFPdmlnUnJLdWpaQXA1WVNZNEltSVpJQUdwd0F4Ump4?=
 =?utf-8?B?RXpuYWhvTk1EQ1oyTjlzQlFqbGRxWEc2a21ER0FudFRzTUtod2YvYnFQSkRh?=
 =?utf-8?Q?ojgoY1/CleLTk954=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6a86606-cbaf-4635-3974-08df5a1d9396
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:05:07.3208
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: WXDyzu0aQbequaf0syMtcPmFXrBqEQX/9GDxj1ehXOGGbmHLS+Z5Xhr8gF5QMF2OtVss4/qQP7OIjbhdYK/fuxpdJBf6+nI62IhrLQ6rMMM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM5PR03MB559118
X-purgate-ID: tlsNG-720697/1797278720-F05846C6-C8F2C29A/0/0
X-purgate-type: clean
X-purgate-size: 2822
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

YmFkX2lvYXBpY19yZWdpc3RlcigpIGFuZCBtcF9yZWdpc3Rlcl9sYXBpYygpIGNhbGwNCmlvX2Fw
aWNfcmVhZCgpIGFuZCBhcGljX3JlYWQoKSBmcm9tIGRlc2lnbmF0ZWQgaW5pdGlhbGl6ZXJzLg0K
Qm90aCB0b3VjaCBNTUlPLCBzbyB0aGUgY2FsbHMgYXJlIHBlcnNpc3RlbnQgc2lkZSBlZmZlY3Rz
DQppbnNpZGUgYW4gaW5pdGlhbGl6ZXIgbGlzdCwgd2hpY2ggTWlzcmEgQzoyMDEyIHJ1bGUgMTMu
MQ0KZm9yYmlkcy4gUmVhZCB0aGUgcmVnaXN0ZXJzIGZpcnN0LCB0aGVuIGZpbGwgdGhlIHN0cnVj
dHVyZXMuDQoNCk5vIGZ1bmN0aW9uYWwgY2hhbmdlLg0KDQpTaWduZWQtb2ZmLWJ5OiBEbXl0cm8g
UHJva29wY2h1ayA8ZG15dHJvX3Byb2tvcGNodWsxQGVwYW0uY29tPg0KLS0tDQogeGVuL2FyY2gv
eDg2L2lvX2FwaWMuYyB8IDEwICsrKysrKystLS0NCiB4ZW4vYXJjaC94ODYvbXBwYXJzZS5jIHwg
IDMgKystDQogMiBmaWxlcyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0p
DQoNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC94ODYvaW9fYXBpYy5jIGIveGVuL2FyY2gveDg2L2lv
X2FwaWMuYw0KaW5kZXggYjUxMTA4ZTJlZS4uNTE3ZTdmOGMxMiAxMDA2NDQNCi0tLSBhL3hlbi9h
cmNoL3g4Ni9pb19hcGljLmMNCisrKyBiL3hlbi9hcmNoL3g4Ni9pb19hcGljLmMNCkBAIC0yMzc5
LDkgKzIzNzksMTMgQEAgaW50ZWdlcl9wYXJhbSgibWF4X2dzaV9pcnFzIiwgbWF4X2dzaV9pcnFz
KTsNCiANCiBzdGF0aWMgX19pbml0IGJvb2wgYmFkX2lvYXBpY19yZWdpc3Rlcih1bnNpZ25lZCBp
bnQgaWR4KQ0KIHsNCi0gICAgdW5pb24gSU9fQVBJQ19yZWdfMDAgcmVnXzAwID0geyAucmF3ID0g
aW9fYXBpY19yZWFkKGlkeCwgMCkgfTsNCi0gICAgdW5pb24gSU9fQVBJQ19yZWdfMDEgcmVnXzAx
ID0geyAucmF3ID0gaW9fYXBpY19yZWFkKGlkeCwgMSkgfTsNCi0gICAgdW5pb24gSU9fQVBJQ19y
ZWdfMDIgcmVnXzAyID0geyAucmF3ID0gaW9fYXBpY19yZWFkKGlkeCwgMikgfTsNCisgICAgdW5p
b24gSU9fQVBJQ19yZWdfMDAgcmVnXzAwOw0KKyAgICB1bmlvbiBJT19BUElDX3JlZ18wMSByZWdf
MDE7DQorICAgIHVuaW9uIElPX0FQSUNfcmVnXzAyIHJlZ18wMjsNCisNCisgICAgcmVnXzAwLnJh
dyA9IGlvX2FwaWNfcmVhZChpZHgsIDApOw0KKyAgICByZWdfMDEucmF3ID0gaW9fYXBpY19yZWFk
KGlkeCwgMSk7DQorICAgIHJlZ18wMi5yYXcgPSBpb19hcGljX3JlYWQoaWR4LCAyKTsNCiANCiAg
ICAgaWYgKCByZWdfMDAucmF3ID09IC0xICYmIHJlZ18wMS5yYXcgPT0gLTEgJiYgcmVnXzAyLnJh
dyA9PSAtMSApDQogICAgIHsNCmRpZmYgLS1naXQgYS94ZW4vYXJjaC94ODYvbXBwYXJzZS5jIGIv
eGVuL2FyY2gveDg2L21wcGFyc2UuYw0KaW5kZXggM2NlYTUxOTE1Mi4uNGE1MzFiMmNmOSAxMDA2
NDQNCi0tLSBhL3hlbi9hcmNoL3g4Ni9tcHBhcnNlLmMNCisrKyBiL3hlbi9hcmNoL3g4Ni9tcHBh
cnNlLmMNCkBAIC04MDEsMTEgKzgwMSwxMiBAQCB2b2lkIF9faW5pdCBtcF9yZWdpc3Rlcl9sYXBp
Y19hZGRyZXNzICgNCiANCiBpbnQgbXBfcmVnaXN0ZXJfbGFwaWModTMyIGlkLCBib29sIGVuYWJs
ZWQsIGJvb2wgaG90cGx1ZykNCiB7DQorCXUzMiBhcGljdmVyID0gR0VUX0FQSUNfVkVSU0lPTihh
cGljX3JlYWQoQVBJQ19MVlIpKTsNCiAJc3RydWN0IG1wY19jb25maWdfcHJvY2Vzc29yIHByb2Nl
c3NvciA9IHsNCiAJCS5tcGNfdHlwZSA9IE1QX1BST0NFU1NPUiwNCiAJCS8qIE5vdGU6IFdlIGRv
bid0IGZpbGwgaW4gZmllbGRzIG5vdCBjb25zdW1lZCBhbnl3aGVyZS4gKi8NCiAJCS5tcGNfYXBp
Y2lkID0gaWQsDQotCQkubXBjX2FwaWN2ZXIgPSBHRVRfQVBJQ19WRVJTSU9OKGFwaWNfcmVhZChB
UElDX0xWUikpLA0KKwkJLm1wY19hcGljdmVyID0gYXBpY3ZlciwNCiAJCS5tcGNfY3B1ZmxhZyA9
IChlbmFibGVkID8gQ1BVX0VOQUJMRUQgOiAwKSB8DQogCQkJICAgICAgIChpZCA9PSBib290X2Nw
dV9waHlzaWNhbF9hcGljaWQgPw0KIAkJCQlDUFVfQk9PVFBST0NFU1NPUiA6IDApLA0KLS0gDQoy
LjQzLjANCg==

