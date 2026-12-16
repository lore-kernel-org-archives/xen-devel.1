Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFE1606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 13:05:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=YR7J77B1
Received: from list by lists.xenproject.org with outflank-mailman.1534328.1715751 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdoh2-0003Ua-CG; Wed, 16 Dec 2026 13:05:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534328.1715751; Wed, 16 Dec 2026 13:05:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdoh2-0003US-90; Wed, 16 Dec 2026 13:05:16 +0000
Received: by outflank-mailman (input) for mailman id 1534328;
 Wed, 16 Dec 2026 13:05:14 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xdoh0-0003UM-7D
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:05:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdogz-001IyB-Jj
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 14:05:13 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b228c87-bab6-0a2a0a5309dd-0a2a4503b5c0-20
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:05:13 +0100
Received: from [40.107.200.31]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b228c88-fae8-0a2a45030019-286bc81f4e41-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 14:05:13 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by IA3PPF632A5EC2E.namprd03.prod.outlook.com
 (2603:10b6:20f:fc02::2de) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 13:05:10 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 13:05:10 +0000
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
 b=Mg8BHN0DSCSErqdu/QvRyWqsoGBsWOSCtpXnIReodJD+6TrIQTDEPiaQwr2k0Px7L/LinjPpRkG9RzMrLGyKDGkCh96rdtEph19ZPtE67b+fFP2gYXHUam4z6L9YF+jq37oEfKRgxDQ4M0G1mueCEjGxqRm2FZ48dk8j5H/qW+J3RhfGVqS8s/rMGD1UlFSd2Gcj8VFJNUJs9hgmYk9lDUgO+rZWlWr63xRqz83nCTLIp0WB4piZikLmwwbhgQOlwwMRIHgVEatJqSILZpTGU1l3lMoHabzShNkU6re0QmumWLPBD82yjPTZbEKnXct6kpl1PM1B3dDd+CNOfq0EmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+flyJ/9Y80Ru7BNgs/s6THznal0GQKJf+FkuPKsP7xw=;
 b=nslwhQhoJJ+7Am156lInyLY3ws+Ro6lulpi7oud1Tkc8ogMvEE0JcHBmbEj246fHUO+YqQYEOJIb0yCNWdHK1Pj2KNV2OThdsmcyT3m8obQBX3N0ADA+zMfj+LEk/Xr6VLmsDymtPQFg9S9CbZTJNuwhG8QJ71a2ol05KJhJ+O45iiwesb5/bJ+UILtz+CeN+oTEzCPGEYuMbJ0qx+UeoPq5hClzMZpJsicVqdGorW2+iDCenTYBn+658BgRPYYMeo647MtelsEPdu0Ksuxo+YDzD4Iou45sCGmHRX9YUg1qOnbuUhoEFHCb2CGzXiKhrT+/ZI6HGB9xq6MzcYPzyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+flyJ/9Y80Ru7BNgs/s6THznal0GQKJf+FkuPKsP7xw=;
 b=YR7J77B1oZwqCB8z4xS0U+/SuFwxJ/c/e3F2wPDxSXPp/gkerHitWhQVJRMFr6vJpiGKkimMzUgJrddWFA6nI+91q/jfS6Sz2ZldCr+FutG4+0C3ZJuyw4MCuIQZumH42svPJKFWO0jNvoF2N0CYux2beY22Melo3Hcwr9BRqJI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <7fa7ae9b-5f2b-4f0d-b7d3-36334c4ae2fe@citrix.com>
