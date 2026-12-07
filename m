Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D1DF606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 11:12:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=cAU+uuhL
Received: from list by lists.xenproject.org with outflank-mailman.1517217.1706004 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWdw-0005mT-My; Mon, 07 Dec 2026 11:12:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517217.1706004; Mon, 07 Dec 2026 11:12:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaWdw-0005mL-Jj; Mon, 07 Dec 2026 11:12:28 +0000
Received: by outflank-mailman (input) for mailman id 1517217;
 Mon, 07 Dec 2026 11:12:27 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Mykola_Kvach@epam.com>) id 1xaWdu-0005NP-RL
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 11:12:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaWdu-00FNVc-7p
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:12:26 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b16948a-e002-0a2a0a5209dd-0a2a450cbeea-38
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:26 +0100
Received: from [52.101.83.114]
 (helo=GVXPR05CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Mykola_Kvach@epam.com>)
 id 6b169499-f479-0a2a450c0019-34655372788f-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 12:12:26 +0100
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 (2603:10a6:10:430::13) by PAWPR03MB10134.eurprd03.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 11:12:21 +0000
Received: from DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28]) by DB3PR0302MB9208.eurprd03.prod.outlook.com
 ([fe80::f257:38e:c0af:df28%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 11:12:21 +0000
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
 b=PSs5SkYNH6+DFcF2QMOljmSY3fudFTJzMWNChXkYa7eBM+xytqNL/aexyE38a+reUSOEioa/E9/dg3EYOcuH3btERVIH6jNQhQ3ipslyNpPPuXk7SB9RvrWc9W7nFwW2RS21LrkGw+w/IQ5Bd0UJaT3y9UEl9ZXMnexkKsmf8OFAGVQrWXRB7BmF9kALDW+3Vqj+rkBqE7ZsrnUAivDUAJC1YFC0CCaXymbiZH3MS7rUizgLY13jl8vyfSqnijViXp/WQwG+VCV18KdVQagZo4czmjfk9uPUQ5fj2oXGe9lJu+cfjNLimnbFXDZR2jhUaXAanIHp06ggKiqM01JVnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9eAkB33LYudxm4kECdvb2pY851zn6PBIUhn3rxXi/yk=;
 b=C0erbTbtPdp+9L6UiwLNUEjWCaVpiaQ7624YvqsSuVhKqG+XKIgeY0t2NYC4jZ2gGmSnmTZn/9Ll9OGt8tjsGyIy3MxsBp7DtxcX95iiTs04FeG3DbocQ4Uu9ecW8qE+Ag7xN35gJ4aZviz+0t6nrgQK8HpYU6mCMuHol4lSQauJ7TwWNGNOFaimcxUG5KoW8NR36taUNoFih6GQlER1YR7SPwckAYuXlRuhbr+EtkGSyCkPUha5K25R89ftwjl1K7G2OTHiEhdHL6ufF0b1bOltD/FfEvMKIR02deqFgv7KYjp/pLOKA1RA2/7kOeUZ1c8hp5W+Ft4m+T0JvByD7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9eAkB33LYudxm4kECdvb2pY851zn6PBIUhn3rxXi/yk=;
 b=cAU+uuhLlr9ogcFQ62omcE+BbNSO1rlz2G3oEHtPBp/ab8gBuQjtMvJIdWi7qxB1QIJmtcIRhA7fpUUtOKWZ6rVVeS0ybmKwzEcyk+riSI9gYAX0kD7DBRAA7n8z3QWuUc0FbmtJWdyaoYMQ6y8XnO5Zd+kydWOk2qQErYdUIw/AskBXFeTh6nYgH/zFrRY4R2lqKe4YkgtEyGWe37SKU5FfrWqA/g+90PqKav2nQmjjWHtdsKw8QGYcUlT7GkXJZYNSOR7YOkozz8nfLjdrTRd3j2NucN/gRhmYn/bN9n0fn+uEKYll746XozGBySdoxEjLz694BYh9f/F68fuiBA==
From: Mykola Kvach <Mykola_Kvach@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Mykola Kvach <Mykola_Kvach@epam.com>, Stefano Stabellini
	<sstabellini@kernel.org>, Julien Grall <julien@xen.org>, Bertrand Marquis
	<bertrand.marquis@arm.com>, "michal.orzel | Guest" <michal.orzel@amd.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, Julien Grall
	<jgrall@amazon.com>, Luca Fancellu <luca.fancellu@arm.com>
Subject: [PATCH v15 01/15] xen/arm: Add suspend and resume timer helpers
Thread-Topic: [PATCH v15 01/15] xen/arm: Add suspend and resume timer helpers
Thread-Index: AQHdhjvTTF5CvKK5ykGgN1bL/mtliQ==
Date: Mon, 7 Dec 2026 11:12:20 +0000
Message-ID: <20261207111141.115311-2-mykola_kvach@epam.com>
References: <20261207111141.115311-1-mykola_kvach@epam.com>
In-Reply-To: <20261207111141.115311-1-mykola_kvach@epam.com>
Accept-Language: en-US, uk-UA
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: DB3PR0302MB9208:EE_|PAWPR03MB10134:EE_
x-ms-publictraffictype: Email
client-request-id: e0317d4d-9086-4364-890a-6a79a0b07436
request-id: 29b6cdc7-8507-4c5d-32b0-08df5452f6a4
x-ms-office365-filtering-correlation-id: 29b6cdc7-8507-4c5d-32b0-08df5452f6a4
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|6133799003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info:
 eyVoK4H6HocjYG+a4wI03bqotIFbuKu3g3zUaqO103H92ot0LI6DLsUv6upIWsNoHUVRUTWk+agN6H2e5XPO6YyfsKflPrdTr/KV3obQgvtvJUaydAe1D4z99blc2xib1y/oeLydaNCU6ORMju0IzcwpVlpEAWfRFFUNDUOUYnoT3p6eDH18HlrHASG6nqrqa7Dkf4S6cIcnYEYfWGq6ftsbF+JnOWpeutz1OffQ8FaagG9/qvc4KKXO6XWOWwgTfCKPnQ/7a0jBQA48WIqTbP6gyQGnvL/2bTr2SUl9vTTGJKjEtIuWwtjnkXww49UeF6QSnmHP75KfokSQM3P8fUFvANecqV7DGncWuPei0LhDmzyxQqJxDp+HiXKyWMNQ7Qt5nevUVvL7Y64lfEQ/l/nriy/XyqkHg7fzLPS7OnjPAGpOzjgIDtnG8WBmdPijCBZ+gOQLh409qLXyIYk3Pup3Yj9sic5Rsa0zgFbusxaFAVvWjwV9G2neJb4Wdnqts2InNMLX15WTiWHgUSijd7Swla9khRTkeNf/Jg7aaEEtFPSm+ulJrCI5cAJqzhxoJ69sLLvyEjw+dFOfL/L+N3hQ8IyYsn67o00zNllHKDOFbs6K3jA3+NMD4i68pK8qKWeC5w6Mr6OmA6XaocGsxU4Vz9apFS0OJJd5h0K0QGYjC2dykHH4WiF7LNUyK/HqY/ftk01eNfx71kIQ7zn3GuUX27luZENf/Dh7Lm0aCl4=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(6133799003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SmJwQWJRUUFMWml1VERWdmZmWU5PTWhDdTlZQkRMa1o5bm1hRkFRWVY3NmRl?=
 =?utf-8?B?cVVHNk9OZzhheEpIOGtodHo5di9xMStSSFJ4SFkxNVhlWUJoakc3elV0b2lx?=
 =?utf-8?B?cXc1aENqMWkyZVRSR3VqMjZWd2JNbGdiT3V5eDlVK0pCbnNrQW5jYXVTZHFh?=
 =?utf-8?B?NVg0NXZyVkJYQWY1NWRDbGV6bGhaVmdBekFiSnQrSCtZWWVRM0FaaWFRV2Qy?=
 =?utf-8?B?WXJZY2RyR2FsUzBUK0pXb3l1OCthSk1jdUFKTzZwSmFxeTNteXR6d0xwdkw5?=
 =?utf-8?B?NzhaOFZyMzcyU1ZYQUVXa0M2RDQyY2tWckY1blZ5eUtkSWpGeVpCYXBJRExO?=
 =?utf-8?B?amYrYjQ3QTRzemNXei9xa2hiWnFrdm51REx4b2hPTHpObHFvYWhRSXZqeDVs?=
 =?utf-8?B?citGdnpDZnRYS0FoSU8zSVJrTzZmTGc4MmFSUk80N2lLMWJOT1VpMHJKZC9n?=
 =?utf-8?B?TDdqcGUvN2FvU1k5elBQUUtJRXVZaVRCN2t2QkV5dEJobkFsYStaR0UwWDNS?=
 =?utf-8?B?dElOa2w3M3pZU1NxV29wb2pjdWxGR2NhSXZxTmg3OEJKczBXdUNrbGFXNzR3?=
 =?utf-8?B?a004STZDWW82RC9YNnRucnBhTzhnWVZRdzZBUTdqRGxWQ01oNHJYZkNEQ254?=
 =?utf-8?B?OThvS3FDL3BYQi9KRmVocWw2LzA4QS9OUzJCak9mSk4rbHNFSUxqMkxma1hs?=
 =?utf-8?B?M0hiVUZ2QW5vN1VkZkhGa1VQVlJ3b0tQT0x4eTBvdEQwRENTdzVOSmd4YmRD?=
 =?utf-8?B?UWlrZ1hqQjE4TVNDYmovV2FwQnFFYmZ0NU9iMUFJbnhJeGxlR0Jrck8zTVZH?=
 =?utf-8?B?cENGVEZLdFVYTFhyb09Db0V4ejFxaHpLOWRHSmU4Z3hBQWg0T2lwR0hGY2lH?=
 =?utf-8?B?Um5BVUowMStVMk9wMHRXODRZK2h0czgzclUxc2txcWE5Sm5uUmVBZit6K2VU?=
 =?utf-8?B?S2NJMzkzSFFwSFhpcFlJTkw0MmxnWGRONHJja0lkYkNBbXFianhORndPd0ty?=
 =?utf-8?B?Zy82MTMxRlNEd2NGUDdQd2xyV213VGlyb0RqdUNxYUVBNFdPZ2xDRUU5Qy85?=
 =?utf-8?B?YW5ncFpmVW8vdzRjbVM3a1Axd0xnOWFOY2E1NSs5cFN5ZUljRS9aWVVoRHBw?=
 =?utf-8?B?MUd1Q2dORjVZS1c4dFVKU05xRzJ4a0pjb3p3OEZETml6V1BrYWFlejJucXJR?=
 =?utf-8?B?YXgyMEdESlVuSkJobTNkMzZabk1RU3lpVzVYZ3dieHlpVGxvOHRKNEVsSEpT?=
 =?utf-8?B?MDJOb1pHY3pELytBTTNFcDFnRG91WUhpRVoyaTBRd08yMDliVEdvRnNNWk16?=
 =?utf-8?B?Sk4vK1NGT1JEU2xrU1RNTFdOai82ZzVvdGk4SWk4d1cxczhZZWZYb0pNYUhh?=
 =?utf-8?B?UEd5V21PRExqS3FkVFhHWnJhTlRVQkxDb1NJaWtFSXNydlZyZE9HbGlFM0tm?=
 =?utf-8?B?ZWhXL2tDajlSY3B0WE5hcXpicmVMTDJ5dFIyOEt6aFMvV3dtenJPTmNHZDhF?=
 =?utf-8?B?b3ZuOXh3Y09nZytGRTA3eWFNVFJ0MlNCYUhZOFJieFZodVF0UWdHWGNzM0VX?=
 =?utf-8?B?NkhzZWVKRjVBV3p1MUNjT0h1OEU4cjV3TUNpUUw2QW84QkdQVjlpeERzS0wv?=
 =?utf-8?B?cS84S2RNTmlNS3FCQVY5cHQ5aVZmYTMrQmZFV01uamNaT0pOOW85enh0Vjcv?=
 =?utf-8?B?ekJkVHZnNFVseTJmUEpQQUhEU1JyeFlhMm9TeGFZcFltbDJJUzd1SjVJRjhG?=
 =?utf-8?B?dzhEeFhqRzBHTDl0V3RwRzV3c3huN0Y0YkpESGNtU0pkWjI0TjFoV1dvUGVH?=
 =?utf-8?B?QWZLVDFQdUNFYVpkNjUwRVdNRzJMMVVXWVFNcmdrcjNPYjhNeXVOK2hyeGFw?=
 =?utf-8?B?QzkxTUd5bFN6Zzk5cm1hQXYrMmp6SlJkWWlCRUlzUVorajFsTkZSRzhXdHhK?=
 =?utf-8?B?YVVPZHJiY2NWVEhjeWpqZThEZkhRRm5tZFRKcytHL2ZYZTJIdDM5NzRPL1Bh?=
 =?utf-8?B?azJMUG85WWdTcUkvRzhzMkJrdmpoRjlDZzFESGQxbkJ0RnhrdGR3WmNSUFJP?=
 =?utf-8?B?R2VGNU1JdS9KdHZheWxJa3ArK0s0Ryt5WE00dy9mWVBNZDJ5UkRKc2pINmY4?=
 =?utf-8?B?NHNEZno4d3lOTEhmbzlGMG5ENHc0dXZiZVpzWS8reDVRZzFZa1V3MHMyNitN?=
 =?utf-8?B?ZXBXTXNDVDZFYXVTT2JtYWhvRmU1QUR2UnM0N3pzRWs5aE13RkZGMHMrdllF?=
 =?utf-8?B?aEJqcGJBRGUrV2lKc1VKbWF0ODF0SjdKSW43NWxrOWl1TmswS3BNS0Y2WnVR?=
 =?utf-8?Q?5KI1ND62i8vwyVFn9D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DB3PR0302MB9208.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 29b6cdc7-8507-4c5d-32b0-08df5452f6a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 11:12:20.7766
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DRioQMV9iqyLOWb75M14H4cODzmwMjhEN3ncZ1J5mWiETFpNS0fu9MnrpsS5nH6Tzxzt54Wj++fCGzbFr7KxqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR03MB10134
X-purgate-ID: tlsNG-d25034/1796641946-010C9A5B-F4132340/0/0
X-purgate-type: clean
X-purgate-size: 6930
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RnJvbTogTWlyZWxhIFNpbW9ub3ZpYyA8bWlyZWxhLnNpbW9ub3ZpY0BhZ2dpb3MuY29tPg0KDQpU
aW1lciBpbnRlcnJ1cHRzIG11c3QgYmUgZGlzYWJsZWQgd2hpbGUgdGhlIHN5c3RlbSBpcyBzdXNw
ZW5kZWQgdG8gcHJldmVudA0Kc3B1cmlvdXMgd2FrZS11cHMuIFN1c3BlbmRpbmcgdGltZXJzIGlu
IFhlbiBjb25zaXN0cyBvZiBkaXNhYmxpbmcgdGhlDQpwaHlzaWNhbCB0aW1lciBhbmQgdGhlIGh5
cGVydmlzb3IgdGltZXIgb24gdGhlIGN1cnJlbnQgQ1BVLiBUaGUgdmlydHVhbA0KdGltZXIgZG9l
cyBub3QgbmVlZCBleHBsaWNpdCBoYW5kbGluZyBoZXJlLCBhcyBpdCBpcyBhbHJlYWR5IGRpc2Fi
bGVkIG9uDQp2Q1BVIGNvbnRleHQgc3dpdGNoIGFuZCBpdHMgc3RhdGUgaXMgcmVzdG9yZWQgcGVy
LXZDUFUgb24gdGhlIG5leHQgY29udGV4dA0KcmVzdG9yZS4NCg0KUmVzdW1pbmcgY29uc2lzdHMg
b2YgcmFpc2luZyBUSU1FUl9TT0ZUSVJRLCB3aGljaCBwcm9tcHRzIHRoZSBnZW5lcmljDQp0aW1l
ciBjb2RlIHRvIHJlcHJvZ3JhbSB0aGUgaHlwZXJ2aXNvciB0aW1lciB3aXRoIHRoZSBjb3JyZWN0
IHRpbWVvdXQuDQoNClhlbiBkb2VzIG5vdCB1c2Ugb3IgZXhwb3NlIHRoZSBwaHlzaWNhbCB0aW1l
ciwgc28gaXQgcmVtYWlucyBkaXNhYmxlZA0KYWNyb3NzIHN1c3BlbmQvcmVzdW1lLg0KDQpJbnRy
b2R1Y2UgYSBuZXcgaGVscGVyLCBkaXNhYmxlX3BoeXNfaHlwX3RpbWVycygpLCB0byBlbmNhcHN1
bGF0ZSBkaXNhYmxpbmcNCm9mIHRoZSBwaHlzaWNhbCBhbmQgaHlwZXJ2aXNvciB0aW1lcnMuDQoN
ClNpZ25lZC1vZmYtYnk6IE1pcmVsYSBTaW1vbm92aWMgPG1pcmVsYS5zaW1vbm92aWNAYWdnaW9z
LmNvbT4NClNpZ25lZC1vZmYtYnk6IFNhZWVkIE5vd3NoYWRpIDxzYWVlZC5ub3dzaGFkaUB4aWxp
bnguY29tPg0KU2lnbmVkLW9mZi1ieTogTXlrb2xhIEt2YWNoIDxteWtvbGFfa3ZhY2hAZXBhbS5j
b20+DQpBY2tlZC1ieTogSnVsaWVuIEdyYWxsIDxqZ3JhbGxAYW1hem9uLmNvbT4NClJldmlld2Vk
LWJ5OiBMdWNhIEZhbmNlbGx1IDxsdWNhLmZhbmNlbGx1QGFybS5jb20+DQotLS0NCkNoYW5nZXMg
aW4gVjc6DQogIC0gRHJvcHBlZCBFTDEvRUwyIHdvcmRpbmc7IHVzZSAicGh5c2ljYWwgdGltZXIi
IGFuZCAiaHlwZXJ2aXNvciB0aW1lciINCiAgLSBSZW5hbWVkIGhlbHBlciB0byBkaXNhYmxlX3Bo
eXNfaHlwX3RpbWVycygpIHRvIHJlZmxlY3QgaXRzIGFjdHVhbCBzY29wZQ0KICAtIENsYXJpZmll
ZCB2aXJ0dWFsIHRpbWVyIGhhbmRsaW5nIChkaXNhYmxlZCBvbiB2Q1BVIHN3aXRjaC1vdXQsIHJl
c3RvcmVkDQogICAgb24gY29udGV4dCByZXN0b3JlKSBhbmQgYWRkZWQgY29tbWVudHMgaW4gc3Vz
cGVuZC9yZXN1bWUgcGF0aHMNCiAgLSBBZGRlZCByZXN1bWUgY29tbWVudCBleHBsYWluaW5nIHdo
aWNoIHRpbWVycyBhcmUgcmVzdG9yZWQgYnkNCiAgICBUSU1FUl9TT0ZUSVJRDQotLS0NCiB4ZW4v
YXJjaC9hcm0vaW5jbHVkZS9hc20vdGltZS5oIHwgIDUgKysrKw0KIHhlbi9hcmNoL2FybS90aW1l
LmMgICAgICAgICAgICAgfCA0NCArKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0NCiAy
IGZpbGVzIGNoYW5nZWQsIDQzIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pDQoNCmRpZmYg
LS1naXQgYS94ZW4vYXJjaC9hcm0vaW5jbHVkZS9hc20vdGltZS5oIGIveGVuL2FyY2gvYXJtL2lu
Y2x1ZGUvYXNtL3RpbWUuaA0KaW5kZXggZmQ3OWRkMzFlYi4uN2ZmYTBiNWFjOSAxMDA2NDQNCi0t
LSBhL3hlbi9hcmNoL2FybS9pbmNsdWRlL2FzbS90aW1lLmgNCisrKyBiL3hlbi9hcmNoL2FybS9p
bmNsdWRlL2FzbS90aW1lLmgNCkBAIC0xMDYsNiArMTA2LDExIEBAIHZvaWQgcHJlaW5pdF94ZW5f
dGltZSh2b2lkKTsNCiANCiB2b2lkIGZvcmNlX3VwZGF0ZV92Y3B1X3N5c3RlbV90aW1lKHN0cnVj
dCB2Y3B1ICp2KTsNCiANCisjaWZkZWYgQ09ORklHX1NZU1RFTV9TVVNQRU5EDQordm9pZCB0aW1l
X3N1c3BlbmQodm9pZCk7DQordm9pZCB0aW1lX3Jlc3VtZSh2b2lkKTsNCisjZW5kaWYgLyogQ09O
RklHX1NZU1RFTV9TVVNQRU5EICovDQorDQogI2VuZGlmIC8qIF9fQVJNX1RJTUVfSF9fICovDQog
LyoNCiAgKiBMb2NhbCB2YXJpYWJsZXM6DQpkaWZmIC0tZ2l0IGEveGVuL2FyY2gvYXJtL3RpbWUu
YyBiL3hlbi9hcmNoL2FybS90aW1lLmMNCmluZGV4IDI5NWFmYTY4NWEuLmVkZDQxYjZlMzEgMTAw
NjQ0DQotLS0gYS94ZW4vYXJjaC9hcm0vdGltZS5jDQorKysgYi94ZW4vYXJjaC9hcm0vdGltZS5j
DQpAQCAtMzExLDYgKzMxMSwxNCBAQCBzdGF0aWMgdm9pZCBjaGVja190aW1lcl9pcnFfY2ZnKHVu
c2lnbmVkIGludCBpcnEsIGNvbnN0IGNoYXIgKndoaWNoKQ0KIHN0YXRpYyBERUZJTkVfUEVSX0NQ
VV9SRUFEX01PU1RMWShzdHJ1Y3QgaXJxYWN0aW9uLCBpcnFfaHlwKTsNCiBzdGF0aWMgREVGSU5F
X1BFUl9DUFVfUkVBRF9NT1NUTFkoc3RydWN0IGlycWFjdGlvbiwgaXJxX3ZpcnQpOw0KIA0KKy8q
IERpc2FibGUgcGh5c2ljYWwgYW5kIGh5cGVydmlzb3IgdGltZXJzIG9uIHRoZSBjdXJyZW50IENQ
VSAqLw0KK3N0YXRpYyBpbmxpbmUgdm9pZCBkaXNhYmxlX3BoeXNfaHlwX3RpbWVycyh2b2lkKQ0K
K3sNCisgICAgV1JJVEVfU1lTUkVHKDAsIENOVFBfQ1RMX0VMMCk7ICAgIC8qIFBoeXNpY2FsIHRp
bWVyIGRpc2FibGVkICovDQorICAgIFdSSVRFX1NZU1JFRygwLCBDTlRIUF9DVExfRUwyKTsgICAv
KiBIeXBlcnZpc29yJ3MgdGltZXIgZGlzYWJsZWQgKi8NCisgICAgaXNiKCk7DQorfQ0KKw0KIC8q
IFNldCB1cCB0aGUgdGltZXIgaW50ZXJydXB0IG9uIHRoaXMgQ1BVICovDQogdm9pZCBpbml0X3Rp
bWVyX2ludGVycnVwdCh2b2lkKQ0KIHsNCkBAIC0zMjEsOSArMzI5LDcgQEAgdm9pZCBpbml0X3Rp
bWVyX2ludGVycnVwdCh2b2lkKQ0KICAgICBXUklURV9TWVNSRUc2NCgwLCBDTlRWT0ZGX0VMMik7
ICAgICAvKiBObyBWTS1zcGVjaWZpYyBvZmZzZXQgKi8NCiAgICAgLyogRG8gbm90IGxldCB0aGUg
Vk1zIHByb2dyYW0gdGhlIHBoeXNpY2FsIHRpbWVyLCBvbmx5IHJlYWQgdGhlIHBoeXNpY2FsIGNv
dW50ZXIgKi8NCiAgICAgV1JJVEVfU1lTUkVHKENOVEhDVExfRUwyX0VMMVBDVEVOLCBDTlRIQ1RM
X0VMMik7DQotICAgIFdSSVRFX1NZU1JFRygwLCBDTlRQX0NUTF9FTDApOyAgICAvKiBQaHlzaWNh
bCB0aW1lciBkaXNhYmxlZCAqLw0KLSAgICBXUklURV9TWVNSRUcoMCwgQ05USFBfQ1RMX0VMMik7
ICAgLyogSHlwZXJ2aXNvcidzIHRpbWVyIGRpc2FibGVkICovDQotICAgIGlzYigpOw0KKyAgICBk
aXNhYmxlX3BoeXNfaHlwX3RpbWVycygpOw0KIA0KICAgICBoeXBfYWN0aW9uLT5uYW1lID0gImh5
cHRpbWVyIjsNCiAgICAgaHlwX2FjdGlvbi0+aGFuZGxlciA9IGh0aW1lcl9pbnRlcnJ1cHQ7DQpA
QCAtMzQ4LDkgKzM1NCw3IEBAIHZvaWQgaW5pdF90aW1lcl9pbnRlcnJ1cHQodm9pZCkNCiAgKi8N
CiBzdGF0aWMgdm9pZCBkZWluaXRfdGltZXJfaW50ZXJydXB0KHZvaWQpDQogew0KLSAgICBXUklU
RV9TWVNSRUcoMCwgQ05UUF9DVExfRUwwKTsgICAgLyogRGlzYWJsZSBwaHlzaWNhbCB0aW1lciAq
Lw0KLSAgICBXUklURV9TWVNSRUcoMCwgQ05USFBfQ1RMX0VMMik7ICAgLyogRGlzYWJsZSBoeXBl
cnZpc29yJ3MgdGltZXIgKi8NCi0gICAgaXNiKCk7DQorICAgIGRpc2FibGVfcGh5c19oeXBfdGlt
ZXJzKCk7DQogDQogICAgIHJlbGVhc2VfaXJxKHRpbWVyX2lycVtUSU1FUl9IWVBfUFBJXSwgTlVM
TCk7DQogICAgIHJlbGVhc2VfaXJxKHRpbWVyX2lycVtUSU1FUl9WSVJUX1BQSV0sIE5VTEwpOw0K
QEAgLTM5MCw2ICszOTQsMzQgQEAgdm9pZCBkb21haW5fc2V0X3RpbWVfb2Zmc2V0KHN0cnVjdCBk
b21haW4gKmQsIGludDY0X3QgdGltZV9vZmZzZXRfc2Vjb25kcykNCiAgICAgLyogWFhYIHVwZGF0
ZSBndWVzdCB2aXNpYmxlIHdhbGxjbG9jayB0aW1lICovDQogfQ0KIA0KKyNpZmRlZiBDT05GSUdf
U1lTVEVNX1NVU1BFTkQNCisNCit2b2lkIHRpbWVfc3VzcGVuZCh2b2lkKQ0KK3sNCisgICAgLyog
Q05UViBhbHJlYWR5IGRpc2FibGVkIGJ5IHZpcnRfdGltZXJfc2F2ZSgpIGR1cmluZyB2Y3B1IGNv
bnRleHQgc3dpdGNoLiAqLw0KKyAgICBkaXNhYmxlX3BoeXNfaHlwX3RpbWVycygpOw0KK30NCisN
Cit2b2lkIHRpbWVfcmVzdW1lKHZvaWQpDQorew0KKyAgICAvKg0KKyAgICAgKiBSYWlzaW5nIFRJ
TUVSX1NPRlRJUlEgdHJpZ2dlcnMgZ2VuZXJpYyB0aW1lciBjb2RlIHRvIHJlcHJvZ3JhbSB0aGUN
CisgICAgICogaHlwZXJ2aXNvciB0aW1lciB3aXRoIHRoZSBjb3JyZWN0IHRpbWVvdXQgKG5vdCBr
bm93biBoZXJlKS4NCisgICAgICoNCisgICAgICogWGVuIGRvZXNuJ3QgdXNlIG9yIGV4cG9zZSB0
aGUgcGh5c2ljYWwgdGltZXIsIHNvIGl0IHJlbWFpbnMgZGlzYWJsZWQNCisgICAgICogYWNyb3Nz
IHN1c3BlbmQvcmVzdW1lLg0KKyAgICAgKg0KKyAgICAgKiBUaGUgdmlydHVhbCB0aW1lciBzdGF0
ZSBpcyByZXN0b3JlZCBwZXItdkNQVSBvbiB0aGUgbmV4dCBjb250ZXh0IHN3aXRjaC4NCisgICAg
ICoNCisgICAgICogTm8gZnVydGhlciBhY3Rpb24gaXMgbmVlZGVkIHRvIHJlc3RvcmUgdGltZWtl
ZXBpbmcgYWZ0ZXIgcG93ZXIgZG93biwNCisgICAgICogc2luY2UgdGhlIHN5c3RlbSBjb3VudGVy
IGlzIHVuYWZmZWN0ZWQuIFNlZSBBUk0gRERJIDA0ODcgTC5hLCBEMTIuMS4yDQorICAgICAqICJU
aGUgc3lzdGVtIGNvdW50ZXIgbXVzdCBiZSBpbXBsZW1lbnRlZCBpbiBhbiBhbHdheXMtb24gcG93
ZXIgZG9tYWluLiINCisgICAgICovDQorICAgIHJhaXNlX3NvZnRpcnEoVElNRVJfU09GVElSUSk7
DQorfQ0KKw0KKyNlbmRpZiAvKiBDT05GSUdfU1lTVEVNX1NVU1BFTkQgKi8NCisNCiBzdGF0aWMg
aW50IGNwdV90aW1lX2NhbGxiYWNrKHN0cnVjdCBub3RpZmllcl9ibG9jayAqbmZiLA0KICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyBhY3Rpb24sDQogICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICB2b2lkICpoY3B1KQ0KLS0gDQoyLjUzLjANCg==

