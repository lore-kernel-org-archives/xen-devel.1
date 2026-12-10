Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEB0606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 22:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=cBa0mXLv
Received: from list by lists.xenproject.org with outflank-mailman.1522898.1709891 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmRq-0005Kv-DV; Thu, 10 Dec 2026 22:17:10 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1522898.1709891; Thu, 10 Dec 2026 22:17:10 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbmRq-0005Ko-Af; Thu, 10 Dec 2026 22:17:10 +0000
Received: by outflank-mailman (input) for mailman id 1522898;
 Thu, 10 Dec 2026 22:17:08 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbmRo-0005Ke-IC
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 22:17:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbmRn-00ELcD-Fo
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 23:17:07 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b24c2-bab6-0a2a0a5309dd-0a2a450b9dcc-22
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:17:07 +0100
Received: from [40.107.209.25]
 (helo=PH8PR06CU001.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1b24de-b7e8-0a2a450b0019-286bd11981eb-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 23:17:07 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH3PR03MB7412.namprd03.prod.outlook.com (2603:10b6:610:198::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 22:16:59 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 22:16:59 +0000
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
 b=iwoIghIjUzryvSirvB0uPjaN/MSKeUBe6UCXNwr2R8goEqmAgrFTK5du7WWJRIY1S7Se6QFTj2kgKFki50YgCeGRh0TI9zZH0I75DcLoPr5w8fMPfGZOsuMK7XlVfxXkaqpG+n3fjn4Tsp32XGM98jN1BKPCGqzhdXBv5oNbBEsMMTZMsVTro7sI+YrJ/dgyUrz02vg4fSjUlXEvBQMtNtkDq0qsozCMUQ0T0sNmvsvjfpUIZPEv7DYKZVHklzzGt4KrL4CRabF8Eh3NRwWrNB75YoGjO9Cwy/v8tFeruNS7IDc3Tdc9dNqeafu2OMs5wfcyaVOoec0jJtQ7z1sENw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e6pSr7AaKs9pdO+/nP+wwRW+gUSR2xXudlkkRZ18+ys=;
 b=iRtNYpzhycW7pI7f/tsHiImdfSN1lsdzezJEwoUAIZ6zHc+cKHnNuPJAkNavZo6pYN2cXX0TsbgeenzffgroqL74JnZGeTpCD7sD4qkjLepzwDgquOkN6W2apcdIrMR3Jh3NiSL8KCMrWONV3eX1EEmZQGJDmM5SvTr0ozDEzsg9AnZxYZgJgyxE5O1BXaAlAnXWe/5wF4jccM/I4aQQe/16jGQ9mdyp5Ot+jnAZ+cl/E2u5JaQYcrSm4UcubX/gYjme1LpHIkSPEWRk3QlY/u0Iu0KtZHZuoUAcofOMo75emc+AnnE/iF1imRrw+nYt2LPzDyuc9WLxPHs6e4WOWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e6pSr7AaKs9pdO+/nP+wwRW+gUSR2xXudlkkRZ18+ys=;
 b=cBa0mXLvjD5NNwzV1MG7BUn/9BLSx2JPm/uyPL0yLhEJK/tWeomp2qH77XRUsb5wmHTmqeHIL9+gozalFBZWgrrjdEs1879myFH/J803s7IEWBW02qRPPRvgGCQ50L1y6F+dHWRe5MtmrYfUjYLzpJ01casmjBEKYYHEduM8k8o=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <8e94e54d-d9c3-4aef-87cc-da4a1c0c96a1@citrix.com>
Date: Thu, 10 Dec 2026 22:16:56 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Subject: Re: [PATCH] x86emul: MOVNTI in 16-bit mode (take 2)
To: Jan Beulich <jbeulich@suse.com>
References: <d3aea449-1ed5-4709-a021-722b28028900@suse.com>
 <8e4f89e5-7f6b-4ed6-8b43-bd86e24a632f@citrix.com>
 <1ba78ca9-b32f-420d-8f2a-4fc847a37895@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1ba78ca9-b32f-420d-8f2a-4fc847a37895@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0538.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH3PR03MB7412:EE_
X-MS-Office365-Filtering-Correlation-Id: 8163d96d-e179-415d-2831-08df570b4f02
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|10067099003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	BiqUO30e+IhIGAQ1LmprsTQ1St/wtjdstbfKefhbPQm8DxyqvOW6NS9qsQElkC3s/W9h5l7GefDSvTGmangoGQ8fAG0HmOaDLJRnQSnroiQsFQ46WpKm87fFM8pogGGGb6kLKTPPi44IEs6K3bN51aUV9UHcMhW0/al05uzcXoV7TtFyAGKG6aNHxVKBCaeTutOP8sT7WeRGoCeSfpyEQykBNwfs5EkRA+4EwAj8Ebjop85hs9reJloJHHj9kNTRXyfxXEzMJF7DRKQivxwE95Abkt5zZZemwSxkb7o0BvNZ1KmUmE0xhhVBSsOKgT+tY2vK7gshvKb3qn2pUElgyWvoMOOxdwpVrKhgOCCOFP7nTfVn1uJCa1KVpP5HWWNH763zItTllAR6S0DUWcyp3X0gUbYQzMzWcY5zwU7qvfmOedZCp5eNkSxZDNGDuVmBJoRLQFcmPHQiBBkbtUEnh4SkcjMNhzgf5JwyByQ8ynZ5dAryu7KAirllR7aBl9h5TDldKrlMJNRBh8Om1rg79p2J1xaT/QhEm37r7ProidjkKpvdqFu+XAJFpSb8QkRw/Sizxf8zCcfbUHd/7xhu/LzT0fpo10OjlhautdWTkBrFLJ31eHV4BmooJWU2oqv3qYPWVxEcPbRXA18KDMS0ZWzA7ZRuS7RvaZ5aHAL2Atw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVM4VGpCQzhpSTR0MG1iTXdMbHg1SHBPVHh1NG5Ta2VEMjBDWjJPdDJ0ZXNM?=
 =?utf-8?B?a3g4K210OEdhR0NBWWZsbTRGVVMwSWpIT3lhUjhRek1rT0hUSUVtUW9RUVhZ?=
 =?utf-8?B?MjJCQ0FXeHZOd0FTL0RoL2REOC9tMjdpWTV1THRtNHV0aUYwR3o2a3lSMzlU?=
 =?utf-8?B?di9HeWtwRExMOHBjOHBKRVU0TG5UZk9KRFB0MDhER1FQSlQ5ZXp1ZkFVWHhO?=
 =?utf-8?B?b0N0SVBLa005ZzVaNEx1cWVXcndESFgvUlhwZmdlUzBlSU1tVDRZNDJwYkEr?=
 =?utf-8?B?NEEyLzNlUzBkanZKb1M1MjlYcForYnljRnF4ZnFoSTJlTFhJVFhjMHJKd3lD?=
 =?utf-8?B?YU1xV2hWT3FGemhsR3gvcGFrYWJDdnZWQ0lKSlREck81Qk90Ym10ZnlmdUMy?=
 =?utf-8?B?YjVKcjFKNG1KVTU1OHJhQ2N3OUdpMUhUYTFsYksxaklROGlYSUFHQTVOTFJm?=
 =?utf-8?B?SFp2K1lON1Jta0IyUE92aUkzdTJUSjFLOXdXcURWS2tSdkw0N2hhb01EOWVJ?=
 =?utf-8?B?UlN5d29XSjdPK1VaaitxK0grQW9zSjY4NGk0N1dwd3EwSE10SElKdzZOZzJK?=
 =?utf-8?B?WGI1WkVVTVh6MTRYM29OY0xPNjZwOGFpaEo3dlZUR0VXdkxxZGxtSXpYMGFn?=
 =?utf-8?B?NGkxRVZiODFwRXlmVzd6OGZaekI5NnZzSDlPZ2pQMldscmdTb1VTdHNCZU9u?=
 =?utf-8?B?SFFRTEF1VzYxMGVQWkhLYTVWeCtzLzJuK2c3Wjd2aE80RlVvN2ExalU0S0lh?=
 =?utf-8?B?UHllVVRucGc2UDRZbjNWZVZCcUcyS3I2WjNUK3VyVnZZUTBxc0dpZ2t4ejNa?=
 =?utf-8?B?SmJZaFNuWmRLQnVTUHpOYm9zWXJ2aXQrZUtmN2w5NmFaRjM4TDRxK3RGOXpj?=
 =?utf-8?B?Wk4vRVhINmxwZFRVRHYzSEc0eXR1azZNaVVtOUpVNE00cmcyemMvUTRBaDBJ?=
 =?utf-8?B?ZDJXcEVweWVxZ0Y0THJOYlJWMHNuUkFzcTZZdEdVc1podWdweW9FcklPdFZN?=
 =?utf-8?B?OTlRUFEvR251NlVmZUYzanRFd1Zwcm0zNGE0MFBTak9kQm5UZzE4eVRJSHU5?=
 =?utf-8?B?eElLQ0J5ckUrS0FnQ1Jsc0VEVks4RmR1LzdTNzltVGU1YldWdmdlcDhQdHJy?=
 =?utf-8?B?OFEvdEZ1dFhZM3JpOTVrK2ZPUzZ0UTNEMEVjdzc0R0dKNFZCUUM2VGJPTUtV?=
 =?utf-8?B?QnptQ3NGNlRrbXh1azVvSmd4bGxHSTcrS2pFbnJnYkh6elR3OWh0Yy90R3RQ?=
 =?utf-8?B?VXdJbkVjaHVVUmpyY2QweTQ1YjNPVDZ1RTlhS1B1cWRnNVltdk1sUm44LzBv?=
 =?utf-8?B?VEozNUUxZjlWek5yUHpXUldsdmVWdnpoeHpnYk9Uc3oxdHFzUk9yNzBKVjlD?=
 =?utf-8?B?WjY2YUZSbUZJSnNJLzUxTjI2NXhza2RKRWlqd0QvMUVUSWx0bGNWN0U5NnRr?=
 =?utf-8?B?ZHgwWkQ3TElaK1pFdURvRU1NWWpVaktTT0VoRkVtWjdkYnViNkhUa3dpQ0ZE?=
 =?utf-8?B?VElvNFEwMER6WHZaRHYrcGhqdVpsQnI1TFU1MFVmMUlIS3NaQTllaFQ3Sis0?=
 =?utf-8?B?MGtSV25ZdUJjZzZCREI4R25kYTdvRms1OEJubWo2aTZUYVVKVVlMMm5aUE5s?=
 =?utf-8?B?UHhNS2FqNWpFWFhDUHZVSXZncW5xR1liZFpQZ3UzdzBWV3ErZDVwMy9SK3E5?=
 =?utf-8?B?Ny9IaUlIOGI1d29yYTQzcTNBVVh4ZGVsRjEyTGpyZForT3FJdWZjbFpEWDhM?=
 =?utf-8?B?cmFvUENPUkpCNEtydDhZLzl6aDJneVNWWTRlbUVRRmlCUGNqcWw2Ykp6cW1W?=
 =?utf-8?B?dWxjeFIzTjNvTVhHOXNGanl3dnVLUXErNEU1NUxScnZRTzlTZmVyZzk3SWpG?=
 =?utf-8?B?UCtSY0Y2c0R0Sll1cmtlaVZSQTNOZ1lDNU9rODVIc3NBNzNDOHl4T2hkcGpT?=
 =?utf-8?B?Y01hbnVCOHdLY014UG02a3NPRm1tZE1YM3JmMWpkcGF0WVVnN1ZlT1Z3Tmxu?=
 =?utf-8?B?VGlIL1YwcFEvdnpqeFRhQmxhWXlyYUl5Sm8zT3Nwd3ZTT1lpR1p0c0taR2Zv?=
 =?utf-8?B?RmR6OFM2RkZ5a1V3eTlxWmJ3cGIyaGFJaVFMeFFGa3hrVi90Zy9ING5Hb1di?=
 =?utf-8?B?MEtXRTN6VjBaNTdUa0tlcVJYZGJNS05ta0JJMGhRaVB4dGNsSmhqVm1lenV3?=
 =?utf-8?B?bDVIVW85Y0NoNVJ3T2FLTmlqczUwZ0IwcDlHdVN3dzFCcG1pZlVENVU3OUtx?=
 =?utf-8?B?MTI1dEpBenZ2YS91K0tic1JqNWE3ZWdMenhLSlV4c2JpZStjN3F0Sld5cnNC?=
 =?utf-8?B?V1A1SjFKbWVZelRWeGNqQ1VEOFAvK2lzbUFlU3hRZGRySFJuOXBHWnRvOEph?=
 =?utf-8?Q?qoTvMd7KZGe3vtaA=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8163d96d-e179-415d-2831-08df570b4f02
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:16:59.3365
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0IMYpgtmKm1OHH06l9KhXfFiNq6ihOVNrd7CLcDac68q8KcgDK3Ylufn4VxK1ctXNzs9Dxlgptou488akQIpMijVmVcST1/ELMZCFkXG544=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR03MB7412
X-purgate-ID: tlsNG-42698a/1796941027-19AC09EA-F18F2154/0/0
X-purgate-type: clean
X-purgate-size: 1410
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 11:55 am, Jan Beulich wrote:
> On 10.12.2026 12:28, Andrew Cooper wrote:
>> On 10/12/2026 11:17 am, Jan Beulich wrote:
>>> Commit 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode") failed to
>>> address the MOVNTI issue: Adjusting op_bytes has no (useful) effect (for
>>> non-SIMD insns). It's dst.bytes which needs adjusting here.
>>>
>>> Fixes: 372da9b41e0f ("x86: add movnti emulation")
>>> Fixes: 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode")
>>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>>> OSS-Scanner-ID: ANT-2026-ZTAD0WWT
>>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>> Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>
> Thanks.
>
>> But it does beg the question as to why we have two different ways of
>> doing this.
> To a degree historical reasons, but there's more to it. Non-SIMD memory
> reads are done (as far as possible) ahead of the main switch(). SIMD
> ones are done below it (again unless custom handling is necessary).

This alone is one of the fuzzing bugs reported.  We read the memory
operand (inc faults) prior to deciding that we don't know the opcode.

> I'm not going to deny the possibility of making this more uniform, yet that
> would be major re-work.

I wasn't asking for it to be done now, but the LLMs are proving to be
very good at finding errors, and the complexity does need reducing.

~Andrew

