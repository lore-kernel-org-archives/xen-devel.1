Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F48606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=a9BsNn4A
Received: from list by lists.xenproject.org with outflank-mailman.1507710.1700739 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Ph-0006w3-6f; Mon, 30 Nov 2026 14:31:29 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507710.1700739; Mon, 30 Nov 2026 14:31:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2Ph-0006vw-3x; Mon, 30 Nov 2026 14:31:29 +0000
Received: by outflank-mailman (input) for mailman id 1507710;
 Mon, 30 Nov 2026 14:31:28 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xY2Pg-0006vo-K4
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:31:28 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2Pg-004Sm8-09
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 15:31:28 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d88bd-8faa-0a2a0a5109dd-0a2a4505d9b2-16
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:31:27 +0100
Received: from [52.101.43.67]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b0d88be-4cb1-0a2a45050019-34652b436473-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 15:31:27 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB5581.namprd03.prod.outlook.com (2603:10b6:a03:27b::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 14:31:24 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:31:24 +0000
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
 b=HZYYZIv+mcWBRqqVvmX4jjIp903lA2AFGiouAIYx6TmfSKmE3GGkaf3ZSQ1Mue55PNBJu+IrRt6Ny/nr1dR8jKqZj66gTt4bV6ZHqnBGImMAslIQ1ZY8u+Csa9OFofj2tOVA0i8JMr0XxJ8lA6M/yLi9MJNJ7WiqotT6SF5yCUb9PEp5xW2eMD2Rs/6epAAt46Brps3J5XunDvjmT+ibtr3U/hCP8NZeqoBlPTJsesxmWBU8yvxMl2HdDsyjDP76w6agclNcpfm9RAFuadb7+fFpKLpXH4wTdC2NIeP/gPVB/8A0/VuVV1lqH5onkZkNSjf/13qwOkGWLaM/WMX0aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x6TfD8jN+cIfi1XKmr0/wSCfZGSslEOkCQ+fkQpGXf4=;
 b=orbAbKBlqCPUtlJlk4NY1dAdri3DDJLNnrCOzpqPKWlxcqwYyLxWZJwyQIy0FVDieU0w3VP6fp0RIYu7IWwNufuyxGqVNi9h1O+FWhmlzkuKhCqc0qP6/2t+hIrGi63DZ4LTAKL0Ylqb6iWsWsvrLVvaQHLjBLjXI7KB3R0VmkZRY2mM2BAqMv/Ynos5/N8zQLtx8LN4QphbW+Zi+2DoWd27sCmkx0DnYae5k9WwoSlVqXfHe0zFcww299byMy1xuP4dz+vpZvFVR0ubhiSfWU6ti9OfL0ESfhsUTZK7CqyFqDpvh0kaldyE2I2SDZbQk3jlges3FTK7FXm6Uh7TDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x6TfD8jN+cIfi1XKmr0/wSCfZGSslEOkCQ+fkQpGXf4=;
 b=a9BsNn4AsLNu50cnPsxK8SJFziE+cZ/8EJMeElyuhUV2geg5j2GtNuWIRkH5qliljZxhce8gpBJ+m/fOM0s2kqfJOTeVRht51Wj7YsV2gYbf7sjkLtbf3y9PQhkxS3IYk2W/QQli4RwvsJoBwGti9IArA+oIFIb3KARnLtJJl+I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <21213080-85c1-4670-a77e-9f3506f52fc4@citrix.com>
Date: Mon, 30 Nov 2026 14:31:20 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Daniel Smith <dpsmith@apertussolutions.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH v2 06/14] XSM: fold xsm_{,un}map_domain_pirq() hooks
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <ef09b072-c935-459e-bf8b-81c96ff9cc46@suse.com>
 <236a8612-d431-4972-92b3-4d62e8f10bb4@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <236a8612-d431-4972-92b3-4d62e8f10bb4@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PR3P189CA0066.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:b4::11) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB5581:EE_
