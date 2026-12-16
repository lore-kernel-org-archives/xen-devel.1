Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A83A606A33D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 21:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=tw3mqSJf
Received: from list by lists.xenproject.org with outflank-mailman.1535361.1716241 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdwv3-0003Bd-Nw; Wed, 16 Dec 2026 21:52:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535361.1716241; Wed, 16 Dec 2026 21:52:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdwv3-0003BW-Kx; Wed, 16 Dec 2026 21:52:17 +0000
Received: by outflank-mailman (input) for mailman id 1535361;
 Wed, 16 Dec 2026 21:52:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <milan_djokic@epam.com>) id 1xdwv2-0003BQ-1v
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 21:52:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdwv1-00BaX9-F4
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 22:52:15 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b2307c7-e002-0a2a0a5209dd-0a2a45079522-46
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 22:52:15 +0100
Received: from [40.107.162.92]
 (helo=PA4PR04CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <milan_djokic@epam.com>)
 id 6b23080f-b4ea-0a2a45070019-286ba25c8015-4
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 22:52:15 +0100
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com (2603:10a6:20b:595::7)
 by CPHPR03MB155503.eurprd03.prod.outlook.com with HTTP via P2P;
 Wed, 16 Dec 2026 21:52:11 +0000
Received: from AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5]) by AS2PR03MB9587.eurprd03.prod.outlook.com
 ([fe80::daa7:3b97:acb3:67d5%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 21:52:11 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RzsILqPbK6wgHPXID7Z6MC9FS5KKPOS43NIKchfrNoT0jMZ134vKZnpi+lcBRFfCKmqUKKuw3rOOgaDPryhSNyVKIKY31E2ERJd/GKz+YfJgtTqOiETGSFpLa+ZigQW46aVYKC9fdOVLlCrGF8AAeHBz2dJgXOvYs7gqSQ9ekcwR8i+qPLcMtipTEYyiyWvyLy7x8ZeSsyKx2rQk1cb3aA/gstbxEhrdO8+5fH8ZVrkklLk1gHKA+aEMwctYe+MzqmEzF1fvz3YUTnur3AfIPnEhWPzkNWamWmwHf2ouNrHSjSxDCYLB2q2YmhPFs/Q9QHbGu+ISh78Hs9G1cgR+jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2N/Z0zwJAJ9VuZ3kEsFXR/Acx3Hzz7BkZc15kv1U4Gs=;
 b=a3RZpvF89/J25QPc9L+Vm49BTbPiSMFHtSTQsmkl+H6v7ZWYR9ta/BVAON2/mmtiJG9C4einmLHK7chmN/j773Mjp6YyY/fJICaNRI9+KdQoeIJ2Qqzr2V4J2i9Ceo2QA4ZQFjKlprlDHM7kaO0HOAo2kTtfyw1Hgz+f+Pmn+ZUBiEL33F6SKUn0haoCxtgx7oYr+F8c7Rq9J58sjoePXm6IW8qgLap0uRYWMURIoDhjewLiKmfuWxVYPYXZkX2qvK/X1PS6D0cMNu+5c4KfSNNj6XDQMJ1NKbZtI+bAQxyAtF03kwCSqK41u49+i9L601dcfU68VGBuCqb0YGpGSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2N/Z0zwJAJ9VuZ3kEsFXR/Acx3Hzz7BkZc15kv1U4Gs=;
 b=tw3mqSJf67pSH2TfVs2RXCDBrToHKVu/92ugJAdLP040mZwO17RF55ShtTe90sVr9LN8Imne5N60iw8G3Y1mIUWedw3lK3Rm0t2C7oJd9so4wiQs2sTyE2UhS1tMtwdOuiquuo57wM2Euv99Jb61TkIcJxwgwgu1M2YMJljgdaAMo8yojws0VUu/yp3dGUdMQMAygTgBCd/zaPAEFf15T7GLco2MsFLZD7Qn58ZpSVMX6AFKJVY1L6DizcClQ4ysRgYmclxK5e4RY3N1EaL1Bs1/7KRS5fbNj0LQgM+s4Kxof78ZY4/t3tdJPfLiUhfsv+HYse1VUU8Ff81DtIkccQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <ac146f8f-951d-4ae3-af6f-7451b6065b4e@epam.com>
Date: Wed, 16 Dec 2026 22:52:09 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/22] xen/arm: smmuv3: Extend HW features detection
 and apply errata
To: Robin Murphy <robin.murphy@arm.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Rahul Singh <rahul.singh@arm.com>, Will Deacon <will@kernel.org>
References: <cover.1793726692.git.milan_djokic@epam.com>
 <6a25a02d52ad58d406200ebbe9aa17ca0e997104.1793726692.git.milan_djokic@epam.com>
 <3660110a-8add-486d-9a79-c057757550e6@arm.com>
Content-Language: en-US
From: Milan Djokic <milan_djokic@epam.com>
In-Reply-To: <3660110a-8add-486d-9a79-c057757550e6@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-ClientProxiedBy: FR4P281CA0346.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f4::10) To AS2PR03MB9587.eurprd03.prod.outlook.com
 (2603:10a6:20b:595::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AS2PR03MB9587:EE_|CPHPR03MB155503:EE_
X-MS-PublicTrafficType: Email
client-request-id: c9b90747-feb4-4394-806b-f7e92c81ed86
request-id: b2ae62ee-fcef-46b0-a8fe-08df5bbed68e
X-MS-Office365-Filtering-Correlation-Id: b2ae62ee-fcef-46b0-a8fe-08df5bbed68e
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|4143699003|11063799006|261009223027099003|261021130227099003|261021133027099003|261021121427099003|261021123027099003|261021135927099003|4133799003|18002099003|22082099003|260925021311599003|261102123227099003|260925021911599003|260925022911599003|56012099006|261022115727099003|261026135527099003|261022113327099003|261026130827099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
 exuZj368UylXUWK3qP6RQdmSPz76Bha0O1n06iRmFVh4xwpR4Uq1FZKDadNmcCWo+DCffiXsed+nEpk3gUyKbNH1YFxaup5a6DHmGYd6lPzzFgDEJtTVgudr8Q5IGPjjysxTpC+UnTZkwbJl6ETU1gbiir0rRN5RwHAAJ0RuchNlPeBWSmskUoywGEAEnlviahd/CU/cUv4YKDPuUQ4BFOxo+0nN+Zu1SjWjrUSPUX5JReFipjnLls7ndyGKTf6J2NvVXeOmif5JGXIa901iZnWjqXbBggpAZMMgokfp/f8UtcuaojaSil7LIxUTBV24WPCWpth7Ui04uEAaIl04vcnx7a3qz2/3sPRZRGsTD2R4xndD+t9nliR4P/wDPn/kYtwm7SKl3Yy7Az+50PtrMySm4AICkibfzewQUvSkKG0PA/kEirrHdqWDtjI1NMElZ+ulP30pzEG4HaPUU0mQvR0Qflo23QOxsLssgJTZIY9GvkHhWg3Gw/KwZKpW66WLgGwbxA+waLixQiR0Qn6Tsm57UUUf9OSs14+KRHJ2+hcyYs8yUYtXQ+T6nC0xs7/5lff4dpIQWKmf7JGqypTj/WDX0dn6gnz/3nvlyj9VjbnjS1Tro3t25xS98XChcncE
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261009223027099003)(261021130227099003)(261021133027099003)(261021121427099003)(261021123027099003)(261021135927099003)(4133799003)(18002099003)(22082099003)(260925021311599003)(261102123227099003)(260925021911599003)(260925022911599003)(56012099006)(261022115727099003)(261026135527099003)(261022113327099003)(261026130827099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?a0xlclZBeGRMQ3htRXlOamliSjhUYjd1WXhzRWlFUDY2YnBaZ3hHRE5iNTV5?=
 =?utf-8?B?VDl4and5UmJZQmJOU3YxOWFYeXM0NnJXdUExL1J0d0FjMGJXMWtybUhibldj?=
 =?utf-8?B?YW4yd0Y1N0U3MG5KZm1sd1pQeHdvK2ZrZUQ1RHpiM2tDVnRRNEh2NVNyZjdj?=
 =?utf-8?B?VEhpYXYrcitRMUZmZGNiVFowcm92eUtHK0RpaldkejdEdzE4eWxaSEQ5UFZq?=
 =?utf-8?B?L3VYRDlnVHJhOTFRU3ZnUEtVNm9qV1NpUFpSQTY5MVBsM2Y0eUdBRGtyMUJM?=
 =?utf-8?B?R1NVQS9IY1BuZVd6RGlSdUlWVzlDRkVocEVmREk1eFF4ZjdTSVc4aFFOaWYz?=
 =?utf-8?B?OFdvemFSWFZScXpTUEV6aWlzYmJPTkVUdFJ6c1pBa2tYeW8wRnlrK01aZkgv?=
 =?utf-8?B?RmJGb3RQTVZ0enQwSlJ5bnoya3F5dWRKS0tjZC9kK2RJNXRQTmh0ekN5aU9k?=
 =?utf-8?B?dUR1bCt0ZTNxNTEwUWFvbFJXZWZVMW1oN09DRE1vRW5kRVI0dFBRL0JmNmRN?=
 =?utf-8?B?QXQ1VlNIeFFUWFpaOTNyZnE0eWZvZkh6MThzWUc1cVU5QWQ5VmptWkFxcXFB?=
 =?utf-8?B?bnFyV2F4dnNqc3I5R3A3S3A5VjMreG4zTlhyTitwbmlIdDcyTjY3dnRLT0Zu?=
 =?utf-8?B?NDJ5ZXBUWFpyQ0NzYnVJL0p0aXI1eVJrZFhHaU55dHA5bGtuam5kYXpVZTVx?=
 =?utf-8?B?WDJVOGtWaVZFWHJBSGhWQVYwVTUxeUNjNVJjY1NjaUY5Tm0rS09XSnNzYngx?=
 =?utf-8?B?Sjd5OGIxak9OeVU5Y3pvVUpRandrOU9nNGhESURGWGhrV1pOSVhKSFVsN2VU?=
 =?utf-8?B?TWFNd3dUVmxVd3FPb1RmSU5RdXllcTNqN01NcGF3bUhWTlExeUFYa3pQNGt0?=
 =?utf-8?B?bVNoZnZ3ekJ1QXBacEhvT0paNjRXYWZxL29ySEpBUStnemdkUjN1bWVxeUUv?=
 =?utf-8?B?eGV3TmRLK0dyMEIydHo4eS9mdHI5VklvL1lkcnl4VVpkOURGbTdNUnZ4UUtR?=
 =?utf-8?B?b0IwQUdycjVNMkJzZlhuSmpFcmdPM3AzbWs3YU1aTlQ5Q2JqQmR1OThQN1RD?=
 =?utf-8?B?Rjg4dWp6NndLcGxkdm92M0o4aUtwTnZvb29jVEdIRSs2SnlpZTVDNFVtK0xw?=
 =?utf-8?B?cTBTMCt6RTFkOFFEcSt5N0s3L2kydG5LS1V3d2FLQmtTa0xaSEhtdk5OenFl?=
 =?utf-8?B?U044ZWlJNUc1WkFNdlVQdldQWFJxQWJVWFhKOWQ4V29TdndLVWorQUU2allt?=
 =?utf-8?B?TDBjdm1TdHJkU3RtZjlmalVLZVdYWUtQYUtqejg2K2NHSkxUTUdJN0w3aklp?=
 =?utf-8?B?VERnMjJnSHZRWmVuZXdhMTlyYmxkSWRDempicDgwbFY2RFc0VmJMYjVieHQr?=
 =?utf-8?B?bGdmR2lGMlloamFiR3Rxd3FvdXFtUjJxWEhweGppRVUveFA3UktTdVFsb0k1?=
 =?utf-8?B?cVNhRXViMVRZOUU0MkY3VWQ0TGl2UTFOTnlodFhyNGNVakpkRjZyZXZuTlhD?=
 =?utf-8?B?Z2NkSi9kRFNtMTR2NnBPWEpJNWhlVStjWlJyb0lqbGNpOGxJM05KUFR6TmJI?=
 =?utf-8?B?Ny82R2Z0Sy9jeHhDZUtiRkxkVHNSclZSMDNlUlBFR3lDZmNlZXpUZUFvaVlx?=
 =?utf-8?B?Q1hPZ1Y3MXZ1a2RlcUJGa1NOcWtYaHR2TjVwRi9LbkhhS2FTUnNpbFZnRVAw?=
 =?utf-8?B?ZjJqUGtZZkpCZEdkMHpqMnRMbnpkdUZaL3hVRWVuUHVTMFl2MStoakRoWlB2?=
 =?utf-8?B?NXFQcHI0NFRyZnErZHpQbTNmNDhQQTlyWGFvNXBzK1JTUUxHMVFZZXdRZEhy?=
 =?utf-8?B?NUlUTFBJR2QyOEFEWStvRlVpWHpyeUZBa0dmRHNoN1JGUEpBamtDNXhZS251?=
 =?utf-8?B?bzJISXA3ejZqVnhyZWovMW5xcTcyZVVWc0I5VmVaSHR0VGkrb25aMXJ1WTNV?=
 =?utf-8?B?Z3FyZEJ1c0dha0NkZHo5NFVveVRTdlhkQVBQbUl4SU40VFpFK0Q3NHhhK2lq?=
 =?utf-8?B?U2ZmWFQvanV1LzlUTWw0a0FEMTk1RmVJendnR1ZJL0liM2wxdHZsTVBGSldD?=
 =?utf-8?B?bEJISUdmYklydXZxY2dzQVpWcHZDdU1WRmExRVhJYXBERGxqNUhQR2Zha29S?=
 =?utf-8?B?K21OK1VUN0wyYWUyYUMxNzhya2w0TVQ2TGJnYmlLWGhCMzMyZklJOWU2ZFlo?=
 =?utf-8?B?YlpscDAxRjF2ME9VTGtwbm0yVlk1cWZOdlFMeGU3bkJwbUh1ZnpnTFRkUm9z?=
 =?utf-8?B?QnV2dTRPdU11WVh3bStLbUpYSWFTTlVMTGYyVmU2Z1JsT0FtWUFBZlZnQ3Np?=
 =?utf-8?B?R2lCV1RDS0FITCtXbXlMTXNRRTEyMTM1dkE2S1YzdVFGeTI0YWIzdz09?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b2ae62ee-fcef-46b0-a8fe-08df5bbed68e
X-MS-Exchange-CrossTenant-AuthSource: AS2PR03MB9587.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 21:52:11.3247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d1HgpKmoi7uxb86ZwyXgefwXGaE+h/MsdfUDA21fZ48L5PHEUv6iqvvLbD6PC46HO/kr/nMAwEkQsmDsRo0C8w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR03MB155503
X-purgate-ID: tlsNG-ef75cf/1797457935-A58C1AE4-60CEDF18/0/0
X-purgate-type: clean
X-purgate-size: 1726
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Robin,

Sorry, I somehow missed replying to your review earlier.

On 11/3/26 20:37, Robin Murphy wrote:
> On 2026-11-03 5:30 pm, Milan Djokic wrote:
>> Backport Linux commits 4bbd63eb685b and fd86b5944215, adapted to the
>> Xen SMMUv3 implementation, applying errata workarounds to prevent
>> nesting on MMU-600 and MMU-700 products.
> 
> Note that there were subsequent releases of MMU-700 which fixed the
> offending errata and so don't need a workaround:
> 
> https://lore.kernel.org/linux-iommu/4c4664b2427cef212a06efdd78a9faa8d9ded302.1773933699.git.robin.murphy@arm.com/
> 
> Also note that if you do actually implement S1 vSMMU support for nested
> translation already, disabling it is a bit drastic. The real workaround
> is to take care with the appropriate invalidation sequences - those
> Linux patches were basically just a reminder to come back and take a
> better look once all the parts of our vIOMMU support do eventually fall
> into place.
> 
 > Thanks,
 > Robin.
 >

Thanks for the clarification.

I'll update the MMU-700 workaround to apply only to the affected 
hardware revisions.

Regarding nesting, I agree that disabling it entirely is not ideal. 
However, addressing the required invalidation sequences, particularly 
considering the different hardware revisions and their respective 
errata, would probably require substantial changes to the current 
implementation and significantly expand an already sizeable patch series.

I'd suggest keeping the existing restriction for affected revisions in 
this series and addressing the invalidation handling in a follow-up 
series, once the relevant vSMMU functionality is more complete.

Best regards,
Milan


