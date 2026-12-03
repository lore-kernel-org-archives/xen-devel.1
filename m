Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4273606A689
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 14:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Lihf7GTy
Received: from list by lists.xenproject.org with outflank-mailman.1512560.1704601 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7o4-00084V-NB; Thu, 03 Dec 2026 14:29:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1512560.1704601; Thu, 03 Dec 2026 14:29:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZ7o4-00084O-KQ; Thu, 03 Dec 2026 14:29:08 +0000
Received: by outflank-mailman (input) for mailman id 1512560;
 Thu, 03 Dec 2026 14:29:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZ7o3-00084I-1L
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 14:29:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZ7o1-00EI1m-Uq
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 15:29:05 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b117c9c-8faa-0a2a0a5109dd-0a2a450cd0c4-44
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 15:29:05 +0100
Received: from [52.101.43.71]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b117cae-f479-0a2a450c0019-34652b4775a7-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 15:29:05 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ2PR03MB7330.namprd03.prod.outlook.com (2603:10b6:a03:562::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 14:28:59 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 14:28:59 +0000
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
 b=bASJceYx349UayHReInjmIs4FJAq03rrFT82Y6WLwPd534BrbbDgjcH3aGB4fV++mkdq1mZw4uay4LmK6ueAYdT7ocCaBddjG4bzfFn7iKG9xpZ18bqJbeLDzQfJVKKqccwlZkm3Kwi6QSlbDBbZjDd1FuTZx2NcNpi4d+2mKwUQcRmv+NB4I/P+vBHqOr3/+Rgul1xkYHRjZycPtd7wY6ixg3peFU/5QyEonfWi3y6G2vHuqvk9CyjAfttv3nE8RuILdf4bHSoXqUXEVv3jwgsLtbDZHGi6yQZg+QmuVW4s0+WSK6k5MQqI3SHcvxS5J5CT/HqBxpz101wxtSNXPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uRuHewdhFOIjZtejYwLHHhxA7CVLwDWNB5YaOeM6+s0=;
 b=iWmXzSvWDUkV6n+FC19GVZ4R8cOdfHfKAcOpOPdQdN7KxCX5GCzvvfRLjt8VcpQYcrv7tWGyqiKqoyoOpY+A1JYuDiDET88gvNAywcogHXm6fuWKeJemZ1EmsdhAdXt2QQuwarz7gqeMA7GJ3G3bL5CKstzXzGqumC4FThh7cKf2REo7/toETL++461jTdhckbOuC+G8Q4aED7pdZHMI650xlypigdMyZEDQKOQjamulOWiwB0HTTYkNem2KPFr1OTE1Q11yS8hKtG8pcVjEKCKS4VzlN4DHMUa5OR3yLhJ08B8pEvhrTSmi4xDeTj/q3bmz24UnMvdodcTm1e7EwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=uRuHewdhFOIjZtejYwLHHhxA7CVLwDWNB5YaOeM6+s0=;
 b=Lihf7GTyXMSLCD5mTMH2JH2ngNqA3uUoV7B4oHxhKN2sZ/boDpxSGSFu/dgjdzRB2J0uCZUFgp5rHJUteW4mtCmd1mqd3OwtlSNe/XDtj6KDuUSeVkI/zQZMb5VIzl7BA+pcFib0ndweoBRaajuUzXVoIrhkDLZZ93JJ+A9XarQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <e31b4f44-8913-4aac-9b68-6b5b45b9c18e@citrix.com>
Date: Thu, 3 Dec 2026 14:28:56 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>
Subject: Re: [PATCH] x86emul: ADCX/ADOX/MOVDIRI don't permit 16-bit operand
 size
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <5c4eaae9-52b8-4463-bef3-418f7f7899e0@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <5c4eaae9-52b8-4463-bef3-418f7f7899e0@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0057.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:153::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ2PR03MB7330:EE_
X-MS-Office365-Filtering-Correlation-Id: d7edd879-42dc-429a-922a-08df5149c543
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|22082099003|18002099003|10067099003|11063799006|56012099006|261009223027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	JB85+zhOqM/5xP9kxcA97ag0zsHRTd9mhC+qZOFzhWIjhNtX/q3tRYq6OvwIP4QYjYFOceebq4yC/3r+w1DPf6uArJSmfuWUHkb0FieTffv62RKnDpcLg6FDP5EcKpyLClbeoeuxUeqa4etCS2GZ+SoqYg5dqKrXNFtuVdVw47RbTvD32CHnoYDYGOWlQbvncb7afQna4EsG7o+/Xt9U2pR8AF3CV2H2uB9HfxFMT52j7auExh24iS5hwk/pnXmaDC850XeOXdHJty/cvRAbrdbwDlIHJAuBnFe/8aOgqw3/26ZcjCXhUIb7bnwtdZ5zk8/LLFcP+9Fgq/VbowcyXR3dGdWzHPdS4MeefROVU9ModNo9MOOGvfcc9eAFaaPxfMEP0lS10yBn+69RWRQB6QJt5pQqNoIPBoWja3M0SyqR/Tv4dEoziQP8lO5buez2Rg1xWn4ZgViC9F2lURpPI/ncT5jATc65m870vREXoB1pjuQDdpd40vBV0AVN9rNCzg76TwTIBnKfxo8HSJ1knnS2C2c7/vLLfpoaZMkU+DwXG7dyIFIVKQGPfZC/4kL8kCHWHjVtIx63O8bOmf6gM48MIBuUmkUCU9xv1zVqtn+VLHKIld252BpLWaPIyOw9gORZSmwlVA+Hv6MUaCrGlFloh/lBNio6nPGkwVo0WSI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(18002099003)(10067099003)(11063799006)(56012099006)(261009223027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a1FnOVNEbDdla1pjN1ppNTJXQmc0NXJ3WWhMUHBGUkhYNExmVFEwOHZrbGJI?=
 =?utf-8?B?NmtWVDlLT0xJM1RMTjJGUjFxTUtyTElxcFVjS0FPdmViaGQxbElOT2htMnRo?=
 =?utf-8?B?TzBtTnMvTmV0M3YxM1ZmYlBJZzhiUklOSHVtUU5pQmpCbUJiLzZzQVN4dGhr?=
 =?utf-8?B?MzRvL2h3ZHdlRmwyVzFRTTMrT0R2ZWFFeUsxQzVJbVFkanF4S0lhVWR5NXAx?=
 =?utf-8?B?WmIzYlB4S29rVlZWbFcwTU45N1BHbSsxSCtkZ1B0eHVJTW4zcFZ3VTg0Undn?=
 =?utf-8?B?dUhVbTgrNjJNaStRY1V3emZscWl1eFRYQjE1UWxzNUhjRFFBRjFtM2ZMUnNR?=
 =?utf-8?B?elJwVHRWMDRiRStVWTAvczJmKzZBd25uMlpHWm1ScDBZRmZxR2k5d3g0UW1K?=
 =?utf-8?B?L25memNJc0RaYXZOc1pRcE00S0hBVHRTb3g1SGxvVGVNMnJ5YWxKOEdRMGZ0?=
 =?utf-8?B?KytmV0srcFpHK3UvcmlEeUl5QnNTWTdoVU96RktEVk0rMGZXYzZhSk11c2FZ?=
 =?utf-8?B?c3lDZEs1QjFxS0p5SFRPckF4VUQ2ejlRZFJuYVMxcWlRUkU5K0pRYlBBY3pv?=
 =?utf-8?B?YThUYmhUYXgrMk04dkZ3bTA0elMrekxNTDFZSGdmN3p5bm4vVkxLclRSNGpE?=
 =?utf-8?B?ZGRUbWI3Q04xcXFvK1F1bUgxMHJxMFljRmxEdVV0RmNJcGc2eXZGdVNpYTRY?=
 =?utf-8?B?NVd1cUJLL1V2QjFIRkNMVmduL1ArQmh3dW42US9MT3NCWFhRNnpzMTh1a3Fj?=
 =?utf-8?B?SmNpNlVTUjE3SXdkSU5lMXVkNDFyNHpxV0UzaklyZjZqQUg0RHRQbTE0VXRX?=
 =?utf-8?B?MzVvYTJoS1NlTW1oMGtLTWtndGc3UFZFNUtEdDFGWDdSZ1N4elgrL0pnVnhX?=
 =?utf-8?B?cmlQVXpRMVVQWGJRZWFsL1gvdCttS2pER0EwZk1aWTE0SjJsYklBTUtoam5W?=
 =?utf-8?B?ZEt0YTJEOFhrbjlXSUhmOTNVUnlvMzIrNkl5YVFEUk83ZTZDK2tCSGFKZjJZ?=
 =?utf-8?B?MUNOQ0M4dGF1WWxrZ1ErUE1NdENzcU5WTG1PM20yejBteGt0d0wxSGhyc1lh?=
 =?utf-8?B?YzVScU9UbS9ld3lzY0JUYWgvUURKdXJqbmZOYUZaczdtN1AxU0t5Sy9US2Fh?=
 =?utf-8?B?UFRWeE9Pckh4d1BQbmxxeXFnN1ZMak1HbXRMZlZiNTcwNDhYbkhxY0tmWEdI?=
 =?utf-8?B?cnYvTjZiVzFKS3ZBNTR4amhaOW85Q2dCY0libjlXbXBQRnAwc1B0NUlCbWxD?=
 =?utf-8?B?MlRNTjV5RFhJOXhaT1Y3L1VlQStJSzRqVzcyQjMrSzdvUlZMOUtqNkllU2VX?=
 =?utf-8?B?cmsvSEFNNkg5TnNNYnppTTJKNndaU3dlb2FZOEt3a0t3VjVJMUlkZTVQc284?=
 =?utf-8?B?ejZaYlZOMTkzZlFMc2QwL2N1MmV4N1Y3TnltdVNKZDkzYndNV1h0Rkh4eFN5?=
 =?utf-8?B?aGx0TTFRdTdVZnVzNDhxTnFJeVlxYVJjR09hWlhNemFsSUEyKytqdEEzengx?=
 =?utf-8?B?ekVWcnp3aUgwaE1mdmVuRVVNUzJYcXo4ZGtZTzQwQXA0dHEwaWNMUTZzT1lU?=
 =?utf-8?B?WjlCMndSVUQ1K0luWDZ2aG5QZE1FQ0hLTlVueFJ0V1laZzN6UUpnb3V2cTVh?=
 =?utf-8?B?QWNJaUszTnlndnd1WmROeWVDcy9BWlpNZmlvNGw0WCtGWEJpczQ1bVIycDdT?=
 =?utf-8?B?OW9BYzdaQzc0TnZoWmZGUU9pUy96RWlSTE5yWHZEVWdXNFVPM2RSbkZPMm53?=
 =?utf-8?B?L0g0UHdjLzJQWFRZTU1oOUNNeUQvUWJNSDBMSXMrSXpyelEzcmhvNFlUSkZY?=
 =?utf-8?B?SzVGWG10bStIWm5FYXhtNE44ajliYXh4S1d1SWpmU1l6c1JnN0RXOXVHOHpK?=
 =?utf-8?B?Qk80WkFhemlQYmJxTlNuRTk1YmhBU2JxMG5YS3o2WUptdkd0a0M4V095dDYw?=
 =?utf-8?B?NHYwUGcvMmtnSlFzNWswZGY1U3Z0K3psYjluTDFTWFI5eGQxR3kreVM4ei8v?=
 =?utf-8?B?L3I4LzNrTjZZY0Q3YVBFSmFxVCtSZHpYV2dhbGdzRjB3USs3UXZxTzdqamNU?=
 =?utf-8?B?M3VvRkU1a3ZyenhOZ0R0VTdDcXU3VWxjeENhOVExWkVKUXcwYzc2QWxPbE9a?=
 =?utf-8?B?aEpXa3RCbklnbWxqYk5sT2d6ZzN2VHJjNUE1V0JIZHFHOFp6Qk1JWlFCZUZP?=
 =?utf-8?B?ak1IVFdsZzNEMkZybmd3bzgrSW0rRDg0S1JqZkFkR3lUSXpKM3hSbnhKZklJ?=
 =?utf-8?B?dG15Tkt0MUx1cVFtT0xoaEtQWG1CQW00alR4QUN5RHU5Sms0K3lmSGM3QkZJ?=
 =?utf-8?B?NzNOVEJlajVqYnE1OVZ2cTRRRlptelJOc3RubVVCK2UxNEluY215RWpjdE9I?=
 =?utf-8?Q?YbfWX2ygFydVqWPQ=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7edd879-42dc-429a-922a-08df5149c543
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 14:28:59.4927
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pjHm8r1kNiJuL6GN/FxR975vbB6W86Xd9LNvCbuW+1Z23FvnRBOvvMLPZaSKy+1Rfv5+WQKW/Y0xr4VFIFf/LGOfUPccIP5o/PcLMTQqz8Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR03MB7330
X-purgate-ID: tlsNG-d25034/1796308145-5093EA5B-E832D7C3/0/0
X-purgate-type: clean
X-purgate-size: 1539
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 03/12/2026 1:49 pm, Jan Beulich wrote:
> They use NP encodings, which means the 0x66 prefix doesn't affect operand
> size.
>
> Fixes: 5ad98e3c7fa9 ("x86emul: support ADCX/ADOX")
> Fixes: a9ecb9e780e2 ("x86emul: support MOVDIR{I,64B} insns")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

>
> --- a/xen/arch/x86/x86_emulate/decode.c
> +++ b/xen/arch/x86/x86_emulate/decode.c
> @@ -920,9 +920,6 @@ decode_0f38(struct x86_emulate_state *s,
>      case 0xf7 ... 0xf8:
>      case 0xfa ... 0xff:
>          s->op_bytes = 0;
> -        /* fall through */
> -    case 0xf6: /* adcx / adox */
> -    case 0xf9: /* movdiri */
>          ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>          break;
>  
> @@ -957,6 +954,13 @@ decode_0f38(struct x86_emulate_state *s,
>              ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
>          break;
>  
> +    case 0xf6: /* adcx / adox */
> +    case 0xf9: /* movdiri */
> +        if ( s->op_bytes == 2 )
> +            s->op_bytes = 4;
> +        ctxt->opcode |= MASK_INSR(s->vex.pfx, X86EMUL_OPC_PFX_MASK);
> +        break;
> +
>      case X86EMUL_OPC_VEX_66(0, 0xe0) ...
>           X86EMUL_OPC_VEX_66(0, 0xef): /* cmp<cc>xadd */
>      case X86EMUL_OPC_VEX(0, 0xf2):    /* andn */

I fear we might want a more structured solution to this problem.  Simply
reverting the op_bytes value feels fragile.

~Andrew

