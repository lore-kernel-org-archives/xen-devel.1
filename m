Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A58B606A31A
	for <xen-devel@archiver.kernel.org>; Thu, 24 Dec 2026 16:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=nWo7Xz2X
Received: from list by lists.xenproject.org with outflank-mailman.1548446.1722727 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgle7-0006xT-Hb; Thu, 24 Dec 2026 16:26:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1548446.1722727; Thu, 24 Dec 2026 16:26:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgle7-0006xI-Dm; Thu, 24 Dec 2026 16:26:27 +0000
Received: by outflank-mailman (input) for mailman id 1548446;
 Thu, 24 Dec 2026 16:26:26 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgle5-0006xB-QJ
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 16:26:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgle5-00EaDe-70
 for xen-devel@lists.xenproject.org; Thu, 24 Dec 2026 17:26:25 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2d47ac-8faa-0a2a0a5109dd-0a2a450bed90-8
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:26:25 +0100
Received: from [52.101.85.56]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2d47af-c87a-0a2a450b0019-34655538b509-3
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 17:26:24 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS0PR03MB388993.namprd03.prod.outlook.com (2603:10b6:8:428::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 16:26:22 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:26:21 +0000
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
 b=MEc4WvegYhDJ2FOOtgEOKJYMfbUZtj5Km19R1B3CY1yuwPDCw6jwdwTRVDC/8Ne6z5LwMMBGC20pE8pBxWCP+03nRXyiQX3mxycKQ/KZanwei2KNWALiGmBBuQFSOv+D2sGDapVMrdiMLL1uIQeJ990fjSQnQywhcReq58uLBWLwTqOX5pfCPWGKc3ksvMAwkUCr7KnVdYZ0FvvVd+EOnqYODWqmJx+xrZo1FEOzFDy975gfmpCNph1oUBkvGCq+5FonJqwxvpwhcNtl+LhggRbOrkgHvWN3jyL2pdL+QqgAffYnIj2GUOgyZ5fOCHyGcW9B475JedYb7AgT22cD3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z68+5WkoQVtfvyCfCW8bsbiZhxffoEqaI0vrzCH35F8=;
 b=jKlbXR44hjC9Ms8PBScTJA6oKqpaOoVbn3Ng4TWo8WKTw7l4ojq2eZOr0HGQz9znmMWkFqLFKpLCAWU7bNSciTOO1GE7EiuVjBCDbJOp8kitv77q9+SY/ovB0cdD5yFUfhCCYRBg43FqTHLTzJCJSTSUwvn9oKnknfH0AP+H3EBnaegVmYbdaAxd/vVE80SPrOKFuOYutvV+m2WiT2GqS4xTPzSAFkPtWuExTD/lddZWcG8v96hQmpBaUxo4p4u+MAk158TE7vNY4Hse063bAv9JxauRIzgdWWl5VgLwhR+texkZeEa1c75mu1BzmsmTdz/QnmCZVCcloh9hZYZAHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z68+5WkoQVtfvyCfCW8bsbiZhxffoEqaI0vrzCH35F8=;
 b=nWo7Xz2XCIswF0Efdrw4bHRpBXZyJIwy62hhixugCPvQPi0Wny1a4xI1lVhYCoZ8q8LvHxAIwbl/OdCrntKsWQa3oEuYEZr5HIlHLljDT5lfRtfAnCmC7Q8zqscuPNOHz2tbfHgxn30GORyjoWxL0vYIpqj2YzqFn7nLhgealKo=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <b626a2de-6db5-465e-89dd-bb6060ca0d8b@citrix.com>
Date: Thu, 24 Dec 2026 16:26:18 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Jan Beulich <jan@xenproject.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0183.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:311::6) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS0PR03MB388993:EE_
X-MS-Office365-Filtering-Correlation-Id: b9136a62-55e9-4e7b-1459-08df61daa58c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|4143699003|56012099006|11063799006|261009223027099003|18002099003|22082099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	e0Bcra3iiwOrBplAziMax9A3Yf9Bfhflj3u9Vw6NIaoKdwWXxhperIIO8B4cMqMQwxjT9MYxlg4ZHZHUiqnKakLcAS/WIUM6mifh0L7FnAflVKfyMzsIhNXIQoXTa3brBqteuHl9TleQogtsoqvlD49cbY0YOqWJ3EAa1Riwu3q6ZtY69LG2snkKCbCpjww5EoC9CK/wu1V5NNxMmF0Eg+RoXDyEpKXM1KdS58WYS2fnBKCwgh151aKohDYjcJI2HtA4djpJiRqqCYdevNo4mqOTtBgjIbtkC+StDvErQ5hw+OA4sxixN1gT+9VHzH8Ysem7h7xnfX6mADdNHZ3+ZeKuM6dJwR8qstmouq3CjdHR8RuU6AnFzQjOcDhf9sF3xinYMBlS7AByL170euxzgjE7DfsnHYccD3fjgtUFR2VsTkvO3xVKJqkBItSyIzmjMQq0X3Ms1RvI+vceuLiVu3lcMAtNtDc344/1XzciXpHGFuxmkVByT9LuqiFkJNNjlAsy2UGxs/evSd3Lfp/NeHeLnN/+4fzWtEDVDGSmBpJWSgWsE10rWpLYA6i9gIfY2gWMKma9yGwlPgRDYnSP8rM9Ls4HT2oergkrSBO/tvt7SMc2x8mCSGwcVs9XfApYfZvxIIzBcrV3SI1LBwsWKBLTsmP9t2nAef5lVXzBIoI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZUY0b0ZNY3ZVeC9yY0hJUzhQanZodVQ1Qi83QStnVzJSZmxpK3FENzVUNjRR?=
 =?utf-8?B?TTZVT0E0NGFVZHJTRGV3WlFXU3JxaFJZVzd2NUhrQUlmcHhDbUhobzhFaWRp?=
 =?utf-8?B?d29QaDNUN2c0RHI5a2t0SmdqQ28vOHlWUGltL1VNMW1UbThSVFVhcFhFMXAw?=
 =?utf-8?B?NVgzRHVTYzYxc0MyeUZGc3dyVmpxNW5lbkp4Ti9hUmt0bnhZbyt1REFORWZX?=
 =?utf-8?B?bXlPZnpvN2daWnhLNlRGV2t1UEhmSmRnYm5UWk4rZ0NJS09od1JyK2NYSTBm?=
 =?utf-8?B?aVJTTEJiQzZVZjNsUmRCSkdsWlQwNWVsa3gwQTNmaXZnOFJhQlV4WGM5THEw?=
 =?utf-8?B?aXhaOHFJeHNvT3p3MG9UMWllYzZzVW1NZnV2OTNoR0JidHpvc1JyU1JrOGZ5?=
 =?utf-8?B?dUR3S0h3UlF4NlpxbGhqemRLYlN4NUR3U1JxcjNCcVR5TER4V2ErQ1lBbUV5?=
 =?utf-8?B?QzU3NXlaNEdOLzZFbTZLcUJyeWhwalBndmhCMnE2RmR3K0ZQVVV5VG1rQWlV?=
 =?utf-8?B?MnJRNjlXc0xsdTdNZVpqcmc3bVU3VU1PUWVpZy9kV1hzdDJISjlOZXVMNTFn?=
 =?utf-8?B?U2RiZXhMRTlNWW15MEpTSjJVRG00R0s2M3B4cmVIRWJkZnorWjErQWExS1h1?=
 =?utf-8?B?bVJtQ3cwd0pGY3pqMjRqQk8yVHdVamQ1R2picVp1YU1xd2ZJSmlPeXVDUElX?=
 =?utf-8?B?T3NDNDNBeUhDeW5pcG04eFFPUXlJanp4VW5oRXBOUDhkNXBKeWU5aEV3TVFw?=
 =?utf-8?B?L2FhU1ZOMHlJTEJoZnV6REQxck5DQStQUTJrc21lRysrcHhZekFtZFYvZko2?=
 =?utf-8?B?bnRGMjUvNnh3a0JvV2JraGJmNFdyTU5rK1FDRTY1V2doZGRGcVV2WWFvVUJ2?=
 =?utf-8?B?eGF1NUlnT2VxQ1RkQk9FMUlTVlJrM21QWGI0VjM0ZG9RSzVIQzVxMVE0K2w3?=
 =?utf-8?B?eEJMNjU1d0g2WVB5clhGZHptRW1vakNhYVZpemFaYUE3K0RLeGVTQ2V3bjh4?=
 =?utf-8?B?REhQR3FSZmtHZEREY3NYdm9RL3ZnRjJCU3VJNjZ3ejc0emU2VEJ2bW84Skdl?=
 =?utf-8?B?YmhTMTc5dWRmM1RiWGU1ZkZSenhrMkRRMzYxSkVkZG5aZXdISEZSUXl3ZkhT?=
 =?utf-8?B?eFBkM0pHTVR0SE9rVFc1N0p2N0g5OWNlYmtZRzRDNE1JaVJTQU1QajJQNnJv?=
 =?utf-8?B?WEh3aVVJQjhDNEs3M2Y3RVpRZXc4ZE5aTWI0dk1kMzc2MzhIUmVPa09zZlVV?=
 =?utf-8?B?N1IrWVlkSWd1elNJeDlsQXR4bmtSM2Z5VUFTRTFNQWtndmpaUkxuWHlVLzdl?=
 =?utf-8?B?T1JRT0ptU3FVbnNTMTNnS2NYSFM2SzkvcCtRRDFBVmZqZCtCdTJ5RWF6Qlh6?=
 =?utf-8?B?UUhHTHR1K3p3aFZTdWhQWnIrODJDMDV4SzJNNC91YTYxUWF4RDc2TzhvZzJK?=
 =?utf-8?B?UnlQSXAxdm4vVXZQVnlpckd1WVhFNnF4eFFQNVpRWnNvSUlQRDREemdzWng4?=
 =?utf-8?B?dml2c3pwS1dvYllNdDdXZmlYRGhpeWQwNlFsTmlKRW53TjRRM0FNWW1jdGp2?=
 =?utf-8?B?NFRNWkdFSWJ2ZlRwejJwL085Q3A4YS9YMmRHWGlZYTZsalpaQm4wVlNHQlBL?=
 =?utf-8?B?OS9IUGpnYi83Q05UdllodXdzaytoOTMwRDE3QTJQSnljdGpIK0Y1M21FVTJC?=
 =?utf-8?B?akN1bTBsOEUrS2pmRVR3QngzL2ZBOC9WWHJuRXdRdnBIT251Rkg2ZnJIQWZk?=
 =?utf-8?B?MXlFVzJqbkFwNGFGelhkQWg5ZCsyY2ZnRVVPcXcrVm0vUUNHVksxcmp2WjNX?=
 =?utf-8?B?YXBvZ3lkQjJkcXhESElwUG1TOVhzdExzSStvbGJ0WEgrcEtPalQxUU1vcUlR?=
 =?utf-8?B?MzFFMjVKUXhDQVhyZGVERnJ0SFFoNDhjSU9USmxIRGtzQ1lIeFkxNldkcG12?=
 =?utf-8?B?NGl3aklYblZCWjMzU00yTk9vNXBGbllKUVQzNDZMRFlEYWFQSDNQQXlkK09w?=
 =?utf-8?B?NVlDVW53czhnbFdCSk9sTWxqb0hDUUN2bW10eitKeXI4Y0NGUEpTRkRJeGFD?=
 =?utf-8?B?YnluTFNERlpMdmV3NWNWWjJzSCtUVmp1bXViYUxQUzJSY0RkdHlPdGRNNkh2?=
 =?utf-8?B?MUtPeVpMbWwxeGJOSGRRZnlTOHVDL1ZwdC91M2NnOVJsS2VLckp0YmhBNEQ4?=
 =?utf-8?B?QTFKN3UycnJ5K1pRUTlpRTRMYWVXVSt1anNIM0dsOXl4Y0pOZk9WK3pycURa?=
 =?utf-8?B?VDBMY0E1anlMT1g3clFBVE9rV2RBay85V0xlZHBrZzd1cUNaMFZVelg5cGd2?=
 =?utf-8?B?VG5QbXpHU21zaUlkcWR2eE5LaStURTNFS2ZpZktzTnRvZUZ4enRJRDA2R1lS?=
 =?utf-8?Q?nyPUuGakw4ztA3Yc=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b9136a62-55e9-4e7b-1459-08df61daa58c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:26:21.9017
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hel2KCMpnPXDC0P+dlmia/lFEhdy+UHAHVV5SFOWi/ejGBdz0Dem/XbsNzWren4MOlq+hS63Cn+vliScHFFbKIn/XVmVOeFkF8qErhHhekg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB388993
X-purgate-ID: tlsNG-42698a/1798129585-F597664D-C4C5EB86/0/0
X-purgate-type: clean
X-purgate-size: 2313
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/12/2026 12:52 pm, Teddy Astie wrote:
> (F)XSAVE doesn't use the same FTW format as the "full" one. It
> uses a "abridged" form which is shorter and has a different format.
> In particular, "full" FTW initial state is 0xFFFF, but
>
> The intent of 639de2aafa43 is to prefer using the initial state
> rather than the #RESET one. However, the currently used FTW value
> (0xFF) isn't the intended initial state one (which is 0x00).
>
> Introduce FXSAVE_FTW_INIT as the (F)XSAVE initial state value for
> FTW to be used in xstate_alloc_save_area() as initial state.
>
> Clarify the ftw field of xsave_struct::fpu_sse that the format
> is actually different from the "full" FTW.
>
> Amends: 639de2aafa43 ("x86/fpu: Initialise FTW in xstate_alloc_save_area()")
> Signed-off-by: Teddy Astie <teddy.astie@vates.tech>
> ---
>  xen/arch/x86/include/asm/xstate.h | 6 ++++++
>  xen/arch/x86/xstate.c             | 2 +-
>  2 files changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/xen/arch/x86/include/asm/xstate.h b/xen/arch/x86/include/asm/xstate.h
> index dc0cd46f92..e980d522a2 100644
> --- a/xen/arch/x86/include/asm/xstate.h
> +++ b/xen/arch/x86/include/asm/xstate.h
> @@ -14,6 +14,7 @@
>  
>  #define FCW_DEFAULT               0x037f
>  #define FCW_RESET                 0x0040
> +#define FXSAVE_FTW_INIT           0x00 /* Abridged Tag Word: all registers empty */
>  #define FXSAVE_FTW_RESET          0xFF /* Abridged Tag Word format */
>  #define MXCSR_DEFAULT             0x1f80

I hate all of this; despite my effort at the time, I seem to have gotten
it all wrong.  Going back to first principles:

On #RESET, FTW becomes 0xffff (i.e. empty).
On #INIT, FTW stays unmodified.

In abridged Tag Word format, empty (11b) is stored as 0, while anything
non-empty (00b, 01b, 10b) is stored as 1.  (I think this was the main
error in my previous reasoning, getting the abridged format inverted).

So, the value of 0 is the FXSAVE "initial" value, which maps a full FTW
value of 0xffff.

The problem Xen has is that we're setting up a memory area which will
next be used by XRSTOR (following the INIT optimisation) or FXRSTOR
(which does not use the INIT optimisation).

Anyway, I'm going to see about cleaning this up a little more completely.

~Andrew

