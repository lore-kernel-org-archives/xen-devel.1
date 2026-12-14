Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A3C606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=yaQHIbf1
Received: from list by lists.xenproject.org with outflank-mailman.1530251.1712931 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8nQ-0003jB-0Y; Mon, 14 Dec 2026 16:21:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530251.1712931; Mon, 14 Dec 2026 16:21:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd8nP-0003j4-TJ; Mon, 14 Dec 2026 16:21:03 +0000
Received: by outflank-mailman (input) for mailman id 1530251;
 Mon, 14 Dec 2026 16:21:02 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd8nO-0003ix-Bd
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 16:21:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd8nN-00FjvZ-Gw
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 17:21:01 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b201740-bab6-0a2a0a5309dd-0a2a45049b52-30
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:21:01 +0100
Received: from [52.101.85.61]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b20176b-b57f-0a2a45040019-3465553da2fe-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 17:21:01 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS7PR03MB5525.namprd03.prod.outlook.com (2603:10b6:5:2d3::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 16:20:57 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 16:20:57 +0000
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
 b=YiN5qW173d74cTIwDuM+2ov63ZhkR1GPc/khOGgpAVVW1UK+O74nbjlLyOx63u9vPZ6dlEtNsjeFoEylerhgHUR4ytssPY8N/UUtFoHY0hmTrQTb2+dv6ZiEIFaXm90KAtxEuXs7f+8kykDTNw69S5/aqr54WzSnrkKuNQSKyeC4es8TzUs5pS+X2XIjTpElG0OecTzDp2K3W7kg7Gyji4OdRopfe9OWtW/rYg82Po/rBa0dgj/kUr924snAl7mrMmsPxzu1rxF0OOTpv3JMX9wWa+sBcee84n5F5fHuRkO3vS7eThNfw6kk/Yq+OqSNATAio3TlI6sXk8YHrSpQSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pP+4hLoVgbMnm9wMvb5UEKJhb1tS3de2fxA1dLx8mMo=;
 b=uQAbuRabz01tg20PNyzQaso8/QyK97qcoLuJeYLr8s7lPB0/KlXlTNlJM3ZhzF31c7O3AAm9E0rQPSadBU8NzXDfDE5t11aBztzG4jjdwotjqPMFPN+e+J2gjXglKGVrvf5+lmmaxInwHBpwN8fwSaLogd/k8jgy5JuIgWJkUNbwgEy1VeNILe8qMZ5YLKgJwmtObTGZ+G0Gn7ARSgtve3RAvytl4NLLljMJrbZNjD41X4VIFMg0tAHnbAwZCPjzFRRXOtTLJlCKBmnea7VHEuCOrqbOoPawhSE1G0eIU45A+Iz6LHpcyBn/7ClU5nGE2QoVZkuI211fSZ0RRASvyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pP+4hLoVgbMnm9wMvb5UEKJhb1tS3de2fxA1dLx8mMo=;
 b=yaQHIbf1MW6ujUQmt8+PZtl30TjbdZSJaoaFsY4ElF0oTa1EVsQ2IuM60oLCVg1rEAI8Pz2XbYSYxCsSejoaHt6HGPcqSmSL+z7PRpR0FcQ+/q1TrE2ZtuhWzhPVU2kGRm2HnnNOYGOy+LrMNYhG/txZJh3/XtTgUk7Qb2q9wT0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <8af5df29-3b65-4d2f-9610-3fe43fe70ecb@citrix.com>
Date: Mon, 14 Dec 2026 16:20:53 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, Jan Beulich
 <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 =?UTF-8?Q?Bala_Andegue_Fran=C3=A7ois_Lionnel?=
 <balaandeguefrancoislionnel@gmail.com>
Subject: Re: [PATCH 1/2] x86: Use X86_XCR0_X87 as xcr0 reset value
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
References: <1797263409.8631fc262581453bbf619ec5b2062170.1a2753f41b4000a182@vates.tech>
 <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <1797263475.8631fc262581453bbf619ec5b2062170.1a275404405000a182@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P123CA0697.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:37b::12) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS7PR03MB5525:EE_
