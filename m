Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 719E1606A32C
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 17:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=rHsJtB5Z
Received: from list by lists.xenproject.org with outflank-mailman.1510858.1703433 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYoM6-0002xf-GU; Wed, 02 Dec 2026 17:42:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510858.1703433; Wed, 02 Dec 2026 17:42:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYoM6-0002xY-DN; Wed, 02 Dec 2026 17:42:58 +0000
Received: by outflank-mailman (input) for mailman id 1510858;
 Wed, 02 Dec 2026 17:42:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYoM3-0002xS-WD
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 17:42:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYoM2-00DW4E-IM
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:42:54 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b105890-e002-0a2a0a5209dd-0a2a4505a83c-14
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 18:42:54 +0100
Received: from [52.101.53.18]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b10589d-4cb1-0a2a45050019-34653512b40f-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 18:42:54 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BLAPR03MB5409.namprd03.prod.outlook.com (2603:10b6:208:290::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 17:42:50 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 17:42:50 +0000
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
 b=FbApHqLG4Cq/jmg2Sf2umyL0HDz1SgGrlnBtdn5055Tp2edo+nzNBvlJuFjOAp+rTzEyoazmDZzILYDS0X68f+PxHoqEg5GeP8/oNokW1AOGqIk31oXWb358Erg/F+AAGqqHSo7qM3r7Klf2cTO8ZCbtawRPdGiDLoQh5w90pkPBNswfQOj7zGUsFYZIFjzWJZ/6nRds3zPbyc6hIAHW71XstcWGTT1Qz5jj0xPfucLP0I3yuylo1N6WIestLg5zTuikJO9bHVlll8tVJAyGBUeBm6h9NFAOKnZxzY5QIWW9hxMzhdGOf3cgQPOY9Ze9czRyTVXwcUtg2HZ2Zl5gqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QZXv5QBy3s/eP7oqwAbHfhIQTO0NlG9OWGgzxgPvyVA=;
 b=G08wZPEntsTq8MJqNvB5lAXCAHshmY6vpnKqwQPW7kcH1hm4jlHx2LeIhjqdYnU9/4NIc1RQgXHcc+/FVU1ef/BVkYxnnSMyHr2R+WanAmwwn4TfGj+KQ8QltdhF7LyS6ycY6uR20XWwg59MuHOY7TkyvdW5PkyT8L2TVU9BzBJGfa06oEMJsen6nGFWJCSygU/rR3rsOjLdubxX6Rt4VioHJ0Zh3bgRld9X5LbGY8sT0ywsgI3wMQYaPU2cHK/f+UAPhdG6boeL7EnBQOKA7R4J6YiocD5pDLdPDbtaJwDQCsuc1SJdURphn4VSLVGdDrQ9bc5QHSalxB7jC/AQsg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QZXv5QBy3s/eP7oqwAbHfhIQTO0NlG9OWGgzxgPvyVA=;
 b=rHsJtB5ZME4qy0lHCmbtHefn2LO2kgd4jQzTqezVXVIVXuJI8Y+d/RwKda3o/v9wQ7jnlfdjpGPLEIewR50nneD4f7MWmBUmY4K+iwPfnO/ZRR8CBZwpruhWuGqaHf1F494688TTdtNfotrVY4NeillpJUhykdQ9rdPu/ERFkSQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <130c5f0e-73c4-456c-b7c9-38aa760bee03@citrix.com>
Date: Wed, 2 Dec 2026 17:42:46 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Jan Beulich
 <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, George Dunlap <gwd@xenproject.org>
Subject: Re: [PATCH] x86: Fully remove MPX support
To: Teddy Astie <teddy.astie@vates.tech>,
 Xen-devel <xen-devel@lists.xenproject.org>
References: <20261202164759.1007512-1-andrew.cooper3@citrix.com>
 <1796232550.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1796232550.8631fc262581453bbf619ec5b2062170.1a237cd9a050006ba9@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0258.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BLAPR03MB5409:EE_
X-MS-Office365-Filtering-Correlation-Id: a0e2d3f6-6e05-4b11-a602-08df509baf6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	lk0PyuhlFB6v0Y4dVNsIsJFi3GAD96jzp7R5vEmRGDyJKutG64cToyDfYx90txUhoDdd1g7NRKownJQ12PPefcMiyOxAq+poJFmauWI2klX9UPf1ylXCHFKLzpbfu4uwbwOJauAPcMr1I0ksiySmrYLqvINYvaPd1q/FiZEHPZZ93E79WKEPkAMsqREQi9CwgMUTEjqfCO0n10i2Wac2XrMxAlvtqg7U7QYwE4+J7dFattXRGSskE5CdboYxrOgBz7aMw266NPXezP8YWfVMUvw3I1lp3StbFFBdLfXqUYvL13AwFeex7uzwavqFgI9H1CsilEKanzdEhncNAyiEjGm97A+SSSKX4f5uO9DDbnbzrNhKEB/UDEP2nGZp4W9CZnE1Uz9Nlie/Jp7kBWnFnn9/jtWP4G7fLimmiIFlsIu5bqyEUO8O6lhozqzJ8tnvrte+59ml7VBDrt9RwB0m8OqvxGCd/LDO3Jj3lNxYhSzaDFflLUpIpIdLHXA4y775wF+QEdnkRw+jtd6jfkxuLOW02JF59gzL6IENpa3Oin10puzAzHJcsI7synvijG2br8cIUHIr8fvJDK/SiZCSzrOkbd8qEcNotpB8QquhA+6wtc/onI2jQcvmNvjRjKkZx5TPpw5dKqm0SNdMT19OySKZF18065Dm2bhXfdjI3+E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TXgvbXpKWWdBOCsrMUV0d09vY3haOS9xZDVSeTBmM3hGZjhvU3FQQldUMjMw?=
 =?utf-8?B?UHEvM3dpeGQyOGdUTkVhTEZORlk0eW1OOWIvSnJWZ3RZRWNhbHhCa3Zpd1J4?=
 =?utf-8?B?d0Q0ek1yaHp1QjRCNUNiOE9naWFpZEw1SVBoTEZmVzNnS3pSc2RaRloxdFhF?=
 =?utf-8?B?RlVPZEpEYnF6VmRzWnBuUy9qZXE0U1VZMEVUL2NuZ0dSVUxBYTFEUUR2OEVI?=
 =?utf-8?B?OWEremdzVGhyUThZN3c3cXUxTmZPaEd3OXpMMjJpT3Fzbm4rc1ZKZ0JDWDcy?=
 =?utf-8?B?MjJocnFkeHNRQ0orSVpSVzAwL3lZWnQ0RENXQVNSN2ZsMWlJdjB1cWEwQ1Ir?=
 =?utf-8?B?RDUreDU4cXh2eGowaDJrcTFvV1hPaWp3aTZVNnJJR013ZHZ3U25hS01KS25C?=
 =?utf-8?B?V3hLcWZhcjBVRE5DTmNJbmxyUk9QZkZRWm9VVUZ2aC9UZCtqamNScXQ3UTFE?=
 =?utf-8?B?Qk53Yk43d0llRWxod095S2docG4wdVRqeGowaGNUTXNyTGt0dkJtQlZ6a3ZQ?=
 =?utf-8?B?TjRhRFVmN29ybE5FUis1bXpLeVlpSGt3Mis5d003MUtCald4SkI5MGx6K1B6?=
 =?utf-8?B?dG05U1VYblpDelpURW02Vm5XY3RXYU43Mkx6VXRTY0ttNjlxT0hSR2hjK210?=
 =?utf-8?B?U00xTnBnTXBBTDBHQW92bkFabUpJaERyZDkxaUV2MlNTZjlCSHM4bURYNG9L?=
 =?utf-8?B?MmhSc1FJUnVPQlZlUDROcVdIdExyNDE5ZUR2YmlldkVCMjBzWWhFZDkxZnV0?=
 =?utf-8?B?TlMwYnNhSjBZcnlSa1c2T2ZqZlg0WVpMQmNmL0dESnNKdE1EdmE0UThPcmpJ?=
 =?utf-8?B?TmErMWVEQ0JDWWx0bmc2MEMyZ1FFd1BiVGpYejVmUUxkcENYQUdVMWJjdks0?=
 =?utf-8?B?TVVtSWdYL1M0NmZpL2VCVGp6WlJzMXYzMHpFODVsMUYveXJIT1RVY2pOZ1dX?=
 =?utf-8?B?R205a01lOCtLckhhMWYwTmE5MTBaVmhaU1RCV0drOEpNdDNuVXpKN0xTWHU4?=
 =?utf-8?B?STF1bUNkVXZVRmtoRmt2aVRBRU12SVJoZ3dKWWFlckVMdzBFanhmTWJwbndn?=
 =?utf-8?B?YTNTMGhGenJrRkppek4xZ1RlUGg0MUVXekNoVzVNMWxrQ3p4bCtXNFBtb2ZM?=
 =?utf-8?B?NE9VaDJ0dkV6V1U0OFhibUJWcENLMHNJYzFHU2FQYlNwdEN3NWkyRkYyVFhq?=
 =?utf-8?B?MEtCaWkrV21WdmlNVTBlWGYveE9DU2hoelkyOGtpUGQ2QU9JUU13RkIvNjVC?=
 =?utf-8?B?dm5FRi9zQVkvMVNKTTFyMWVmY2ROaGpCMjNKUndHUlJkMldDY0l2VlBWdmo4?=
 =?utf-8?B?a25OOEdqT1JrUWVqcUthQ05tM1dUd3NIc0UrRnNaazd3alRkS1lMckUyVGto?=
 =?utf-8?B?OGhDSldUQTJVblM4dHlIN29ib0dJaXhPZ2VEL1ZZMStCWlNyVDVZRy9nQU9y?=
 =?utf-8?B?R2VsU0gxN2xEdTNaYTFhRW1Eci81WGdnTmFrK2VDTDRzakVEWHlSdlk1UENS?=
 =?utf-8?B?eTdGSXVGSncvMERyc2ZXZmRCRGxBaWxlREpvOUl3dHhmRmozbG82YVhTbk9D?=
 =?utf-8?B?NVNuK0JiSGswYWhvUTZCcXVySE1tL0RDUlNiQlFNTXRpeGMyQkpVUUNWWXo0?=
 =?utf-8?B?MWNPSnV3MWM1T2tBekJSM2J1QnFQZWZBbC92b3pWT2lQTjQraFNqMysvY2tM?=
 =?utf-8?B?NkFZRzZTUW9wNGNLbUR2elpMN3dnRUdXR3diTFZLVk01NU1pRE5JbXNDTnM3?=
 =?utf-8?B?UWo4Y2xEL0g3UDVWSllIREFGUWxsK1E1dm00Y0JENkNqcDdyWlVKOTAzUlRt?=
 =?utf-8?B?WjNHWlc1cXJoTWtnUDMzOXJPZTNPVW1xVWJwV3Z2VnRGMUxLcTlvamd2OW1t?=
 =?utf-8?B?dHYyMUtOMnhIOUFINTdadkc0bW1IRWwvZ3Vucm01aVNERGN2bUNRZlJ5Y2JG?=
 =?utf-8?B?NWhXMGx1UzRYRUg4UHJQQWhTM09FdVd5WUJaQkJ6SW50ZXA0a0RQRmRxUWVz?=
 =?utf-8?B?MlBXb1lZSVF3NmxWN0l4ZFgxN2UzZUJzaWJXR2RXWlZzSFpad1NQQVRBdEVy?=
 =?utf-8?B?bzdkTEpCcldIQStUZTNCOWJMdUFGT1ZWU2hkNmc4R1RkdWErTmhhcThaTWtj?=
 =?utf-8?B?WWZBVENEcHU3ZnBoZFcwckRITGdmOThJRklpaVhOR005NWE5YWQyVmZ5a3Rh?=
 =?utf-8?B?WGlrN1JKZXZlZ1ZyVG5MTjQ1MmJleXM1cjZYc0wwWTFWTXFBeW1pc2NraDMy?=
 =?utf-8?B?RW9QSDBha1lkNFN4VDNjWWpRcHdZaG04RVRIN3NXL3RqWURraG9FL290Mis5?=
 =?utf-8?B?SlF2YStwTWM4SXNFcW13M1lZaFV1WSt4b3hXSEVNMGRlRTNxMFV4RUxMUzAz?=
 =?utf-8?Q?ILBFwAAa42Z3KEko=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a0e2d3f6-6e05-4b11-a602-08df509baf6c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 17:42:50.4351
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kp4gmD1670UvNTd29HGPK+ZcvYbLM6/yqQ6tjxvsMEJCGsRKmHYgNBhs8UAOA5P8CqhQem/WpXbErS7+tTR9K2yvX+YAI+yyG45MhUEZMAQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BLAPR03MB5409
X-purgate-ID: tlsNG-c201ff/1796233374-24F1F2A1-88CD3D61/0/0
X-purgate-type: clean
X-purgate-size: 1767
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 5:29 pm, Teddy Astie wrote:
> Le 02/12/2026 à 17:48, Andrew Cooper a écrit :
>> Intel dropped MPX from hardware starting in 2019.  GCC 9.1 (the same
>> year)
>> dropped support, as did Linux 5.6 (2020).  Xen ceased offering MPX to
>> VMs by
>> default in 4.14 (also 2020).
>>
>> Aside from the substantial performance hit when turned on, and the
>> hardware
>> spilling mechanism being incompatible with C (i.e. the primary target
>> for
>> additional bounds checking), one problem with MPX is that the BNDCFGU
>> register
>> cannot be accessed by anything except XSAVE instructions.
>>
>> The emulator needing to adjust BNDCFGU places a burden on Xen's XSAVE
>> code,
>> and on the forthcoming ASI series.  The time has come to get rid of
>> it fully,
>> which also allows us to stop allocating an XSTATE buffer for the idle
>> vCPUs,
>> for which the emulator's MPX handling was the only user.
>>
>> Signed-off-by: Andrew Cooper <andrew.cooper3@citrix.com>
>> ---
>> CC: Jan Beulich <jbeulich@suse.com>
>> CC: Roger Pau Monné <roger@xenproject.org>
>> CC: Teddy Astie <teddy.astie@vates.tech>
>> CC: George Dunlap <gwd@xenproject.org>
>> ---
>
> (...)
>
> xsave.c still has some logic related to MPX
>
> if ( cpu_has_mpx )
>     check_new_xstate(&s, X86_XCR0_BNDCSR | X86_XCR0_BNDREGS);
>
> Is it intended or should we drop it as well ?

That was intentional.  The whole function is behind CONFIG_SELF_TESTS in
the first place, and it's not really about MPX, it's about cross
checking hardware against xstate_{un,}compressed_size().

We could drop it, but the test gets better coverage if we don't.

>
> Aside this : Reviewed-by: Teddy Astie <teddy.astie@vates.tech> 

Thanks.

~Andrew

