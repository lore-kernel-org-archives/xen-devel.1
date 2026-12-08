Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639B0606A32D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:16:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=e3NFZWJm
Received: from list by lists.xenproject.org with outflank-mailman.1518534.1707271 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawvD-0000iv-J2; Tue, 08 Dec 2026 15:16:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518534.1707271; Tue, 08 Dec 2026 15:16:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawvD-0000io-GO; Tue, 08 Dec 2026 15:16:03 +0000
Received: by outflank-mailman (input) for mailman id 1518534;
 Tue, 08 Dec 2026 15:16:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xawvC-0000ii-5t
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:16:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawvB-00EOLA-Ew
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:16:01 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b181f2e-e002-0a2a0a5209dd-0a2a450ba7ae-18
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:16:01 +0100
Received: from [40.93.194.20]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b181f2f-b7e8-0a2a450b0019-285dc214cb5e-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:16:01 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS0PPFF5527B2E4.namprd03.prod.outlook.com (2603:10b6:f:fc02::399)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Tue, 8 Dec
 2026 15:15:58 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:15:58 +0000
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
 b=UvlXPiCK+pkcFWRgvoWUQ8txrMXIls46CVAwClvKEeyvJ6bQVbHkfm1DoFTdQ1CBZ8R+9SONAoZ/+wIQlATvAlIBBIyHw36BzsxSJV4QugqQRkzxrS4btfSWebssiADwtzLVaCZQRk0t2fOv8SbTGZruPY9TPimwe4Agz4jll9lowojY1SHsuawAxe1qG8weGqYvGvL3hN7YFqnCEjqBNmmGgBHTxD1btwz3snsSZkwuCqbbH1bfwUoazlmdi6Iv3BKYwBEflhVHdSImyvaml8iV+2QZ4YMGYKbqD8QAvwWWnC8k16sMYAU+0EnEiycUG4Fx15Q3kmCdN16f9sSZgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Dzs9tHY5a+pNUzmGczwEwx2E11OeFUGyk8hsNyH+6B4=;
 b=ZZjqYsOmcFpct1zF20QjJH2sDzPcHCIZjpmGDtjpC0ruXcQscvLFc8fU/yUlDp+qsm+s3t2EKei7tPzNs0O31E5oH2d0Kb4Q6iFG5DA/pB9Ic2Eq+Kej/u5po5VQ5RO4IVZO57tULxujdEcV/SmPqJo2Oj0/9ppo29L2c9JGuuvmL9I8jyCsjWSi9NEsYYyqvjWgm4J5qVcEYfRRz616/Dx2q1LZ6PcGj9HDjbTldpFnA8/622fX06xDjsqlQZfU8aGxQ6csMzwHRkAkeuev/29nOWeZm1IAeKCU2N7u0pDttouIxyN8+NoSl2SnJpODayDHT7pIIiHz/Y3YHwv8uA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Dzs9tHY5a+pNUzmGczwEwx2E11OeFUGyk8hsNyH+6B4=;
 b=e3NFZWJm1eRL88jw/hDkKMbF/EB3YTXJ9gmSuNJnWUakUap2O/BgZ7FmwB3ihVbdgbcL9gcEtnPotIFq4yNaq895+Wo/AdxILBjnZxtWLaJDSMtAlL5O95srbSfEq9yfv/Zjpuj6/KWvmuhopr+ymutUQSIXh3UDCj33lhynFdc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <2ad21772-8b3c-496b-8ef3-e890abdc6005@citrix.com>
