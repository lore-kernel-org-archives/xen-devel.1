Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F5E606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 20:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=g1jMebdT
Received: from list by lists.xenproject.org with outflank-mailman.1547018.1722072 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgT5L-0000ZX-Cl; Wed, 23 Dec 2026 20:37:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1547018.1722072; Wed, 23 Dec 2026 20:37:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgT5L-0000ZQ-AC; Wed, 23 Dec 2026 20:37:19 +0000
Received: by outflank-mailman (input) for mailman id 1547018;
 Wed, 23 Dec 2026 20:37:17 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xgT5J-0000Z1-Gl
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 20:37:17 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgT5I-00BpFA-Tg
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 21:37:16 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c30a9-8faa-0a2a0a5109dd-0a2a450c967a-38
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 21:37:16 +0100
Received: from [40.107.208.23]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b2c30fb-f479-0a2a450c0019-286bd01706e3-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 21:37:16 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DM6PR03MB5354.namprd03.prod.outlook.com (2603:10b6:5:229::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 20:37:13 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Wed, 23 Dec 2026
 20:37:13 +0000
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
 b=Vw+vRa+NdLdlKuagz/I8bVt0PM8oxMod738Sbq5i5uhW+ik1x0t58WQ/eCV/nT9XwmTsk9GT/YEUEVr51Wa3JGUGFgReNYPs20X16IGHKFivJydlqwvbemL4tuHhRuOho+ZauBneF8wa7kv19cd4ocL4Nc39jBKQVT99x1jfuC6LeyPoona7Zuu4m4UISmJnDWcA1bg7Og5RGga4OHUWfrzRWoDeeIYoE1PR+BPHNXLO+1v8AFqAklm38jC2riuduXmhD320+5/IhUPCkQXn6M67XC1mrXwVpgqNCTJbzkRzihZReugM55N3uKxFH/hm1WgFgcfZDVK4gWfelf79nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OjSXvT0GsNqvwb3RDtpZN+PdR6QYrEYG1WYd9K+gmX4=;
 b=eKwI+aeWC71CL8XBumuYbR3FbW0YNkyIDh7KbWJCx2XhxFIvWuccSYnCoMRxx3bqdpwCjBnrbJLYfoBUDipNyEQYr7NSgfpMOpdWI+/gNcLN/3Rwr9/jqT2IVXxSYKtqRKCqZtM0QWYapyQK7gMNx6iL6swjC3X3/co8vbwHl0AHit0ElOTuAILP8diGeEF4+OuZ7oW65qKy5SmQTu6IB/N4B/EPWcAgZKrlV62CnW0Bypm8Deh9F05sjjRgFJeRHABZ3HVYBgs3qkaEUObRE1KEcP6QOceiWlaO6L8DXQS5ABPCOSLTd3c/cNNZ3mkdi76bUq8SMw/8yT0ZaNc5ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OjSXvT0GsNqvwb3RDtpZN+PdR6QYrEYG1WYd9K+gmX4=;
 b=g1jMebdTCMFtQzfjcncdL/0+R3xvWhqHO8c2agweBitfrO7OHfLOnoVOl7KOpZyN8Wp+0ywl7uXCyYcn43+YDP0zxZhw1MeML1C5Yo2d1uHvpQhd48dSDYTiiAjpGj0Ks0XY0ctpLZDyzkTL/woa8BjRcKAVQ4rLnOlzGrN4NgI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <97c08e1d-c169-4579-a206-12865dc13c6d@citrix.com>
Date: Wed, 23 Dec 2026 20:37:09 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH] x86emul: IRET reads memory
To: Jan Beulich <jbeulich@aol.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <31d9e539-c82b-4f3a-8fea-3b7bfa83fd96.ref@aol.com>
 <31d9e539-c82b-4f3a-8fea-3b7bfa83fd96@aol.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <31d9e539-c82b-4f3a-8fea-3b7bfa83fd96@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0248.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a7::19) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DM6PR03MB5354:EE_
