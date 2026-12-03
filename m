Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 348F2606A322
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 00:52:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=oJmPBo6O
Received: from list by lists.xenproject.org with outflank-mailman.1511349.1703789 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYv3g-00023v-4B; Thu, 03 Dec 2026 00:52:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1511349.1703789; Thu, 03 Dec 2026 00:52:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYv3g-00023o-1Q; Thu, 03 Dec 2026 00:52:24 +0000
Received: by outflank-mailman (input) for mailman id 1511349;
 Thu, 03 Dec 2026 00:52:22 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xYv3e-00023i-I8
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 00:52:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYv3d-00Cy7X-DC
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 01:52:21 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b10bccf-2eae-0a2a0a5409dd-0a2a4507bcc8-42
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:52:21 +0100
Received: from [52.101.43.4]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b10bd43-b4ea-0a2a45070019-34652b044367-4
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 01:52:20 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SN7PR03MB7130.namprd03.prod.outlook.com (2603:10b6:806:32c::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 00:52:14 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 00:52:13 +0000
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
 b=ke3aWEysJeA93453dt0zri/F2ltJ8DRdh3FiTvmzMZUc8q3k2yqhFGVmCoilfNFAEfE9lI77mtYUVvFk1lKjZaRVvIm5/1ezv6BROqnqdkTI31XHBt0yTpH5LlvD56W1h5jLENMTrtERSKnKJRIGIvaTaH8HglIrCO5Moo8R/fnSkDI7czKtHIUMHhzvsuznXkOkoEkxZgssgE5Vl/AG045CDoXHxBclyee5hl3qOKm7kMZvytD7RN1sGI3lQxiYB4rQMuhzs4h4d+dxkldMmAtwEpOB/iCnoam44y/4RTsRNqhG/9uaO85hQxRpDcUQfxT+GAV3Gxj4gDqPiKqcgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GTmm8LXMmRPr7jloWkLSxR0R8DZLLs9bjITX+bfzF4g=;
 b=GbFvFb+fk2Mhg3Y5QvXrMRYNE4V/CvYNRFiDlIRzV65DZmGS42Y9KFzrxEvdv+RSrnHxXELJends9iMLp5cX7g072+/mWLpeW0jjZzI1j6nM7BpSe6DfkCms7m5NuCUez4eV+1SqwVPxauYUOIb+Jy6Uh/xFlPHeCg4M78/CmF9SvNL9Xc/t3YbfspaboHoNVFIUCNdPA4oYl08H63IjNlTJ8h3RKpDFWgJwQAzd/ofLZLfc6hNsR8tpSR4d47k8s+WqRgvHNUOn/A7UQUxgoxeJzioiLhC9PLsTVe7L/gf7lI4nUKPM7A/KA8v/BxUrBVqKuDWUHdec06iGEctsyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GTmm8LXMmRPr7jloWkLSxR0R8DZLLs9bjITX+bfzF4g=;
 b=oJmPBo6O9ZUADlEM0msThsfOv1MqVwFhnk6sFSroWrscQJQ7MuvvH6H3ZxNdrj0z+sAopPklAh+37hJRgT3Dk/y2e7MY10Fsk314hsTtJIKZdX2++VCdkxMuzItOPrVKcMc2mbyj47UfsiWkmEopK13L8PB6hR3s5y5IeW8FfGQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <4dc9d73f-778f-4a76-8eb9-386fb63523d2@citrix.com>
Date: Thu, 3 Dec 2026 00:52:10 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 xen-devel@lists.xenproject.org, Julien Grall <julien@xen.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: Re: [PATCH v2 1/5] xen/arm64: detect the LSE atomic instructions
To: Stefano Stabellini <sstabellini@kernel.org>, Luca Di Maio <luca@edera.dev>
References: <20261201160817.466800-1-luca@edera.dev>
 <20261201160817.466800-2-luca@edera.dev>
 <6d0f1b11-7fe8-58c7-241b-1f891fd66544@kernel.org>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <6d0f1b11-7fe8-58c7-241b-1f891fd66544@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO6P123CA0035.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:2fe::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SN7PR03MB7130:EE_
X-MS-Office365-Filtering-Correlation-Id: 2173dae5-f736-4d03-3a45-08df50d7ab96
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261102123227099003|10067099003|56012099006|261021121427099003|261028144727099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	+CactXv2f2Yx1WdUKdvfqOxZFj9sN4w2fIVjcn4rTGNYwV3o9L1Q0eKswYv7ub3/ICm+yyzczE1e+y4xjDDQ4nR0RKF+gnYXjX52s9srdFGnUQ5aF/WJprZuDgNKWMR8e1wFYjHDIyZRgZQVJkCDR/nAzEoGj1ATln4FkCL9BTAQ6WJ1696byaM5Xv6ZZlW/JXT1MYtnisk3O6/FaYXnDaA6L6/OvHTMdH7IFneP+BRn8E2zeQx/HBDy0mTJzxfr7JqDni8x1UsEGw2d3MG9UX1tIkTZ4j/DA50kzhKSgSfSLhTUzBVCbvs7td1WsqViH6+5LmCMGN5DCnH541L9dCIqeS9MABSWPs+yhGAJLUsSc40NJehV8YstNiL3Ww5Rn/k2DDPOUjkzlgi8V+NZkOzejHwTtpF69J9TMJV+OG7Vdees5njEJfMYgfx+wHqFioP3dP7WZABpcrhfxzxypY8G88MPN0pXl3rgKQ5Q6DOCgDo57oJJkJKhApsmUcFbk3pvOnhkEQv97DWQlxNjei0DHuuUeDG8aljkonkceZITG6+qtsrcKBVXGBkErq+9qH4bPdlzFSz24Gk/1iLc0XVnnkRwpNTBUVczTx6NNqFLaf+oZd6HpUQVBACcfiuepnXkViDIwVeO4M7/2U9iSRfkAT0alkqCu9zJrJUBaHw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261102123227099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dmdCSWZEV01ESk1IaWRwbC82ZVlJcXI4QVhtcGV1VVVoSlVtNEFKdmNmWnNZ?=
 =?utf-8?B?YlNrUTVSOHJ4S2JwMTArZGlsMVRvaVRockJCeFZ3UWExeW5ZL1lPTm5SaEww?=
 =?utf-8?B?aFpCbFFoQlNEZzdYR0Z0Nlg5eWV4Nk1pSmdsSXpKVDMxVXBLd0ZoT0JJbjdS?=
 =?utf-8?B?MTRSSHNybU44MkFNcnM3L2x3djdBTjdTM3dLMGZObG5HenVzL2poMFY2L3Mx?=
 =?utf-8?B?R2V5NjFtbVMzU3ZQVkxncEVLRGRXelRlQTVsc0w4Y3RoT25VZFBVaFc4VTRt?=
 =?utf-8?B?NkxTeGNidzE1eHlnK0ljUGM4ck1PUmRJME9jcU1xY2dxaS8wQlZkWnBQaXRV?=
 =?utf-8?B?ZlV0bWdMR0ZNVmF4S0FIZ1R0UDVtTTQ2TnYwTU1vVHdWYlNkYUpnbHdpK2x4?=
 =?utf-8?B?Ync3KzFlVFlpekhVamZiQXdkTThWUTJNUjNCWmRpMlI5WGYwUzIxVnFGVFdC?=
 =?utf-8?B?bGtET3BFQzBoSWV0bjFzT1ViR1dnZVh1eXhySEhXQWYyZXY2N1lRK1MwS3dO?=
 =?utf-8?B?ZFVXWnJ4eWFCZ2tJVVZlZWZGNldiTE9DbWQrdGxsK2FoNWZIWU9oaGlYejJJ?=
 =?utf-8?B?VEZOTWQ3cFZ4TmFyUkZoMzBCbjM4UDRLYUdjMzB3ZXRhLzlqNk5MZUJpUlFa?=
 =?utf-8?B?UlV6YkYxbDR6OTZ0bTdWVGs2em1DQURqa3Zxblo1bk85NThTZ0ZvbzZhRnQ2?=
 =?utf-8?B?RkNNck1yNzVsKzBTeTZvVUl5L2hJSWpmeWl5eS9aYitkS0xHTCtWdnlNMzdR?=
 =?utf-8?B?a3BSZGpCV1RyTWJQbi9pOEtlSmpGd2FBcjZ1ZnFIUm9FTDBCRnZzU3EwRG4r?=
 =?utf-8?B?V1QvY1h5NzNXS0Z5Nm5uVEdSRGtydFJqcUxiOU5iQnkwOXR0clNsMjZJdzg4?=
 =?utf-8?B?SWdzbWVUTWZoY2F2OGpjZzNRU1Z2ZXFJUEg4MnJha2dWa3l3MUpVbm54WmpI?=
 =?utf-8?B?OFZlVkJVTi9EWXI2OFNkMVBDMjBCM3I5YXBCRUsxdWFYVktXZnZGZUtpcXI5?=
 =?utf-8?B?U3ZKVzgvanFXa1Y3QVZUZkttRkpsT1J6cDhFWjZlckRlaUIrdVlOcjA4RVVG?=
 =?utf-8?B?cEtPdGFEY0VWQ1dWR0puZEMxY2tEUkNibXVYMFlvTlpTVGR3TFBGdHpLSlJh?=
 =?utf-8?B?dDJmVmZ0RHBZL0V1K3U0Q0lwZCtXQVg5TmxQRUNmOHduMDYvMjdZVEtueS9a?=
 =?utf-8?B?R2JUNi92N0R3Z3hKZnVGRVFjWFIwNUJZQnJZTTlTQ1VwSTYyYTR1SjYydWRT?=
 =?utf-8?B?L2pzWkVpOWRwMFhBWlZvUkFRWlpWdFFIZG9XZHpjd204Y0VWM1BVZ0J5THJm?=
 =?utf-8?B?UFZaNitXVlJFS0lYUEJ4K0dSRXozeHQ4Q3E0bWQvOE9FcHZaM3VtcVFtWStH?=
 =?utf-8?B?aCtCODY2Vmp6ZHhEbFFEVTlNUkNBeS9JSVA2WjcrdDdGc2oyNVZGeGt1aVh0?=
 =?utf-8?B?K3NrSGRDSDVXanFFaGVUb1hhNklISlBZZGhFQ3lvTENOQWpMelZYRk5DL0Rz?=
 =?utf-8?B?ZmtaWXkrSzJiUGZVOU1hRG1zQ0gyZC84em5WMkFsei93ckRHaEt6MEdveWUv?=
 =?utf-8?B?dnFETFVvVXJvK0RGZVhiT1Rma0dZdWtvRDVWc2ZNeFBMOE13VzdlY05BNVZD?=
 =?utf-8?B?SkpNTzZPdSsvT0lqczdaN3NnYmphR0xKa3RxYi9TdnVyNkRwS0k2VUVxMllR?=
 =?utf-8?B?Nmo4REhEdjYxL200S0tFbVFvZzRFUXd1aVZJS3RVdWxtTWlsRzFlZjlma3I2?=
 =?utf-8?B?SjVtL2xOMGJwekh2bUd5ZXJtL2RTQWZVWFpYam9CVmkydExsVUphU3hraTMv?=
 =?utf-8?B?Y2dVbUVmcUUzb0xuSVZNY3A2a1hxTFc0RlhmQzhKVkpMbXR3YS9peU1QaitQ?=
 =?utf-8?B?OHREeFc2UVpiYlc3WmRuWU5aSWxQQTNtVGsrSjd4elBTQzc3UllCTm4xU3d1?=
 =?utf-8?B?ZzZuNDNvYjNmQUE5OVhWT0QvNUErYUVwWXppR0s2UkNmV3hGS21QTlUvUENj?=
 =?utf-8?B?OElFK1hua2UvYk9PbFpZZ2hTYTd6UlRHcE1nWmNjaEpXV1BOcm9xRE51QUp0?=
 =?utf-8?B?MVMxK2hTRFVXN2UrdnVOV3pNM2cxb1FWUzU1RDR3NEYyVzF0dnAzaGJYeWhT?=
 =?utf-8?B?MGRCTWNtbEFrRlgraVp5ajl4OXMvV01MZWJuZFExMnpyVlZGWVJYOU9oUjRV?=
 =?utf-8?B?Ujkydm44Yko2VGFGOWNpbWpFQWltdWJmRm51QmFNTktPNmxOZ0pxNHRWWW5x?=
 =?utf-8?B?MGdUK3pIeUlRa21tNVc1M0lVUVp5aEVNUm13THFGSGZ6eGp4S1c4M2hGbjVi?=
 =?utf-8?B?bWNSTFF1UFhjOEdVYW81NExwdWtwVk5tWmNSenkvMjQwWlpNWjA0MGMzVFNy?=
 =?utf-8?Q?6NtOdMHYM867Lefo=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2173dae5-f736-4d03-3a45-08df50d7ab96
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 00:52:13.7729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xx64ovzhyuODs4bSV8ptK6YWN+BH69Bb8o/Sj6WvLFxAxo+57VkUAgTHJJZKY/ET0ijikTXSM/hNtleTv0yS/nT8TfyJsm0l1hCzmmEXrHw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR03MB7130
X-purgate-ID: tlsNG-ef75cf/1796259141-358C1AE4-6D68F79B/0/0
X-purgate-type: clean
X-purgate-size: 1406
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 12:38 am, Stefano Stabellini wrote:
>> +#include <asm/alternative.h>
>> +
>> +#define __LSE_PREAMBLE ".arch_extension lse\n"
>> +
>> +/* Patched at boot, like Linux's alternative_has_cap_likely(). */
>> +static always_inline bool system_uses_lse_atomics(void)
>> +{
>> +#ifdef CONFIG_HAS_AS_LSE
>> +    register_t ret;
>> +
>> +    asm_inline volatile ( ALTERNATIVE("mov %0, #0", "mov %0, #1",
>> +                                      ARM64_HAS_LSE_ATOMICS)
>> +                          : "=r" (ret) );
> This costs a mov plus a cbz, and ties up a register, at every atomic
> op. alternative_has_cap_likely() in Linux uses asm goto with
> ALTERNATIVE("b %l[l_no]", "nop", cap), which is a single instruction.
> Not a blocker, but it is cheap to do and these paths are hot.
>
> Separately, ALTERNATIVE() already takes a CONFIG_ argument. That could
> replace the #ifdef CONFIG_HAS_AS_LSE.

This is already a pattern elsewhere in ARM, but yes, it's awful code
generation.

Now with GCC 5.1 as a toolchain baseline, asm goto() can be used
generally.  It's worth cleaning up the current users first, before
adding new ones.

Just be aware; patching of alternatives does not happen instantly at
boot.  It's later.  So, for guarding instruction groups like this, you
must arrange that the path prior to patching is the one that is safe on
all CPUs.

~Andrew

