Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47FD606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 16:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Y/lMKdTN
Received: from list by lists.xenproject.org with outflank-mailman.1540461.1718105 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeaaV-0004Fk-HY; Fri, 18 Dec 2026 16:13:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540461.1718105; Fri, 18 Dec 2026 16:13:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeaaV-0004FZ-C5; Fri, 18 Dec 2026 16:13:43 +0000
Received: by outflank-mailman (input) for mailman id 1540461;
 Fri, 18 Dec 2026 16:13:42 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xeaaU-0004FT-3H
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 16:13:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeaaT-009M8p-Ga
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 17:13:41 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b255b8f-8faa-0a2a0a5109dd-0a2a4503e222-44
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:13:41 +0100
Received: from [40.107.200.36]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b255bac-fae8-0a2a45030019-286bc824ba58-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 17:13:37 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by PH0PR03MB989332.namprd03.prod.outlook.com (2603:10b6:510:120::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 16:13:31 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 16:13:30 +0000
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
 b=rFj2j+w7Kv+AFgTDwfIRlFiy+v0KWiUMK++6nmCu0Uj13+a+b2kSh7SxPY7r7KKzs8bKJMvcr9N6KFfvFSCNd5BxNsL9jEXaXll9JEbXAJOGC3R+eZsSuYeW5EeCIKxwi8V7XH/7Rv2LHJWbYxjHcIc20UPD/tvebvGn5ph8wTqQVl3Ru76iJ/KZ+9VRQy1QTKkHohgIgaw8DSJsITpehFX81BAOHw5TydPRFUO4uJzoakzPv/XYIL7Zb9+SIDVJNG8FVx17JjJt7ag2CfRpU7et2eGv7T1t8ScMyb416I10nqHaRL925TmMpf1JPvTzIR7zK12TIxAhWUMQ4W56IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+NVX/bLl8lY4a/XlOJR5hTSmBI7g1BgtenHCpSvN5GI=;
 b=SQ2LTNTZKFAz/6aEIyvH69q0ZXbUDP/k9z+DBelmoLldhjGp/OZF/CWKFjK8ibAirN7TWcPb7BdZepeqthnNDO8cyB23xVmqQiW9IvZJP0eFZa+iZ/N/6a5lcsskgtEN6MRPV66fxm0Kzys2LbLu9e0Bt9ME6UEzhgDpXFZ5n/dJppqY4m7GjqCoMQNOE4tfIfVZXvEq0sIlnwhbbWVU8up6EK9EYWfMiD9OgvgENAFWWngPuU90So065GQ3KPG5qoIKpcQTK3LldG/oekW9Qo3JBnWzqksI76DR2tCwLseyfndnZnCd4P+sXCaMg5VfIPZEU6QIuuqU2dJHyHnLNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+NVX/bLl8lY4a/XlOJR5hTSmBI7g1BgtenHCpSvN5GI=;
 b=Y/lMKdTN3RZVVL+AQ2ki6SzeEtlRg129H4wJbanZEpdygI3JtVmQ5FKGw+KX/hXkusYOy6KBOcS18f4wTp6mjNFPaLKKCd5xEaoHbXtb2f4RZInydaPY6NSg/nfYLMOHG4vE5LiT5QPPyN0bqd1q1di6tTXZy3JE9e4Zs7YGTaA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <859710e2-2a3b-46dc-8b2a-a1c58d965e30@citrix.com>
Date: Fri, 18 Dec 2026 16:13:27 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>
Subject: Re: [PATCH] rombios: fix the LBA CHS geometry of large disks
To: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>,
 xen-devel@lists.xenproject.org
References: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797604580.8631fc262581453bbf619ec5b2062170.1a289951d20000b203@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0241.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::12) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|PH0PR03MB989332:EE_
X-MS-Office365-Filtering-Correlation-Id: 4cad3065-8867-4e12-6c76-08df5d21db6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Cnz+mrqFgN2xgNbw1SwK/VJsimZEXoUsMHotJBzulyoOKIcFxhbKbtHNckwINQWnsvcrA1xJ5pPak6gOIGRKYCcfbVZvdoYFcRU/eyIIcK7QsSsP1vsG4e6QYebdo78vRD6BNctnL2fxBZ1kD27asZF2idhgUi/6eDzIeh1ocDRnezftHOxp9XZ8LQLHuNMbe74jxiKyeICWEvj46qQ4LVipoLpMGkhlybZFbyXC3IxgAJ5hh7EHizqnAnMauVBjDx6SatvR47ZkUY56yuwwwLpVljJfl2pnFs7wRvA7AyoW4lW1bIKmCBq3NFnMP89o/pCMGCwxEg08lvlSl2uRmuwW5jv5RAC0VfYMxvQNq8BnrS6n6PGTV7x4wrsxmGbU6AgH20aovUtaWjqlIZ7VFa7txcJRhTZ1AYMSsGl6MdqNEhtv9j6Zb30olxU2q3Gczny9z9UAJTAX0RvJwvLpTHQOMXqr8XYr05X21w0ItHhqGmtRoui+1Frx2zyqOUVbvq0A2yigtHpghA0b32Xw8OkElvmfinLMDrwXEontqdN9iJgTMNbzql4dEzv1bEB6Tq6Dt0eTV/llcnkUgBSg/dEDzbIo6tOXZoQy40UFR0Qzd/VARDnGLhKz3Zsa6iB9fBg12sHfN3+TAl+clIcIfG1FUgWMG1VKgZ0Z9dGpMHI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WEtyMTkzN2k3N0c4VGM4bis3YXRScmk1WlpMMTQ2cjczRXpKZ0t1NHlpWUZ1?=
 =?utf-8?B?YXFpOWJtNUNQNEVOaTRFUUpTczhiUVVzQ1piYlQwWUxzTzQ5UjZwVEFGKzlt?=
 =?utf-8?B?STA0WTVYUmtoUjMreHhPTkI1YUlNQU1JV1c5UzJXcFpCUHBJeHdRRGVQcGM5?=
 =?utf-8?B?OGZiM3RuajVBalhzZ25Ra1lKcVRRM05VMFkrdFFxU2xGQ2dXQkthaFFzM0Vy?=
 =?utf-8?B?dld4Z2x6eG13MmJBODd3TUt3RHFyWER2enU0K20zcWtXVlVHdDJKTDNYRXdT?=
 =?utf-8?B?cS9QUzVMTHcvTUlLeW84LzV4M0hxN0xVUzRWV0lNYU9Cai93SXU1REJYQzdE?=
 =?utf-8?B?bkx1Q1crVitIb2FMbGJ6TDVKZU1LTFpmVGJGZjZ4K0RYbFYvdFljUEFOdWJJ?=
 =?utf-8?B?dm11eVVvSTlhaC8zSGpBUHRPREhiOWZhRXlSc0ZGU1FtcHV3VkoxQ3RGOTFu?=
 =?utf-8?B?aFBXaEZ1cnVTU2IwQU9yRnJaclo5L2xOZGdtU0NJNkk0V3NDY1RITE5IVExy?=
 =?utf-8?B?eEdvSVg3MzNNVTE2QStUYzZERTFzcDJCM2I4bW54UDRUSUk5dzFuOTQ1NURR?=
 =?utf-8?B?Q28yeXgyYWh6UHk3MzJ3WnFZV1dtUVFCaVNQdFJxc3MwRnd2WTZRVlFOby92?=
 =?utf-8?B?bHAxSGxOWVJyVXJGZkRBNXRSMFRyTkNHWEg4QzZlWkYrdVlZRnZOMWtoOWpB?=
 =?utf-8?B?VE0yWUVkcDdBNHkrWis0MHpHMHNvY2FKU0dyY2NrL1hYRFdSc21LVFZmeHht?=
 =?utf-8?B?TDlhR2VHdUFDU3VGSkQzUStwNEZYNUJ6eE5hNGtaRlNvRXByQTFxeWF4M01k?=
 =?utf-8?B?cVFIcHJybXluTWxoUmlyeEhYMHZkL2ZVaHFZRUhHdTlSY2JWWGxtL2g0K1JN?=
 =?utf-8?B?dzBnbUExejQ2aGdMU3NGbWFSYXBsQ3UyVWtUWjRIeHRxZ2pZMWpiSUxiMTlX?=
 =?utf-8?B?S3p4TFBMQjhQUUJ5NUtGbmltMi9tMk9ac2M2TWRONzJISzlObllIaHR4U043?=
 =?utf-8?B?a3ZPL1pUQU1EbEUxMUpGVHgyUVRZWUl0cXVHL1BvV3BaTDcvVGpaY0d4cnhw?=
 =?utf-8?B?RE1RVFgzNERQc0tEdy9oN1BvNE91RW1mSllLbmhZSVM0aHdQUkdtM2xXQjQz?=
 =?utf-8?B?NTVoRVNYYURkTTN4YjlCcmNHcTZuVytWcVVwZVdyTW9uY3ZYc3Q1VFVCMVBz?=
 =?utf-8?B?cWswNXFNUDg5Ykw1ZElvTWsyVzdhWnptVGpvdmw3S2xxTnBrYXYrOGQ1bFI5?=
 =?utf-8?B?RkZiYVJuSUFvRk0rcXdDcUtlbnRzR3dEbWJ5bDZab1U3V1k4cHZKTUh6Z2JP?=
 =?utf-8?B?dms3Z0NMaTN1ak9pWENZSTZIbXNYN0lIc0VWaHk5SFhCVnlZSUoxZ29qNjgw?=
 =?utf-8?B?ZHhuRXQ4TFZmb25BbnVadEkyc2NVdDh5eXhzNGdWQmVZLzVqb3VMM1NMR2Vv?=
 =?utf-8?B?V2t0VkRDbEEvYXJ1UjQ1dG1NSEorcCtwa0dWQy9PaWtDVEIrYS9mZm1yQ3dJ?=
 =?utf-8?B?YVd2bENJWkRqcXpIYkd2enA2N3pPY0c1R0FLV1lvbG83TE1jSEFYYUFoN1hk?=
 =?utf-8?B?NFpNY0NCWHNRak1leGJ3dHoxVjlrSXZuZmtzMWdiMm1MeWpLWjVGc2V6Unph?=
 =?utf-8?B?ckQ4OG8zOXlNQ0xNSFFWU1BmUHNEM0dZNTgxdXZ5NmZoWTQvODFJRG1pa2oy?=
 =?utf-8?B?SmUvSW8wbldmamdwVnBXWVhwaDBzQ3kyYWs1eko5OVhaZCsyTXdWK28xTUZq?=
 =?utf-8?B?STVxZXllYVdKTjhCQXdMSUlOcktqbUZqUm04bldaUXRrU3pxbDhVSXdHWnVK?=
 =?utf-8?B?Mlhsa1ljWmpFT012VEVtV1o2QjdENlRQcERFRCtKZnNzU0laK1E2eFNHSHpS?=
 =?utf-8?B?UEZzRnVZR0pxWE16Uk5HTmY1Sjk4TVZqRVUzTkJWY2MvbStzb2tabWhQd25j?=
 =?utf-8?B?OEsxajZTSU9aMkpMRmh6dFQwcXR3WlByZ25WYzlzRVZPSkVDbTJDQXV4VmJW?=
 =?utf-8?B?QVZCSVQwVnVvbXZ5YWplTUwyVVc4YWlYYmE4bm5nYzhRN0daL3FMWi9peE1t?=
 =?utf-8?B?SDF2d3RNUUdrV21jemlneTUxK3ZjQitpNFpUY0RIY2w3ZlNLWTFvTnNQM0hk?=
 =?utf-8?B?eVQrNDYzNVNDSGxON0JleDA3VTdyc0ZXRjlDV0kzZU42R0QzYVF6RW9jeW9m?=
 =?utf-8?B?MkNIK0ZwRHAxTGhxdStlR2VvdFpQc2xyRkdDVThPaGJSS2dKNE0vYzJIU0NL?=
 =?utf-8?B?aTFLWjNvSW9mWmJZY3hVeEpBcTh6Z1BzTG9McDk4RkorekdiMkg4RlNSUU9a?=
 =?utf-8?B?OEszalpLWTFrV1I5c2JkelR6aEY4RzB5ZlZGLytROEgxUmdrQ0t6QT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4cad3065-8867-4e12-6c76-08df5d21db6e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 16:13:30.8419
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: a92NvC1ysFImPrJ4VfryQXfpAlsTeltAjSCAtcawqJlayrAeVO6ngMW5Ze4CJsyPw0iDl0ela8+CujhC7ZnhXFXUnxGiNmZ8aILrdcUHLgM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR03MB989332
X-purgate-ID: tlsNG-33051d/1797610417-7428D4E9-1259D2CA/0/0
X-purgate-type: clean
X-purgate-size: 1770
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 2:36 pm, Emmanuel Varagnat wrote:
> An HVM guest booting with ROMBIOS from a disk of exactly 2 TiB
> (2^32 = 4294967296 sectors of 512 bytes) fails with:
>
>     Boot from Hard Disk failed: could not read the boot disk
>
> The same disk with one sector less (2^32 - 1 sectors) boots.
>
> With LBA translation, ata_detect() computes the logical CHS geometry of
> an ATA disk in two steps that can both give 0 cylinders. A disk cannot
> have 0 cylinders: int13_harddisk() checks every CHS address against the
> logical geometry, and rejects all of them as "parameters out of range",
> before any ATA command:
>
> - the sector count of an LBA48 disk is a 48-bit value (IDENTIFY words
>   100-103), but the geometry is computed from its low 32 bits only.
>   A disk of exactly 2^32 sectors gets the geometry of 0 sectors, LCHS
>   0/16/63. With DEBUG_ROMBIOS:
>
>     ata0-0: PCHS=16383/16/63 translation=lba LCHS=0/16/63
>     int13_harddisk: function 02, parameters out of range 0000/0000/0001!
>
> - the cylinder count is computed in a 16-bit variable. A disk of
>   65536 x 255 x 63 = 1052835840 sectors (502 GiB), or a multiple of it,
>   also gets 0 cylinders and fails to boot the same way.
>
> The Bochs BIOS, where this code comes from, still has the bug. SeaBIOS,
> which started from the Bochs BIOS, fixed it in commit 1bb3b5c2
> ("Add full support for drives with more that 2<<32 sectors"). Take the
> same approach: give a disk of more than 63 x 255 x 1024 sectors the
> biggest geometry, LCHS 1024/255/63, before the computation.
>
> Signed-off-by: Emmanuel Varagnat <emmanuel.varagnat@vates.tech>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

I'm surprised that we never encountered this in testing.