Date: Wed, 16 Dec 2026 13:05:06 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Jan Beulich <jan@xenproject.org>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
Subject: Re: [PATCH 0/2] Fix wrong xcr0 observed by guests
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0044.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:152::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|IA3PPF632A5EC2E:EE_
X-MS-Office365-Filtering-Correlation-Id: 6f9b154e-f351-4cae-3007-08df5b7536fc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|261022105027099003|10067099003|261028144727099003|261021121427099003|261026121527099003|261026140227099003|261021135927099003|261102123227099003|261009223027099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	KTcMSxBx40CGYmoOhHsKTzAcYgM39tmol6wCwA1P+zajcEMeaSl3ievHKsg5o4OWWnX5xii0Kec5+EglTgPqwbNEGQRfkHqrp/23Asw376JGiBWJ/h2sl1eSXYNLt+V9Ns73A49VqyKY+ostAKecQT9KQ5J6bzA33WUMc2AzqW28Hlf+Qz5QKCV3ODRqrRYVgpMxfzfR2p9MkNdLs7ikTD+BgDH1EUGaXCS10uErXDJYaN8aVDBWedNFvt/l6M56zzc3Eye/53NJe4TS3lHGh/WnKnZDb1IOwl8fleyAhJE/PP9pIvOc9Gvw0DgHXHSMdmGnTL4E0X+bn2MHa59xYAGsbqIiLlhfI76KAlgCCd6LOHhFbFl89cU1oX6n1NohSNObJf4A9HAK/6JKqA3Vqgo2lorE1Q4dIVzHEf9q3ewxpwtFDNFUIBzBmzbA+eYIBMWfFWs2nwZ+VhxG1+y5mvvnw+Y989+cizqOzWN6uFD4E4JJ4I+mA5PSQ65D6nSnbn3eV1m8kZGK9NKapf8siM6QXTDJeuclJ/65rsLBwZWiewboGh0e51/R8kBC6U8by4tj/tcnFQDkEEwrZaQ8s6vHL+nMlf/k6Km8UhMMMZJn1uUn3qZ9azWoX9wAh0nj7YatS0Xj6eRFRn63E5uOE4QY+jS5lXouysNqrUkUAxg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(261022105027099003)(10067099003)(261028144727099003)(261021121427099003)(261026121527099003)(261026140227099003)(261021135927099003)(261102123227099003)(261009223027099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R2JjcEh3OGRpZldsalU5NVU2akhUNDdDV2F1S2tHdndVd0x5dzhjOFpOY2Y1?=
 =?utf-8?B?Z0FDb2U0YnJES2I5RWovbzJrZ2xNV3ZMOTZicVlRVU80MExOaGh6S2d5VUsx?=
 =?utf-8?B?TjZldElNZ0ZmSERraGV2OThtVWJxZG5mRVoyWjA2cVc1bUVBUjZLbkNRZUxk?=
 =?utf-8?B?UVZZRWtDNHNHREd1UXFwbVAvYlVTYmNwUnFvdFRtN1hFb0Y2US9nV3ZCcEF6?=
 =?utf-8?B?V096NEtUL21jVmZHUi9DaHhCbDdEdU5mWXA2TU5nUFFLMHR3YzRUb1dVQS9T?=
 =?utf-8?B?T1dyVC81c0srcEFFcm5CZllDZkZXZ01Uam9WYkwzTkRndGdKRzBLem1HbzNr?=
 =?utf-8?B?WGxETlhWbUY4Y3hzVCtiVW9ORGdtYmdIOHBRelUxQkpscDhmTUI4a1lkVEx2?=
 =?utf-8?B?Zk9oTm5DTFR3Q2x4WTVoc1Z1eTZocjZ5RU5GVmxJRVltTnZqUllLdjByc2ZY?=
 =?utf-8?B?a2xTdE9yUXRhRlJDOGFpenpCWWZNSm9tZWhWSUg0WDRuNElPdExZOU5FRUY5?=
 =?utf-8?B?Y1NMeGpMVG0xYy9IZFkrQXI3Y2FYa2YwMU83LzJLYlhzNTI1dElrRFVKSXVE?=
 =?utf-8?B?Q2krR3VuMXA1Z2Vrb3hwa2ZSOGh0R010Z3ZGRHR2OWNXT3A2cXcrL0h3aGVo?=
 =?utf-8?B?WTMyV2crMUtoeTZRZnNWK0hXNFRiSTFBQy9EWnIyLzBZZjRMNWhPS21na3Zj?=
 =?utf-8?B?U2hnd0JVdFBmR3JUUlovbHd1WGdlWkhyc2RYMjhtdW5JRTNSQk9XVWRoeCtK?=
 =?utf-8?B?UzJCdVYrbVBISTBWbXhzeXo3VXN2Nm5yQXhGU1R0b3BLTmY0cEFNVDRZZFdB?=
 =?utf-8?B?dlZGMUpWV0pBUVVGUnQ5RE5xRmpBZ1dXSDkxM3l2S2wxa1dnZTQwTWI5WDc3?=
 =?utf-8?B?ekJzcWR4cUQ1MkM3czUxWTVaZkJTWEUrOXY0clgwbnNHMHRkN1YzRTQ1RitE?=
 =?utf-8?B?T1NSc2xmaTFCVlhDNmN5SFI2RUx3bkVFbk1SY0ZBMXIvV0R5aFRHWElZTFJV?=
 =?utf-8?B?a0tvTSsydkFVS0Q4MUlTM2RqTFFSL1prR2pVMllYRURkNXBtZCsrWkxMTWVG?=
 =?utf-8?B?UmV4VW12bTA5ZERDaCsxbzdwdmp4Yy9BTklmUjJZeEFoY2hIWHU5Znp5bUVY?=
 =?utf-8?B?Y1dXL0ZyL3MyK00yVFcya1ZuZ0h5MkUxSkUzMkV1VVNlVHVQd2N5dHRrYm5a?=
 =?utf-8?B?REJoWUdKRnUyRlFXMEhORkhkUXpmOGJCcFp5cFEzcUFEZkFhcDU4QXhzMkNY?=
 =?utf-8?B?eXg1blY1ZU1HMHgwbTdyOTVJQy8zbFdSTXpwZTZuMFFhSnJ6STVLL1pXNHY5?=
 =?utf-8?B?VkhaS1RCQVN6K3A1VUJjWldXRHNzRDdpdXRBejRpQXljeFNPYldObjVzdEtw?=
 =?utf-8?B?VnhkTXlXOGZEQWYrWTh1dHVLYWdXM016M1BKdEZDcy9NRUR3NUxlOFBjQnA4?=
 =?utf-8?B?WXpCVGhOODhITGFoemJTdnQ0bVFrNWs1bEVRZUVEMTRqV0RkenBPZk1PL0Iw?=
 =?utf-8?B?TzBQdFJtcEJVS3hSdEt3N1V1OHJ0YlZjNzdQdjIydi8xanpFUGFHdlNGa3ph?=
 =?utf-8?B?em5GSm5aVE1CVE13cXdkWUtQOXk3bFBSYWFLOENUMnpHRmZqWHZ3M3RNNmVm?=
 =?utf-8?B?Q1U4cWV6cW1JZ21reTc2T3NPbGNwaDlIM0RYdCtReXFCRStUU0dya1ZyR3Vx?=
 =?utf-8?B?VXpDb0p0NnVjb2xVWDV3M2tCNlRwOHhyQTY4MUNSQ3NZTFFjcWgwc0dvTWNj?=
 =?utf-8?B?ZHpoaUh5V3BiV25DR3EwQ3hQamhmZnJpVUZ5SitPZWVOc3lRd2hRWFdGU3pt?=
 =?utf-8?B?eVF3eUt0NkVQZkpmNXkxUGNrRVBhL2J5L2hrRFhzaGdBNTBoUmF5Z2dZU3pp?=
 =?utf-8?B?Um00VyswZStEUStLTEdkS01wS2VycHBLbzI3K1dlMXE1TmhXeWhPMkVmUUYr?=
 =?utf-8?B?Z2k4b0s4NFhPVkdpdHIvN0lXT2dqTWt1cFRCTjNlMGx6SjIxVEpNREtORm5h?=
 =?utf-8?B?RCtvbnpsbk15YTZVblo2cCthZ2ZzM040cWwyQWQ4TS9RT29FcmkrbS8xSVBo?=
 =?utf-8?B?VjhFV1NkVzRDVUorZ01ML2dJblNqR3ZmR3Y1Qm81MGNjMXRUMERRUTVNS2R1?=
 =?utf-8?B?a3dnYWRBcitMU3d2Wm5mNlR4YlA4RngwY2JIK0lwb0VTMGdUUVVXaVdPVjVX?=
 =?utf-8?B?MXlWWTRtcU0rYitUWHVmZlZUMmRkZVl5TzRiK25FMGduSmt3dkNydjlpWjFO?=
 =?utf-8?B?b3RGY0syeXZvQTd1akNCby9KWkYwMkdQZ1o2dDczY1dyUjlDYmJBTklSS1NH?=
 =?utf-8?B?ZitKeVEyUzJ5bmVIdy9jYWZnL2lVVFJRc1N0UjhmWGdTSmdIa3B2L08way9O?=
 =?utf-8?Q?ACYT0qe4A2s/5nas=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6f9b154e-f351-4cae-3007-08df5b7536fc
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:05:10.3531
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FyLeW39zOxaAjg11r3/etKPxj+6KWu7dQT1HcYpf67KkSM733C6hRIozSF18v/GwG4/Jd/Gm1D2R9kDvHk7pTKTeAW0NWn/7lMvI3BKPAuc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF632A5EC2E
X-purgate-ID: tlsNG-33051d/1797426313-768FA4E9-43067EF5/0/0
X-purgate-type: clean
X-purgate-size: 2458
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 3:49 pm, Teddy Astie wrote:
> This series fixes some issues around xcr0 handling in Xen.
>
> Intel SDM and AMD APM both define xcr0=1 (X87) as reset values,
> although Xen was incorrectly considering xcr0=3 (X87 | SSE) instead.
> This can cause issues in case the guest observe this inconsistency [1].
>
> Another issue is that if the guest hasn't done xsetbv yet, the xcr0
> value returned by a emulated xgetbv is 0 (as it's a sentinel value for
> "xcr0 hasn't been set yet", but is actually not a architecturally
> valid one).
>
> [1] https://github.com/unikraft/unikraft/pull/2020
>
> Teddy Astie (2):
>   x86: Use X86_XCR0_X87 as xcr0 reset value
>   x86emul: Fix x86emul_read_xcr0 incorrectly reporting xcr0=0

In order to fix this nicely, I think we need the same hypercall
rearrangement that we've been wanting for AMX too.

We have a general order-of-setup problem.  Right now, what happens is:

1) XEN_DOMCTL_createdomain
2) XEN_DOMCTL_max_vcpus

