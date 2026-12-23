Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BAAC606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 17:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=uq+EdGRv
Received: from list by lists.xenproject.org with outflank-mailman.1546912.1721977 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQVM-0007Px-RZ; Wed, 23 Dec 2026 17:52:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546912.1721977; Wed, 23 Dec 2026 17:52:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgQVM-0007Pq-OO; Wed, 23 Dec 2026 17:52:00 +0000
Received: by outflank-mailman (input) for mailman id 1546912;
 Wed, 23 Dec 2026 17:51:59 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgQVL-0007Pi-Pt
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 17:51:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgQVK-00BkJf-GK
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 18:51:58 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0a35-2eae-0a2a0a5409dd-0a2a4508869e-12
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:51:58 +0100
Received: from [52.101.48.20]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c0a3c-f659-0a2a45080019-346530147068-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 18:51:58 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CY2PR03MB795773.namprd03.prod.outlook.com (2603:10b6:930:117::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 17:51:54 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 17:51:54 +0000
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
 b=V2M1PR8HYFCwymc2uZXdMU4Ole22kACXS7w7quvdEpp540t2At9DYaMoYT2QxeukJWKck1bao5WsqzgvIsM/c8/QGkZEwlg3w6PDpfCU9T3KtA4QaFVhbnYQHLDujnuqTewuqMf7dGi2q0CcKRaEYkoETSnxYselsFA1DIfoET1r1j6jVrQSNneVVmTUUQB1KkY66XyR/ZyaB39kRvhbIfVjxC7MJgTWsqbrJs+UpO9hPbKNiEYS96Rg6x8hZFE2G/wDzHF/eHxlMVsn6fEWraxDgDkFye3Gm/6h1hgYHPQ7jdlNE4CMIJ+HElJdj+BFC4o1pMm8xTQknD00KwuJsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vn5bl+xZ0pA7JqhI+5Vk9xYMVggzvMLUkaLOD9ZViXU=;
 b=TCD5PPAAb4hKS7UK+gJjEfb+lUCc68Y+SSBzaz3/6cb1KtqD82/B6rcIWDnEoF3KnCIeCSCrTRMce8l8mmVnosxORGPcLSb3fw7u1NIvBU+9onmYKRE8mxYKgSi2H1T63S6VR4g39RsevJ+Ni88M2U6XmDenPm9eTxTLKWdfLLFxCcVSrG03tKnfXITQAv8IZ1S51E4S1xDb34w31+uHaeugqQgHNigux/iJpG4aiTy2ES0gfduX2iA3biNh3c+m8hfbfxYgqSkguRSqSt2mpjKP5WaHrBqXrS0nBKocQgp5ENDLEaUO2kQlcYYQ8ZGcKOItsUB6LaBJ/mXZKG9nng==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vn5bl+xZ0pA7JqhI+5Vk9xYMVggzvMLUkaLOD9ZViXU=;
 b=uq+EdGRvEoLHc3PgY1Cps1KNXZ6ib3tJXXf0gFSUlXCrvYO1f1+jTJ9fOkqddFXHgZEHehTCskTe4hp3/AOjWsaHcBA6+62dukHxOcEoTyVdbW3n2MmliAKPvHFGjq+I26XFtU1DoiOKN22u8CeMBpzPxMoVAK9IHBTFjq4EDXE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <6cf5007d-e3df-4732-b58a-4b6fd2d5a685@citrix.com>
Date: Wed, 23 Dec 2026 17:51:51 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Xen-devel <xen-devel@lists.xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v2 2/3] x86/xstate: Rework XSAVE/XRSTOR given a newer
 toolchain baseline
To: Jan Beulich <jbeulich@aol.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
References: <20261222222913.99730-1-andrew.cooper3@citrix.com>
 <20261222222913.99730-3-andrew.cooper3@citrix.com> <ayv_ekytnIApICiZ@Mac.lan>
 <42c494a5-ed38-437f-8a39-b1c3af3be6da@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <42c494a5-ed38-437f-8a39-b1c3af3be6da@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0179.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CY2PR03MB795773:EE_
