Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21B6D606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=rTNhyFOi
Received: from list by lists.xenproject.org with outflank-mailman.1521936.1709455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgsb-0000wn-Kq; Thu, 10 Dec 2026 16:20:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521936.1709455; Thu, 10 Dec 2026 16:20:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbgsb-0000wg-I4; Thu, 10 Dec 2026 16:20:25 +0000
Received: by outflank-mailman (input) for mailman id 1521936;
 Thu, 10 Dec 2026 16:20:24 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xbgsa-0000wW-Aa
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 16:20:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbgsZ-003uAb-Nj
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 17:20:23 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ad13a-e002-0a2a0a5209dd-0a2a4501b3ee-40
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:20:23 +0100
Received: from [40.107.201.3]
 (helo=CH4PR04CU002.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ad145-5bcc-0a2a45010019-286bc9038578-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 17:20:23 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB6598.namprd03.prod.outlook.com (2603:10b6:a03:38a::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 16:20:19 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 16:20:18 +0000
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
 b=bk5jXqO5+4MyMK6dC2jz+d11QbHmBdRFUdRpi0eHav36IXp8Mr9J7UN1eoYI+HTx+Hwa9UVv9aHTT/WMFD1ctjIt96LuiOoMC3m6Rvl9JpYW3DHRAXIf5qx/1sbDUybWws705+XKJiH3nLq54DItjWBqNefFEokMgc520r0v8xLibdjZwytYl5XyUGo/CfThcrGi3SjAYYiD7OSwYLKf9muPys8nHRZ4ZfPqS3kHOPkBFJzMtwfWEbpvYfPcqqXcen7n4SKQ7xuUKU8rglD51qNeEqnkcRkUNk4oknqnlz/7mi8AUk+olxJ09Z53X3bx5+NqAB5mkS+04M5AUjPjTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9bKEJE/jkNEHv1VHT1YWFU3QYEVDKR8s59FSFSjhqW0=;
 b=dB96PU9iaAuBQMzDcg0xpwVqeLkozoQUHWV6CXOGh/3VdB6/cavUaznvYgqWzma9gYjwKS1Wf4s2dC38e4yD44ekckd8cTKKiQvHFWAgmNWo8WYdzI4ZQty9548lnPZr4akfJN3DCzDE0c1Fi/zYyZAenRgPVydjvR6f4eBYEAVtvEtboCZIUTP0WVivR/c1NKPenHv67GDw9vIseE+yDfVsV6zhWNXN4HekDHIwNy7ZTVPnD8IZRwNfBIJVrVtnnCI+Wr2xnoTapKIUsO2OJhP5wk7AoWaVO2BLyLhHyPJ5ZTQI16UphZkKAN5VKEXFzCEEifhGOuz9gTZJteVbWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9bKEJE/jkNEHv1VHT1YWFU3QYEVDKR8s59FSFSjhqW0=;
 b=rTNhyFOisRWtt/CTaW2/oeXlkEOLxfcAq9g7TS0cXVEy9fsSr6cBkcI/aitX8eAzCm5cm6cFpTPEXmHm85qePqlrX8MCIx6nF4RmHd7xgItotWmZnJ6R8NUE/PYnq2OkIL3XcxNINkXyxUTteqR2YrlNOLDEmCYAvHyeiviheSw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <9d5c27ed-b025-4a79-ab1e-206ca0b91050@citrix.com>
Date: Thu, 10 Dec 2026 16:20:15 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: ARPL register form doesn't access (write) memory
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <84a48526-4943-4f0f-a7e9-c8345c0356fd@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <84a48526-4943-4f0f-a7e9-c8345c0356fd@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: LO4P265CA0266.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:37c::8) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB6598:EE_
X-MS-Office365-Filtering-Correlation-Id: 541c4b54-10d0-466d-3f52-08df56d97b55
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|22082099003|18002099003|10067099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	BYpJtjHL0Bk41oNROWaWGZyH7qsSDvchXMiBPomn0awuuTRs1AAMvdjyeSS11D9ex2BUfm8yxLo5CiUw+ydaG5NW1yJyW8Dv5IDXO/n2uwebKN//BbUobjkhs0JEn8eIJtppEvFcw2RLsotRsfBpTnOEUw9UnYNDSzhIMvoKO+ivxmYOgCLaKeVN0i8C3rvlBfhlOH+V+lHGFLHDb1anuxuSQtmOJuniZbaSWqOGjkloS0ds/Ss6nUuXxDsGRAY+FUlHpbSHVfwOzoslRG2A489JDHcu/V0Qgt4oes87/Q2jV/jpjPQqW0ggz3pRqwgMTTdupxFEwE8F/0ecwdO4Z+6jsS5ieuJrgWYxSSFQlE0yapwvQuEyf6jgFcpp7Xc+11QRMS5v3lc9OR55B9SIPz6ILQCLuJqMrdmuDNf0X/zRZYxWyUAsUYbMconnyvd+sq93DkBoJqT8gc/AcSQOWgU93yy4UF8ajfbxpp6QtmTiT7AoQpYfADmxgA4PVy3C8eHhhQG6IK1dH/iaiz55IKDN7Q+SQJXys16tKXZsePH7mum8sEN7lMOV+JBZgDOdDnpI3I5Lo7SZH3n43uHCSYpkslaEe5I64BxTRvJnELspmEvT+fc2MyGEI92RoQsWiust3iZQrNzN9w5eItpRf/q2WExmFVjxqAo26DpwLyQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cC9Ec3VkaFBtRmh6cEFqQS9xN0VzeEJ1K1NPRTFyYkZYQ1IySUdZNEtXNnpy?=
 =?utf-8?B?WDAxMlVPMjVrLytWUTFGR1ppRSt3Yk5KWE16S2ZpaVQrTE1NVXpFOUtMejB3?=
 =?utf-8?B?SUZ4bFIzK0wyVnNDdWZ4a0labnVIdzFJS0Zidi9vTG1hbVNjNFMzdjBmYkdP?=
 =?utf-8?B?MnVodHpCdjEwM0x2eDZRZ1ZsY0RZTXZTa0FNRWNOTzFQTjQ5K2FON3oxK1NP?=
 =?utf-8?B?ZkZYeWgrcmpLYXVUMnB1eDAwaTlkeFRxM1BkWXlod2liTlZHUkI5ZFJNT09k?=
 =?utf-8?B?NDRIelJuMkNEem9ReG91a1pRN0RBTmVvSVNVWmh5ZFV6NGt5VU9Dc1E2dWVS?=
 =?utf-8?B?MFNMa093T2NwekhjalRVSDVzdUhaRWxVQUxoZGpaMEFNUDU2QTJJWTluY1Zz?=
 =?utf-8?B?VGZKbjBHNk1qZlpNSTBTSGo1QjlmMkpLZnFTdEM0ZFo5djlIQXRNbDRGcVl4?=
 =?utf-8?B?YWJVNUVQMTJzdVdlajYrV2Q4U3lrTTVqM2pwVW5GemlMK2RnaUdRREJiVFUz?=
 =?utf-8?B?UVlBd2VsdjVabnFvOGk0SEpuTmlsZ2FkS09YZ0thMzNOVFJCZHQ5NGNTR1JU?=
 =?utf-8?B?MFlCbVR4bllnTEwzV1RicXlxL0dQSkR3UHFTWGhHZlMyeDYvdDR4Y0NkbzRu?=
 =?utf-8?B?L1F0RVBJODNrOHJtdWxmY3JJQ1BWZkRxdld0WHV3YWI0NHVNcnNhSW1SRCtY?=
 =?utf-8?B?bzd5dkIxVFYzbEduaDdHSjM3LzZzc09aUzdrc2ptMklhN2I4OWc4bXlpQUth?=
 =?utf-8?B?WmxWZThiSU9NeW1ydTlrQkpkT0dKbXRXTlBHUnRuVUJXb1dQbnB5NzZCSUFK?=
 =?utf-8?B?aTNqbzBLbTBsQUNSR05RcFdwTzVWcmRmUldUQjl1QXdHSis3MjZvR3BTT3FU?=
 =?utf-8?B?YUdMeXBIcTVGTVRVbEMzUUtyVzBsZ3VwbzlYR2poUTFWN24yZUxrS1pTb2sv?=
 =?utf-8?B?NnZPM1ZRWnErMUtXOGE0clVUS2hhWTI1em0zU3ZVenpTclp4M294Y1BZeWQ4?=
 =?utf-8?B?NGlDSWZraU1BNDRHVVI0QkNoV0ordnNjVTNSRlgvZm5OTDVVbTZxOGdUamww?=
 =?utf-8?B?b3VEUG9hc0xoRXpEY1NCV2M3YUNxa2F4MmlLMFBJLzVIVEhCNFRkMjRQZlBi?=
 =?utf-8?B?bXlHOHhRRktDYThPZkg2WERlQjdDaWkyQ3loWnh0WllqWTU1Sk9pUGhZeUNp?=
 =?utf-8?B?akRHTFZKdTBMSVNqbGlkN2pyTGVtNW1LTlBXb2I1MFZ6dmtnNHlTOXFQVGdS?=
 =?utf-8?B?RFB1bHFqNWlFZFJIdURJNkVJS1lXNHlsWmlYVmlabGlYYjh2eStSTHA0QzJC?=
 =?utf-8?B?VHV1ZFRIaDNlVVgyMGRNcFRSUDNRS1pWQXNHYTBQcHNUTXdkcHB5c0Jqdkk5?=
 =?utf-8?B?eVZLK1oybE5CTllYSWxSeU9wTk1heDN6blZNaUQ2YUhYcHo5eVhSNTBzOVFv?=
 =?utf-8?B?NTM2cVlZY21XSnRoQ1JRVmd5TnozS0xiQll1RkJPK3gza0xqT2o3UXN2akRC?=
 =?utf-8?B?N1FuWS9OeVdscEVMbndlem9CNGh3MSsyeHhvVklQejBIcU9yNWJITDRIMm85?=
 =?utf-8?B?cHUzMzR6OWc5YnBFczA5UHFGZ1FQckhjZDJmOEx1dFpBRDRvYWFlaGN2VFZJ?=
 =?utf-8?B?UWVaaEVERXBoZjg0TitZallZVzJtUW5TQlAwdmo1WGNCbnh2Zm5aWUNaWmI5?=
 =?utf-8?B?Z21oVGhrVlJyczJqTW1nWE0wVElRV05Jc0MvR2lqZWtqbjZ3UXJCeEtNVS9X?=
 =?utf-8?B?bnhPeDduQnBSZS9NYUVRbmlIb20xZnFIK3Q1V0Q2TE9SYTAvbE9XU3NxMGFI?=
 =?utf-8?B?QUo2MUg3WExTNFB4L3BVcndYT1dTMW51U25UZDBwWngxdnlmMm5sT3NqOExU?=
 =?utf-8?B?aEx1emxlYUNkNzdvU3hhN0JCai81ZWZQZ2Znemp2ckRXRFhvVTZ2TFl1c2dH?=
 =?utf-8?B?aGpTZjRlRUlmMjYzRWJOZGozbTFMeWgyUWxqZnJKZjFhZUlaTW5ZZWlWZTBZ?=
 =?utf-8?B?MEFDNmlzNnBjbHExZXNlM09uWmZDbm9PYndHWDgwZmp0aDhDem1yU1BBY25E?=
 =?utf-8?B?cEcvTmxxZktZc1dlR09YQjdOaUE0cVdveFc0MlcxZTB6UjM4WW5lbEhnWm1D?=
 =?utf-8?B?Nm5zR2pXS0VEL01CYndFRzNtNzRsUVRldlJsQzA1emNEeXdoWExJNXFRZDcy?=
 =?utf-8?B?aVhmTVlvMTRMaTY5WVhKM1c1R0hUb2JiOEFFWm5YNENVUkNsQmxMVzVQWm1I?=
 =?utf-8?B?SjlXQUJPYURGblRYWFhJTzFRV2JXUXhCNGpGb0xxalVFWDY4SXFDTHVsb1Ba?=
 =?utf-8?B?dW15UTJnMndsZkxyZzUxNlZOYmMzSWFMemh2Q0I5ZEt3cUs3OFRFZz09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 541c4b54-10d0-466d-3f52-08df56d97b55
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 16:20:18.8234
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JZaMubkGEFOUeXHXihvAtPS+5gS9TrChWCSh9BmRNJ5fWplP5beRt6sDaXYCWtvQxjMIje3by72KBKmlaP15eK2AaxZ242H9wDfBUY3j9Dk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6598
X-purgate-ID: tlsNG-d62444/1796919623-BD4EF5FD-839BE7A5/0/0
X-purgate-type: clean
X-purgate-size: 546
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 2:20 pm, Jan Beulich wrote:
> We would have noticed this far earlier if only predicates.c:legacy[]'s
> entry had indicated to also test the register form. Adjust its neighbour
> (MOVSXD) as well.
>
> Fixes: e28d13eeb65c ("x86emul: address x86_insn_is_mem_{access,write}() omissions")
> Fixes: 3351acaee706 ("x86emul: also test decoding and mem access / write logic")
> Reported-by: Roger Pau Monné <roger.pau@amd.com>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Acked-by: Andrew Cooper <andrew.cooper3@citrix.com>