X-MS-Office365-Filtering-Correlation-Id: df35d889-da4d-4158-b54f-08df4eee9c5a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|10067099003|56012099006|11063799006|261022105027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	86hb27k73s2KQNIQJu5AaLBqJZD5yah8jZXkQ+uL4vQclz3zzm+XJUarAbjIFFfxZEDqAthcyMPDtI/E9i7za6PKyurMfd8pgAsCjoWG8y2Q4FzHs9OHLfeLDwCAwF9WiV0dD4TRXqgWucwQa0t8r10hURSpNzlIXAZJQDir6wi3GG75Sfb62ZcysorVEys0MZ5PpPUb0tgiFtE4LF6lrHQWeeFfNlT97oKEpH16wCyFRKEu3gmOJYKEZqq6zunv3ehc2dO7TCR/qRAqAjR0Lt3jb3wBQHxVuWAGgO2wsgBXU7vvFSumo8bhnHC1Vk1xaATYNu5x7s2wayGFFVa2/WVrzsskuSL6x8uhmGqJzQjZTq8+2GA55VKgcNPtFrrn1F0xVF7zkVDkIEBmAr4484NMpSJC3iG3r6dLMw+8cCd6wAbAm2sSA8RyJTiGvFTJo/d46PVUT6T2MjLZzfIr8oBsS0206vJFgWsznpwuZ2dAlkcH7sIMbR9HxbFMlnlStT+YntYGitJpbLgW1xeRBEzdzXVqq2M8/TBqLXOVC2DrpEJqRqUNxCp3qWcv5a8SponkGtTZi34rTkt7RlgQG7T1zZFZYR8w3gAThh4RWZtw+HgthWLz9YcMwSCVpALjy+LlV/7/VWuU79Gf67IK1u3yv1qYEg18gi9BjWCn390=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(10067099003)(56012099006)(11063799006)(261022105027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WW9oTDJHQXB4RFBhS21hM1V3UzhQTytKZEprMzN0c3VkOEZScEJOa0VLcEFt?=
 =?utf-8?B?WFFZWlYwTUFPT2QxcmgwdE0rd0hHbDBhdHg0ZjhjOGlPK3h3UXBSS3IyQVhl?=
 =?utf-8?B?cEhza2xoYWVZY2NjL0p0OEhESEgrNHpWZU1maXR2UUZyMExLcmtrTktUNEkw?=
 =?utf-8?B?S3U1S0NjRk9EVTNrbXNOZnBqWEtyRjlzemorMk05ZStRZUlUOGFMdjNNWVNV?=
 =?utf-8?B?OXg4TmxVVk8wdnZPdS9vZ2tVWE5HdG4zMngyb3prT1o0ZTByRFF4cGpBQmFK?=
 =?utf-8?B?alNwRzJ3RmFCeHRPL252ejNrY0dqdWdOZS9CTTc4S3VoVis5eVRYdk1MNDlB?=
 =?utf-8?B?WDMyWFZhUERpcmN4Zld6L1F2dFJTRzRtaEl3NFlRNlZadDhscDZnaW5yRmRN?=
 =?utf-8?B?bnZCa2k2U3ZBUFdKc2NzSHNQenVqSUlaZlNtYlZRc1FhZzhvMENCTytaQ0Zj?=
 =?utf-8?B?WXcxU3A0R0RXbkVyaUxLNC9zeU80QWhzOXE0TERHSFhXZENud01HcXBtRGRw?=
 =?utf-8?B?QjZyTUh5RWpseEZmeHNnaVBkMmxWWWxPQWp4U1ArRGpsTU9zRWNydHVwbURS?=
 =?utf-8?B?aHlJbWM0S05RTnBEUWtQclBIQWcwZUYzV3dPNkptclVoc3RBS00yNjh0NFlr?=
 =?utf-8?B?cStGcVB1eHZUdjVqUVBTcXVndE1qMFB2b3VwZlk2d2dkajdvWW92blJlNUJp?=
 =?utf-8?B?UGx5K053R0wrcEVaeFRKZU1lWXZuT0FMVldUTDhDME51OHlmVGczNUViTHVE?=
 =?utf-8?B?dDdOa2MyS25ZaFI1TkpPSmFWQW5nWWVUbmxZaTZqUFM4SVQ2a1lpVmJDaUgw?=
 =?utf-8?B?OGZQb24yKzJOaVVvVFJKVDFQUkVuS0RjeGd1UnpRY1gwWVY3Q0o4YmdJWm1K?=
 =?utf-8?B?ckxWSHlzdG1XMmpueldlcGZhTzNNTTczOGUyY2tQbmdnT3E2YjZMejBTaDhT?=
 =?utf-8?B?Y0NzSG5TVFQ5Qk1oYzI2MVhXNVNKTnVRellkRFlaV2F0VHZ1QVJ2U1A5Tmx5?=
 =?utf-8?B?L0ZzUitqZVBwa1RjNzlWMzZvRHVsTlFSdnpwMzRyTExIVm5BSThmOXR4L294?=
 =?utf-8?B?NnZZcVhyQWt2ZkVXT0xybG44d3dHZ2p0N2dyNDNCOVBoMmtKSEpIMTFYbmlQ?=
 =?utf-8?B?VklYeDB1ZCtQWXFMdTYwNE9ici8zSzRidnBwU0hrdGZZUEc3QjJ1dks3Z0Zk?=
 =?utf-8?B?b2J2MjRqcDNkRDdUelRjT3NEcTFUWnR5NTlWYTZUSGRHQnhlQ0V5Rzl3NW1X?=
 =?utf-8?B?c3lMQ0pYVWdQNU9DQU9xV0s5UjZZZFcrRW15d3c2WVRleUNGTkluenU5RjU5?=
 =?utf-8?B?eHJYdzI0cGlXamxEMVc0cElBMkJWdlNMaldxQ1RBazJMUkV5V0ZhQkNBSk03?=
 =?utf-8?B?Q1pQYUN6cDZKbGNiMXBQZUxHdEdWeUlleS96bFZ5YW5IaGRQY2poVlU1dDRN?=
 =?utf-8?B?eWx4TS9mR05jSmQzaGNrV00rUU1TUHFsTWpEQTFZdFAwK1RBR0tqL0Nac3ZB?=
 =?utf-8?B?NkZNQ0prU3U0RENuQmEzS2VQZmtmZkEyYlkzWmsvamJrV3JHNnVQcWluWjBK?=
 =?utf-8?B?ZlFrcC9zMG9SWGYzaDRNRVNrWTQ4ZjNFUFVxbzgvb1FSTHpSMHAwc1Y1RTlG?=
 =?utf-8?B?NzNFcFgvcDNxZnh0RnN4RG1hRitTaU1oODUreloxamhrdWYwWGNEakdIaEho?=
 =?utf-8?B?QWJvNTVCbUN6eC8rU3lpUVVBU3Z4TlBxOEVBbXdkNmdqRWZmTWxtd2p6R1Nm?=
 =?utf-8?B?T20waDhRVU9za2VyTmdRc253MjNBeUMrMUVZMHh6WjZQdHJjMWNyZU10TTlw?=
 =?utf-8?B?TlJCWUw0b0xueVVXWWFGZWFjNUdvMjcyaXdpY29PQkVOQW9EaU5QNjgwYjV3?=
 =?utf-8?B?KzlIblF2c0xqa0hUa0RyM1JlN29PZWlEdE9ROTFYMVFtMHljR2xxSWRieCtw?=
 =?utf-8?B?azA3cEVQeXRqTW9DTWl1bjJFRXRBY0NRTFZvUHpGaHVmVGRrWitWU00ySGQ1?=
 =?utf-8?B?LzBBdkxQOWY2cmJzL2RxdVJYQTVpWGF5aHFZVXl2MkY5VklJN3Q0NlJYL2xK?=
 =?utf-8?B?SWFKcVBlUVRZanJUeDFqQU9MeGNWWTVLZDRaVnFGb1VGaUFWOWZuMEJVSHMy?=
 =?utf-8?B?LzlQVndrRzRNbjczeDVzTTU5U0pkTDNmeC93T0ZQaHdEKzZqcW5JNjk4blZF?=
 =?utf-8?B?cFo5cWdqejdFZ012bUdiUDBTcnd4bVdpSFFUK3hOTzl6Q2JBQmYzQk5pTkJ3?=
 =?utf-8?B?dVptT3RGRzVCWnN5UHZLSU5RUDFoZUVJS0RReXhHWUFHeUhpMzhMS2RzNXBx?=
 =?utf-8?B?ZVd5NitDL1M3VlhWSzNNVk1hc0FoOFB3WU5ZajRUY2xRZTVEWnBSQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: df35d889-da4d-4158-b54f-08df4eee9c5a
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:31:24.3054
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YoDzpSWXu4MfjDmo3DaBoTSi0MTLmDdLrDb6Dhr2xYu7JWQBIcPRUNCohbmUtEXyhHREf6HC842f6MNoF/GAwFavxs6qHEa8fDfJYhvv4a0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB5581
X-purgate-ID: tlsNG-c201ff/1796049087-732B32A1-CAD62145/0/0
X-purgate-type: clean
X-purgate-size: 1525
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/08/2026 9:53 am, Jan Beulich wrote:
> Like other resource management hooks they are different in just "add
> resource" vs "remove resource". Hence like in other cases a single hook
> can easily serve both purposes. Rename hook and functions to fit
> xsm_io{mem,port}_mapping().
>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> v2: Rename hook, functions, and new parameter.
>
> --- a/xen/arch/x86/physdev.c
> +++ b/xen/arch/x86/physdev.c
> @@ -109,7 +109,7 @@ int physdev_map_pirq(struct domain *d, i
>          return physdev_hvm_map_pirq(d, type, index, pirq_p);
>      }
>  
> -    ret = xsm_map_domain_pirq(XSM_DM_PRIV, d);
> +    ret = xsm_pirq_mapping(XSM_DM_PRIV, d, true);
>      if ( ret )
>          return ret;
>  
> @@ -142,7 +142,7 @@ int physdev_unmap_pirq(struct domain *d,
>      int ret = 0;
>  
>      if ( d != current->domain || !is_hvm_domain(d) || !has_pirq(d) )
> -        ret = xsm_unmap_domain_pirq(XSM_DM_PRIV, d);
> +        ret = xsm_pirq_mapping(XSM_DM_PRIV, d, false);
>      if ( ret )
>          return ret;

I have to admit that I do not like going from an explicitly named
map/unmap to true/false.  It forces a reader to look at the parameter
name in order to understand what is going on.

Even retaining the outer xsm_map_domain_pirq() and having a shared hook
would be better, but that can't be expressed in the new way.

It turns out we have a mess of bools and not already, so feel free to
put this in with Daniels Ack.

~Andrew

