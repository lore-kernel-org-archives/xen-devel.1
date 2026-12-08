Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51918606A330
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 14:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=j2plOj3m
Received: from list by lists.xenproject.org with outflank-mailman.1518502.1707240 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawVo-00040h-6I; Tue, 08 Dec 2026 14:49:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518502.1707240; Tue, 08 Dec 2026 14:49:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawVo-00040a-3X; Tue, 08 Dec 2026 14:49:48 +0000
Received: by outflank-mailman (input) for mailman id 1518502;
 Tue, 08 Dec 2026 14:49:47 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xawVm-00040U-Vu
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 14:49:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawVl-00E9Rv-Ok
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:49:45 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1818f6-8faa-0a2a0a5109dd-0a2a4507edc6-38
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:49:45 +0100
Received: from [40.93.195.45]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b181908-b4ea-0a2a45070019-285dc32d3caf-4
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 15:49:45 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB7028.namprd03.prod.outlook.com (2603:10b6:a03:4ec::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:49:41 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:49:41 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=msuGzBfNX+tZ3gxLEZk8WwRciejc6pnaz1V5oc3BW/gCejANNRsqqAGxrOtaHOdohfJvMNE40Sbaa1HvNbNsf4GPUSIExKWaNQqSL+f3qNHILnttCswUxWJBQwLpp6P/LPzO3NFuM+h4XZq3CiWD/5LwaeJo+3l0xgwqKIa6yBLnYlcOcXD0bn7jXiT+Cj9CISPD5GixKVeENo+Xsx4OeunIfcJGGDaUQzhHTcFwccPHqQf8SyKkUyD0rN+rj4fProaH2lWF1GERelDvtjaKUhrjdJ19TtyWlkVWihPpX8kuq+knAbM1ZjiBgb+e+vfwYeb6H2Jy4oW4HVdhDvmr+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NrLHmJWNmMua5PjpFNJpbkA15g9P1aY6ngLnU5jtY9k=;
 b=oewWdby2hRI0d68NCPtB1XQjHQJAvyNzAgDclZ2seYx5MUd/7hWOe+kXUliIWkSHuQw7XkBRSa7KZ4w6lupBKL9l3WBqqWBWY6R6q+JWD1EoG7masYa0fZcbdDd2DI7fX7AnOa2Lj3Y+Tar9KV5AHL57lHV51QQ37x+vqcRbR+0g5W1xlQOabnU2HYeqpfGrsvgEmY2Fh0V7LhFbp7MJfRNAySiTF6Hc/ExvxHBJh/omBL9zHybA6l6LdNCJsd5l8xzBdTVh4gsEWAyypbwFatoELUYNegl7+qp4/9rw88qRu9WbxlbE91P0vCg2gSEcPYmGRHWWyDDT2sidXN7F5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NrLHmJWNmMua5PjpFNJpbkA15g9P1aY6ngLnU5jtY9k=;
 b=j2plOj3mqufyXPwFflTC1J6XYGQF9WQ8gx3AbX1+NCTQF3srLiJXcY4wAR/tyONvSQNpXmfsUtKoDC5CXbdmOQNn2BLQoQkwwrvRJ0hmww89W8M8gj7/XE+sLcZi2USVn1W+9t6HYnLSnxt3HpH0ic3ODsATiuwKOiv2UeE0Kwc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a2fb69da-0b8f-44cf-a9ab-1d5a2d03d56c@citrix.com>
Date: Tue, 8 Dec 2026 14:49:37 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Frediano Ziglio <freddy77@gmail.com>,
 =?UTF-8?Q?Marek_Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, Teddy Astie <teddy.astie@vates.tech>,
 Jan Beulich <jbeulich@suse.com>
Subject: Re: [PATCH v2 1/9] tools/libs/guest: reject non-zero reserved fields
 in PAGE_DATA
To: Anthony PERARD <anthony.perard@vates.tech>,
 Marcus Granado <marcus.granado@citrix.com>
References: <20261020200238.1815766-1-marcus.granado@citrix.com>
 <20261020200238.1815766-2-marcus.granado@citrix.com>
 <1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796740733.8631fc262581453bbf619ec5b2062170.1a25617d917000ad91@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LN2PEPF000202B9.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5b3) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB7028:EE_