X-MS-Office365-Filtering-Correlation-Id: 27962c1d-ce3f-43af-478b-08df611d6e5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|4143699003|56012099006|11063799006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	brzCbjaKOxOjwDN/lV9swyy5AQotPaihBO/yVGWT6WCYywasah+YeohCw/4/NuWrTsB2beX/QVLvMoYut7UuM1A3ZoA6bbmwOaOAKV2tcT1zL7Jqdmek9E50SaMt8W40itAA7qVxkntjyXVqie0g9dQVmT2f3zxrA8aEpc4/OSGcrI7DfGg/K3haQ/o5X1uh+YUpLQtl759p+vclnTxVvNrkfUr7fXWDDUEQo9fLy/5fC3pkqtnToSKq917tmx/cgmquwRZWMrUmcCzLgXEgDaccEwLsfH9c/6NS0C9ZTRYPKH7uMT2a2KlB7RDHPKRDtDQG2EljyPjHMzMlYwnQiIOG5j0ia+QOQw4YVw6VQAsnRC4HGPv+H03gsQvDIcRZ4a7uobX0wJUB7vdF3+ZaVf/RwwuYtbD3815IlkiuZs9lU29FrsVsKPdbR9HskwfcyAYag4JFqubpTIyFSbOMAodx/k/ypw/s3nCp9hxDTUdYUOb9sCJkrCYy/Ux8/Ym3tlzM5Dd58bl/SjBH0euwt5HcqNUEoLosxklsSdgQB4g12ExN3arElLomIlN72l2hzr5BrWMRcfou33931XKyIwfjS98yIpFqdtKX5qVMB1yiF5PZgJzA+Zb41vf+qpokMb1CMRNIgBljPECx8gaNLPb12ISu+OcT5VFy69rbuHs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVpFdnFQTTZvMUlNUHdPU3pOYjE5Vk5HRzJZdFg4MHJvYzkzMFpyQzJOc2lU?=
 =?utf-8?B?ak81UEh3dnVlWXdhSlZFQ3dTa3UzVVh3SDl5QWloT3NqWEdCYlpWcnowYzNR?=
 =?utf-8?B?TEhVK1g3S2wxaWVLU0VTM01CdUNtMEVmaHpaWlRseEZqZkkwVkZmTTBmdGtK?=
 =?utf-8?B?Q2EyMUxRUjNnOVVmdyt3WmZxR2tFT3NuYm84aFI3QWN3djh0U1M0dm41SnBX?=
 =?utf-8?B?Z21ORUlUQzF2T0tCaVRXQitobjJhNjhUNUpUZi9KOW9KQ3l6RkVLQU1Yd2Za?=
 =?utf-8?B?Y0dsM2YxWnRiR0tHVzJLZVlUdjAwTno5cDNIZU5PNnlKWkEybnBMTlFpT3dE?=
 =?utf-8?B?SzRkUjRhdTZDR1lUVmdLenY5N1RMSnAvOTAwZUlwdStNb1c2a0VGLzV6bEJP?=
 =?utf-8?B?RXh3Q3NqZGxKOS8vNUxvVXhHbXI5M2N2QnVWSVFxM0ZscTYvUzVvdVdka1dW?=
 =?utf-8?B?U245c2FScGN4dkZia3NQTTIwczRpK1pwWmYvallZd2JNM0FKNHJ0VzFORnlm?=
 =?utf-8?B?SUdKd0ROUFI1d0VuemtMVkVsY1FUWWRQalVsL1ZJNmlRQTRCNUcxRmg0MkN1?=
 =?utf-8?B?ZnNEeWtzanpvcE5RK09ZK096dkRQQjBwWGR4VVo5VkdReC9sVmw3WlZDOUFn?=
 =?utf-8?B?Sk5RV2R3UmdJVXhHNXJqZStCQ0o1bGFkTnNiOHlrOWloRy9qK1VnaFBWa2k1?=
 =?utf-8?B?Tmh5Y1UwMW51VXVaRS81TUF5RXQxRXRiUGVTTDNaUTNQc0hQOHBsMTcraGMy?=
 =?utf-8?B?TWcvTGlxMGRWYi9zRDB0WVBTVkEwVDBZTjRNdHE3bk1obnFsRm5GZmZEa1lm?=
 =?utf-8?B?UmVZS3diVVBVWHgvZjVDbEpydkRac1FSLzJ0TEpWMkRtWVpTL3BWaHlIVjlu?=
 =?utf-8?B?RWtDTEltVm9kQWdVK1pLMDBVVkQvVkplcUxOSC8wWmNDaTFTRHZLMk1HWFdZ?=
 =?utf-8?B?YmM3bHNGTzVYRzBJdE1VV01lTEZkZFBqMjZuQjdUS2RnbVZuNTFMY0luZlNj?=
 =?utf-8?B?RDc0aTFqWXV2blVDTW84WFdjQnNrblZUUTR5OHMxZ01VbG1Md0dWOWwvU093?=
 =?utf-8?B?UUdYTERadG1HdkdRY2hyUzVLakViUUM5TnhWczZ6clJ2SVZmWDFnR3Voa1d1?=
 =?utf-8?B?a3M1Q1BKRFh1OStERFRlOXArZjlTajg1RGYzSUczYkdWS1NtMXRFdVA1THFO?=
 =?utf-8?B?NkFsVnN5bGdscVV2U1FRQXVlc0JYV0F3bm9CRDVUb2JodUlzcEo0NVpvekJm?=
 =?utf-8?B?ZWF6ZzZYMFludFVERTNlYitEN0pNTHRZZFVxYWxqT3dpVkp0VlJHWUlOT3RI?=
 =?utf-8?B?eUZFSUY4MjFBVUNOdmFpZVRyejBuZW5rYTljdXVsa2N4eklOckVLMElzSWJm?=
 =?utf-8?B?RUsraUFaSTRkMnBQM2dpck90WUVQbmlTa0Y0V1p6MUZjMXdtRUF6bkJ2akxq?=
 =?utf-8?B?SWNPOUpPQXRxSXNtS0FkaWFoZk5MUnRGN1FnbnlpQktYTVFEV044a2FLdCs1?=
 =?utf-8?B?VTR3SXllN0FyZHo2NEJDais2amp4WlBoZGNURDFmVjMvTGJETk9SdGppcXc2?=
 =?utf-8?B?R3cwVFN3NXEzS0JxdVdCOEJFbTg3MUVCbmpYY1JXR3VRdmhhTkFnMjJaa2tr?=
 =?utf-8?B?SnowUlRMMzkzc1JjaFJUQnFRQUsxRmt4YmVocXQwTnBFb1VGUmlRbndWc2pP?=
 =?utf-8?B?QUUvMzc4WGIzZ0gvaElGbVNIZ3Q3QW9mSmo5WlI2eVViZTBJeEhJUHF0cTY5?=
 =?utf-8?B?Z1NDU0U1bmI3VUpybDVBRVA0R3RtcTR4eXZDa052K21wYy82MUNwM3NjN1RM?=
 =?utf-8?B?WVVQVkcyYzl3OS9PQlZVSzRIMEdjOWd2TjhlenppS3diekthWnBNWjJxTUFK?=
 =?utf-8?B?ZzZKbytkMTZNcll1SFgxZ21nRlFmRzV4OVREQjhYZys4T3BlMmM2T3FEdldi?=
 =?utf-8?B?L3ZUUzBIT282RWpKaXlTeEJ3c0hZVkF2RGpMWUM4b0pIWkwxSnZlNDhhVk1t?=
 =?utf-8?B?YlNjVm1rb25BLzJXalNNSUYrU2FyN3J6S3BSdXdxaWlrL0VxQ1dpUnJKY3Fz?=
 =?utf-8?B?ZFJEVkxjU2tpYStCakdZNUovMFdSV2NQTmVSdzFpc1JqdTRlMWpyZjBNZTYz?=
 =?utf-8?B?ZjY3aGZqdE9QZm9hNys4TVJhMjlZSFZpbmMvZkhnUGszUE1GcW9jTVNuS0xC?=
 =?utf-8?B?TzNJNGh3elBvanZ0UkVwQWZsWFhCRUpvVWtIeWNaZHR1YThtaUxmWktxaGtp?=
 =?utf-8?B?SGtxSFNZN2l1RXYwWWhNczNrRVNOSW8vWWpPaGJmMFJhclBJdmhHaEUzM0N2?=
 =?utf-8?B?WEJtS2pra1VjcXRsQyt6RWdQZFRRTkJIeEQrNmNxWXc5YXgzTzBndz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27962c1d-ce3f-43af-478b-08df611d6e5e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 17:51:54.4189
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RCDDwnh8j9vpgFPewLCvT9nSjriOY6OMFpmWTT1CA5DX5q3VDawCeaYSpBz1hiJdLo4Z86+aMYjDkXtI7ddSopWAA/JWuorUrZ2s18x8QDE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY2PR03MB795773
X-purgate-ID: tlsNG-c1860d/1798048318-CF35D87B-6446F126/0/0
X-purgate-type: clean
X-purgate-size: 2991
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 5:32 pm, Jan Beulich wrote:
> On 23.12.2026 18:06, Roger Pau Monné wrote:
>> On Tue, Dec 22, 2026 at 10:29:12PM +0000, Andrew Cooper wrote:
>>> --- a/xen/arch/x86/xstate.c
>>> +++ b/xen/arch/x86/xstate.c
>>> @@ -310,21 +310,21 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>      uint32_t hmask = mask >> 32;
>>>      uint32_t lmask = mask;
>>>      unsigned int fip_width = v->domain->arch.x87_fip_width;
>>> -#define XSAVE(pfx) \
>>> -        if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY ) \
>>> -            asm volatile ( ".byte " pfx "0x0f,0xc7,0x2f\n" /* xsaves */ \
>>> -                           : "=m" (*ptr) \
>>> -                           : "a" (lmask), "d" (hmask), "D" (ptr) ); \
>>> -        else \
>>> -            alternative_io(".byte " pfx "0x0f,0xae,0x27\n", /* xsave */ \
>>> -                           ".byte " pfx "0x0f,0xae,0x37\n", /* xsaveopt */ \
>>> -                           X86_FEATURE_XSAVEOPT, \
>>> -                           "=m" (*ptr), \
>>> -                           "a" (lmask), "d" (hmask), "D" (ptr))
>>> +
>>> +#define XSAVE(suf)                                                      \
>>> +    if ( v->arch.xcr0_accum & XSTATE_XSAVES_ONLY )                      \
>>> +        asm volatile ( "xsaves" suf " %0"                               \
>>> +                       : "=m" (*ptr)                                    \
>>> +                       : "a" (lmask), "d" (hmask) );                    \
>>> +    else                                                                \
>>> +        alternative_io("xsave" suf " %0",                               \
>>> +                       "xsaveopt" suf " %0", X86_FEATURE_XSAVEOPT,      \
>>> +                       "=m" (*ptr),                                     \
>>> +                       "a" (lmask), "d" (hmask) )
>> Here we use the '=' constrain modifier, which GCC states: "the
>> previous value is discarded and replaced by new data."
>>
>>>  
>>>      if ( fip_width == 8 || !(mask & X86_XCR0_X87) )
>>>      {
>>> -        XSAVE("0x48,");
>>> +        XSAVE("64");
>>>      }
>>>      else if ( fip_width == 4 )
>>>      {
>>> @@ -349,7 +349,7 @@ void xsave(struct vcpu *v, uint64_t mask)
>>>  
>>>          ptr->fpu_sse.fip.addr = bad_fip;
>>>  
>>> -        XSAVE("0x48,");
>>> +        XSAVE("64");
>> Yet here we set fip.addr in the object before the XSAVE().  Could the
>> compiler remove the assign of fip.addr knowing that the inline
>> assembly below the operand is strictly only written to?  Does "="
>> make compilers imply the whole object is written to?
> Yes and almost yes [1]. While it was "=" before, that was already wrong.
> And XSAVE itself is not just a write either, it's a read-modify-write for
> at least the XSTATE_BV[] bit array. I expect this was wrongly inherited
> from the (otherwise similar) FXSAVE logic.

I'll split this out as a bugfix so it can be backported.

~Andrew

