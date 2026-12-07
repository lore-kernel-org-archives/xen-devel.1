Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8659D606A31D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=epam.com header.i=@epam.com header.a=rsa-sha256 header.s=selector1 header.b=sr4WuXtu
Received: from list by lists.xenproject.org with outflank-mailman.1517415.1706270 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXbN-0008Tu-5B; Mon, 07 Dec 2026 12:13:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517415.1706270; Mon, 07 Dec 2026 12:13:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaXbN-0008Tn-24; Mon, 07 Dec 2026 12:13:53 +0000
Received: by outflank-mailman (input) for mailman id 1517415;
 Mon, 07 Dec 2026 12:13:51 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <dmytro_prokopchuk1@epam.com>) id 1xaXbL-0008Th-CG
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 12:13:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaXbK-007k0M-Dt
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 13:13:50 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b16a2ef-8faa-0a2a0a5109dd-0a2a450bd646-12
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:13:50 +0100
Received: from [52.101.70.111]
 (helo=AS8PR04CU009.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <dmytro_prokopchuk1@epam.com>)
 id 6b16a2fd-b7e8-0a2a450b0019-3465466f75be-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 13:13:50 +0100
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com (2603:10a6:20b:3de::17)
 by DB9PR03MB7533.eurprd03.prod.outlook.com with HTTP via P2P;
 Mon, 7 Dec 2026 12:13:47 +0000