X-MS-Office365-Filtering-Correlation-Id: f5bb1554-b589-418a-3b72-08df553a7d5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|4143699003|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261102123227099003|261021123027099003|261026140227099003|261028144727099003|261021121427099003|261026121527099003|261022115727099003|261022075727099003|261022105027099003|261021135927099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jRQYoxkH39itPeUITAA3gPoJFKqqpJCeVm2cr+uVwlMVh5GvxfYZqD3Hdqw3zgNXLaaEBiyhctz2r4ZtxP/4Klkkd/J8kqcrp9It5LeEVq0KLBGuwM0j1pTEDxH8UX1qwS9bWPbn3lMLh8UtHOzm1e9rBm4f99TgMgpo8booOupIXylVWtMIknZ15ukO2Nj7p92kMUjyzZ2ZwDMLvPyC7JQA3ygJ9fZiP+vyyk/WyFr08i83Dz9GtIHyZRuTolzOQYlQIZvfS6dBTNU/ZSqPM0YJHlYVRDZiTbW2sJ/RaRPi7hlOsa9ZsRJUmVmVycDg6e5blsdm/jhqBTbe2VB6PZU4/hCaM9hKhP/NhvAfvekQx8X2h+HQayH0KOzRiCOLW/YsbXd0sn2U/mB7Z+jcpkAr+aWUgqn+WjX6Nm9FIdtHGotLhb+SHDaXOgbJWtrff3RHaYTk1dU8nEUO/hGyhgSnHjx+6ZcnTvr9iaTBkOTb14OS05mapCfYlLETtK7FdAJKiitOmWyzrjh3bi3a1Mzh9F2cIGVXuKurFjtRofTOaIoN97ENH98Pjz/hTsFDGkhn1A/z6O8llVdPclmCuYLjCuARrqQuq3DJoZR6HZa7BGau/xHbtUI2uFrAkeOjbDFIPO5f+3WU2yqMDF0oCwcpgWbGZYni/Qwx7cqO98I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261021123027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022115727099003)(261022075727099003)(261022105027099003)(261021135927099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aTNqd2lmcFNLYUhOaUVkYXRTUlVwaWNwOTI1Zk9WWDZBdy9rQXFiNWtBTFBm?=
 =?utf-8?B?OExQc3lRZnhEU1hGL05RUmp1Vkx2dDZKREdvYk02UXVYMGRYdGVYaXZCQ1Nx?=
 =?utf-8?B?aFZWNUtTUWlZSlhUSGttUnJ0Ui9kVE05T1QrUFBpZUFVdWdoSlBIUjdtK2o3?=
 =?utf-8?B?NVFIVExBM1JycVlvT21tUXZoYmM0cVFBdkhhQVh3a0d6UDNhMXF5K1J6Q3My?=
 =?utf-8?B?S3dIcTl2VXVRZ0xVUzE4WmdHZHFjemptZ1JHTVZQZXI3ZmNWTnNLZ3EvVjBI?=
 =?utf-8?B?ZkFEdzFwSGpGWGZlTk1IcUQ4NGRDRjZXd2lqWGs0KzNsMnhwS1oza05tL1Zq?=
 =?utf-8?B?a1pUb2NlVkZUQXdaM2JWcklkRkZIaGVSV25NNjhHa0V2TzdCR1l5VkszcXRW?=
 =?utf-8?B?ejhQbkRaL1lhTXNwTVpaRytFWEgzR2R5VDBEdThsZzZlTU8wSnZzZmZYM1FI?=
 =?utf-8?B?MGNrdUhHb2xyV2ZxMkplRzdydzViTjQrL3hIK1RRaVR3b3VOOFVHakZVb2JB?=
 =?utf-8?B?N25GWmRKakI1bE5hK25helFNMUk1a3Q3bGlSVUJpUWp6Q1VMMVJXVzhSYW82?=
 =?utf-8?B?MVcwTVdlMEJyUWFWQnRmWE1aUmh0NFVaNERJS2ZKWFBiWFFwZ2ZyQXpMVFRB?=
 =?utf-8?B?ZEdhVE1nNm9GamZLaG9oWndwZWZpcHg1TzlKWG9aVk1vakhndmNmUi9jTG9P?=
 =?utf-8?B?OEtJT09Bem9xeUU3K2QzMStPcUVobUdBK3ptbGs0VVdvUHBBTVF1VERRUjl3?=
 =?utf-8?B?b2haaElPdWI4R0pVUDNuOU5XcitaZmgrYnVMSkJQWTFhWGdKQlNFMmVIMlIv?=
 =?utf-8?B?bU5Sc0tBVWRidkRWMWxmZXU3WVBIQmFvTEU1U0g0YUVBbTNGWkpnZENoeEY4?=
 =?utf-8?B?R1QxMDVZUWR4NnlxbTgxb1plaUYxd0w5dTdxVUFKc3NLYkFwUDBEVVd3UVJM?=
 =?utf-8?B?QzRESDJQMDV2WGVKTURvL2hVbWZrQzR4cUFQOEhJQVpyT0s1Z1NBM3gzVTdj?=
 =?utf-8?B?bHNPRGRkSWZCWWEwOGVnNXgzWld0ZGtkMUtZeUFXN2hOcUFnU20vL1h2bzhO?=
 =?utf-8?B?RHpFUnlBRWtxSk8wditQWWF3Y0JLNXA4dFVVeHJXZ3VrVzcvU3hHQ0RLU0hZ?=
 =?utf-8?B?NjcxM0lxdDZidUFQNkY2Vi9HTXdBYkIwNUZyaXhJOFE2aUo2WUE0NnR3ZjJn?=
 =?utf-8?B?OUZlNnBYbzZiQmtIN3dMeVlCYjAybWlHMFZuTlcvanIraDloRGZ0NG8yUyty?=
 =?utf-8?B?MTgzcHBWdzd2Rnd2d1lXTEplVjVHU2ErWDlyRmc4STR4MWdCZkxRdDhzY2Q4?=
 =?utf-8?B?cnJjUTdEMmZBeTFwL3N0djFYN0Ywc0NTNlF4dUxWMGgxSkZtVjNFeTJ2dDMr?=
 =?utf-8?B?U2ZJVkhiV1Ryd2JISStlSkdMYi9udWFLRm9Gby93ejU4UGhubE9yZnJGUmdS?=
 =?utf-8?B?WmovcEJUb3FoQ0hoSWQ1VVRJSWtYYVBNd0pIOGl1S0lMY0FvR2pCVUU1SkVw?=
 =?utf-8?B?dEdiMlBFWGM1VTcxZDFjTkd1Q1dEWTFHcFExWHh1cVRYYmEzSkV6KytVdjhM?=
 =?utf-8?B?VjN6aTFUQmt0MGRvOUpOY1BzVEZiOFhJTjM4cmFNcmIzWTNMR0JadU1YMW1B?=
 =?utf-8?B?TlcrUzd6bFJzdzFYaGlPb2czSEtqdEZSKzhVSi8xNVRUYkkxRlJVaTFvMXB0?=
 =?utf-8?B?bzR1cHN4dDhKQm12SkppVGg5ZFlTbyt3cFhjbFZwN1Btb1JHdENQbVBEei9m?=
 =?utf-8?B?Q09DcHBZbit6VXhhVW5wTVBjNklQZFRCeDRleHRza1BQNHVLZDROQm1TUStw?=
 =?utf-8?B?cDBldjhhcFpiYy9kSjV1TUVsTU1CS2RkZ3daU0lmMEY4aUdZaEVnL0tZWldr?=
 =?utf-8?B?ZVdUWnNGUFRuYWR0bEhMTURVZHpZRWtiRmJsK3NRQXRMMW83V1lHNndMOGMr?=
 =?utf-8?B?MnJwMzdieTM0RmNaSXB5MmxhVFArUllzQVBIcHY4am9aTDBpYUcwUC9XdmJ4?=
 =?utf-8?B?UHRyRjA0ejJnNk14VUR5bVJ3eUwrR3ZiMUdtWVE0L1J5VlRheU9pbHJQcGJL?=
 =?utf-8?B?T092NjRoMVZIM1NTYlF0aHFPQTArU0VYMTAraDFEZmRyazRzV3lnYVRtVEJw?=
 =?utf-8?B?UzNnY2xHREdhMlNNSzVqMEtMK3NFMEVuRlZubGFqSHY1aUorb2xoTVFPd2RW?=
 =?utf-8?B?MjZhUTRzT3FMbDRyQm9reHFnUTUxSXBLaEV5V0U2NVhWVy9uK1hmaXBpazV5?=
 =?utf-8?B?RUR0TWppbDZIOCtzUW9EVUo2NG9LMDZFUG96SWFWRXFYVGRCM2s5WXpVT0Jq?=
 =?utf-8?B?dXhtclFRZzIzclMyRFNlbHlxVThvZ0htREMxVnN3TzBlTnZzWnUreTJnUk9S?=
 =?utf-8?Q?ui1dKE2yGKUmGqCw=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f5bb1554-b589-418a-3b72-08df553a7d5e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:49:41.0558
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yNnL+S1Cg3RJLG27yfh4VEMRTbLI0/p4r7xQz3EwsfqJFWhkP4OCTkxz5EQlz0KKWiS6dv0ep2f556trdyjAZh9wrZzCwvPmkgTOXxrXDp4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB7028
X-purgate-ID: tlsNG-ef75cf/1796741385-A4AC8AE4-983D0EA5/0/0
X-purgate-type: clean
X-purgate-size: 3386
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 2:38 pm, Anthony PERARD wrote:
> On Tue, Oct 20, 2026 at 09:02:29PM +0100, Marcus Granado wrote:
>> A PAGE_DATA record has two reserved fields: the 32-bit field after
>> count, and bits 59-52 of each pfn entry.  libxenguest ignores both on
>> restore, as the specification's general rule for reserved fields
>> requires, while the Python stream validator
>> (tools/python/xen/migration/libxc.py) rejects both.
>>
>> A receiver which ignores either field can silently misread a record
>> which uses it to change how the record's contents are organised.
>>
>> Reject a PAGE_DATA record with either field non-zero.  Qualify the
>> specification's general rule so that a record can override it, require
>> rejection of both reserved fields, and bump the specification's
>> revision.
>>
>> This deliberately tightens restore.  Every libxenguest since Xen 4.6,
>> and convert-legacy-stream, writes both fields as zero, so no stream
>> they produce is rejected.
>>
>> Backport: 4.17+
>> Reported-by: Teddy Astie <teddy.astie@vates.tech>
>> Assisted-by: Claude:claude-opus-5-5
>> Signed-off-by: Marcus Granado <marcus.granado@citrix.com>
>>
>> diff --git a/docs/specs/libxc-migration-stream.pandoc b/docs/specs/libxc-migration-stream.pandoc
>> index 1319ce1f1e..b1c81b5d68 100644
>> --- a/docs/specs/libxc-migration-stream.pandoc
>> +++ b/docs/specs/libxc-migration-stream.pandoc
>> @@ -76,7 +76,8 @@ All the fields within the headers and records have a fixed width.
>>  Fields are always aligned to their size.
>>  
>>  Padding and reserved fields are set to zero on save and must be
>> -ignored during restore.
>> +ignored during restore, unless the record containing them says
>> +otherwise.
>>  
>>  Integer (numeric) fields in the image header are always in big-endian
>>  byte order.
>> @@ -298,12 +299,16 @@ Field       Description
>>  ----------- --------------------------------------------------------
>>  count       Number of pages described in this record.
>>  
>> +(reserved)  Set to zero on save.  A restoring side must reject a
>> +            record with this field non-zero.
>> +
>>  pfn         An array of count PFNs and their types.
>>  
>>              Bit 63-60: XEN_DOMCTL_PFINFO_* type (from
>>              `public/domctl.h` but shifted by 32 bits)
>>  
>> -            Bit 59-52: Reserved.
>> +            Bit 59-52: Reserved.  Set to zero on save.  A restoring
>> +            side must reject a record with any of these bits set.
>
> I don't think it's safe enough to change the meaning of a field in a
> record like that. It's not going to prevent restoring a image in a
> previous version that didn't know that these bits now have a meaning and
> should be checked.

This was my suggestion.

Yes, technically, it's not a "safe" change, but all known producers and
consumers of this protocol are in the Xen tree.  Even if they're not, a
producer would expect to write zero.

It was an error (predating my work on upstreaming this, in fact) to have
these fields as unchecked.  Especially as this field was intentionally
earmarked for compression type in the first place (yes, the compression
plans go that far back).

We could take on yet more technical debt to work around a bad spec, or
we could accept that it's a hypothetical corner case and do the easier fix.

~Andrew

