Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A6F606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=pFGM8FlN
Received: from list by lists.xenproject.org with outflank-mailman.1530040.1712785 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6I4-0006yo-NN; Mon, 14 Dec 2026 13:40:32 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530040.1712785; Mon, 14 Dec 2026 13:40:32 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6I4-0006yh-Kc; Mon, 14 Dec 2026 13:40:32 +0000
Received: by outflank-mailman (input) for mailman id 1530040;
 Mon, 14 Dec 2026 13:40:31 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd6I3-0006yb-IT
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:40:31 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd6I2-00FECS-TU
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:40:30 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ff1c6-e002-0a2a0a5209dd-0a2a450cc77c-34
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:40:30 +0100
Received: from [40.107.200.6]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ff1cd-f479-0a2a450c0019-286bc806aafb-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:40:30 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by CH4PR03MB7746.namprd03.prod.outlook.com (2603:10b6:610:241::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 13:40:24 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:40:23 +0000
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
 b=cbTrkbHHI6JWh57fqy/RXe+Nls8RgCzH5Tl7E3RC0wtWQjEChLqRIPVCz02WA0oMZjVGnppMZjxgBajyI8PFPspzTdKHdnVcM5Xbn+TXjJ+d1op8bF3th0dgK5eHy5bX/gJBjbMHt1NUGvTYKB/Ddp64mdfgAVi2dGbkBXkRWjxFqK7Yp2f5tgUezUlQpzaijkt1H930OpYp5abx/iXF7gzmS08JWzunL+0ghuwqD5uxVs+0H+fDS66aLE1AOCmt45753eu5EoOcevpPJy5WCiFI1t7MZsT1W/yJF2ladQlBK4YvbNW048mzDXIvBLT/KX8E7Fo4jvHM8MgPCioaNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i8jm2/2Y5moVyCI4mCqKfAck3HVOvgc8b+SqECaSJaM=;
 b=hGL8N1fDlVeXJWmreQ82jlwwf8kI2yuRRKTkdiX78pN8974m8V3QRqu3hmqZj1OG+2DrQ731TZGKj9jsVEywEwwt/3m9Kidrc9onjfUZuIwJTGG2qKZJeeaez9Lq+hfbHiu+FqABtNMTI33mxoUb7qolFKilM908A+9qLVWIYkHRiVTjpRS22xp1vprO0yg0jOZA2ie9xa7L3fCbytIh8k9LthWg4vMjRNs747yyY8eGM/4XnJvdLMTLdZyHZO7aS0EfvSTPxQhkQsGua404ZnpBhiB0ZWPWX//YkG4mcP2rYfMn0NzOjgTr+1DyJBwaPf06/UhDCSyzyMuaJdTcog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i8jm2/2Y5moVyCI4mCqKfAck3HVOvgc8b+SqECaSJaM=;
 b=pFGM8FlNeFBC2ZzlH+JFN/GgU4hr1kb28+A2V9aZ81JotCLm1Gj1Vl4gJWzeOHBPgy1FCtH/+y2n7nQVy4x/2Vv91BQqpuqau/8E4YXhvFtRknMNW4FytvLWrGjGuLFHjc+SNwJQQw3jRB7Sq6i2uphUXvf4ZGGjfSFNFTcob40=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <f9ec860d-0bc1-4d51-8595-158e4ce9fabe@citrix.com>
Date: Mon, 14 Dec 2026 13:40:19 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: don't treat reg forms of 3DNow! PREFETCH as NOP
 on AMD
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <53c782e8-f480-4877-980c-b5ca1a6b56d8@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <53c782e8-f480-4877-980c-b5ca1a6b56d8@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CW1P265CA0005.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:29e::15) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|CH4PR03MB7746:EE_
X-MS-Office365-Filtering-Correlation-Id: bcb3cf80-60be-407c-12c6-08df59e7cdd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|261009223027099003|3023799007|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	B3X80Y8qXj4Jxeeh4fDvbeo4Y4suiCfDTdlXFo2ItLj8nw5p7pW9aBoI9Uc8w2KZCvD4M4gPQ/yCVfLoe2L7LbJ7pPD4rgUPTKQvN0BE1IxIGyALxF+4BevG4Nlcr3jq+JtpAfwQFiKDlMbTZgsR+2rJ5TrhAueoDaiOwoCWCduCYHVqTkz5eQ6QsKF0+HW3AUE4B7QKKn/MmWEMmeFIxyZwB1I4oSBPbX/0GvU6tcU2fWppjRE923KmPmN31PmZd1kVIhUS2vclTSq14nxyuamtPtDU2MCy/hKTW9+fVspZqrm/wCfCpRMe1w8Uxp4B6DKipThURIRJHRIpYY5wV+BnVgplqYR5icumxllmKV6X4aQMcAVjUzUnHWac3af1Gz3vZ/zrN0kVuQ328SjHhLN+3lKiwwdBcO4kiMvE6Yc/yl7JRgohtoRZ+Up/8cOZaiSk5Kov/JJB08hBa+pcyDY5B3wNjJHU8Jk65xttt/Qaivg3JMMdTd13o28jhh8AWSrklAQScXI8pSFPXCpA7jYkgLbznIO4HMdXmm16QFP4u8JrNFsbBgssEwvSvt61OCCtKRtmX6rEiO3yZgjv1HgTAaRue6zd9xw0ibdbWExRf4VYmM2PZLM65iaCHkvK4JgiLmCzAAt1VV3rF99gLiq+plUDZEPJKo7suE1Blfs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(261009223027099003)(3023799007)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Qk8zYW90bDVvT3BOY1JFQlJwMVhnSTIvL2crb3JJSTBtajJOTEtGc3k5eWda?=
 =?utf-8?B?SnBHeXFaMUdqdWw4dFlCZWM1QnNHYXYyVzZ4R3o2V0t3ays3ZmtEdzArd3g4?=
 =?utf-8?B?R2ZuN2tYV0k5VzlwRU9Sd3JWK29EK2FUMk1BRWRWOXMwRlBpai9aOE1OODVH?=
 =?utf-8?B?Q3kyeUZaOFFzZWxDcURobEkyTVB0YnhFYjNYVCtUazBsMTBuSHdDejJ4MHli?=
 =?utf-8?B?cTVXWHE0Z2s1SEpGeG96ZVpTd09haEs2OVRuS3hMdG5Ub1JhbWV6alhmUlVP?=
 =?utf-8?B?ZjFRWE5UWEV4NjNpdWwvQ2xwMlhSdFVUdURRVnY1S285aG5pRDdTSFNCU2xk?=
 =?utf-8?B?a21jV1dtb1Z6ZjFvZVVjZnNMSFcvRFF6clVnSWZ6b2ZDWklIckpZZ0pWYm52?=
 =?utf-8?B?K3R2NXZpTlJYd1FPMUxQK1NmS1ZJRUxpdGF4OWFYc1N5WWZ2MzNrZFVsenhD?=
 =?utf-8?B?b3JUY0c3dlZzdW9ub2czU0dZcjVWaS9CTW56cysyckdHbHRRMlBja1gzT1Jx?=
 =?utf-8?B?Y2ZoQit2ODJGNmkwWDR2eHc3YUlrSEU3dzFsR3BvM0RJd29OQ3R2VGx3ZW02?=
 =?utf-8?B?engwVGozZTVSM2RaYXZUUDM3WXJiS2xtbmgyNEc4QzV6TUJiNzhMU2pMN0RE?=
 =?utf-8?B?ZkwyMHpyQmFtMWpZSCt0VHJsS1hkaHV0UGV1dG9KM2x2dCsvR2t3NWdYbWtk?=
 =?utf-8?B?VFhyelVFR2doQVdFeHlibENSYlkrWng5VEdmZHhRK3R1RVJPNE5vNlBRVlVM?=
 =?utf-8?B?Z0pqc3BTcVJUSzZOZmt0SjNFMGRSR0FhU1RaUDlYMHkzSWc3UUJ5OXFXalBj?=
 =?utf-8?B?ZEpCcnA0SFpQYit2VTgvU0paVFRvZ1pOdVE4UXVJeXpsK3Y1UDQ2YkE2U1VZ?=
 =?utf-8?B?cUFreEYzbEFWeHcwTFZqOS82SjJCalZkTlk3K1F3VTFXcFI5NHRPcHVESVV1?=
 =?utf-8?B?aTNTZ2R4YmRRK3RhN3dPWG9QNk1nYk1tNWZUQktPQXR0c0ZKRFEwTGNFbzVT?=
 =?utf-8?B?WDNtcVJtNWRhZjhTRU1iOVdZMXVYWGdOZTQzMzRsd3RyRURyQkYwNXFiMkpL?=
 =?utf-8?B?RjU3MmEyYktFM0lDMTlHeTQrR0dPQzJsdC9BU3d6N0ttMndScTRvTzZCYmwv?=
 =?utf-8?B?cmJLbTYxOEFOTVFLa1pyWk5OdTVnU0VSclFuMWZTemdycVd0TzdScWt6M0Ux?=
 =?utf-8?B?aytEc09yR01GcmtZUUYwMjZweUJnWHo1YkhBWlFmaFpYWnh0b24zNWIveThu?=
 =?utf-8?B?MEx0QkRVMElKai9HTzRCVkRYTDJScytlMzVFamp4MXR2dWp6eHNFdDBENCs1?=
 =?utf-8?B?UUZrQUxMVDR3S2VoMyswTXd4V1V3aTgwVXZNM0M5ckczQVNXTHpyd2lXRkts?=
 =?utf-8?B?UEUrUDY0cmtHZzJiYSt2TGdqR05TdzlSSzBkcW8zMWU2eG1CNGJVQk54OXVi?=
 =?utf-8?B?bWwwaGZhS1FyYjJRNXhrckxJektpZEdWUFZPU0txakVpSkFrbGpVREMzOUk5?=
 =?utf-8?B?ZVhjODZCMTFDRVFMeEN1UVh0S2hJYm1DR0U2bHNPM24ySjBIS1hLUitNM1Br?=
 =?utf-8?B?cTJrRkV4dFdiTmRzUHo5eFVsOTJkbFVIWE5DWmd3YitiNUFaNmlPQ3phVUtn?=
 =?utf-8?B?ZnpoOExtVXBoRVowWWtDRmt1RDhLY000TmdmM1h3SGw1aXhVZFd6QmpyN0Uy?=
 =?utf-8?B?V1RkZzVURXBwb1RSekpKc3lZM2w5M2c4ZFVkZTZEMkh4bjZqc0FxSjByNUNG?=
 =?utf-8?B?OWFZSkdkN0V2dFFUNE5GSVVJV05zcmFuNTY3K0pmRVFNUHJvRlAxVGhIZTVz?=
 =?utf-8?B?b1FhOUluTXV3M25VRW9ES2cwSG1mYktlT0kyckRxTCtiOFR6aFRrS2FIcDht?=
 =?utf-8?B?MEVRWEU0bFpvaTJoaXNGR0FSN1pZby9ESzIrQ2NUUUNhRXlDVGgrMnZ4eHl0?=
 =?utf-8?B?NEFZRWtoVldXWXpRcG5KbkdBSUoybWJvV05WRG5zN0dKMU5aQlgrOUFNdTlV?=
 =?utf-8?B?SzZTRHNxc2RKR1VoMENocDJtL0Nzb0l0MkRRWnJCN1BybmlPdzBuT2lHbE1O?=
 =?utf-8?B?US9XNDdOdTZmVmxOOVo2YmRxUU5ZNXZoUWJRN2dxZzZrVUdaOUE1d2ZJanhI?=
 =?utf-8?B?R2s5TVZnR2F1bERKQUtuQUdoRGtOMXo2V09UZ25HVkNPU0xiTzkva2YxM0h0?=
 =?utf-8?B?SFhMOTd3NWM3U1FhSml0WWZQNU95UkEwemRpSFZZSWtTVHFTenM1K01memJy?=
 =?utf-8?B?bWdnUW8zUDFQN3BxczVvY01IWUZFZEU5dUVkaGdDdGxkRnBzOVBXODhOU25F?=
 =?utf-8?B?Zy93Rll2RVREZVhCUVdiNHhvV2JzRkxvVnVKRWRtaDAxdlY3bjhaZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcb3cf80-60be-407c-12c6-08df59e7cdd9
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:40:23.7640
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AikucA+gEKRke9KYbuIeFTFXFV+2UONAeV84Wu795UApVzTqlzi1+YBUIVl7jXkQ6FBpy5+zHaCEyE13AkdAb9Eo6HZkjxWkpbJaE5OFdMo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR03MB7746
X-purgate-ID: tlsNG-d25034/1797255630-51339A5B-82763DF8/0/0
X-purgate-type: clean
X-purgate-size: 2012
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 11:31 am, Jan Beulich wrote:
> These are documented (and observable) to raise #UD instead.
>
> As cp is now reliably used, drop __maybe_unused from its declaration.
>
> Fixes: 4c5eeec98349 ("bitkeeper revision 1.1236.18.1 (422f27c9EveZXnXhkLBg8iYwaAffoQ)")