Date: Tue, 8 Dec 2026 15:15:54 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: MOVNTI / MOVD in 16-bit mode
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <8092a9de-55ea-4494-99f2-509476ba7698@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <8092a9de-55ea-4494-99f2-509476ba7698@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0350.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:18d::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS0PPFF5527B2E4:EE_
X-MS-Office365-Filtering-Correlation-Id: 00e6fe85-2e81-4c13-2b99-08df553e294f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261026121527099003|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	MlrohIL68en+fF2pRHmnyRfx0r1CwdGuDPecG5SQvSEF9waZnKU6P+TKTXb7Lyw+AiEght4p3fARc/uU9AuGNK5E8WI0nQpauUv3FccpC6eMXvn7W5gAjpMaco/Pg48BYWpWGiwYGqEJinLICVDib9eZCqV2j+12XjdXgk459jFDSPpGr2Sowd9JZaY3ZeF+l98e7Ep+WM/IOue433Z9OJo+JyIzm/F2Qv5YcajJImi5lpW6vCK8N89mfbSnr4G8weyIZwV3j9Bn6Gs48DGVRWcAJ8Of6mYKMzmC+eXBO1+jBSXHV5ufAjVY0bEn80fi+xvTolqLeK8dzC7CvSRa2WFOi2pSXmMTfR/YuINy5fXRv4m36f1on6n90F9NrYNjuLu4hJb93wMrk11aptdsMSo/hmWVStw3mjQDT6Xu/qEv/x7PvLQL2lSNzPyTbYCzPN7/wc+RT8xPwyUSK+2IF+Nw3Ansid3O7aPsMHwqspu/ZKXLP1ZiX/88rO5i16UsA8BrSqi/C/zGOi+5rl8iRJDEaydcs5/Yu8TJTgOtlHmlWyoGTqQY+xPAFR73tQAPovt3VgWuaGYW4jTR4nkF+FVX0WTUpW0zAafFQWqyYMLrdnzucz8BI9ujx2Vn9Hu9/Mo1lhb7SRZ8WeT4T2FsJg+cwaNNBnTw2TxzaW2OVAw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261026121527099003)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NnRuRFdzUVF0VkZEQnBSaGhZT3RqRExRNEtjTUpsZHNROVhUbFdqcGs0aTkx?=
 =?utf-8?B?RU1aTXp1V1ZoQWJLQVBIZlV0RkVJcUhqcUdjaFpXejBRRVRqbmVCMkE4Nk9w?=
 =?utf-8?B?R1YxUHRKWnpmMWxpOXRVQ3FCaDA3T3lib2JQTnJ5aVBhN2VsMFVkNmZLa2lD?=
 =?utf-8?B?T2tvd0ZkR21IaXMxUXBhOTFFRFQ0WVdINzh1QWdrYmhYSkEvYjJWNFh4NTZj?=
 =?utf-8?B?VE5uQWVCdmJlMzdnR21xbExsNkNLMzRoUVhpVTJPRGw5QzJvWU8xeTFINis3?=
 =?utf-8?B?d1hJWDc5TkVJZHJTTGllQW5qMFlPZHpQZDdWM0twR2JFTXJnay9FUE9qMVFK?=
 =?utf-8?B?c1FkU3N5QWJsUEpIOHFYalFjSzgySXlMTkVmMFY5TVYwMVBOZFJCUEptcjU5?=
 =?utf-8?B?SHhRQUtsVExKd1IycS9wR1NPbjRuelFFNXc0aElmOEtFQUdvSmxXUnBLVjc5?=
 =?utf-8?B?ekxvU0hOcWxyRWdOYXFTZFQ5eDB6Q3JObEREa0d6VDVzblU3bjVHMldVN0Ey?=
 =?utf-8?B?Zy9PdmZYMGxtYUV1L0U3NmNMWjBQKzVoY2dFQ3d2TjNNTFY2OG9VMDVuVE5K?=
 =?utf-8?B?MWFBdmVDOVRTd1VkaG12VVFkeDZ0TFFLc01Wajc0RHdKWmU1eTRnS2NRR040?=
 =?utf-8?B?VGtFeEhnbUNCTXppQ2ZKTUg1eHNtTW9BTU5tejVTVktyK2V0S1VTV0ZWQXJs?=
 =?utf-8?B?bzF0a1hKTGthWU8xdWFDaGhobWlOOHdxUVhjMlVweWtnbmIzMm9MbElhY0ha?=
 =?utf-8?B?ckZYQ2drbk9JV0R1S3BDQTlZMkxCZSswMno2V1VxbkV3Rk01UllzWjN5eDJB?=
 =?utf-8?B?dDhSRWRzblozUTFMT3ZXMDBXTGR3d1M0bll0UkRTdHY5dElORlRXUnZSRG5J?=
 =?utf-8?B?L0NUQUNkcEs0VW1kWllCam5jQkFNYzd1UFpROURuODR3NkZiUDNkeWlxRS9F?=
 =?utf-8?B?WUR4KytwNGF2RTFqOVdkL0QrWlZLa0MvZ2lpYXJYaXlWeTRQVmErTC9kMWIw?=
 =?utf-8?B?TjY1WkV3ZmNLVXpVQTNaeUljL3pqR1o1UFo0M05FQnJaa2RqMUJ6OGdxa3E4?=
 =?utf-8?B?U1FqallyM3lpQUpQeEdhRWVDL1VBaDFWN1Q5cFlOdTFVeU4xUUJXU2JFWjZ3?=
 =?utf-8?B?VFFqTEh3VkN4NDF0ZjNsYktSdkFZMEJlVGcvTkRyaGhGWjBTRElYQTRiU0hV?=
 =?utf-8?B?WlZ5US82OHNkWHZjT1FJQUdqRUVaWmlmeDAwSk9jdWcwRG5kNDBqU2RhYjlv?=
 =?utf-8?B?WEp6S28yU2lTdEVIdytaZTlyTzVOVGJXa3R1d2JyaDdyTjF2V1hOVnBOQnM3?=
 =?utf-8?B?bG9QQ05RQkpNZ3ppR0RsdHZkbnF1Q2toQ1prR0Nucm1LMzZTQ3BmOEJBYUhj?=
 =?utf-8?B?QngzZ0MzMllXVHJUSjhxT0tTaW16K0NkSmFET1o5K3ZnVGdLMU9pNDRlcHht?=
 =?utf-8?B?SVJqT3hPY3ViR29yYVRGMUdmdnhkNE92TWJUbVRpNWFTSlBiYjFYQUJXY0Nm?=
 =?utf-8?B?bnhTTElzbGs3M1htaUxreVF0RzdjR3BYMC96U2cwbmdUTkMwTFBkOXdsc3BK?=
 =?utf-8?B?clVWbWl4TDIzN1JkMTk5bmMvdkpGV0Z1YTdLeUxTRyt3R3BxZFJVS3FyQnBH?=
 =?utf-8?B?QnJCUy93TCszNzF2dEtPWmZpZ1VxQ0pMTkUwbDlBSmg1aXN6WVRtOVJzaDBp?=
 =?utf-8?B?VDVyd2JCQlViaWcwdlhoZUJ1TFQ2ZTBDUDNmOU54ZUl5MTdNUU53a1JMcTE4?=
 =?utf-8?B?MnJ3RGhXWE92Zks0dnRaWlBBTTNOc1RmTVNYeGk1T0NMN3JLS3phc2lPeXIv?=
 =?utf-8?B?Mk1YMHovYjd3K3l4WHFicFhnZU9PY0lqZGtGTld2VUVnaENyS3FpMG1CY2E0?=
 =?utf-8?B?d3FhZVhVQlZWcUZ0WThPSW9JRGtHUWtFbXhPb005SER6c2lJYlErL2ozSlc4?=
 =?utf-8?B?eUQzTVNheDd5elc1V1pPb2xLU3dEMTd6OXRaUmdGditTM05RY1FzSWJXMUpT?=
 =?utf-8?B?VS9uWjV1Wkk2ODBIWlorMWk3RHg3ZHVVOXFoclZtVDJVdzNOU2NNRWlUVWxs?=
 =?utf-8?B?WlRHeklKazg5RXBmMUNxOXVTWkNSeFRwMWZKUkRsRzNWQUtFQkE5ZHhDY1VC?=
 =?utf-8?B?R28xZnRxeUNGeTM3KzVLNHYxT0xxaUd2RFlIdk52YXZRU1NrK3pXMEdiOEty?=
 =?utf-8?B?bHZpWS9kSDZ2ZGRTVTNGN3NlbVhKQWVOdC9UOWFWdDJ5aUZ1WUZMaGF1bUxZ?=
 =?utf-8?B?eWJSeXBmbzNxejJRMG5naXRudHdDQnBKMnN4YjVxSUx2R0NwcFpsZ2g5NDRD?=
 =?utf-8?B?T0hpb2dLOGU1c3FmeUprbDV1Y01kajJLTkg0RC9OV3NORFdpc2YrRDQyZmgv?=
 =?utf-8?Q?Us2sP3mBo5aE8NOQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 00e6fe85-2e81-4c13-2b99-08df553e294f
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:15:58.1019
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cBrnp1vOkHQXC4t7jE5F1ei+mt9XdRmP8F5NMlhjFsGlQ1pcT0u6QOAYWAsKy5vUToyljeRE9ONsYYIzGCTEZ+c6W1UlVKWvmRbodwHkez4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PPFF5527B2E4
X-purgate-ID: tlsNG-42698a/1796742961-AAAD89EA-D1A676D5/0/0
X-purgate-type: clean
X-purgate-size: 624
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08/12/2026 3:12 pm, Jan Beulich wrote:
> While MOVNTI being NP and MOVD using prefixes as opcode extension is
> seemingly done right (by folding 66/F3/F2 prefixes into the computed
> opcode), their operand size is still 16 bits when doing emulation for
> 16-bit mode and when no 66 prefix was present.
>
> Fixes: 372da9b41e0f ("x86: add movnti emulation")
> Fixes: 6ce8724d4da3 ("x86emul: support MMX/SSE{,2,3} moves")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

OSS-Scanner-ID: ANT-2026-ZTAD0WWT

Acked-by: Andrew Cooper <andrew.cooper3@itrix.com>

