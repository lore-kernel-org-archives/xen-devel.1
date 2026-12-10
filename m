Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 335E4606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 11:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=qwj+HCXV
Received: from list by lists.xenproject.org with outflank-mailman.1521240.1708770 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbcJy-00024f-Un; Thu, 10 Dec 2026 11:28:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521240.1708770; Thu, 10 Dec 2026 11:28:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbcJy-00024Y-R3; Thu, 10 Dec 2026 11:28:22 +0000
Received: by outflank-mailman (input) for mailman id 1521240;
 Thu, 10 Dec 2026 11:28:21 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbcJx-00023y-FK
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 11:28:21 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbcJw-0018Fo-RR
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 12:28:20 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a8ca3-e002-0a2a0a5209dd-0a2a4507e31a-44
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:28:20 +0100
Received: from [52.101.56.4]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1a8cd3-b4ea-0a2a45070019-34653804de60-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 12:28:20 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA6PR03MB7664.namprd03.prod.outlook.com (2603:10b6:806:43d::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 11:28:17 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 11:28:16 +0000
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
 b=bhamwYNxvYjuggYOiv426Kv7/8WBKdh3ZWVdq/vM3BqrNyY6j29O3br7OTcbHJKFtWTXBOriwQiyur/oXrPZjbP30rS6el25MnJSNEFIj+ii9Q22iUPwoKfRvkuZcQqXfgLP4fxMyftoVXuog57PGZhEUFQ1KWBSW2ePuMF9EldWcm5/sdwRsOs8Y27W1RFDxg6dMXFrbKtPT/nuuqjMzZEl+CcditT6Iym65drHyfpOiPuurC9YK53+c5t0w9yIxCufLDO8mNAK8FmrsLq++IV+cDYLkENmkIlBvPlVh8qHJSPffnhZxA021Ym5YEWT4rXo7iEc0usb37r1c/KpUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aQZa1K7JU20maK5qhORBy4IRu8j5wFfN9vtRpoUMFD4=;
 b=b4ibZklgMaXPZxKQjYGZVutIExa0j7j0VNg0iIhbkXJO1BwLfVFJk4BnwQHmgnvlmNeMmua6vM7RDys6jKo4Q/L5awJzTY8Fyo/U8SQdmFd55eJSiWhqiJqNxvMbL47dxZfcW8cWGqLzIs0X2QeYUNRqUboXA4El6sd3CNCBIskQdtiGWwNqSQWdmvjfwA9i2MlcddlB38e0rnGcnmou87Is0e1QLAsd/x3/PHFLustUofVE07H14bDV5DhrIGzemYJ7t7IMgOPJmHKsaQAu4is6YmNPFypzxmKgQzdMTESTltVuucagadefSVyqGgj5SZvWnT9QoTMBVmVTrB0e7Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aQZa1K7JU20maK5qhORBy4IRu8j5wFfN9vtRpoUMFD4=;
 b=qwj+HCXVwa7LmqL4f9tzxGtbT75GHhNYonjCfM7QC3NH9b8SNqWw6xy05nU47v4a5EIvKPmmKTX8SNIWPLwYboARd32PzooYE50KMFLNk5wG8XcC/q4o6T5NYabnkpBDfqi3g74snV2RZZi0DYb9pniIFba5TNTcFxPSpQEj3Cg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <8e4f89e5-7f6b-4ed6-8b43-bd86e24a632f@citrix.com>
Date: Thu, 10 Dec 2026 11:28:13 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: MOVNTI in 16-bit mode (take 2)
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <d3aea449-1ed5-4709-a021-722b28028900@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <d3aea449-1ed5-4709-a021-722b28028900@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0083.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:190::16) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA6PR03MB7664:EE_
X-MS-Office365-Filtering-Correlation-Id: 0076f7bf-26c4-405c-e391-08df56b0af50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|261022105027099003|261026140227099003|10067099003|56012099006|261028144727099003|261026121527099003|18002099003|22082099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	HT0mEAzjzjaHCwpy4p6tvK3sanjnjf1QZK7ZYAZSCxUyo8uRNm3D8OLM4T4DGGNSjcYgo+JnpkfWP/ZPvsF+x4DZmWO6Ci+EdwAot6YNtDxT+f4EXYtjBJVZzycNg1eEKUHISBrS28/44xDTkwjklHjpQlRzKyoxq8h6AWMwLgnJMmmHmQvWngKvAenQhWmdqRCZineCgmSHl9o7P7AJfmZFAYiAy6WT0OIuEw7bcsw3as0K+8KHG0VwtecpDhi9twObXhxq9pkWEDlKbzvk1vP16/oF0RhlWjp6oXigGoSu6bWTEc2G8RohiaDgmv3SMEXB7f6snnuYPptGq0bwa7w7l6G3/3aI4yCm5j1ultm/x77PPbwJTjLu/FZZ1yVObY9MFZnc1yePPYEB7D2xy+O2NqVyTDpoikkI8Mdl0IwgoJGr8QnfLgglkM4MkWQsT2o+R5P7RgVGUhWcwDkGyU8BdRHCP+yGWDIQ+GHdYlU4M1OBbAtxVcHDygrMYncCRI2fsXYe8MVxA1W5Y5VT4fg9wCDO6BpsZlmgz+CiVyQVM7gBNqHK3Cb9uN3qkm7iVTCPqgg79gDjsDX4X4MHeD61v6bdocm2dWXx4+P3jcn19/+1WPNLiv1fb0bT4N20hn7AlEneyYgOZMsTGnE5MRPrfc4mozXLw4OwztctsAY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(261022105027099003)(261026140227099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(18002099003)(22082099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MnRvQWtidFk4TUZzL1BHNU5SQ2RFMitNbU1QN2ZYb1RyN09zcTJXUXp0cSs0?=
 =?utf-8?B?UDVEV1A0VVI3dkFOcEVWK0xLNHRGYmEraXNmUlpzZGhVellQaTlYV0tycm1y?=
 =?utf-8?B?aEpBZEgzbUxWUDk5RURadUdqWFd5ODIyQnlKU0VPa1RyOFUzN091NEFSQ3Fj?=
 =?utf-8?B?UGsrU1IrVmxKZ2RYQ3dBTlZSelh0NHdFM2pGK3FkL1RJVk9GOGZyZW9YLzFV?=
 =?utf-8?B?U203bFptTHBYaTdobGgvNjAzbklLdS9Bb1dUdkx0dCt0eTZCSlJreTBxY0Jt?=
 =?utf-8?B?SFNLcHRMWExNQkRaVVVUdjhzOWpWeVVITFhIRFRSRlVBRW10dGRaelNBZmcx?=
 =?utf-8?B?b2lxNjhvMm9FV0F3Mm1IZEF4VWtGU0RyWC81ZFl5UkVzaGx3MGFKTTg0NkVR?=
 =?utf-8?B?ZkluVVJhaEFuVTlEQjBJVEs2YlVoVm1ySGp3d1FJTWE1QmtIOUtJM0x1ZXZm?=
 =?utf-8?B?bVRKVE9nRXN2RXZMb0kydUFyZG5od1RKL0I3Ynd3ZXNZek5rak1IYkpnTXF5?=
 =?utf-8?B?MjY1eFE0ZHRuelJRbjAzOHpKcE5BcWs5eVluaTFrRC9OSDZNRGJCTjZ4NU96?=
 =?utf-8?B?VFlKSmxlRnlWZ08rdURSNDNBWlJrVXFVK3Rnek5jWnBEekdjZXUyWGpxMlQ3?=
 =?utf-8?B?eUMxdkNlcmJZQ1ZsUzVnMWxGb1N1eEZPcVQ2N3BvNVo4VWVFM1NJNkp3SUd6?=
 =?utf-8?B?UktCN2Naem9VQzFkUzRKQVhrZWhqaGlXUlFHNUhoTHVBTGZacklJTkNIQVRw?=
 =?utf-8?B?YVY3bUFIaWNVdGgrQlU5eEhsTkFVSkZjc3Z5M0llWkJ5UVBzYzdvUkd2dkp6?=
 =?utf-8?B?RDk0aEowTmVCbVFuSC9wb1NHN1JzQk9YSHM1Ny9oa1g0ekVwUkFCNFZwYmZF?=
 =?utf-8?B?V2tmQmZMZld0TGxiMnQ2N3pYTXJUeWEzaHgrNU9HMjdTN1N6bXM2dnFRajc1?=
 =?utf-8?B?bVp5WHN3cVN2VzVZN0dHWGhnQWkyVlZYSElnc2Q4bFhXSGZnS3pydm9odmJC?=
 =?utf-8?B?Z1g5Q0RISlRHMVpCenk0ZmQ5czQwTkwzeTdMVXZkdHZtNzBYY1lzeFd1U2xs?=
 =?utf-8?B?dnNDaHdYRDVLdGdCZHdBdEhyb3gxVHFSQzducTVlQkJKdWNSZXJOaHNZOWdj?=
 =?utf-8?B?dzFQOWEvWDNITERYMmovTlNFSnJod25oSDF2R1NuNjloMmZZZVppSGM3aUlD?=
 =?utf-8?B?dWtIZkY3ak9oejE1amJwcldzZEtEZ0djVC9pS3c5VmNUUUI2SDFtMzFiQ0hU?=
 =?utf-8?B?UUxPSEtNUjE0cW1pZXBqYUJGa01CSGtibmo0QjgrclF2WnRYdEw5Q0sySnVR?=
 =?utf-8?B?aXhTZG9qUEM5NHZWalZ2NUpZNDFzQ1dlNk1qU3FYSEpLUEdORlVSODhvbFpH?=
 =?utf-8?B?cFYzMHFBZ3lSUWlhSnJqOEZWZ1g3TlVZb0xuaG1tZVhiQkxUUC85TmxMNkl0?=
 =?utf-8?B?UDJ2Y05UUlJ0bFkyRmRwK1BmdVBtVS9VQXdybGY0K2lsUDRyRTBzRHZIL2Qz?=
 =?utf-8?B?NXBJNmJxQUl4OGZ5YldjSDdzYXptWHhQZHRmRUNEb1NVMEVKNFBMVHp3eGhE?=
 =?utf-8?B?S1p4NjNHc2hsSHRGOUxTR3JOYi9FcHQ3UU9sSnJvZ09ucEpZWElGYVhCZ2Js?=
 =?utf-8?B?dVY4aERObThta3hSMkQ2QnUyb1pOb2cxN2VuS3FsNTBab1N4NHlQUWVkUThj?=
 =?utf-8?B?NGZvTjZGd1NaK1NIdzF4b3VBUWJZTXdHRnVlaXdKeXRoNnJjSitHeXRoNkFM?=
 =?utf-8?B?Sk9TamZjUFdzdGlYWEtLMmFaQ1d6UW9wQzdmS3FxUEFzSndLM1ZPQnN5WDl6?=
 =?utf-8?B?MDZHMG92WnZSZUJYTG9iZGtZdnZpSUxvcy8zOXVGT1VXT3pRRUl2WGN6eVJO?=
 =?utf-8?B?YTBlUWtSOHpMei94TllMWFBEUEZqNXVKOW1RK09WTkZpaEo0NGkxT0ZRTndI?=
 =?utf-8?B?QW9PczJMUkJTOFpISUJRbjllT0gzT3ozYlZDbHp0ZlNmT3NGOXdQU0gxZ0lJ?=
 =?utf-8?B?WGh1eWJSYStNV3FNRFJlbTdEKytWeFJiMFpWNWNsM2FNUDRQYWZQUnR3TmJr?=
 =?utf-8?B?VkFZaThOWlNPYVFDT29KTEdZcHVJNEcvUW45L1BYbFA3YUlTellRejlLOENn?=
 =?utf-8?B?RjR4TDhIV1lwcmszLzRQVElRbE9udkhMU0VtSlV4V0RDVUh4M3hWRDFjekl6?=
 =?utf-8?B?Szk2YUtKcm02bFIwaS9meVV2QzBGUWpXdVhWQkFYdy9aMi9aSzkweU9RWEJK?=
 =?utf-8?B?QTVIMWplUThlcmdYL1FzUUpEWis4b29uU2xKQUliWFBtV0xGcjhjMFRPdXZn?=
 =?utf-8?B?Ny9MK1V1cERkOXRxTkZsQ05FSUpTSm95NXdsSUxOc3hzQTEzOTdOUis1R0dD?=
 =?utf-8?Q?6Eo1C65V98v9rv3g=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0076f7bf-26c4-405c-e391-08df56b0af50
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:28:16.7249
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KQlZXJ3NTiaW1L/c8YEhKWT3HOqap5595rkudNYzidNjCFPc85EgirDoxkxmHzm50kCfyDXG+5ZVHp/oE5vabo3HnjVIRVtUYzU74LnsBgw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA6PR03MB7664
X-purgate-ID: tlsNG-ef75cf/1796902100-A60C5AE4-DA5E7E25/0/0
X-purgate-type: clean
X-purgate-size: 659
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 11:17 am, Jan Beulich wrote:
> Commit 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode") failed to
> address the MOVNTI issue: Adjusting op_bytes has no (useful) effect (for
> non-SIMD insns). It's dst.bytes which needs adjusting here.
>
> Fixes: 372da9b41e0f ("x86: add movnti emulation")
> Fixes: 2cf865c367a1 ("x86emul: MOVNTI / MOVD in 16-bit mode")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> OSS-Scanner-ID: ANT-2026-ZTAD0WWT
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

But it does beg the question as to why we have two different ways of
doing this.

