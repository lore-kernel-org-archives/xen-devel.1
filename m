Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004AF606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 13:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=aEAWBGd+
Received: from list by lists.xenproject.org with outflank-mailman.1537209.1716911 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBLz-0001gK-OD; Thu, 17 Dec 2026 13:17:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537209.1716911; Thu, 17 Dec 2026 13:17:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeBLz-0001gD-LM; Thu, 17 Dec 2026 13:17:03 +0000
Received: by outflank-mailman (input) for mailman id 1537209;
 Thu, 17 Dec 2026 13:17:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xeBLy-0001g7-HH
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:17:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeBLx-007V9l-UA
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:17:01 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23e0cd-2eae-0a2a0a5409dd-0a2a4501a3cc-2
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:17:01 +0100
Received: from [52.101.53.65]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b23e0cc-5bcc-0a2a45010019-34653541ace6-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 14:17:01 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SA3PR03MB7489.namprd03.prod.outlook.com (2603:10b6:806:39a::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 13:16:56 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:16:56 +0000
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
 b=WJrzA/RdZfd6yXCCX7KXICmbHM1x5wJR5T/hYe0Xx9TAc1xJm3/h02xm19AFVY5zSm/S7meSmXo+sXrzYdWguxik6llW/6x8rpaRQaUMHJteDEn5Y6HKBh9e5NZ212v/ixSW3kdmNSU+HZKlYZIARCd7D1vjhx0/k4haJEMhX/pOot19+UtWrbRFBoBo5s9PKWff5C1/P+5AsNP+V1uVNAjU4PFETroHFj5wp1sx6aSJDRMbZlsfvZlptrSSe9UPPw4WT6bT8uv+D5llVwOmKiLSGll5nwSerBTCZnoM7iDDN8Zp8SXvUjMaUv8bZhKjFKN21+RVxewaN4U/31C+sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X3yJYh5wDYlJ5Ye+otwjrjfLkcQ0mVvGZAK0+8r1iBE=;
 b=ULSTTGZRh+T1azShEqnXnfVPPDkmeqK1GkCpbjnI37CO1bzI2fL4MpzSlbvmvdH1enPn8aTsQ5PRvdv5zG0MEz0ziDcUKdS20D0CGKMl9sFtPy3J1+r/8ywar/a02CYkQPPKX+z2LLhShEEx1FN2CyWSBwgyyKyGjgT2ES8jxfUHI/0gfUi3kzqV5m5LGULRGSIUcuitMxL/olGcDrIIzRFIyCMduXdYYghhWK/JfUHAa5amVzNlh1RBXCDmc9VJGMImO6xXF5uZI7ruu+55F/ZakzO+qkRn1WBu+9/TkTCfepykH0QWK5OMXvt3d+Sp0m0JBawUazsFf9VppwEGWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X3yJYh5wDYlJ5Ye+otwjrjfLkcQ0mVvGZAK0+8r1iBE=;
 b=aEAWBGd+25CGHOLvI8X23kDV3X94X8EN8j+zA8F5OHf9e3Gh90c1HOP9IiZOUYPhnx8yXuEo9mpWCcZIMOUrWHewshkjXvRcMg1kXQlQWeQJFr2n60cJLX6QJuVjSCJ2NCxEg95I0EVAheaOLIObtbpjQf4ebMC+/DjXUv/g9Ls=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <a92b40ab-6e3f-4f86-ba7b-eb83e8ab76e7@citrix.com>
Date: Thu, 17 Dec 2026 13:16:51 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>, Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>,
 Oleksii Kurochko <oleksii.kurochko@gmail.com>,
 Community Manager <community.manager@xenproject.org>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Tamas K Lengyel <tamas@tklengyel.com>
Subject: Re: [PATCH v2 00/12] x86: Reorder CPU policy against max_vcpus + FPU
 improvements
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0294.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:38f::7) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SA3PR03MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b544c66-304a-4827-eefb-08df5c400630
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|7416014|376014|22082099003|10067099003|18002099003|260925021911599003|260925021311599003|261028144727099003|260925022911599003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	SUGwAjxLWFf4eWdNlPYZz8bInorKSTy+PszUrSy1YolZB2RH18WNbw4QK1Ku4zwePW4DJNbOqK5mt+64o1cXso27o8N13GJS/5zuk4nSY8Eb9b1O02Ei3c/UvFlleAZGWgW3yv/PcnsOCJD2N7TPLqHijbKzYKjUU8QVSp7JH3V6JTCNB7DaTvpMvsEnYbR/E0SSIMOIBOzrHAPvUKqu6fAKabNtXMN6OrBEb5w+HYNgsYooeql8MZDobVEWvt7ygYb1MuSicrVnreB4fUOo904AQBcf5oyhawwH4WCnlcgLzYs+LDSPWGF1/KVCreCMowbJvE0wK3Thz7e32qIA3VMLz23J+JybVq+ftHgeaDJKwtxwmafG9V1y/aVOxYbya4Qicd1tBwwhG7ywE6e7BNMYpX/AqQG6eB0tXoy0GsAUIRE1X5AypVAmyQtr8u1folct2Q834tzoeKaKQB8wuxLy2pEqLcozS23DHD5myuCbCUTxm3b1Ng+4TNwBKFSeBQhLFG5JnNESMw5t5A3Qs27zD/Obi1Dxe1EkqrelRqMeYVckNxVrkwdEpAnZ0KGu5F7lSv2EjcA6ykZgxAN4q/FLAZiTE36LefX/vTDpyGnBms+H+9AbBcdk7ZqtwbBI
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(7416014)(376014)(22082099003)(10067099003)(18002099003)(260925021911599003)(260925021311599003)(261028144727099003)(260925022911599003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bXV2aHowT3VtdWRMaTBuRGtnRitDMTFqSFl2amNqQ2tvNHBWZjF6MktVWUly?=
 =?utf-8?B?Z3NGK09TYUVOT0VlY0k4QzdDL2pGRVJHWEpmUDNlc1lrRVAwMGpuNDk1WFpO?=
 =?utf-8?B?allGS3Zrb2MyUCs4TXFBbzkySmlrV3hYVkpjeGY3aCs1VEZKZ3B0cUhuRDc5?=
 =?utf-8?B?TUpud21DTWdndUpDcWlxR1hoMzJBYndGK1FGUkVtaU81c2gxaUs5U1pYeXJ0?=
 =?utf-8?B?c25BeVQ3bVZGK1QxT3RCV2wrWSs2RnlGL0crRkVucjFzcWdsTGhob1dsTjZy?=
 =?utf-8?B?bkl4b3RZb1hJZDc2emJQYVJycHd2eXRkMTFSMnpLK2RwNm5lUGZpaUlwR0hZ?=
 =?utf-8?B?VmRSa0ViVmFLS2VnMGZ6NnNHTld4ZjFycnBHUElRcXRtQy9tVit5TTFvSm9a?=
 =?utf-8?B?TWpuNzBuZ012SDdjdFBibURqZCtReDYyb2pXZjhRZkl3TUpsNHBOU1Rub1ZL?=
 =?utf-8?B?TjhxY21DVk5QaC9OL1QwVUtBclJmZXhWcm5RK3ZuS09YUldhN3Rta3ZKMmFm?=
 =?utf-8?B?U1B1N3NHem52NEtVVFFib1RsOEVtVFNUd2lUY0lQaVByS1BqZCt6MGVGblMv?=
 =?utf-8?B?UnlFa2piNXQzLzNJTWJoUTIzL3BiNHdFV1ltdHNXdXZLNDdqQXFVZHl0a1B6?=
 =?utf-8?B?V0pQS1pkeUlFOEV6QXpYRGxmMlB4bVkwenYyY1dadjNuMHp0NWV6VVZvRG1z?=
 =?utf-8?B?U3dvY0dqL2crWlQra2FSaC9vZVhuTXRackNUOExTSEFRUzlxalk2SWd5V0FF?=
 =?utf-8?B?L2JnMCsybHpaSkJ4UXRKcTR5dDJFMTRtcTVhZnRFN2pIK1Q2eWZMZWlZUzBN?=
 =?utf-8?B?V3hid2ZoWXBVNG1XampmeVRKMnJpREtVYUZzNHI1Q0wxQk52djZacUNNdUdq?=
 =?utf-8?B?VE11cHNlNVZERXJQdjVBNWhwNFM5ZTFuUmN1bWpsazZBcHJSaDZ3VE9uU081?=
 =?utf-8?B?RGpBNjRqMWJrYXlKZ0M1ZTF1dDZ5TVgwcGU4eVJrcVpLYVhreVZKZmZXRnRD?=
 =?utf-8?B?RFBCRHBmNUlqZjhBbWZ6Vm1YYmJ6S0tGK25aZHNzdWw4KzN6YmlGSDBWN1ow?=
 =?utf-8?B?SkhLYXRja1lPUjJzOVFXQzZ4ZTVmT2lPTnlpNk8xQ1B6VEtrcFV3a1Rrb0ta?=
 =?utf-8?B?QXlLNlRkOWlPcFh6YXdPMkEzTHhpcEt3SmNxWml3cUlzVnhoOXI1UVNQUlRm?=
 =?utf-8?B?d0twYUV3azYwZGhCVlZLVHVpVlpCM3NEUUxWSHFHYUgwazVjSWIySFhkVWh4?=
 =?utf-8?B?VktFNUNEcDdzTTVrOW5adWQyZ29qVTJxQjd4L0dCU1QxS2h4L2g0QlNCaXBu?=
 =?utf-8?B?YWJOY0NwRGxIUWJEK0MzMVpsQXY5OGdFWGNPWHowb0VuaFBxTXVnaEg2dHVr?=
 =?utf-8?B?NHdhYWEwWkxQNGVJOThSbTcwejNpU21RWTk3a2d1N0d1VTJBNm1USGUrNUNX?=
 =?utf-8?B?aEt0TUE4bFF6ZUNieEs1bDJaRVlXUmFMZkp0aldPa3FsUG1hMUxQSUdWZmdY?=
 =?utf-8?B?SUJKaFNqRzREUWlreEdkQWdZQkl6cHFhSitwamFhTmhwZk1ZOTcxZFFLczAz?=
 =?utf-8?B?ekhqZW5QVDkzNzliOW54ZHl3MUFRcWJ4bm8wSFhjLy90Nk9mMGh1NzhyazJR?=
 =?utf-8?B?aEtsZGpFS0g3dlk1NXIwRmdrb0t4aldXdjAvc053N21yazIrVnNsRmFnWmxv?=
 =?utf-8?B?a0tWa2w1Mm5JN01XY3RYS0V0N0JPMXVzQTJEbVpnclptZjVERmg2R1BkT1JU?=
 =?utf-8?B?QS9wZFV3aUN6SWEwOXhKMy83VGJlM2RNaVA3UmNrSXNFN29NclJ2QVFlUmhj?=
 =?utf-8?B?Vmo1eXg1NjZTOGoxVEMvdEhIdURoUFhuT2VkRE0xSGZRanB3cENxWithWVNX?=
 =?utf-8?B?SXB5cUdMNUFRVWt3OFY0UEVtRGxsY1VwVkxMWFdGVVRvQS9TL0wyU3NackZa?=
 =?utf-8?B?ZWNQOWFtTE5sdGJFWG1ET3lMZUNuS2U2QXBRNnpzZzQ4bkNoRGJXN0xiSExq?=
 =?utf-8?B?SytQT3VSTVQ1NEFlL0MzMGRJUWZpRm1NOXk0K0JXUmdZSzlxNkgrdUJQZUth?=
 =?utf-8?B?REJlZ01uRElrMGlIRXlsWHZXeElDbU80WDBCQ3FRMmFwM0RianZVMGVQbnRm?=
 =?utf-8?B?eXRIWko2RUI0RkFycFM0b1ZSVzN1Wk1IM3g2bjIzbTlxUDB5eEZrUVZYUTJO?=
 =?utf-8?B?aDJFN0U2WTZZNHVhSU5GTnhMOTRTdkxiY2xoS0RJdkp5TmQyR0tGOXRVdmdO?=
 =?utf-8?B?MUVFbUVuNUEyclIyTlVuc1RlY2JCVm9ReHhFVWN0b0xSRjhDVmR4WFV5Z2dZ?=
 =?utf-8?B?dHcwOVlsZUQxZWIrOFFXMEt2UTFiVzBqbWpZR2JoamZZc1B3bDRPQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b544c66-304a-4827-eefb-08df5c400630
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:16:56.3247
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +04RNG57nqM4cmcyxBca3c79Rzbk8tQTEJIGPe9skgPK3KpHhLbOR82BHFxuaVQOqCFCqth58lR5ovX6nrZPdTTvpBg5PAzcUUQ7vKnCcl0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR03MB7489
X-purgate-ID: tlsNG-d62444/1797513421-BD4EF5FD-29A58302/0/0
X-purgate-type: clean
X-purgate-size: 3040
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 12:51 pm, Teddy Astie wrote:
> First patch amends 639de2aafa43 ("x86/fpu: Initialise FTW in
> xstate_alloc_save_area()") to use the proper intended FTW state
> for "initial state".
>
> Patches 2-8 makes CPU policy immutable once vCPUs are created (as
> suggested by Andrew), along with related changes and simplifications
> (like being able to size xstate per domain depending on CPU policy).
>
> Latest patches are around fixing some issues around xcr0 handling in Xen.
> Among these is regarding having xcr0 = 0 in Xen causing several corner
> cases that weren't properly handled.
>
> Intel SDM and AMD APM both define xcr0=1 (X87) as reset values,
> though, Xen was using xcr0=3 (X87 | SSE) instead.
> This can cause issues in case the guest observe this inconsistency [1].
>
> Another issue is that if the guest hasn't done xsetbv yet, the xcr0
> value returned by a emulated xgetbv is 0 (as it's a sentinel value for
> "xcr0 hasn't been set yet", but is actually not a architecturally
> valid one).
>
> There are also some other corner cases with some XCR0 transitions being
> improperly handled (e.g X87 | SSE -> X87 | PKRU), fortunately without
> security implications.
>
> Finally, use FXSAVE/FXRSTOR instead of XSAVE/XRSTOR whenever possible.
>
> A open question is regarding whether or not we want to forbid xcr0 == 0
> in Xen. By reordering the series, we can try to always have
> (xcr0 == 0) == !guest_has_xsave, but that would invalidate some
> simplifications.
>
> [1] https://github.com/unikraft/unikraft/pull/2020
>
> This series is significantly different from v1.
> v1: https://lore.kernel.org/xen-devel/1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech/

This is great work, thankyou.

One stupid question (and realising it only after looking at patch 11). 
We will want something to backport.  Does this suffice to fix the
Unikraft issue:

diff --git a/xen/arch/x86/cpuid.c b/xen/arch/x86/cpuid.c
index a9aeb2d268ad..2eeba0974257 100644
--- a/xen/arch/x86/cpuid.c
+++ b/xen/arch/x86/cpuid.c
@@ -470,12 +470,12 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
         {
         case 0:
             if ( p->basic.xsave )
-                res->b = xstate_uncompressed_size(v->arch.xcr0);
+                res->b = xstate_uncompressed_size(v->arch.xcr0 ?:
XSTATE_FP_SSE);
             break;
 
         case 1:
             if ( p->xstate.xsavec )
-                res->b = xstate_compressed_size(v->arch.xcr0 |
+                res->b = xstate_compressed_size((v->arch.xcr0 ?:
XSTATE_FP_SSE) |
                                                 v->arch.msrs->xss.raw);
             break;
         }


?

If so, we probably want to have this adjacent to patch 1 (so the 2
bugfixes can be backported cleanly),  and then take it back out in patch
11 when xcr0 gets fixed to never be 0.

~Andrew