and at some point later,
3) XEN_DOMCTL_set_cpu_policy


For AMX, the tile state is 8k and we really want to know whether the
domain is going to be configured to use it, rather than having to
allocate the worst case.  The patch series uses realloc() in
set_cpu_policy to mitigate this case, but I really dislike the side
effect (it's a layering violation), and instead suggested that we
reorder set_cpu_policy ahead of max_vcpus.

But it occurs to me that the same is true for XCR0.  Whether XCR0 is
available to the guest depends on whether the CPU policy offers XSAVE or
not.  Most other "new register" state is 0 if unused which means you can
generally get away with simply not letting the guest write to it (based
on features).

XCR0 is odd insofar as it architecturally cannot be non-zero, yet it
also doesn't exist if the guest isn't offered XSAVE.  Really, it must
not be 1 if the guest isn't offered XSAVE, and must not be 0 if the
guest is offered XSAVE.  And we must not change it as a side effect of
calling set_cpu_policy (realloc() at least was a hidden detail behind
the guest's back, but XCR0 is guest visible state).


Anyway, I think we should take the plunge and reorder the hypercalls. 
For domain creation its fairly simple.  For migration, a little more
complicated because max_vcpus will have to move into the callback at the
end of the header block.

Is this something you could look into?

~Andrew