For stuff of this age, I strip the bitkeeper line, making this "Begin
integrating new instruction decoder and emulator" and far more relevant
in context.

> Reported-by: Teddy Astie <teddy.astie@vates.tech>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
> ---
> Should we further check CPU features? Those checks would also be vendor-
> dependent then.

Given the age, I doubt there's a CPU which can run Xen which doesn't
have these.  AMD say it's explicitly enumerated by LM amongst others.

Still, for the sake of correctness, it's probably better to add the checks.

>
> --- a/xen/arch/x86/x86_emulate/x86_emulate.c
> +++ b/xen/arch/x86/x86_emulate/x86_emulate.c
> @@ -1263,7 +1263,7 @@ x86_emulate(
>  {
>      /* Shadow copy of register state. Committed on successful emulation. */
>      struct cpu_user_regs _regs = *ctxt->regs;
> -    const struct cpu_policy *__maybe_unused cp = ctxt->cpu_policy;
> +    const struct cpu_policy *cp = ctxt->cpu_policy;
>      struct x86_emulate_state state;
>      int rc;
>      uint8_t b, d, *opc = NULL;
> @@ -3211,6 +3211,8 @@ x86_emulate(
>          generate_exception(X86_EXC_UD);
>  
>      case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
> +        generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
> +        fallthrough;
>      case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
>      case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */
>          break;

Lovely.  AMD state #UD for non-mem, and that any unimplemented /?
becomes /0.

Intel document /1 only, no comment on non-mem, but other encodings don't
seem to #UD at all.

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

