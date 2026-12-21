Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36785606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=FpFZBtX7
Received: from list by lists.xenproject.org with outflank-mailman.1544531.1719747 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkVV-0008Mx-P1; Mon, 21 Dec 2026 21:01:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544531.1719747; Mon, 21 Dec 2026 21:01:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkVV-0008Mq-MH; Mon, 21 Dec 2026 21:01:21 +0000
Received: by outflank-mailman (input) for mailman id 1544531;
 Mon, 21 Dec 2026 21:01:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xfkVU-0008Mk-EX
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 21:01:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfkVT-004nQp-Rj
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 22:01:19 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b299396-e002-0a2a0a5209dd-0a2a450a92e8-14
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:01:19 +0100
Received: from [40.107.201.58]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b29939e-f2d2-0a2a450a0019-286bc93a3d3a-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:01:19 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by FT1PR03MB327146.namprd03.prod.outlook.com (2603:10b6:170:a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 21:01:15 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 21:01:15 +0000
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
 b=LFL+3HkPh//gqTybg4b5K1yPwq0GgGo/LkS8YBK/Gzj0cmYXW2ucYCba2MzVax1uszOHvi5u52302j2h0dEXecAV253eCkR7EKTO9tN9mqoY0Y0SjNiABWR3sANDSK3RIzXr5OgMZk6LVNCa6hy2jXS6873yB1uAcnWt6ifOWEfjYRzgk9pOWRo9I+ZdAHVC3HjyKOtpVX2kkinWytHtr/l14DaQ/V5h8vxlaJEiDX/5rt9olvOSn2J3IRJjf2dmBTp8/JyQTTfThrxUEJ5nibHbLKt0Esu4liOlicz4iPMyCfHiVZyiiYB+4nl6CLVfwGvulhvqmcjTvMaJAzpijg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tv58/7haIMTaMAjg9tDqRFp1mQWZD+0/Ii9ikXuWzzg=;
 b=KAVhJ0iARANjaCsQZfzwVmXRqZ/lK5CvnvrDOSS5QAPguR+psAJhwMLNoUVAT+CzPDBILs90+cKjcZt1ag100HUbRlFcC4qzj43/ThZUthqSV2BsM5e34mviX87gS56pqD864PU3ZlrZmD7xQgwuaXnqVhA6T1B2Ew+ta0yhddaU0nLoiTP36Qp6OpWsyu3axehoI2TIFvhGba7B93+OHsGLKujsv8M9hErsvE192Q5XdWiZneEnjy5qFCrJCOLFWZwg0CzTgnUnDBBQeaCK2UsKUh9C3wB5pRSujEHIDbCxJPVrhsWgO+XneLt4rkK1qGip4ZxBYqvJ60N427FBzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Tv58/7haIMTaMAjg9tDqRFp1mQWZD+0/Ii9ikXuWzzg=;
 b=FpFZBtX77hec19MZHVE5wpRkRa1IRbvJGa9Fgck9HWZIhqMJhl5Ta5DqFLB0luPRcKZJgbivffABiM+sk3K5Xn8AvDb/iWyTHIyos34Jpmn1IQkjhhaJiJ6LgB8pHe/EeZSrqanRmR3w/eBb6CNQ+XBA7eJrp3qOty6TcKwVTak=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <cb225d99-5b01-4ddd-9d2c-53bd41f04982@citrix.com>
Date: Mon, 21 Dec 2026 21:01:11 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] x86emul: arrange for proper backout of 80-bit stores
To: Jan Beulich <jbeulich@aol.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <5bed482a-0ea8-4957-a07e-06027fb705ea.ref@aol.com>
 <5bed482a-0ea8-4957-a07e-06027fb705ea@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <5bed482a-0ea8-4957-a07e-06027fb705ea@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0140.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:2c4::13) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|FT1PR03MB327146:EE_