X-MS-Office365-Filtering-Correlation-Id: 08fd5ed7-db9a-4793-9fe2-08df59fe3bcf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261009221227099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	ZTLS7NQC8fUsr/CNCu8tCxCdW8HpURCF51ibdrLdxI2uzCenG1LkSbv0WN32S3ilH6K5Zf0vSVo+K+werKVc+VItmf1BdmlBBAgnhE5U48P05ILz12bYBHZJ4k8O9uyJE6/45ZRFa9NCRIYalHvXZaUBZcOaQMt123vOCxxZy1gxII/0CyoWk3dH2x1GFs2z/qSE9EoFBVOT01aRJKt6SfiijbeSffCBbK5MmjFWGIlHUs14gG1DTdFu2fYlaFWl+l7fEc7XGcDBedYeOuyrJhFyEwxoOXZCWIprnrnQPJzygs6SzXtZUV+H/02aFwcHOVD3/7z7jTTX3dy4+0orpoZg9bu2CQrr0ilsBd/WIjHaaDyY5aQLaEH9b8VGdS/X5k/VPaabHxn3Hsf+pLHfAb0A5gVYgSe/sz4UbljnurUqxRUJtefnmYzBPcfozIbk3I+b/ilB2iUsmi454mHFiTjWGupGr2UbCSIJXoMU7hpq+rJ3rsSjI2yo0pZ480gHRJvX+ldzqi7Hvu++OMdD/9OrM2NqKSztw4dYY6ZEywgmHUOO7a58HnEqFLzSswjGXZwzUbBAQm7pRydifb56lo5Ywb81ht4hafn5WEHPDal/f93sNbQOMQ80D92Jv4OdBB730mOtvoODLfCdyCKZEO+YXhP2JWwsnRRgQwv3OLs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261009221227099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZzlxZXlWS2NiM2JkSHoyWTZnc2x0VTh5Sm5XMDZkNlhjS3pZeG00WTFaZjFw?=
 =?utf-8?B?bGtyUEVhdU5DY29SN21KRU9pNTdBUGYxQlpUMVpSQSt5T2xZK2cybG11SW9H?=
 =?utf-8?B?ZEQ4azJFTXNCNG1mZ1JsdEY1TThGUHlVQ28zb2JyRlJ0bXZNSzVtbU1qQXg4?=
 =?utf-8?B?N0JycDlkN3dnZ28vdTFrYWpuMjB2SGZGNDVMMFhPMHllblN6RTlOa1h2RU1w?=
 =?utf-8?B?dUp5S2FqY3BNRitJU0hUenRqTTJBT1lNZjVFSHhGZzhVcEJ6elVxcFFoU0FE?=
 =?utf-8?B?S2RRaXRieFZkQUtrb2w2bmhjdGJiMGM5TFY5R2xiYzNTd0krTjQ3dG1WVXFP?=
 =?utf-8?B?Y0NHQVhJYnFMeDdQRS85NnZXWVczdzBESUY3YTFEdGg0MDhXTHV4Zm41RklH?=
 =?utf-8?B?SmVBUzZ5SnJxYlBFVEo0VVFxV29TSVFHM0pqczQrVkgyOGgyaWoyeGV3bEk5?=
 =?utf-8?B?UjhVNURtSFFEVUt0VE10WFlLRkpNMit2SGZLbDVsTThWblNRNjZXelR2YS9K?=
 =?utf-8?B?NFZ5YTc1WWdQMmxaRjlJMTcvSVRjdzkrclBZNEliMDRJTEY2WmlrMmw4US9x?=
 =?utf-8?B?SjZoMmlPaFJYWCtJaGpYOUpwdjJ6Q0t2WW12RkxTcjd6M2Y0YlNhY3hodkhs?=
 =?utf-8?B?emk4WjlRcDY0VjZTVk15Z1lWcTVwSHpjQXhhRjBLNUYvN2c1c1FsY2ZYK2FR?=
 =?utf-8?B?QW96Qzd1Qy9VdVNlQzY2VWhNNGdYbFIySy9EQk1OeUFWakJ1YWFISmZqaTVO?=
 =?utf-8?B?QnUwakZtU1UxaTFIZ3JWVTlKM2hsR09uMklkZGRjWDJDOVNnMVlad29qODVK?=
 =?utf-8?B?WThmOWxhd211SllCZkV1czBpdFl5MnpHd1cxS2pUQWVNTkJOZ0JwdU1BU1JY?=
 =?utf-8?B?V1NJZjhsdEtKTy8xTzgrdnBLQkJNUFUxZUFLMnpVOFNsOU5ONVNnNnEyRWQ2?=
 =?utf-8?B?NlNpY2tzaVJSMldFR0xwOUVndXhpcXFVZU5kcW1VNUpMTGVmdjFvWkZLQW84?=
 =?utf-8?B?TmFJUmlZTlFIRFdHNnJhTHJ1MzZ4WkhvdGF5UlkwV3ZhNE9YVnVqS1Rreldx?=
 =?utf-8?B?RjVheFgwZjFCZkhsaW5Ld3Z1N1RxcXBKMkdEeWhFcE90RG90bXB4cWZRaHNF?=
 =?utf-8?B?VHZBR0ZRclB6UFdkREo4YXVIaFpSeWtOTmJIWDBYUFRlWkdnckxrMWRQVlc1?=
 =?utf-8?B?S3d4dHJ5eGpscUNoZFV2MGlCNE9keEo0US9TRlZoRXF2SzNkeTBqQzRybkYy?=
 =?utf-8?B?YVZyV0ZMcUJ4cDBJbElTWkI3MVZNdElUcUcrTEZyS0xkdjVZZ1B3d0JheDNV?=
 =?utf-8?B?dlNiSzZFOFRyZmJzT0tiTDl5bW5oRWRRYTNMUnA5Si9VdEhKb0JXV0JBUW1i?=
 =?utf-8?B?RmFjdWN1R3JEa2llekZpN0h1N2pjZktHL1p5Z2tFOHpZMVY5UnpzU0gxQS9k?=
 =?utf-8?B?ekZDNzkzUDZhQVNkMmFnMzVvS1V6Tkt2RWRXK2xqVVBIOGVNTFZtNTFWa2RC?=
 =?utf-8?B?RHhVa2NTVll2OCswcnlZMkdOM3ZkMGV2SzJqYnV2NDYwV2txdFBJMXdxQjVP?=
 =?utf-8?B?Mkh5NDBEblJMeVJwcytBbUJmS2JFOXFtMkxqRE54dFN4UENZU2N3SFhWSmFQ?=
 =?utf-8?B?TnVFM1Q0TGVHcWZpNHdLZ2g4MndLWDBqaHh5b2NNanpCRko3a1ZneUMvVVNO?=
 =?utf-8?B?Z1VxenRTc0l6VmM0QVBEdEZROWpPZ25mMU1KSGxLZzRGN1NmVWI2NTZibDV1?=
 =?utf-8?B?bVVvdk1vTzNUVXVhbWdCSGxENHRzVU1COVZUTFV2dFdUb1E1RVRUQUhEMHlk?=
 =?utf-8?B?S3RCVlh2UHVOQ1V6Y0I2VEd3UUd0SkNHNGY1Vm1EeW1BQTVsVzNIQitYOFhX?=
 =?utf-8?B?ZkwreFdNbmdLQXppSEV4WG1kelhHN0JsWTlDQU45R1FHQ0tRTldaUC9hL2Nq?=
 =?utf-8?B?M0FzdnNUUmlUbWZiR3NWOXFMci9Rd2gyT0FwTjlxTjlVT2pBbFNLQzNOUnBP?=
 =?utf-8?B?bGQ3QkhHelB1Q3lQYlIyNmlhTkN1WmFieTVaekhLaTZtQVBlVGg2bHJEaStV?=
 =?utf-8?B?ZDZua2tsbWZXdEFSei9WOHlKaFpGUm1DSEY4VmgwYkpHczBmVFppakM0cGJs?=
 =?utf-8?B?TUo5WWlrRWxJaDJpTnNyOFg0L0l6WHFGNXJZWkNpRWUySk5KcUR0NnhBOXpj?=
 =?utf-8?B?Mmlrc3FDMldlWGRaWEJGbHE3QzdSYlNNck03S1pEZzFhT0dtaU9jMC9XSzds?=
 =?utf-8?B?WVpiSXVqWWU2M0tKV0dKN0hhdDE4N3E1dktVemZCOTVpV3VTSi8vS3k4VXpi?=
 =?utf-8?B?bnFnZkNlUHJqSTU1ZEx5SllpTnN0S1YwQTZ2ZWRzWklkdlBqVkYwVGZEMENE?=
 =?utf-8?Q?6Xk2seWL04Z6sgZk=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 08fd5ed7-db9a-4793-9fe2-08df59fe3bcf
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:20:57.0880
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0FK8WVhVrH52tBdI9yWeSR6+SuLTf0Db8ty42sQ9HG2h6tzo7LHZPCarHx3s+79rPhHt+xotX967bSPP+jznNoUy15EiTk9TSpUJtM5iXqE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR03MB5525
X-purgate-ID: tlsNG-ebf023/1797265261-528C9B50-EFD967AB/0/0
X-purgate-type: clean
X-purgate-size: 1198
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 3:51 pm, Teddy Astie wrote:
> Xen was incorrectly considering xcr0 = 3 (X87 | SSE) as reset value
> while hardware one is actually 1 (X87).
>
> Fix this by using xcr0 = 1 (X87) instead.
> Introduce vcpu_xcr0() to avoid open-coding the internal xcr0 == 0 case.
>
> Reported-by: Bala Andegue François Lionnel <balaandeguefrancoislionnel@gmail.com>
> Fixes: fb7925518f22 ("vmx: add the support of XSAVE/XRSTOR to VMX guest")
> Signed-off-by: Teddy Astie <teddy.astie@vates.tech>

I agree the behaviour is wrong, but I don't like this direction for the fix.

To start with, where does the 3 manifest?

Behind the scenes we need xcr0 = X87 | SSE in order to get XSAVE to
behave the same as FXSAVE.  But, this should be expressed as xcr0 = X87,
xcr0_accum = X87 | SSE.

The downside is that there's now a double XCR0 write on the context
switch path for every vCPU which doesn't enable XCR0.SSE.  I have
pending requests with Intel and AMD to finally give us a split
host/guest XCR0, but it doesn't exist in any hardware today.

As an alternative, we could use the FXSAVE path for the non-SSE case. 
That would at least avoid the double XCR0 write.

~Andrew