Received: from AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba]) by AM9PR03MB7526.eurprd03.prod.outlook.com
 ([fe80::904d:5820:80e1:41ba%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 12:13:46 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=epam.com header.i="@epam.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EITA0dnt5bUoKSn1o2yMVElXGwsa6HdO8b2BknvfZQ7Mz/8t5rOZ02aykF2UZw9ZccXEHfJ6EVacepKVOYwll8q93irWHDalrVs8SldTxCLy2J8wpk8H7aceA8qiSLUg3ALXjde5H64KXvU2rSt4YunsNcHEUOHD/WonTRb5Pjsx/pRECvyzE4TOyaFaNu/px/M0SUDlZr92OhD0lBTBJPyopu3Lyvdse8q6lPjfjUdt7lyl6Xwx9tv3i2CFWzBjGDPV2voqKT3qVFKkCPTOQh8QiYB+ZBtGi5j7YO/7MEOA4oInuJr9mr+TbRgYaY6E5KMT+ntsmPqFvFm1kSj6cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OiNICFU/St2ENqsQLn9FNejl5JocjdusHRn2cUGT3Hw=;
 b=M1a1V0Y6koWBLfRFkpfF+kXuSkAHaAHpi9HXIQ2FW7/o35YLBZB3tgrLEOpwhjEA1n7CFb3/id6E01HMph97cDxeVKAwUDP9MuYZRwJeIH2SU/9FFmAPFPAK2UpVhToHiX6tmAHtAVXUbDFyR/MJxb4szd3q9rzgxm2xfb87UMHhpJYwix9Cfjbr2fHqCwu1ez4wNvayyPE4wS3JNpX0klDgj+Z7ZEuI/brpvWnmcN0GKI0hu7qg1WXGPvUy3b54BMXRMaxWIOkuOr7ZdA1wFBi4JT05uVXdk2FHH447pD4UuSOfPsNroBWqGq/gHINyRy3bUnCSIkiwRMOIgPShEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=epam.com; dmarc=pass action=none header.from=epam.com;
 dkim=pass header.d=epam.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=epam.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OiNICFU/St2ENqsQLn9FNejl5JocjdusHRn2cUGT3Hw=;
 b=sr4WuXtuGXL4d+uUy8oHntOgpJWPePjUo/zshA205rWsM3m9hxUDYqNsuW9aiMNV2nc8b7KDGZIQtwZRfpmqncGBNZ1nYUaLH8Tj5mLrfnCePGT2QjzCgACLvhBGdIgz4yS5MLIISEn7pDK1E25pXckY9x5+MRJY/U5kuQWPk/gdT3pXUfaTK+29I4vrvd9pZi2ffiok1cGoL0QKgL61VfCUTHTgGNku56dKsFUdTYCKh3G2oB0dO7KE+QflNffFoZ3C6NdvSSHdMsv8oEzjMEcVbVji+apFRgB+t6Ze4YTSHgbkvb7aaqxRKKBJFd7fGHEU7wppXjNBhGFZEUZZpQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=epam.com;
Message-ID: <d3803fce-78b0-49fe-a1e4-c876bacecd2a@epam.com>
Date: Mon, 7 Dec 2026 14:13:45 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] xen: compare addresses as integers in is_kernel*()
 macros
To: Jan Beulich <jbeulich@suse.com>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>, Julien Grall
 <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <b272dd923ebcad6576bc92ba5dd08cfcc1c24eea.1796643354.git.dmytro_prokopchuk1@epam.com>
 <01671974-912e-42f9-a9e3-39ec22fa7a2d@suse.com>
Content-Language: en-US
From: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
In-Reply-To: <01671974-912e-42f9-a9e3-39ec22fa7a2d@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: WA2P291CA0044.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1f::20) To AM9PR03MB7526.eurprd03.prod.outlook.com
 (2603:10a6:20b:3de::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM9PR03MB7526:EE_|DB9PR03MB7533:EE_
X-MS-PublicTrafficType: Email
client-request-id: 103d9bef-9502-40bc-bd1f-34c7fdc198e4
request-id: 31111750-46a8-45a1-0ec0-08df545b8b68
X-MS-Office365-Filtering-Correlation-Id: 31111750-46a8-45a1-0ec0-08df545b8b68
X-LD-Processed: b41b72d0-4e9f-4c26-8a69-f949f367c91d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261022115727099003|261021121427099003|261102123227099003|261009223027099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
 KofLhw60vF42JXqNQACNBjx5CHEG4+igDaHAOeExcIj7v4ieJGbhvg+qarpnCZCLPBlbaGVinhmvCxxhoAM2KANv3l7nPhH7siNB/YNma02GgLMkY1zEMHdNlLCc1nbNqL3LrzRbOmlZsLCvvHZ8taQZdVawuGtQQBoaUP8XfEKsLDmupXORbWgm4N089NkabQKETYykBNR0IyeHpgsFi0SvXowdQMn3/CaoKrByBR34uvrxVSQfnj0eFHlAYG41KR+AFWOOeiBspqYLV193+QNB8nZkgQRjybga9HFFvEr1pkwxFAzxTGlQL77uhVjbsfMlTwKcl/ChzxBRYoFr8Z9mcdLNlancSLDY2i5KUApdeBo665KYFafOK0Ycv4J+PwVgjbvq4e4uvtSZ206vg8o6gUKJTxazWXg5NBlTwdf/dMf5wcFGIxkFIwOhCCpwy0cvHGIGnORxpTATGsJBzNdXLxZ/aNYDfaPV8mdZTnPNlJtofCjo1ZR/PJA2cOD/8Xvr/cGC2KEHAmt6bUoO7S8Vvrs4sUcy2JUnpvP8J4V1R51u1plFPPs6FLMSfD3u5orCOKxhxV/ppkdEzO7LQCFSPv1UjEGqC0wfeN4ho2AmI6SqxIbWPxGPbTTv+LGsS1BhA9S+iY0CZb2p2XzG0GCJtZm3T/pNQpTbd629Ouw=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261009223027099003)(4143699003)(5023799004)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?utf-8?B?YmdjVllaVmxBRERjODN3ckMrWjBKRnQ3bjNjcllFQ3FTTytMbzRQajZUQmJB?=
 =?utf-8?B?SitVSmVvcjh2NTVhNW1HcnZsa0dKZWU3SjcwU3NyZmpqdklqbmRRZXk0ZFdH?=
 =?utf-8?B?RzJHRFpWQjREU0lTcWlLUWRGTyswNzZYWEpYcDlpeFF0VVJsSVRFN2U5OEtr?=
 =?utf-8?B?citHOWZsNndnTm5NbUpVUk0xK3ZCVUNqWEM4NWp6STNZdE10Q0lGZUhJOGhH?=
 =?utf-8?B?MHNjK1Y0NnhnKzRTR3FvMmJaWmhMN05XYWxHMkxQV3dsSlhKdnVkZFNVaC9G?=
 =?utf-8?B?L3pmcjBFNjNDNkYrQTVvWmpJc2JGOTduOWxIQ3RHaWc0elArUzJEeUVGYS85?=
 =?utf-8?B?Y3I4NVA5aDFwTGFHd1RhWGpjYWo3alBEajV0RFk2Z2pJRllhRXJlZnpKa0VT?=
 =?utf-8?B?bFdMK09tRWl2QXgraFEvdzJic1hzeWpvVSs4NllyN21LbUZvT2dSNlQzZEJ3?=
 =?utf-8?B?YXVON1pWLzd4YW5YbFVFa05LRFRiaWJ1R2pUTmZ3Z3lmVUc2bkprUW9kTi9u?=
 =?utf-8?B?NnBYbjBsTGp0RHVuN2Q3SVpVUFVBMWt6NkV2SGFUcjVYemYwT2p1ZitUVjh2?=
 =?utf-8?B?bFVpdGdwUVBXRUNhNG5OMFBoZEJESmV2UzdVbmxtUE9QTG0wSnJvNTQxSkhs?=
 =?utf-8?B?TktaWDVFUkVlcnc3ZzNXRkZVM1R1bUIvVjRDcCtHTjhpNzlnWDNWTmdnTi9F?=
 =?utf-8?B?eWZYdHZYdUNjVGhZaUlJc2Y0MW1TM1FPMFdia1VoQklTQ2RsRHFWcHBWVmFV?=
 =?utf-8?B?eEl3b0NuZU1RT1R1TktiYWFjSStsdzVENTNPdVI0THZ2Y05LU0dPaGtEZjlC?=
 =?utf-8?B?RnRTbVdBUGFMRFZwNDI1ZnJudERSUHNodTVvUldMNFErOG12SWpSOUFmNnYz?=
 =?utf-8?B?UEJ2aDg2TTl6WHc3VTdqREJEdDAwdGVxUkg1bGZ0a3dHb1ZBUU9VeWgxSjZw?=
 =?utf-8?B?VDNYZlRaVFdHOEJnUmtTTlpyZ3drSmNSakFMN0xQaEtUc2Q0Q2NmbmI3U1hl?=
 =?utf-8?B?b3V0bnpocERVUTRUbEVQSU5KWnlyNGQyUWYvQlM2VEI3TnBCOTR4QzBPWDJ4?=
 =?utf-8?B?ckV1VHhyLy9EOUNiaDd1eFZPbWRET3ZJOWFjWUQxWnZ4WnFzT2NIY0FrUFQz?=
 =?utf-8?B?dG4yeU9oSnhvNUovY0ZPRllVelFmbG5NSXdtTjlsamtTZzBGK0RjOVJOM3Zz?=
 =?utf-8?B?WHZBVFEwanZiUkVwcTdVblV0NFR0S29tUE5WZjFuMEk4M3dTQ013WGhCeitS?=
 =?utf-8?B?anhTVGI5TmtpYURPMGh3b1cyak1nTXc2WFFERkVoRVFoL1laa0lSUloremU2?=
 =?utf-8?B?OXE1cEI0NzZma0V3Q3l2ZlpadjZqZE9SdVdSTzF4S2t0d2lXaDd0emNXcmhx?=
 =?utf-8?B?akFtTTJoM0pXMXpBQ094QzFqT0N1bFJPRUpxRVV6NHhWUVJSVVplSEl1aUgv?=
 =?utf-8?B?ZHRHV09wSlpLWkxSaEVHdTlRenUxbSt3ajV2MXFmNEJ6SkZhZVN0Q1VJNFVT?=
 =?utf-8?B?aENNbDZMWGRBM0t6NVBDbVFnSlVNNVBlN05ma1ZORVpvNHQ1VXhMU0lwM2VE?=
 =?utf-8?B?SHJmRnlsRloydnljaGVLU25uV0tYZ1IwQXJiS0pCekViaFVHQ05xVkJCNXNp?=
 =?utf-8?B?a0g3aU5oc241Uy9RQnpLZTFzYlJxdjZpaFc1U0ZSSWR3SHZHdk5yVXJ1MEU1?=
 =?utf-8?B?SmxlUnpBTXU2MnQ0T2FvdDZ4a1ppU2J2RW1MRWZhRXdFdXBXT0Z4K3dGaEs1?=
 =?utf-8?B?anovR211SXhoZEZQVnFoWGhYejhWa2lmeFl4U2xESzNlUXNMclROVXVFNEtZ?=
 =?utf-8?B?N2JibTRPMWRZUVFCcTdXbkxQa1ZRWENMSVowQ1pFa3RXaWhXeEhsWVZvclg0?=
 =?utf-8?B?MkREbi9NL1NLdCtaRzRLTVJjK1FQaGxYSWtGNXZlWTVvSytuZmFreCtNUm4w?=
 =?utf-8?B?ajUzZEd1NEl6RHRlVkVJekRud3JBSDYwdVN6ZGVEczlyVWRGTVQyUGY0blJE?=
 =?utf-8?B?VVJNTFI1Q2d5VGlEY1ViV2hMcmlCQ280LytJdG82cWltS3U4Si9OcXNZRmZl?=
 =?utf-8?B?NzlQN1I2VzZrNkJ1MzlMTVFvcjNwaEFJcHMyY1hiN3k0QlVuczNBQThEM1Ez?=
 =?utf-8?B?Mm9PeldUbCtjU1E3SVU0UmgzS3l6RE9mNmtyOEdtVG9jcmxtbnJlRDU1Qlda?=
 =?utf-8?B?bkFUcEppUGhyUi9JR0ZiSjhZL3lIZ21YYldXbEFvRVhGMHJQNndOVlFHaEcv?=
 =?utf-8?B?ZTVkZEdHZzlXVHZkYmZob0FoYVdoZlE3ZDErL2dOQTZELzNVU1hMcWhQa01r?=
 =?utf-8?B?dVlWdFpsVFRBYlVZRlRJaERZSFh0cGRhU3d3YThnTlFvUHBYM1BTaEdYSzMw?=
 =?utf-8?Q?sv044ViJg7rg3Ea0=3D?=