X-MS-Office365-Filtering-Correlation-Id: 1be6c148-086e-4eb8-4667-08df5fa58d08
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261022105027099003|261026140227099003|261028144727099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	QsVmpFElCxdKzdT4VZUKnvbv11InCngUN1iS8HOZ1PHTKPJdZn1YyWvL6e7kFJpyc1GPAFDxsVpbjfrHaVfDO6XdmaxULnpGrGA5vQ2kY7dsmjqwFyC+sDETO1d08YIre6L8ws53eYQTTO79HNeux9Ei2d3fEDiwNGTNnD1fB3UqR9Akm4ZCqhz9jWLONDRtrUTgLgs9ZvfGVr/6nAwFHcRhUZmtkz+4DV7Zc/NrxtHYPZp3iM1pttvLHBUUtpcjXsxEWSYljmr8oJV0elm2CbCPsjAkTdrH8CIAnij84X+8KQD3igOQu+K3HBXF01fNWmO7v6ZsL9Ilswk7fML/YKrMQ4HNigmTVixvmRZnad5XpikyTvW+LKpm7B0OtmsRSWzFx49Gvf6B7K62WI2sAr9l1T4FcdCKIyHFXqO/qecXBRkQ9TQzeKbMfJ+sdDYdIki+c/ZoxPbt6h1BHSz3zB8S3wzEfEMhnj0a2JEZdhajxfHlGTCrAMngOV4YHEsR64T9Cm3FwwFQOG7xvHyVOHhPZtURpcKpcUV3eE509/cEGxPe/SuW270+QY38RSKeFRUcpqmQjRqecF0ZzWiRIeWEJ38P1gN1e4B5xdiXFxob4uNiOcA544F/yG7L383hkA6UHRCuBlW48MhuA4enPwrpDlnYy5ISFLjsuPQTZWY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Sy9VbUVYbEdJcHR0Q1BDVElrTkRQOExkUDZ1T1l6SzVMWVFaS1dVUUVsSXpW?=
 =?utf-8?B?V2Vpd1pJWUduSklPQnpSeVhVSnBOcEwxV0hORjcyOTJ4YUVGZzZZNFh2aGdU?=
 =?utf-8?B?SWdpVkNFYjVyUWU5RC8rK3p1L2U0cGRWamxCRHg5ZUZ0YVBkaE9PQzdZN050?=
 =?utf-8?B?TWZqQm1Ybzh4S1BiL2hrVHlZUnNqTkxFU09ZVXV0aitlOTlIT2o3eDNUVDll?=
 =?utf-8?B?YWpDV2crTTBUL1Y3K0M1OG5STXhzc0o4OFFSaTIwUDhSdTRVNFRpaFVPS2Jx?=
 =?utf-8?B?OTdwajJFdFhsREJJSndIZElobElqa2dqenExZzdVVk10NDFkM2tjRStZdzU5?=
 =?utf-8?B?Y2YxMzlJSDhYRVRSREZ0emJwNlF0Y082TlpFL0FGdmZESW1PU3ZMcHJMbEoz?=
 =?utf-8?B?UGcxR2kzQWlzdzBkbEJpeVUzWkFCV051NmxCL1hiaWErTzkrV2MxQzhVVUNF?=
 =?utf-8?B?K2F0ZFZiZUpkbWt3UnhJZGdsMlU4ZEtTLzdTWGdNbDZ6bmJDOVN3RlBNcllJ?=
 =?utf-8?B?MloxQ1U5SHpuazAwZHJybDRZNHlJNm9GTzBMNlB5d0RxSXJ5SUptU1ljbGtT?=
 =?utf-8?B?a1pGYW9wazNEeEVQL2h4YitrbGw4V09UTnpTYmlHWTRJN2Eya1RpMlV0dDRB?=
 =?utf-8?B?TmpjbFM5TFRTbVhmK0kzaUQrQlJOaktWMkQ0L1dkZzZBS2hESDZwR1dEWUhD?=
 =?utf-8?B?bXdyN3BRYXcvejZ4OW0vc1VmaFNjMHNLV1lidUxaMkNjV3RLQTIySHBmbXdP?=
 =?utf-8?B?WEFCdVBsbHduZ010VzhENHd4bUpnWG1GdWtXS0Y4Y0lFczd3Wis0Z243clpa?=
 =?utf-8?B?SkZmV3AwMDBKc2dGWjhRVjZGa2NaNmdkbStxdmx1cEtROUhVTlFJa0NaRE5R?=
 =?utf-8?B?SHFFSVFsb2dGVmZTU1BERWNXVmlwRFZ6anoraE56Z3BzUTd5VGdBeTBZWmZu?=
 =?utf-8?B?RVNZN1ZtTElxWlE1alIydE52K0tyOW53YnduUnE1b3kyUlgrbUd0QXRaczBq?=
 =?utf-8?B?U3FFVEEwbDhzb1g1V2hmRzJwZXQySFBCRUZKMEFnSmJpdVlLTUJTbEQ1eFRw?=
 =?utf-8?B?UzJwVVpDRE9vOW5aV2FkZTBDb2NNRXRGV3JaSElSMXZCSElPNDhSQkxEMGpR?=
 =?utf-8?B?Vm9kZTZkTGdCbkxFbGxhelBnd3ZKNkdOZzFzeWNkM2JJU0F2SVZJM2dvYWpp?=
 =?utf-8?B?UytJR295UGxTQ3UrdzZJU3RKWklOdEIxTVJjWDFwOGp1VnBLdEFlOHVGbWVn?=
 =?utf-8?B?NmlGb0tla3BoQml5TEtvLzhsQ3R4a1FjeHJkdm5tSjdEZUc2UVpIS1V2dUcw?=
 =?utf-8?B?bHd3SFJCSHRzUklibncrQjVxUElDU0pnSkFnclByWDZVaHlxalh1NmtpdDRW?=
 =?utf-8?B?bE9yVm5hMnhnamRUSWszVTljZFJTcGtxWDIxemNaMXZNSm5KTEZheS9XTEtG?=
 =?utf-8?B?VGpYb3lpaFdnd3laQXRkdjdORC92SGlmNlMxYnJscDBGM0hlOGdaeVhWTHNX?=
 =?utf-8?B?UExHTWlNMDJXdE83MEhPQzR1cXlLTW03VUIvRE9SeUZaQkU3eGw5YmY2S0s1?=
 =?utf-8?B?VkpPWm11aVR3U1VmUkdBZGpjdFZYdHJTemJXNUs2dlhPMHd2c3pjWWUvbHQz?=
 =?utf-8?B?anpHYTBsS3l5bFh3azA0cnNZVEluYWpTbFpjenBFSm9pWXBqWG9yQ3JhUk16?=
 =?utf-8?B?b2NPcElmZjE0NWFWVHpwdU5ESDJ3eVo2V2E4dzFNaVM4eHVMUVQ1c3YzampH?=
 =?utf-8?B?UjdVbEZwWjdacWlCTnJLd0twUVVWR3lqbytCNXJ0NEJYU1o5aFRQRy9RWFRj?=
 =?utf-8?B?UXlaa0tqcTJUNU55TDlIZWZlZ0JYa21adnBaNWpuTmJYRHJKRmZoRVQyTGNF?=
 =?utf-8?B?VDNvd3FuMld6TVN1WlNYWWl0VWtWN01wSkJZaE9mdGUzc0NrdDhqbVNtUnJv?=
 =?utf-8?B?WW1teDRiTzhUdzQrSVp6WDhHQnFvcXBSdjlBd0pTV05qOU50TDFLdTVsNDBP?=
 =?utf-8?B?QW53OFNuOE1rSkV1ZlVsajFGL3FHUUFOZEVHbnNZMUhyUUJuTlpqUytkRFM2?=
 =?utf-8?B?eWRMNVlSUkIwcW41RmR5MnRSajNhUW9YVkJqYndlRDF6Y1ZRc3BSN2hwUEhV?=
 =?utf-8?B?aW1HaVk4cUNyZ3kwQnltTTQ5OFd3eGs4RnFYSFZyc0o5Uk5FN2IzRlVVcUpY?=
 =?utf-8?B?c1IrRFkwV1VheEdIdjUzRXgwTmVZL2dmeEg2NFB3Z2FNRW5TUnRNTVdtK1FX?=
 =?utf-8?B?R2xHaTJDelFpck1lbklwa1F1Y1lLN0R0QmlGN05MQlliN1kzRW1VU2xlSlRR?=
 =?utf-8?B?YUt4bk5Dd1R2MmpUcUxjL2l6eGxYNnpFaXJzWDlTK21PUnMwVVc5UmljdzBv?=
 =?utf-8?Q?hsy7GAPNFS4empLc=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1be6c148-086e-4eb8-4667-08df5fa58d08
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 21:01:15.1205
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dxWQGBHd/8QF9FIGAIFP9NkCXv31e1cOAsGltQhtSQZymb+D2MWHsqycQxj8RZ3+l/RtT6ELG/wWcEzekf1ON3IJNoLHX77Yok7JSLhTD/o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR03MB327146
X-purgate-ID: tlsNG-4011c0/1797886879-528DDCFC-2C7F5A37/0/0
X-purgate-type: clean
X-purgate-size: 1323
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 21/12/2026 4:11 pm, Jan Beulich wrote:
> Their custom handling leaves dst.type set to OP_NONE, but the put_fpu()
> invocation to back out FPU state updates after a failed memory write
> requires it to be set to OP_MEM.
>
> Fixes: 3f9b01d651c1 ("x86emul: make all FPU emulation use the stub")
> Reported-by: Teddy Astie <teddy.astie@vates.tech>
> Signed-off-by: Jan Beulich <jan@xenproject.org>
>
> --- a/xen/arch/x86/x86_emulate/fpu.c
> +++ b/xen/arch/x86/x86_emulate/fpu.c
> @@ -293,11 +293,13 @@ int x86emul_fpu(struct x86_emulate_state
>              case 7: /* fstp m80fp */
>              fpu_memdst80:
>                  fail_if(!ops->write);
> +                dst->type = OP_MEM; /* For put_fpu() in case of fault. */
>                  emulate_fpu_insn_memdst(b, s->modrm_reg & 7, *mmvalp);
>                  if ( fpu_check_write() &&
>                       (rc = ops->write(s->ea.mem.seg, s->ea.mem.off, mmvalp,
>                                        10, ctxt)) != X86EMUL_OKAY )
>                      goto done;
> +                dst->type = OP_NONE;
>                  break;
>              default:
>                  generate_exception(X86_EXC_UD);

Custom handling where?  I can't see a path ending in fpu_memdst80 which
is doing weird things with dst->type.

~Andrew

