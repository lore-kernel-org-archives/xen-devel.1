Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5867606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 21:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=NMXvtWbI
Received: from list by lists.xenproject.org with outflank-mailman.1544561.1719784 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkwO-0004l4-JJ; Mon, 21 Dec 2026 21:29:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544561.1719784; Mon, 21 Dec 2026 21:29:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfkwO-0004kx-G9; Mon, 21 Dec 2026 21:29:08 +0000
Received: by outflank-mailman (input) for mailman id 1544561;
 Mon, 21 Dec 2026 21:29:07 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xfkwN-0004kr-3N
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 21:29:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfkwL-00E3r2-TY
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 22:29:05 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2999e1-bab6-0a2a0a5309dd-0a2a450997ee-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:29:05 +0100
Received: from [40.93.198.0]
 (helo=CY7PR03CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b299a20-be1a-0a2a45090019-285dc600e0aa-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 22:29:05 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by BY5PR03MB5142.namprd03.prod.outlook.com (2603:10b6:a03:1ef::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 21:29:00 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 21 Dec 2026
 21:29:00 +0000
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
 b=ieN7oF7mhYfCMMhx/7mjAWWwC5N72GHM1D44w6SySaceU6NZX/sDRJWI5yIxMl8jURLSLyRw7ZWSyUUTiIlLOsi56SwTGNeU/MihrtK2AJjBSfLV2dJ43so8UnPM5G2mm5Yhk3lurB6KDul0iuXCw8e4TIAHQHTgUQZzadutaDfOk0dHnmqRzBK2P2rZar6MDrl7jHXl7x4s0v54GEH1nQBN4Zdxx76gQLtdhrecsVP/OdNManxGZEmhvlCsEshTNX/6AT59C00iUcZzkpyC9bZZ/AhiPhpvsiAh98u/7BimjX9KA4fTVmyCTFhHpK9nbz54ZXRlik62GDnzhtnuyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XJ2Xbsqoz8TCyoMpokr+5wiKXwjJ6uBL8huhT3l/xnM=;
 b=x20M+GuUdLdnzloIE+ul4SoYzJ9kUDeuYya5vWcoZK/vNl9GRX6f56hZ2PwAg8a91tBn7H3J1rgZpQxAqMBDJHya+TqqTzTGIcPypHk9C2O7pSYuubmlyUx8kXQFITum4oWNDVxNEg3hNPtuAJTzS492KKX29iRbDpUs891BaPL43QrAywxSPkHaXkKtS+dbpxtIqZf1gtc9R0KqTmIezPt8Q+svexTOe7CLWvlg4pi42mI3xIsjOKLPmowTkU7kPDteBdBSjIVLowMZgDC8wlA/7Obeg8GqyYhtvE2ahgFlHRs7XPsrncKOEzyxd29uXxFuBFkkmK5+h4+H/mXjsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XJ2Xbsqoz8TCyoMpokr+5wiKXwjJ6uBL8huhT3l/xnM=;
 b=NMXvtWbIiv4Yz+b/Xgx2kPr9exTBChKw5FpKQRwazPA8p1XQQhX5L0rS79qnL/GcH4EhDgw7iUitWR5380NZcezdoK23Ug4bEwE/s11CqLwJPvuUE8fQiCQt0CAjcjOBvl/ubFcw9qxMeuHrvQMdLexpe9YWlTfbdAUP/LpAwII=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <7c4e5f1f-57e7-4d2a-91ea-72438dacd744@citrix.com>
Date: Mon, 21 Dec 2026 21:28:57 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: add feature check to 3DNow! PREFETCH
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <9a2ffb10-2cd9-40f1-a7f9-61aa628842ea@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <9a2ffb10-2cd9-40f1-a7f9-61aa628842ea@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0228.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a6::17) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|BY5PR03MB5142:EE_
X-MS-Office365-Filtering-Correlation-Id: dbcc8f73-e3bc-46e8-a343-08df5fa96dda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|23010399003|366016|56012099006|11063799006|22082099003|18002099003|3023799007|10067099003|261022075727099003|261022105027099003|261021121427099003|261009223027099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	qFuu1ZZaym7E7cbusvYYbfhIJiQaOWnWpy3TKv57ys6NiFO912aC6qDWIG9eXI0N43fBVTdh8J4UpjAnjTaFg2Ym4M01NXgqYx0PWyWQpzce1EgD6D7J9BU2ETSGJiuZ9LGXbaQGaEJ9ee9f64T5eJ6uXHRUkDdWdHdQCyq2KUs8+k8utDHaEaxxh0uR6JfbVtRb0ZP42q1KRCXjd5Fj9glGoOzV4kGlyns4L//T4VBfKxLZIchEONAmrbjFwoymP9+ZSFksm++YbBMOCoxUgQgzLEXlQtiseeYAu4eIjsAMS3jQJyQ5vHENqKLp3nxDvgPtn/8NHhpfkc/KbBXsMXT8QLMKfy5+cg7l/kzg+pXbY//59Uu+dqJT7HBhjQKuiGVh4aKWYxX+xyLtUCswQN9+b27Cd5ugtTnpkSLInaUGN6rwCzTsj6KyXfml7oo5HeelMHfKXbsdf+MO0f+QXW5qR7qlLJtCKMA1rO5s8hHRZPsiWVDEAS0ZkVfgbK5OeMA2CaPra4v1bjJMr18Q7ngcaWImfZ0y+puGDiRWkH4EfSBqDCJhwQ17XYGL6hVxkID3asUeFoI7/QpGeJsg02PKwLJX4oQPZWSb+scEQQYJ2UC4E7pUiHm9x4eIvLBaPbpynlTK+kdXUp+M3NEnY1okULjkxd8o6WPflp8yHdk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(56012099006)(11063799006)(22082099003)(18002099003)(3023799007)(10067099003)(261022075727099003)(261022105027099003)(261021121427099003)(261009223027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MFVmTHlWM2JnTmMzUHBMQ1dDY2dsNkpiN1F0c00yWllFNjE5QWVnTUR1aDVy?=
 =?utf-8?B?Y2FNLzVFSHFmYmFxMjM1UWFYcGtTL2o3MWVlSkl1ME5YeEpmRzRFTGN0dkVD?=
 =?utf-8?B?VDhzRGE5d3NyWHYraWNnVlhzbFBYVUFkb2x3RkFsSGlydHZ5VzNoMFFxVXpw?=
 =?utf-8?B?bkV0ay9jZmpzLzdLbmJyS3hKeE5EWE14Nm1YbFgyeTFLWFFxRzRYem5WbU96?=
 =?utf-8?B?YjlST2c5VG44NXNqSFB5c0Z5TFVXVXBEcFpYSnV0emlPb2UxZHVjRHFCcGZS?=
 =?utf-8?B?dTFCMFFLSng3LzliMGZaZnBvWGIxM3JzcGk1NkdmdVhNNmZFNHRQZXhBRmpH?=
 =?utf-8?B?aFF1czRPaER0aStsWjI4cWkwUHVNSTZ2WHlFMWlHbEdGakM0cE9VVnJnMFVR?=
 =?utf-8?B?TmJtVk9pMWw5eC9lZkxydkpHOVRnK1ByVS9PVVFuTjVpTFdDa056Vzc2MldQ?=
 =?utf-8?B?dURGSWJWbXp4My8zTUU2V0ovWGpiR2t6WTQyWFBXSGoweFBoS0lGYnVXV3pJ?=
 =?utf-8?B?dkE0TzVMY3FCVkJKOEZMbUF6L3E0Z1o0NmVyaElVcDEyaEVHTHFtM09oajBX?=
 =?utf-8?B?U1VFOExDMlBiOE1vTXNzK2IyYTBQQlF0TGtlL0NZRlh1V2pTYjZJMlV0ZUNn?=
 =?utf-8?B?TGVyNkhMSW9pQkJESk9wd1BsZm9NaGpPRHRwTVduQ1R4aGQxSHp6emxNYXJW?=
 =?utf-8?B?ZXdBMCtReVlyV3dQVy9CV1dBRW5SeXlIRjV3OTI5MzFPWkZxWklmMWFIK2l5?=
 =?utf-8?B?MCtycCt3aWQ3Uld0WFlBenhsb0pNS3pSWVNYTE53QkpQVFRkbVFDeHlkOUNT?=
 =?utf-8?B?NEtxNEZiNGdiWjJKamNJbmlNNGxtOEFqd3JyYzZJdFBpekw4UkwrWW9MQm9p?=
 =?utf-8?B?bjErRXhQNGZpc0lFaXJFSjBETmFscGhYZmk1WjBqTGo1QThXZVFPN2h2SWtv?=
 =?utf-8?B?d2hscEplaGdnVmdxUDErN09SNzZwM0pWZ2ZZbUhXVVdrNDdhNXYxR25ibW5y?=
 =?utf-8?B?Wk9oTmdnVWVFVDVhTEF3UFp6bnFveGdMODRqU3hDTGl5ZDRyMkdTSEViQ0g5?=
 =?utf-8?B?T1VBWlU4YmozLzNsUkhYa0dDTXk0WHpsVmJ3WDM2bG9ZSTIwcHJwNU95QkZm?=
 =?utf-8?B?QituZ2lSbWxXMmI0TmVFMm9yN0hFWjFrbHN4cFhCa0xjbE1GQ3lqY2ZSQ3JI?=
 =?utf-8?B?RkxJdDhNemxFK25nTXNKck4rRHRXSU84TEovSkh5MFBqQ3RXdndvc0FKcFFZ?=
 =?utf-8?B?ZXNIS0l1NzNLOHQ0Vld1Ykc3YTlmRGFNZE1JQVNGR0RFcmVPdm1pS3pkNEI0?=
 =?utf-8?B?UVJqRFNqdmFHR1N4bW0rSytiS2lzUTBsODN2T2dmTzgwWHp1dEIrYmsydGVI?=
 =?utf-8?B?SzRJVzJ3Rzd4bE5VSjRVRitma0tvRlpnejJCNU1jbEtNNWp5NTJHdGFyMHhQ?=
 =?utf-8?B?eW9OZDRzaS9TN0RiaEhGNmJQM0dDYUI5WkRHRTllMkZ4VmpaRzhVeWMvL3Qy?=
 =?utf-8?B?d0ptdmFOb0o0V3NMajRweFdqbW0weTVnemhIOUdQNWFXNEhGMFR0UlFiVm9G?=
 =?utf-8?B?TDArWWZac1MxT0lxSkUzUkhseWdEeE5NcU80TjlnU3dUeDdjbjVTaE5NT3VX?=
 =?utf-8?B?SnlhVzZnaGsraDFvWTg1RW9qbGFDOG1XOUVqbG5Zcnd3U3FuNnNGWUx3a3Yz?=
 =?utf-8?B?RG84NWNVazdpS3FtV00yaVliTGs3RGVPRmhkV0V4UnFVSDIyQklHL3RCNXE4?=
 =?utf-8?B?b2JkSmhVUnEyMzgvNlkwdW5tbEV4RDJUcWlpZGpZNjNuYk1VcXhoM3ZpUUhy?=
 =?utf-8?B?M2c4OTc4TGZDaW5LU2E4MEg4RGkxSFFzbHRGN3JTYTBLUlhaSDVGYUpheW1l?=
 =?utf-8?B?Qk5Nejk0Zm5ZeGJoVnovaGwxNGhCd0hra0lqSGJ0bEVrd1A1bEVLY2VkRmNQ?=
 =?utf-8?B?NDlnckw2VGROdVJtL1o3OWc3cDg3bUw4SGdwUGVJOXkvOW9LTTJjT0FDU1Fp?=
 =?utf-8?B?K2ZZaVJ0cGUxVEVvZTRXeWRCU1F5R3QzY04xRnhZT0R0M0pialJvcWRCcVNy?=
 =?utf-8?B?UzFnOTdlTEg0b3dkYjhVbGFqYzZ5UFh0dm5SakU4Q3ZEemU1R25CNU1vQXFO?=
 =?utf-8?B?NkJkQUl4WnJmUEpzYkQ3WGFGdEFvQVl1VmpyVzFsK2ZGc29RQ0lRbFc4ZDdD?=
 =?utf-8?B?T012bXJhTjR4ZFNaelJPUWVlSE5hY3BsMmUzTncwc0xBdFdLNWZ6L094c1RD?=
 =?utf-8?B?Yk4zWkduWlkwVTRwZTBsaWFzM0o0YmxnZHpSQ1BDT2E3MXpYczR1aUEwWFRI?=
 =?utf-8?B?NWZiRTlMMGRoSFJ6dWpGNXVnWUIrNEs0K0Y4MzdYSEpiVXdmbTU5Zz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dbcc8f73-e3bc-46e8-a343-08df5fa96dda
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 21:29:00.7784
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FAfsb0505VseyqGu051n3kdjysPh8aeFgPxmZkUWRnbNvgOb3yc1l38iviq3IKIJz7vOTfwbl74TOWtdGs9Ra8a0hUht1Q0QICCixeEWrZU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR03MB5142
X-purgate-ID: tlsNG-bad1c0/1797888545-BE0C5034-1874FEE6/0/0
X-purgate-type: clean
X-purgate-size: 2118
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15/12/2026 9:56 am, Jan Beulich wrote:
> While we "emulate" them as NOPs, check availability nevertheless.
>
> Fixes: 4c5eeec98349 ("Begin integrating new instruction decoder and emulator")
> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>
> --- a/xen/arch/x86/x86_emulate/private.h
> +++ b/xen/arch/x86/x86_emulate/private.h
> @@ -554,6 +554,7 @@ amd_like(const struct x86_emulate_ctxt *
>  
>  #define vcpu_has_mmxext()      (ctxt->cpuid->extd.mmxext || vcpu_has_sse())
>  #define vcpu_has_rdtscp()      (ctxt->cpuid->extd.rdtscp)
> +#define vcpu_has_lm()          (ctxt->cpuid->extd.lm)
>  #define vcpu_has_3dnow_ext()   (ctxt->cpuid->extd._3dnowext)
>  #define vcpu_has_3dnow()       (ctxt->cpuid->extd._3dnow)
>  #define vcpu_has_lahf_lm()     (ctxt->cpuid->extd.lahf_lm)
> @@ -561,6 +562,7 @@ amd_like(const struct x86_emulate_ctxt *
>  #define vcpu_has_lzcnt()       (ctxt->cpuid->extd.abm)
>  #define vcpu_has_sse4a()       (ctxt->cpuid->extd.sse4a)
>  #define vcpu_has_misalignsse() (ctxt->cpuid->extd.misalignsse)
> +#define vcpu_has_3dnow_prefetch() (ctxt->cpuid->extd._3dnowprefetch)
>  #define vcpu_has_xop()         (ctxt->cpuid->extd.xop)
>  #define vcpu_has_fma4()        (ctxt->cpuid->extd.fma4)
>  #define vcpu_has_tbm()         (ctxt->cpuid->extd.tbm)
> --- a/xen/arch/x86/x86_emulate/x86_emulate.c
> +++ b/xen/arch/x86/x86_emulate/x86_emulate.c
> @@ -3212,6 +3212,8 @@ x86_emulate(
>  
>      case X86EMUL_OPC(0x0f, 0x0d): /* GrpP (prefetch) */
>          generate_exception_if(ea.type != OP_MEM && _amd_like(cp), X86_EXC_UD);
> +        if ( !mode_64bit() && !vcpu_has_lm() && !vcpu_has_3dnow() )
> +            vcpu_must_have(3dnow_prefetch); /* Intel: prefetchw */
>          fallthrough;
>      case X86EMUL_OPC(0x0f, 0x18): /* Grp16 (prefetch/nop) */
>      case X86EMUL_OPC(0x0f, 0x19) ... X86EMUL_OPC(0x0f, 0x1f): /* nop */

There are vendor differences.  For Intel, it's strictly gated on the
CPUID bit and appeared in Haswell so there are 64bit CPUs without the
instruction.

It is only AMD where it's LM || 3DNOW || 3DNOWPREFETCH.

~Andrew