X-OriginatorOrg: epam.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31111750-46a8-45a1-0ec0-08df545b8b68
X-MS-Exchange-CrossTenant-AuthSource: AM9PR03MB7526.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 12:13:46.8818
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: b41b72d0-4e9f-4c26-8a69-f949f367c91d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: KBW42GFw9XEV9EycwjsFeJxF3J0yMD/VUIuyqVQ6YLxQmr3Y9Y+7Mb+2IeHBPn7gDyOzWmnXgMBVaFGIHutU7qbYrAU06bUIeAbzYARiWNE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR03MB7533
X-purgate-ID: tlsNG-42698a/1796645630-A86CA9EA-A4F0A083/0/0
X-purgate-type: clean
X-purgate-size: 3481
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/26 14:00, Jan Beulich wrote:
> On 07.12.2026 12:39, Dmytro Prokopchuk1 wrote:
>> MISRA C Rule 18.3 states: "The relational operators >, >=, < and <= shall
>> not be applied to objects of pointer type except where they point into
>> the same object".
>>
>> The is_kernel(), is_kernel_text(), is_kernel_rodata() and
>> is_kernel_inittext() macros check whether an arbitrary address lies
>> within a section of the Xen image by comparing it against linker-defined
>> section boundaries. As the address doesn't necessarily point into the
>> same object as these symbols, the comparison of pointers isn't
>> guaranteed to have defined behaviour.
>>
>> Do the comparisons on unsigned long instead, relying on the conversion
>> of a pointer to unsigned long not losing information. This addresses
>> the violation of the rule at its root, rather than deviating it.
>>
>> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
> 
> Reviewed-by: Jan Beulich <jbeulich@suse.com>
> 
> I wonder though:
> 
>> --- a/xen/include/xen/kernel.h
>> +++ b/xen/include/xen/kernel.h
>> @@ -42,30 +42,30 @@
>>   
>>   /* SAF-0-safe */
>>   extern char _start[], _end[];
>> -#define is_kernel(p) ({                         \
>> -    char *__p = (char *)(unsigned long)(p);     \
>> -    (__p >= _start) && (__p < _end);            \
>> +#define is_kernel(p) ({                                            \
>> +    unsigned long __p = (unsigned long)(p);                        \
>> +    (__p >= (unsigned long)_start) && (__p < (unsigned long)_end); \
>>   })
>>   
>>   /* SAF-0-safe */
>>   extern char _stext[], _etext[];
>> -#define is_kernel_text(p) ({                    \
>> -    char *__p = (char *)(unsigned long)(p);     \
>> -    (__p >= _stext) && (__p < _etext);          \
>> +#define is_kernel_text(p) ({                                         \
>> +    unsigned long __p = (unsigned long)(p);                          \
>> +    (__p >= (unsigned long)_stext) && (__p < (unsigned long)_etext); \
>>   })
>>   
>>   /* SAF-0-safe */
>>   extern const char _srodata[], _erodata[];
>> -#define is_kernel_rodata(p) ({                  \
>> -    const char *__p = (const char *)(unsigned long)(p);     \
>> -    (__p >= _srodata) && (__p < _erodata);      \
>> +#define is_kernel_rodata(p) ({                                           \
>> +    unsigned long __p = (unsigned long)(p);                              \
>> +    (__p >= (unsigned long)_srodata) && (__p < (unsigned long)_erodata); \
>>   })
>>   
>>   /* SAF-0-safe */
>>   extern char _sinittext[], _einittext[];
>> -#define is_kernel_inittext(p) ({                \
>> -    char *__p = (char *)(unsigned long)(p);     \
>> -    (__p >= _sinittext) && (__p < _einittext);  \
>> +#define is_kernel_inittext(p) ({                                             \
>> +    unsigned long __p = (unsigned long)(p);                                  \
>> +    (__p >= (unsigned long)_sinittext) && (__p < (unsigned long)_einittext); \
>>   })
>>   
>>   extern enum system_state {
> 
> Since the macros need touching in full anyway, wouldn't this be a good
> opportunity to also do away with the leading underscores, which are in
> conflict with rule 21.2? (If there was agreement, I could certainly
> s/__p/p_/ or some such while committing.)

Good idea!
I completely agree with it. And I'm fine with "s/__p/p_/".

> 
> Jan

BR, Dmytro.


