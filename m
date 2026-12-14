Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAE7606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=ujHwkBb/
Received: from list by lists.xenproject.org with outflank-mailman.1530651.1713240 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI4-0001jO-27; Mon, 14 Dec 2026 20:04:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530651.1713240; Mon, 14 Dec 2026 20:04:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI3-0001jF-TZ; Mon, 14 Dec 2026 20:04:55 +0000
Received: by outflank-mailman (input) for mailman id 1530651;
 Mon, 14 Dec 2026 20:04:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI2-0001cm-CC
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI1-003m6S-PD
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:53 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bd6-2eae-0a2a0a5409dd-0a2a450982d2-10
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:53 +0100
Received: from [52.101.65.115]
 (helo=DU2PR03CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be5-be1a-0a2a45090019-346541733762-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:53 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by AS8PR03MB7509.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:50 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:50 +0000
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
 b=PaP7hj3pRrbuQ/T9WWh8f+kj3oBZ6qN/NE/H3jZBLrYYolq3Ea1gdfGwCZ3k4NV3vIZP2Uc6jSY/eKMW1fTVvYtTGBhCcaK8USIlOTSJKl1aBz/ZAbIXmIP+iZDgFaUQEbXtwuptFuGs9znr6BX64Zj2A3JsIjcL9FOCtvorSUs8yzTJclC64hKJguGis5iCvxR32kysqG8peN9Wwr9ZDY2ojmkGHwa0bBTBHV6U19bswnn8JMWp+5LFbbYMBHpBpG0Ry26RY/zDyebOOnfhSO3+AWr0Z9gi9Y/XFlP5IGPsE9lzym1A0b0JoBkG7iK7kanbYtVWROJczlV2pTyr+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T+WXIX7TyvPOzglyZry6Dgjcae1GRqG2m+KdTI+pa7o=;
 b=vMW2UuL8sfy8wM2QdE514H+9okXcsUp93cAeI8QmoEbDu0ht+UhDT9WdJ7ealnm0g4rHXB8xQSdkXzafUFW9pF0Gy3K2AE4Lxy0N2Hdm4sci0EfD5FL85+XFO4xtcaQHydDxDbuZNZDvKAu+3AIna+x3QvoTMVLQqYQsazOU/dmVOhzrEfyhCk71fR/M5rxsffVkuVsiLYW1d52dNSKiSIfTNWovPhsrGC6ceFEgJIZKnF5stb3riBvRJ/L5UHo+j54+ytXs/kYfuXHNG10xhK5qSIXAnuwtMcZ5POWo6M6gTk7w9oAUDFFeK93v8IhY98VSSFN9ONcalIySdJh2qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T+WXIX7TyvPOzglyZry6Dgjcae1GRqG2m+KdTI+pa7o=;
 b=ujHwkBb/7TTl8/2sDMVFEjKE8AUl9E1BfXBl9/FH4QYnP5rIEf1V8dqSiVqUvrTg/3lDihe94rqDsUTXcnC3njwSlYgz35HTjmG3xwH71gt6yrAjHtZC97x0AiOKTM6NXT67/PE8Mqu63R2Zx4Ie4ZSXtSz0X6OVJM+y7GZLKDA5ZF1S35H4vfT6FaiukqFD8P6Gc85pH8IxvljvZoiHPlvrlaFyon7sOcsv+jJcrnOFIImWA3VB/Nf//paBshSlFEZYobUB1/KQ2uFo8bB2v5MazGwejNOHKJ/PqCJLz4zPeAhsxblaKsMw3/A+0MDZsxfCdWl1PUB84dgGvX2uYg==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>
Subject: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
Thread-Topic: [PATCH 01/21] automation: use the ECLAIR version 3.15.0
Thread-Index: AQHdjAZgVabHOfcjr0aNA7hl5T1LWA==
Date: Mon, 14 Dec 2026 20:04:50 +0000
Message-ID:
 <8e777e0a47de1b98e7e6ac3f9373174d2bab81c2.1797276215.git.dmytro_prokopchuk1@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
In-Reply-To: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|AS8PR03MB7509:EE_
x-ms-publictraffictype: Email
client-request-id: d0eef7bd-87ce-4947-92a9-8393198ced62
request-id: 761f690b-bb29-464f-2e52-08df5a1d82a9
x-ms-office365-filtering-correlation-id: 761f690b-bb29-464f-2e52-08df5a1d82a9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|42112799006|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261022115727099003|261026140227099003|261021121427099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info:
 pB662ISape8eETLyQcJwTw/n5plZ6+F5VSJSzeeISkPlyjo6zH9mlUqsfQW/Sum7n4OgzXYfwQ4aELmszjsJ/DLUb0xnaauWgxT2YoO+pDPXkuoP9fbGoeBG/Aoj2CVpqfNX+xfES5I6IytfuHvO0ZmCbKfQ1wilCm4SKbv2VzT7snZvpCJptXRSe5MyJcO8krzqrXVqo9hJaQ/OsTtiIXAlo5IqK510i60P4belIpMi+0BxFdOh5vQGybU8zPn5rXhHdfySqKzMjeiot6A4Y71y5cmxWPSOyfrRptV9yJzbxDCP04Wti/jC1GxwBOtHhft84FktT2ZMqQ/n819nMPcjXzZnfXL/NBcCerTnEDjpHiOIFKJAKfLktDaVD+T65q9blC3TeSjq4iy8AH2RwGaR7kuJItWwkvKFP+jRCehJRyTgvY4yIRDW2QwUc/bcaZxNb5HKvAy5Jw8JnjK1AdHOakXhUTur5uvHNBRdyDWguctGmSx9pkpbQiWqtPWQcDiNjYtWQVmzy1m4pq5l6aWOcmyLQeBm79p4wbkLwSnadBqCIbbE75NQA8SuSmHLbzKHgrpEFZtivmnJz1kG+4Y9dTJcHDjRukZDn1vezz1cmj3EKIHQT5Z+4lhZMJWxmytNEkN0Bj5NlLNVlxC+PezbvkKJKYgPjtlx6YZFNVx8o90Ll967fzVWhLWYgd3TY3piOuG/Ew9R9RcIrEkufH/GFiKskeLR6M+fHVVGNqI=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(42112799006)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?REtObTVWRS9iN01xbWs0K0U5UzhBcmQ0V2JCbndKbndOTUhVQlZTd2lhelV0?=
 =?utf-8?B?MjBheGNlSlZ5eGVGeGpaU0MwaURFdVNkbzRIbnlJRXRlVGJVOExVZERPcFF1?=
 =?utf-8?B?SnYzaXpnL1NPZ1VwSldUOSt0alZRSGJ1Mm9tS3JqRTFGamFZMjZVRjdMQWdp?=
 =?utf-8?B?bXNaeFVqSnJ2b3RiaGpsK0drR0tNSzNRY0FxS21zeFFFbnVVTDRvZWF0VVhz?=
 =?utf-8?B?L2RZUFNjLzJEVGNIY1pLaEZZMHV0NSswTDJETCtjV2ZRaVpXWWh6L1hSQWlI?=
 =?utf-8?B?OURMa3J3djNEdWhuN0dTT2NubHpyd05CRDFjaldCTUsvR2YxeVNDUndkeVFa?=
 =?utf-8?B?clo0YzZSR3Z3a1NSTmVkSDNQcVViS1FrWG1xeHluSE1icnBUT2JCQWt1YUV2?=
 =?utf-8?B?TWxHMldoRFFwS1NEM21pRmIrdlFocHY2a1JmZEJIWUtpNDNoRDE5ZjEvMXYx?=
 =?utf-8?B?cFZVOTJ0d0d1enorVHFCdUxYTGMyS0wrVW5BbDVyOWlCTFQvbGlGYTFDSlFS?=
 =?utf-8?B?cWh6M25od21Zc29wall5UzV0MS9XSk5jY1JZSVZFTi8wL1FXUTBadjFMYWRQ?=
 =?utf-8?B?K29JREExNy9iRkJMeXhLTldENmEzZ016SEYvTFFlWkRnMVdqZ3ArUzFMeENU?=
 =?utf-8?B?RWNoZ3JveXUrNlF6cTA4L2FZNk93TUhNOEZUSDQxVUdlMDdMci9lM1NDMFlG?=
 =?utf-8?B?OTJ5ZG9BamhYdExrUmYrZnVYR3djQjZDZVlPaUR2S0N1R0ZzeXdMZjFWM3lm?=
 =?utf-8?B?QnRwRGR1aUtSa2pDQnpDdmtsMGVYbG9NTERXTVNzdGJZMmRKVm5WOUtBNGN5?=
 =?utf-8?B?YzF4UjZoTDlBZENwV2owWkVEbGd4ZitJbXkwLzdobXlTRGJ5VmRSSm1XUldU?=
 =?utf-8?B?WEkrMTlWN1k0SVBXRXlVOFJTY1dXWGlhZFladERPVThjZzIwRkZDaloyWGRR?=
 =?utf-8?B?L0IyU04xRDRrbTBOQ2p3bjJneFI0anBIaXVKdGhyMm9CZmZuUXJVbS9yZk5G?=
 =?utf-8?B?VjBQbVd2dHg4RTc3djBMTGh6WE5PS3ZqcVlPWXZ6ckxmSjdwNWYvc09WQVhX?=
 =?utf-8?B?VFJPZHA5NGFmNG9HWEtlN3hpMGdDdnQ4anpTZk51S1BMYXduZEsyT08ydlZW?=
 =?utf-8?B?R2huTys3VnhMVDlnNkltTTA5bk1Mb0Zwb1NvbXUybGlqOW1TMmJnNHpOSmZO?=
 =?utf-8?B?cUNsQ0dvMzRvTkNwdmZKZHg1ZFArc1loNzZJR3pKNnZXVWFTWXp2eHRBajJz?=
 =?utf-8?B?anlyMVgyRkZZaDlBem1hN0ZyaEwzSWlkTmZTdXhSanZNclhtNTNLU3Y0TVoz?=
 =?utf-8?B?bnRNTlVtOStJbTZraExvQy9ncEJJMWFDQlJqV0haeXMxMzdlT3RxSHU0YklX?=
 =?utf-8?B?YVlKQ2lEOFlQQlRLT2I3RjQrVTRIZFIwRlNpQ3VmR0FrYmIvMTRLLzhFWGhq?=
 =?utf-8?B?WGFzamNzejh1bWhGYnhWRHRLUzVhRGhWdE5UOU5rYi9odFJMQWhvYnR5UWtD?=
 =?utf-8?B?TEpvVDZIK04veVcvUytVQVh5KzJiUHA4RCtsUGliNDBLOFRrUXFaNjZCRUMv?=
 =?utf-8?B?Y2pxNXIxOTdCdG1jVnF3QzRwWnNOdExqNFdNVWdhVWJ6U29DUmRlb0tNZS9r?=
 =?utf-8?B?MW9IbGpZaDUzUldEVDJjUHRURmZzRVIxZ2JVL2VWVGY3WC9lQVYrSEIzYUxJ?=
 =?utf-8?B?Qys2cy9wdnVXUU4xRGJTQTB2N1BRVFRxMHFzby90bEY0UmcvdFVrU1ViN0ND?=
 =?utf-8?B?eVd4TklMMVB4QUFHaXBpYWFBQVg4dHlDbHM0aFRhQWphdkE0NTNoMmpiakZu?=
 =?utf-8?B?Rm9zNUxOSForRngvVjZlME5EL2NncDN1bTB3U3dNSnRiWWFyRTkxb1pMbWxa?=
 =?utf-8?B?QWgxcVpVcjRxWDVIOVFZSVBNNEw2ZGkrUG8rNzlrZjJxTVJhd1lpZlBRMFBl?=
 =?utf-8?B?aENuMmVFZU5WTVYvT3Fld3JaU1BRbG1xYlZnSEtESW5YQk5Yc2s4SkxzZmpy?=
 =?utf-8?B?aDUxUVlUUEVodzRJc1FYQ05BOU9hWHZFMzZiSzVSQXVPRVloSThwMXEyN1lD?=
 =?utf-8?B?cnNyKzhMQ3RqblJiaTFManRITDFrRXU3dFdaWEx3UVc1akY1K3N2UlJHaEN2?=
 =?utf-8?B?RnhIMUtPSk5YQm1hcGJSYS9Qc1J2dnUvRGxWZ2VUamhjSmZrbXQ5NVBvbnJ3?=
 =?utf-8?B?QzVHcVJkbEhYNjk3S3VUa012bHRneUk3SVcyUGl3NzYwKzJiSFJhaGdVZkhH?=
 =?utf-8?B?T0Z6bFh4UExzK2F4MFNWSE9uV2F5VHVsVlBHMXg1TWVwTUxnVDNrV1pTN1k4?=
 =?utf-8?B?V21IR1FCMkVVUmpIZDR4T0hUbkxKOTNWeEhCS3Vtd2pDdVY3d1ZMNlRHTmlN?=
 =?utf-8?Q?NdHSh5/1vAvhTeeg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 761f690b-bb29-464f-2e52-08df5a1d82a9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:50.2123
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7N/2ziBO/cg2OfMqKv8rj72M0a+c8HRtPqAifL8l9gr/HDSOwAINU8AMw0p0ozL2UjevgtLRDBcCCcPY/3SHuwU87LmVtx/SAYcQCjrHS6M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR03MB7509
X-purgate-ID: tlsNG-bad1c0/1797278693-FD26A034-1B97A1FE/0/0
X-purgate-type: clean
X-purgate-size: 818
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UnVuIHRoZSBhbmFseXNpcyBqb2JzIGluIHRoZSBlY2xhaXI6My4xNS4wIGNvbnRhaW5lciB3aGlj
aA0KaGFzIGluc3RhbGxlZCB0aGUgRUNMQUlSIHZlcnNpb24gMy4xNS4wLg0KDQpTaWduZWQtb2Zm
LWJ5OiBEbXl0cm8gUHJva29wY2h1ayA8ZG15dHJvX3Byb2tvcGNodWsxQGVwYW0uY29tPg0KLS0t
DQogYXV0b21hdGlvbi9naXRsYWItY2kvYW5hbHl6ZS55YW1sIHwgMSArDQogMSBmaWxlIGNoYW5n
ZWQsIDEgaW5zZXJ0aW9uKCspDQoNCmRpZmYgLS1naXQgYS9hdXRvbWF0aW9uL2dpdGxhYi1jaS9h
bmFseXplLnlhbWwgYi9hdXRvbWF0aW9uL2dpdGxhYi1jaS9hbmFseXplLnlhbWwNCmluZGV4IDJm
NzgyYzM4YzguLjcyYmEzZGJlNGYgMTAwNjQ0DQotLS0gYS9hdXRvbWF0aW9uL2dpdGxhYi1jaS9h
bmFseXplLnlhbWwNCisrKyBiL2F1dG9tYXRpb24vZ2l0bGFiLWNpL2FuYWx5emUueWFtbA0KQEAg
LTEsNSArMSw2IEBADQogLmVjbGFpci1hbmFseXNpczoNCiAgIHN0YWdlOiBhbmFseXplDQorICBp
bWFnZTogZWNsYWlyOjMuMTUuMA0KICAgdGFnczoNCiAgICAgLSBlY2xhaXItYW5hbHlzaXMNCiAg
IHZhcmlhYmxlczoNCi0tIA0KMi40My4wDQo=