X-MS-Office365-Filtering-Correlation-Id: a053bee6-b34a-4837-ca73-08df6134865c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	RinO5IwdoukLd7YGiv0Tf43UqS2T6gh8dsd0VfuyqjbI6yNtOVglC3R4RPgp5tugYHqyPWh4qlhDePINBZKB2HVPrE1GWlNyIllwmyp61lwI+sTWedtYlkV364apR5fKidY8MUW+fitwyEw/c6BsBmNmXW9v++cuttbR2GZiCEW9rYbboD1gtuzf5kJZZniogdDHwEqbmi10B+Z1TBMwndCUYSgt3+mWB4a3vca9PSYMPmaVrw27x+skM4jiVnVgFrG+T7rpdKE8BXwVfV4JGwHy2VgZLbW4Z8vMyxsBR7r3MtcXE+C4j4iiIagTWJ10yI3Os/AOa4QkvG3OI1y05v5tBRe5DJrNAYWoTs2100IbRfuyctD7xX2HUPCZ2NVjDNKIl52AHO7u6KBuYhFrjkrnWvFrFWksZKfQFsFWQ572uEj8M1Bf1ZCknkCu7oxWzuGAAPKY8YKGyVMeDsZ/OUvrrw2bhUJRqvQ+IPm0d+CxuvhN01ZGm3V9VMN3oIadlBVA35huYygNWO3Hmz6OixDmNeh/s6hRMyfZMKchr8ueGN01PfyIQ185wPjoRbut9wLkcPP1iytK8KjhMpPOFsqxSDqapTBhqbiujJd9sMumIDF6i+bCN/bFebZ1HM5M//9Xbw4O4SVshNQAD0iRXis5PD3acB2eHrk57XqxaKc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TVoyR1BSU3cvQ1p3TEMyTTdWVXR3OFpjalZIdXYvNmw1UzhOK2E2b1dYWEpw?=
 =?utf-8?B?czhGUFJzMUluY1dZZUp1REJNZVZvdlVtQmVwdmhsb0F4c1NXZ29KUzhkejNk?=
 =?utf-8?B?aVZNNGhEeHR3UVk5YUpUMWNKQ0MrMDRXanNpSGFhUFkrK0lLQ25xS1JrMDk4?=
 =?utf-8?B?SnZOKzlOZVEwck8weEFzZnltZlJvSHBmYTNIOXR6MGF6cldQVkRNb3hkNlEr?=
 =?utf-8?B?dnRUYnZVTm9BVkVGN0lXQzJEa3dnd3ZjRGtsSDlseGx6UEVON2pxclRWY3BO?=
 =?utf-8?B?WmltZkxteG1tcitORDhYeWdtNnUzOVdhKzVmdnAwUFJTVHhQNmlFYUVRdTBu?=
 =?utf-8?B?bXVJTko3UDZKQVJsWDZXenFCcXF3WlBLQWlnMGI1TXlwZGdYR0x3cG1lSFNC?=
 =?utf-8?B?aXBXdVhBcjNoRTRoazZaQ2k3QmMrMVhQam1lNS8rdEM5cDRnMkhGMUQxMjVt?=
 =?utf-8?B?K0RVQ0hnY1pjT2ZvSEJTQkw0ejUwY2ZPQkZ3RE55Mm91OFlRYnlsdnVpM2Va?=
 =?utf-8?B?VnJXcUd6Tm16MG83RHpscEE3WTA4TUg1bHVYZzJHZlozVXZoVFVpK3Y3R2xR?=
 =?utf-8?B?RDVTdUFhWExOaFVGSXFYTW5KQUkwQVg5T281dFY4d0cyOFhyb2gybXZtNjlU?=
 =?utf-8?B?Y25uOHhMaTdQdkNCaTEyd1FHQXdINUdqWkJzMDZISkNJcllpMGdEeEF2YS84?=
 =?utf-8?B?ZXF2R0dxOE1SbkI1cmw0S1JCUDJ5ekR4N0Q1ME95QUl4d2t6eC8rcmZSM1BY?=
 =?utf-8?B?aklOT2FSWWFTWHRVUUZueVZuRDd1SU1wWWZicEtIRkJPMC8vSG5kY0hPY3BZ?=
 =?utf-8?B?WjB2UVpXbkxCa3AvM1MvZ0lXT2JSYXk5dTBhVlFkRmNHTVJDYWNQUHFia2h2?=
 =?utf-8?B?VHlLYllMU29OR3RpYXo5NWZUczJROFhnMEVVcWc1ZmdSdDFwZFo0M2RVSFdi?=
 =?utf-8?B?dGt0UDB0dzlWMlBCRU9Ta1R5N2JGTmV2dmtRckI1eU0xejlheFRGdmNKRzBK?=
 =?utf-8?B?Zk1wY0NHeW1aUnRRYllmZ2RSQjgyeWlvTkxGUmVrRng4ajg3c3pyTlp3bVVD?=
 =?utf-8?B?akZuZFVGVE52aWl5cjdOOFhGQ1laZ0NsdDNpc203bmxoUStpZmpPTDQ1cWlY?=
 =?utf-8?B?WnNtRjVnbmptSDJIWUNJOWx1VHJOZEdtMk45M2pJZFBUQUdtVHJsM0I4T0l4?=
 =?utf-8?B?VGZnMlRLZFhmdmJESktCZy9zUUZkQVVIQVBXZDZsRVc2NWFIczZXNmJEUkV3?=
 =?utf-8?B?YlZBU0M0Y3RrT2piUmRkQ1UxNzQrakkxRTZXZ0xBWG1Od3E1RXowNXh3Vjh2?=
 =?utf-8?B?SkhQZlg4Tjc5QnROczJzck5kZW1KQjFwOWI2M3RHWEZ0Ym5pQ3NzdW5TSnpK?=
 =?utf-8?B?ckc3VzdyUVlManBlWEFQZmhLeTZGcThHUW1RbVNTckVvVVhXY3MzdU13ekV1?=
 =?utf-8?B?a1VvS0RJZGNKdlpOaFpRV3MxanhaRTZqY09za0w0OGhLczlYYVRNL3ZPZTRx?=
 =?utf-8?B?K0IvM0pLcTFBblQvZHMyVTlkZFZNNjZOdDBkMEUrWGxWMEx0YzdKVlpUWVky?=
 =?utf-8?B?ekw4Z09IRUdXaDU3TDY3NUlidVUzak1heUdJQlJHQk9JY0FDTm1jTzJKTVph?=
 =?utf-8?B?dzRqNzNzS0NyN0xZRkpwK3B1c1hpc05sRElhK0tJamtBQTJqemRnYnM5bjVJ?=
 =?utf-8?B?eEJKdFdFd2EzajBvWlE1MUlMRTRBclc5RWozLzhiT2VFL29lWjlHdU5XMDJX?=
 =?utf-8?B?MDFrWWRxclZ3d2JHZXdnUCtMdTkrdDdJY2FHYXZnaUF3ZjZ1OWRpTncxbWRT?=
 =?utf-8?B?YW5UVkdHaXMyOFlBaUE0Rk1HMkVLcDhoNFMvNTRvYTNaLzJOUlM0MkJRRVVP?=
 =?utf-8?B?aWFRdWVMYlBHVlFINWVZTFhCQVNoV2M3Sm5LNld5QWdDVVNqUWUrQVgzSS9t?=
 =?utf-8?B?K1JTeE5pTTFHeUFBVGlsc3dmdEFLbG5mNXpEN29nWDlKenprRUtSRGlnUUxF?=
 =?utf-8?B?M2FWc2pTUFBUNDNtbTRFMFJaNXhDdXNOMzdQaHJBVGxJejE0bjBFUFpwT0Ew?=
 =?utf-8?B?b3hXdUpKZ3VVMUxtYUozbEF6b0V6S2VXT2t6WHcrQXV2MEJqclNrc1FPcUJO?=
 =?utf-8?B?UktGWjA0VC81RmlINkpkNHM5bEp0SXZVYmJBT3dFcUtyYnVPcmZuOVlKQlV4?=
 =?utf-8?B?b1N4N3daMEVUNUpDa1U0MCtWZTdkUFl0VUJNZk44OURzSm5FWXN5TmhSYTVI?=
 =?utf-8?B?NWhGYlIzeEd4enhZblhpdzRtTHVyL0w3Z0ZnMkxibVpQMHJHMjVndFZpeXFw?=
 =?utf-8?B?bk9iaE44NlBIQjZmN0RkNkw3QTJyVXNxRVFpcVRqZUllYXdqNlR3TkZwdFdK?=
 =?utf-8?Q?QUXHhK1ZTFsY8v1Q=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a053bee6-b34a-4837-ca73-08df6134865c
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 20:37:13.1518
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W+jO7v3YLwmnvHUFcMUvr0pjNXVMOiO+7EpZKGLhj/KURV7Fph9xbnCbSQOvD8CJIc61HNOAMStdJhIHtqsvI3jfR6+0ySEEf+Oq3bixavo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR03MB5354
X-purgate-ID: tlsNG-d25034/1798058236-010C9A5B-6A49024C/0/0
X-purgate-type: clean
X-purgate-size: 411
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23/12/2026 2:35 pm, Jan Beulich wrote:
> ..., just like RET and LRET do.
>
> Fixes: e28d13eeb65c ("x86emul: address x86_insn_is_mem_{access,write}() omissions")
> Fixes: 3351acaee706 ("x86emul: also test decoding and mem access / write logic")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jan@xenproject.org>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

