Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A884B606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 20:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=VDNICdqi
Received: from list by lists.xenproject.org with outflank-mailman.1530649.1713227 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI1-0001UU-JT; Mon, 14 Dec 2026 20:04:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530649.1713227; Mon, 14 Dec 2026 20:04:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdCI1-0001UN-Fy; Mon, 14 Dec 2026 20:04:53 +0000
Received: by outflank-mailman (input) for mailman id 1530649;
 Mon, 14 Dec 2026 20:04:52 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xdCI0-0001UH-Nw
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 20:04:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdCI0-000y6O-4Z
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 21:04:52 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204bd7-bab6-0a2a0a5309dd-0a2a450cc354-14
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:52 +0100
Received: from [52.101.69.139]
 (helo=AM0PR83CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b204be3-f479-0a2a450c0019-3465458b8eb1-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 21:04:52 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by PAVPR03MB10103.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 14 Dec 2026 20:04:48 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 20:04:48 +0000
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
 b=M+c3DkjzmuEK1Xe1qprXckJt6BsUVPQ6M/K7u4SJtc2wV9T/GtCt0DMWATJEPRZDqlD8iLigphgwdbyiBhFNuWG959b+MKk2woR9nTszZMns1M0smgUt3bBRXKQ1s/vD+znUqAYwU0nICX3RusTg1VEFw8LNBTmaUKlAtTDJnjL1vFVfXgWx4HtZeIMN6gKuSxcSDbEw+ennT0D3rmoND/ZTUpvafkD6HtU/ZWlWRb+mqNu8SkH2uI1YeOJvVYjemT1MEZA9kU6lz5aRpVX4z0GdZ8wqiGXY1J/HpKNmkMVyoSXdzxpzzgDVXmoPoKngcw88OPETyVLm3J/BRy6AHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JWrKJkLHKiymT3lYA7sBbylj2FSJmrOSgEGev+SczrM=;
 b=qbwJAAjPepr9X5rDfi10DA8Y91GNgVRS6SAwkY5CasXdch1WGST7dS93aVcMlmSCuzc8yUWW2Jqf/Gu+D4mcDQx3iav0sVhyMAtHLiu4vmuwkzNC6S1Z4SKWKI2KtjSmICBIItiY3NwGJ0L6JHWicZwOnZII6Xp+xKBP7Oz6fxqWH4RIkZsJxoLkgkxZEjx47vtyipxtyh9TqwK/VbP15P9WFkpYc+0tf3VZ72HG0j4aB0RdvgoonORC8QzEqBIbfI2Hr3oOJ9ilvDKKe+tkUddpvsC1A9VB1YZFyQf7BgWaWxjmJ/t55qlHyCwqTotBN6KWkImgE4J/Ra8xDiDINw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JWrKJkLHKiymT3lYA7sBbylj2FSJmrOSgEGev+SczrM=;
 b=VDNICdqiTZZmjfFyKtTVIwFLDQi/Xtp3tNOKEN3dIcBXVacNyRVmXJWLYa6Brd1lZvBW+uvCQlMawoTvm6ce6PPaE/mYaKto+wYDfcuB6PEgLLE4DuuvHu3sQuq/f2Vg+wYU6YswuqBjzkQCho+vj1GqF1r/zmTO9oRL9GKKFNZY0Se5vGBhw9e8pgt5YShLh+Y/NFIB/PjnEAdsI3ovDyOri9iqRhvPcTPxiX/SyaZHlDtQ1P+utkBRQ5SNqhU6KPKTA+tWqz6tWaJcepay2ll6SplfeZS40v1s9TJPEAysmIqjJhPoi+je6CfpV1g0sYTnLDyPKy3I7tp+NUg1zQ==
From: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
CC: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>, Doug Goldstein
	<cardoe@cardoe.com>, Stefano Stabellini <sstabellini@kernel.org>, Baptiste Le
 Duc <baptiste.le-duc@vates.tech>, Nicola Vetrini
	<nicola.vetrini@bugseng.com>, Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>, "michal.orzel | Guest"
	<michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, Julien Grall
	<julien@xen.org>, =?utf-8?B?Um9nZXIgUGF1IE1vbm7DqQ==?= <roger.pau@amd.com>,
	Bertrand Marquis <bertrand.marquis@arm.com>, Volodymyr Babchuk
	<Volodymyr_Babchuk@epam.com>, Dario Faggioli <dfaggioli@suse.com>, Juergen
 Gross <jgross@suse.com>, George Dunlap <gwd@xenproject.org>, Teddy Astie
	<teddy.astie@vates.tech>, Tim Deegan <tim@xen.org>, Jason Andryuk
	<jason.andryuk@amd.com>
Subject: [RFC PATCH 00/21] eclair: switch the analysis to version 3.15.0
Thread-Topic: [RFC PATCH 00/21] eclair: switch the analysis to version 3.15.0
Thread-Index: AQHdjAZecPcG+KzTOkajkvSj13qkLQ==
Date: Mon, 14 Dec 2026 20:04:48 +0000
Message-ID: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
Accept-Language: en-US, uk-UA, ru-RU
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
x-ms-traffictypediagnostic: AM9PR03MB7526:EE_|PAVPR03MB10103:EE_
x-ms-publictraffictype: Email
client-request-id: 5e5a7c46-28c5-4526-84b2-5a2a2d2379d7
request-id: b485bf78-0913-4ba9-5d26-08df5a1d8161
x-ms-office365-filtering-correlation-id: b485bf78-0913-4ba9-5d26-08df5a1d8161
x-ld-processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|1800799024|366016|23010399003|42112799006|376014|7416014|18002099003|38070700021|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261021123027099003|261026140227099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|261028144727099003|261021135927099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info:
 IYtNjf50Z5bXEuIx+GGuhA25thY7wSwtuDP86WC7/ExHS7NM+B9O3bzgE8M2HpXRaWxHMaCAkovB+GNlm37WK/7pl/1Grsx6DYx4KdyuKknQd16DurApqfFLSAthHpi8aLPUyK+rpM9Yoc27UPSDhqK4RY0Kl995jcDLtabJ2EyX5WxLyC7HAaqnq67ifWbcLB6GgGMQLLJAR1uYuKHYW7qNwMJkIUKHrtRQkxeCRpRRlYK/lhYqec4gQhzv+lgru2S4PXzzdDSNMirtPW8qsWa7HGCusPFrjS9kvrhdQ5bJ8ULlWtR0n2RqAIacceOljdrACpDt6MesYIJWWXiawM9u3DDtfLI3+bHBYsPt6jzmTKeW19GoYDwpfX3GzWlvFdRH/yTcUOcg59Aax+sqSoawe4R7DtLvN+ACiqEt2euml+q7ksoDPKHcHyTfafBnc80Lrxj3Mo5TD6GVVhAO2bAjLlv8BWiVyVPijLNf3vrBR1bleVLXtFmN9EHXFeqmotFVFtktcVIeFGB4tiC9KR3qnkPXL4Bn0YfxHwTAwcsFT0h/I05BqnR5JdcuHz5rda0orpGq12NeNBgSLVstDGisnvX5LBhZkAk0dQE6/ZgTsrNGsv8yDSqjMZf3BI6Q6IeskmEafDSshQl6ECx549HW+qmo6dOo7MmJuZAqi2uvEb8qvkXBVrqFuq6Rl28GG3a2/2zYK3QhH6WKFxnF9i1xFjx/9DAlEHeR2S0Vqbs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(42112799006)(376014)(7416014)(18002099003)(38070700021)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(261028144727099003)(261021135927099003)(261102123227099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?SStCWFBZOUY2VjBkbFJObHV0dU1LQml3MVp2WXZVY1ZSK0k4dGFtRFZ5Njlo?=
 =?utf-8?B?Ujl5NjlmTVp2UzhHNFBMdHFnYjhST2xpcVpwT2Q3QXNDLzVkT0pUaXF5WmdO?=
 =?utf-8?B?TVBxZ2g4WExIbFNycFhTKzZCU0lPNmo4OVlqQk4yaVV5RE1uMUt3aVNIdlQ4?=
 =?utf-8?B?M2VRNmwzWmYxOGE5MUp6VkpiWkhZcVpXUXA5dEdiaHUwak9qQ0N6Rm1lWm9o?=
 =?utf-8?B?VnBsNnZ6T1NZdWZLa3RVcnA0TFRwYVdOWmNPZGsxalN4RjJGL251TDFyV05J?=
 =?utf-8?B?VnJuZWRhSUd1SGRFSzJGbERXSnBhZ0c4R1FqeEl3cExQaWdMOTZQTExhYkRP?=
 =?utf-8?B?blF3L1gxTHVqdmsvVVN2aTVKditLclBHd0JnQVJYWEl0U2FiYWs3OW9rc0RG?=
 =?utf-8?B?RUI4N2tSMnBqK0ZRTWJqOWxjN0dSZE1scEdQUk02YnhrSXRSU0d2dzF3VGRq?=
 =?utf-8?B?RGZ1YUdTZlZiR3YwQ29ucytETmU1TnlOdEVXQjBlUkg2RW1mRFRGd3lkZ2VH?=
 =?utf-8?B?MTdndEpQcUhhUGpyaFZkWVk4SzlkeHZQN0dweVhOZHBuUkNaSkY3Wjc5ZU1C?=
 =?utf-8?B?WFFVbHhyY1NyeHVkbTVwdEFBWjNUZGF0bEUxcDNsTXZtRmRjVHY2eHFWU1Ew?=
 =?utf-8?B?Y3ZxaWJ1Ri9SOFdUeWZsQUFWU1p0cGsrZzZmMVFLMExIY1ZxMUorTm9kbGdQ?=
 =?utf-8?B?RGpUbXJVLzhQM1dFTkhzSVFpc0I4WnFJUGZPQTM2U2RGYVh2WVFLSGVBYVZP?=
 =?utf-8?B?L2xkU1RQaTRVNzhjdEpNYXhpTzQzekFnSiswbTk0VHJra1ZTcm5oOFpNcm1y?=
 =?utf-8?B?SnRweXVFaW80NlZSZEVSR29aZnVSdWlNd0l6QnkxTzJrR1JkRDVuZm13RmNm?=
 =?utf-8?B?WHFxak5qWURaUUEvaEdOczhqcW5JRFVQTU1mdzhwQWdRbHBYL3Z4dGF3aUxp?=
 =?utf-8?B?dlY3WkF4OFdCZFY1R0pyNXZaay9UaDZ5VmhmWWJDT3lFc1RudzV2R3RiRFhs?=
 =?utf-8?B?TTg2VGp5TVJZc1RGbk96VkJsSy82bnBadzh5TzdZVEY3T3FWY2xNRkhwWkRU?=
 =?utf-8?B?VFNwMldYTVdSTC9zU0dDVDhTMnF4aE9Kem0ydE9ocXNETzQ0T2dIWmpCOFBl?=
 =?utf-8?B?bVJUODhxT1NIaHNMa01CS0MwNWJPcVdxV2syT1lCcC9IcWVZKzFLREFYMGtB?=
 =?utf-8?B?T3VuUTBCdGFSN3BMYTJTUFBEbHA2aFJEU3krWmxtbmNxTEJSTkZPOXdneTFN?=
 =?utf-8?B?ZzNudGtERHZvOHFERVVLR1Arb0ROMGdFNjl1YkwwZjZGVllNYXRUOUhXSjlh?=
 =?utf-8?B?dmhyMnFnNitETWpCejBydk1GV0FDUTRxclBRc1dDeVFDSVVYcXM5M1NxbWxP?=
 =?utf-8?B?dlptRkROcUkvNDdHRDFjR0FENlBZaFBwQTBrMFZQN0JHVDREUS9adWZLUnFs?=
 =?utf-8?B?VUZwNVM4T1VnbEVkc3Z0bUJkUWZ0VnZNd1IxN3I0YzU3cjgzaFJudElMcWtD?=
 =?utf-8?B?dTFRNEFtcERUNVhtTjhJWlRGNm81clZ5YTZpeHovTUUxZ1dhTk85Tmp2c3Zz?=
 =?utf-8?B?TGVXSm1JTWsvVXZEWS9qODR3aXJxVVIrdjU5aktaSXo0K2NybURQbkFlRzl0?=
 =?utf-8?B?NHd0aXQyYVcwVzFLOHhicllob29WbzYxS2ducFRKSHlwSXRmZ2JnWlhORVIz?=
 =?utf-8?B?NEQvcCtuOWpycnpMRUFmUWY0YURTY2c5SUNwMTlnNW9Yci9IYXoydm5VbTJV?=
 =?utf-8?B?NUJ6cGFGRFNXSXY3SG9GamhOSUVZK0x3UkRlYmtKY0FRWHNsMXBOZCsyMXlQ?=
 =?utf-8?B?MUZ4VWMyZTc5Wlk0WGYwN0E2Mk9pVlVNckRsT3hOcEtONkIwY0tKMGs4TExk?=
 =?utf-8?B?V1pOQzdrYVZHWjdwbFh5SWI2QmFiOHlzRGRnR1UySEVidzJQcGQvcitEN1Nl?=
 =?utf-8?B?UjZkOXZ4ZnU0UGFWbzV2SS9JUWpjNEd0ODQ0MS9VMUgzU0dVcm9xQncwZE5E?=
 =?utf-8?B?YXIzS2MzQndRdG5OZjMrekFRbmtESUNGakxWWEk2bzIvVlFVYkhRenJKTGUr?=
 =?utf-8?B?bkJqMGhWdVkyeVlvRnZDb0QxcGtaaXdNQit3WFppa3lPVDZxS09xcmlzZHNn?=
 =?utf-8?B?ZVpwSjVVWnFRRlh1ejFNdzlYa3pWaTJQa3ZWbDNjYkVFampZRStvUGdPYlgx?=
 =?utf-8?B?TElmWEsxRk5VdjdkYjgwd2tvM1BhdkdBR0RZL0FvZDNyNnNuSkJpOUl2amMz?=
 =?utf-8?B?VXZ4Q0VBQjZXNGgrakNhVW9rMWJkTUM5VWJuQm5WKzRzWi9oSzZ1eElJZU8y?=
 =?utf-8?B?bU9KVWV6WGl2RTJUejFXTmgyVkg3MERkZnJlUG96TWNnYWJ6NFJpVEc0azZu?=
 =?utf-8?Q?JRz/UX/ac9ZHXvkk=3D?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b485bf78-0913-4ba9-5d26-08df5a1d8161
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 20:04:48.0523
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: luS5EKBrIea4pHjq+SyOvildTM0uq5QuolRnf38J/1wo00NwSWnR8/IoZDZNokmferOiqopcFllRtJRHnWjQ/Ys/mWU/jXncD9GEmZ6RL3w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR03MB10103
X-purgate-ID: tlsNG-d25034/1797278692-774D7A5B-1574FEAC/0/0
X-purgate-type: clean
X-purgate-size: 4090
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBzZXJpZXMgaXMgdXNlZCB0byBzd2l0Y2ggdG8gRUNMQUlSIDMuMTUuMC4NCg0KUGF0Y2gg
MSBzZWxlY3RzIHRoZSBlY2xhaXI6My4xNS4wIGNvbnRhaW5lciBmb3IgdGhlIGFuYWx5c2lzIGpv
YnMuDQoNClBhdGNoZXMgMiB0byA2IGNhcnJ5IHRoZSBjb25maWd1cmF0aW9uIHVwZGF0ZXMgZnJv
bSBOaWNvbGEgVmV0cmluaQ0KdGhhdCAzLjE1LjAgcmVxdWlyZXMuDQoNClBhdGNoZXMgNyB0byAy
MSBjbGVhciB0aGUgUnVsZSAxMy4xIHJlcG9ydHMgcHJvZHVjZWQgYnkgMy4xNS4wLg0KRWFjaCBz
dG9yZXMgdGhlIGNhbGwgcmVzdWx0IGluIGEgbG9jYWwgYW5kIHVzZXMgdGhhdCBpbiB0aGUgaW5p
dGlhbGl6ZXIuDQoNClRlc3QgQ0kgcGlwZWxpbmU6DQpodHRwczovL2dpdGxhYi5jb20veGVuLXBy
b2plY3QvcGVvcGxlL2RpbWFwcmtwNGsveGVuLy0vcGlwZWxpbmVzLzMxOTgyMzE0MDYNCg0KRG15
dHJvIFByb2tvcGNodWsgKDE2KToNCiAgYXV0b21hdGlvbjogdXNlIHRoZSBFQ0xBSVIgdmVyc2lv
biAzLjE1LjANCiAgYXJtL2RldmljZTogYWRkcmVzcyBNaXNyYSBDOjIwMTIgcnVsZSAxMy4xDQog
IGFybS9kb21haW5fYnVpbGQ6IGFkZHJlc3MgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMQ0KICBrZXJu
ZWw6IGFkZHJlc3MgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMQ0KICBkZXZpY2UtdHJlZS9ib290aW5m
bzogYWRkcmVzcyBNaXNyYSBDOjIwMTIgcnVsZSAxMy4xDQogIGRldmljZS10cmVlL2RvbWFpbi1i
dWlsZDogYWRkcmVzcyBNaXNyYSBDOjIwMTIgcnVsZSAxMy4xDQogIHNjaGVkOiBhZGRyZXNzIE1p
c3JhIEM6MjAxMiBydWxlIDEzLjENCiAgeDg2L21tOiBhZGRyZXNzIE1pc3JhIEM6MjAxMiBydWxl
IDEzLjEgaW4gUFRFIGhlbHBlcnMNCiAgeDg2L2VwdDogYWRkcmVzcyBNaXNyYSBDOjIwMTIgcnVs
ZSAxMy4xDQogIHg4NjogYWRkcmVzcyBNaXNyYSBDOjIwMTIgcnVsZSAxMy4xIGZvciBBUElDIHJl
YWRzDQogIHg4Ni9odm06IGFkZHJlc3MgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMQ0KICB4ODYvbW06
IGFkZHJlc3MgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMSBpbiBtZW0tcGFnaW5nDQogIHg4Ni9zaGFk
b3c6IGFkZHJlc3MgTWlzcmEgQzoyMDEyIHJ1bGUgMTMuMQ0KICB4ODY6IGFkZHJlc3MgTWlzcmEg
QzoyMDEyIHJ1bGUgMTMuMSBpbiBjcmVhdGVfZG9tMA0KICB4ODYvaHZtOiBhZGRyZXNzIE1pc3Jh
IEM6MjAxMiBydWxlIDEzLjEgaW4gc2F2ZSBhbmQgSExUDQogIEFNRC9JT01NVTogYWRkcmVzcyBN
aXNyYSBDOjIwMTIgcnVsZSAxMy4xDQoNCk5pY29sYSBWZXRyaW5pICg1KToNCiAgZWNsYWlyOiBk
cm9wIHJlZHVuZGFudCBtZW0qIGNvbmZpZ3VyYXRpb25zDQogIGVjbGFpcjogdXBkYXRlIHRoZSBS
dWxlIDE2LjQgZW51bSBkZXZpYXRpb24NCiAgZWNsYWlyOiB1cGRhdGUgdGhlIFJ1bGUgMjAuNyBk
ZXZpYXRpb24gbWF0Y2hlcnMNCiAgZWNsYWlyOiBzZXQgdGhlIFNURC5tYWNpZGVudCBsaW1pdA0K
ICBlY2xhaXI6IGFkanVzdCB0aGUgUnVsZSAyMC43IHBhcmVudCBtYXRjaGVyDQoNCiAuLi4vZWNs
YWlyX2FuYWx5c2lzL0VDTEFJUi9hbmFseXNpcy5lY2wgICAgICAgfCAgMTcgLS0tDQogLi4uL2Vj
bGFpcl9hbmFseXNpcy9FQ0xBSVIvZGV2aWF0aW9ucy5lY2wgICAgIHwgIDEwICstDQogLi4uL2Vj
bGFpcl9hbmFseXNpcy9FQ0xBSVIvdG9vbGNoYWluLmVjbCAgICAgIHwgICA1ICstDQogYXV0b21h
dGlvbi9naXRsYWItY2kvYW5hbHl6ZS55YW1sICAgICAgICAgICAgIHwgICAxICsNCiBkb2NzL21p
c3JhL0MtbGFuZ3VhZ2UtdG9vbGNoYWluLnJzdCAgICAgICAgICAgfCAgIDUgKw0KIHhlbi9hcmNo
L2FybS9kZXZpY2UuYyAgICAgICAgICAgICAgICAgICAgICAgICB8ICAgNiArLQ0KIHhlbi9hcmNo
L2FybS9kb21haW5fYnVpbGQuYyAgICAgICAgICAgICAgICAgICB8ICAxMSArLQ0KIHhlbi9hcmNo
L3g4Ni9odm0vaHZtLmMgICAgICAgICAgICAgICAgICAgICAgICB8ICAxMSArLQ0KIHhlbi9hcmNo
L3g4Ni9pbmNsdWRlL2FzbS9ndWVzdF9wdC5oICAgICAgICAgICB8ICAxNCArKy0NCiB4ZW4vYXJj
aC94ODYvaW5jbHVkZS9hc20vcGFnZS5oICAgICAgICAgICAgICAgfCAxMDYgKysrKysrKysrKysr
KystLS0tDQogeGVuL2FyY2gveDg2L2lvX2FwaWMuYyAgICAgICAgICAgICAgICAgICAgICAgIHwg
IDEwICstDQogeGVuL2FyY2gveDg2L21tL21lbV9wYWdpbmcuYyAgICAgICAgICAgICAgICAgIHwg
ICA2ICstDQogeGVuL2FyY2gveDg2L21tL3AybS1lcHQuYyAgICAgICAgICAgICAgICAgICAgIHwg
ICA5ICstDQogeGVuL2FyY2gveDg2L21tL3NoYWRvdy9tdWx0aS5jICAgICAgICAgICAgICAgIHwg
IDIwICsrKy0NCiB4ZW4vYXJjaC94ODYvbXBwYXJzZS5jICAgICAgICAgICAgICAgICAgICAgICAg
fCAgIDMgKy0NCiB4ZW4vYXJjaC94ODYvc2V0dXAuYyAgICAgICAgICAgICAgICAgICAgICAgICAg
fCAgIDMgKy0NCiB4ZW4vY29tbW9uL2RldmljZS10cmVlL2Jvb3RpbmZvLmMgICAgICAgICAgICAg
fCAgMTMgKystDQogeGVuL2NvbW1vbi9kZXZpY2UtdHJlZS9kb21haW4tYnVpbGQuYyAgICAgICAg
IHwgICAzICstDQogeGVuL2NvbW1vbi9rZXJuZWwuYyAgICAgICAgICAgICAgICAgICAgICAgICAg
IHwgICA2ICstDQogeGVuL2NvbW1vbi9zY2hlZC9jcmVkaXQuYyAgICAgICAgICAgICAgICAgICAg
IHwgICAzICstDQogeGVuL2NvbW1vbi9zY2hlZC9jcmVkaXQyLmMgICAgICAgICAgICAgICAgICAg
IHwgIDEyICstDQogeGVuL2NvbW1vbi9zY2hlZC9udWxsLmMgICAgICAgICAgICAgICAgICAgICAg
IHwgICAzICstDQogeGVuL2NvbW1vbi9zY2hlZC9ydC5jICAgICAgICAgICAgICAgICAgICAgICAg
IHwgICA2ICstDQogeGVuL2RyaXZlcnMvcGFzc3Rocm91Z2gvYW1kL2lvbW11X2ludHIuYyAgICAg
IHwgICA2ICstDQogMjQgZmlsZXMgY2hhbmdlZCwgMjAzIGluc2VydGlvbnMoKyksIDg2IGRlbGV0
aW9ucygtKQ0KDQotLSANCjIuNDMuMA0K

