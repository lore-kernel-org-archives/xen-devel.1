Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19369606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=s/hk1k91
Received: from list by lists.xenproject.org with outflank-mailman.1530048.1712796 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6N7-0007oo-Cv; Mon, 14 Dec 2026 13:45:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1530048.1712796; Mon, 14 Dec 2026 13:45:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd6N7-0007oh-9R; Mon, 14 Dec 2026 13:45:45 +0000
Received: by outflank-mailman (input) for mailman id 1530048;
 Mon, 14 Dec 2026 13:45:43 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xd6N5-0007ob-Pw
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 13:45:43 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd6N4-0074kz-US
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 14:45:42 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ff2fa-8faa-0a2a0a5109dd-0a2a4504931e-40
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:45:42 +0100
Received: from [40.107.208.65]
 (helo=PH0PR06CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b1ff305-b57f-0a2a45040019-286bd0412f23-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 14:45:42 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by DS0PR03MB7226.namprd03.prod.outlook.com (2603:10b6:8:124::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 13:45:38 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:45:37 +0000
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
 b=tqkaDV4GptyY9XC11XiDvKZKzQEIN4Gr/LwwFAPfxHsaW8aFXadPHJQgDjkirVEnVgSXgyh/ILOZU5+o72Zf6ers6r7LCdiSoKQpWUVOqC+uvZ7uxO045B8JfKWY3rGtykN/qiLAaOhY13Vs745Yk+F9HpwAdyvblLu5eu732QEy3p0BM8/ZqpEEVwb9c+/WWXx3cn3pTKhAKrvTO5aL2EEvxZgD+O3ZuosVnAqq45C9V5iymNXAnDSsa9YclOICxonmxm8CPG6RLZSQD4LJNOmNPgIqvBYaq/jE6IEa0VfLD2a4Dp98BkboTBNSnw4tM8Mcb5FxWW+BWamJp0Qahg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RrY6iJFjY3lQ9Keh/mTh9mLBpN7Miq8oFNO9aPOUmOY=;
 b=ocD4p9pZOAC7w7qJa/7Z0vawraTkbtpPq9U4tb5DQm0+pfuEpuLIaQYYEL1sPwt/ycx9wo0Qb6aB4tDx4AZiXCz6k/wncUr30ruj4RbWE1oqZ29c9eATnwvGMsE6aL4pxlZvkSYcIQHzreImunt09bCLGgzg44sMqOzfeH2Y6SdU3K0pF9ghr9k68ZHeENxPEmak3lTosbjWqwuiZzWQnhI0dhh6uaX7hvWJxO8gLRcXuneve4NsCl3ZDpg5k9E3opWMNREjjPLRVc49/Jdq5Fj7h/9yQa4nXJ6gJIbMf9RWkiJ/gkIJo7Gub7EOj/xpOlSwnkkJvlQNJdA7bQbD5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RrY6iJFjY3lQ9Keh/mTh9mLBpN7Miq8oFNO9aPOUmOY=;
 b=s/hk1k912FlFZIUwIKLDQXrk3tDlWoHF4X91VoVP9eB7qRN9yk8e456/dt7WpcG+NFJ3B1yKzbcCARsgZiY+abFctCLvZC8GPSe1J5jzvMogpOhDWQw/ixgqoDbmxLVRYvQSH6BeG3q7Yxe0h6anhnCXFvg+X3cg0eLFgbRJ5Ng=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <51b1782d-b736-45be-b6d5-ae2b86605373@citrix.com>
Date: Mon, 14 Dec 2026 13:45:33 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger.pau@amd.com>
Subject: Re: [PATCH] x86emul: don't reject prefixed forms of 0F 18 /r
To: Jan Beulich <jbeulich@suse.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <c9c243a3-6dd0-4b2a-922c-9de8184394ac@suse.com>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <c9c243a3-6dd0-4b2a-922c-9de8184394ac@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P302CA0020.GBRP302.PROD.OUTLOOK.COM
 (2603:10a6:600:2c1::9) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|DS0PR03MB7226:EE_
X-MS-Office365-Filtering-Correlation-Id: f9770a86-dfbb-401e-6d9c-08df59e888c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021135927099003|261026121527099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	WnZq3FQl/QJNnWB1v+AGUxksA7S3pR981KPqMZOStjWp9un3qvSZn/tvxhuAcdKUP9aAdN69Y9WeHZCBYAuZjSJE4MR2CvZ1Lg+0TnpDTxSM8TPo91KcM8pMsyhuwu9G+x7I5n+1YR6cw1BTj6PbkqiBcZ4GCmrho5YZ6BDmImAHty+p3Pqqfm3/vv/b6zxcBYnRsyo7sTxbU7pSfezG+Tcgq9WSGjwEeAIRBH0nj+2DCo9Spw5NkhDdic37eCPq7ttBuExwkcZFKwBoTd+FsF7AyB1kirim5MQC7+PRWNlm35vrl3qTbM3l1/oSh+JAcAkXZsxFt/BM6KeRj4jJImXxLkcMMSBcx37s4mRwvjge0buNm/oxqUBa6h60tBxQv9z9sV6hcsw5nthf9ubFJ3h1PAEDR2HwUtw1lDvysyARtXdwXCMhldZgzlLJolkh171I43Gi+zMaRf5DcTmnMm8Ypxopi8TgxHqb9D2XjZdpQoV7zQBbWe014RArIIU3eN58gyACfUV+PXmva3qh1F0ksOJ9PmNuXUL5l0bRcucKGCI/nSCoDCDF/ZPAaDpBt9ve4Up9WYf8tUMBEpBwWNfk7hAIGxi7WohE98ChhTp6AqDkX13l6V2EfVntxn7lfxENPmY8/7EQkd8z1p1aepIKuAHoVIj1yEfpOO3Ao6U=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021135927099003)(261026121527099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T2k4S2QxcDRlbElsazdaYktOUXRuSXRqZlkrQzNLWko5cHJoN3FkUFU4SXFC?=
 =?utf-8?B?cFF1M1d1cGFzSlVzMENVV3Btb2JpNDJFd3ZLdmNPK0F1TklQeEU0bEM3aFF3?=
 =?utf-8?B?WWhnaUx3Q25jYmNOUGZ4RGtNTnM3QitnUWNDMmU1aFZ2aGx3cmdhY0txVTFa?=
 =?utf-8?B?WVZrTTJtYVBQUHdOaE9LczFPWmV6SWwwak1tRDB6dHVVMVZYWnZPR0pVVnlZ?=
 =?utf-8?B?YkZCYUtCOVE2VVIxTHAxQTQxQkZZMnpIbUYySTYyaEU3eGVQcnlLVTNHR1kr?=
 =?utf-8?B?UDJISCt4VjJyU29uNGVHR0Y1WStPaEFqMURrRERpZm10SmJPcWcybHZRaXZM?=
 =?utf-8?B?SE5wUnd3YnlIdjZwT2pGd2hhNmlpU2Z6T0ZlNDFBMzlPZzM0c3hUL3FOd1pU?=
 =?utf-8?B?N01EQ2FjRG9IaW1TUk5Gd1lEZTY2WEo5bFhQWWJWRGtJZnRUMmkwT0ZZTGFy?=
 =?utf-8?B?LzdwOUJHYm5NdGN4NGZJTTUwb0tZdEN1QlZoNzFqblRXQ2FCWWZPWWhjaHdz?=
 =?utf-8?B?Y3Fsc0d2NVJQZnFZZ3RIOVFaamZiKzBQNHp1SzVPWnMzVnhFd0RYcGxqdmpi?=
 =?utf-8?B?a2QzSnpaYm5OM3gyaFJOU293YjM1dHBwRy91cFYvTnhNM1MzalBrMWdyaFVC?=
 =?utf-8?B?UG03YkdaUy84NzZTZ3JGUk5QbVFnZlVmNmJVcUhXWmE2MXIrUDYzWmp5R25i?=
 =?utf-8?B?dVZIQlVIZkxJNkNoMEQ5RWJJWVkxd042R3hMSHhjVDcrQWRld2oxM0dVTnE2?=
 =?utf-8?B?NmcxT2hFVEtNMEJRbC8rTmZ1cWFrQXpubFRIUDlwM0xtK1BCQlNlQzJBQ1V2?=
 =?utf-8?B?bXVRNDVqWG9YWmNRYml3SWpaREN3TENhL1A0SDBPczVROUd1aXQrZ1hiek1l?=
 =?utf-8?B?cFA5NFBzcEptbUpacVhiV1d4RWVIWHpiN2dmMEVUeFNnMm1pbHdkUVIvcmhs?=
 =?utf-8?B?WVhRVmFvZjg0NnAyMVpmOHNhMWsyNjJVK3lHQys3dWhna0ZwMVAyYlQ5SXAz?=
 =?utf-8?B?UWpzRHFOS1daUTdUbFRCQ2d6NTBTRE5jY2NQWW1HUVQxam9ObUFsc0tPdnQ5?=
 =?utf-8?B?RmxzMWx2bVUyRS9IYWc2cjNGK2xEcExXZXMvTWtENnBsWmtsWkNRU1ZYUnR6?=
 =?utf-8?B?UFBFM1VwT1dVa3FHaEI0T2tpUzMwSWIzR1BoRjlweGFWV2JacUFHN2dBM2lz?=
 =?utf-8?B?cWVBZWZtWWF6cFdmb0lTMDZZQmx4d1NaNUVZVU5NaGcrTk94L1NrVW0zZ3pK?=
 =?utf-8?B?cG1aNmVsOHJ2VzhkMFMxUnpUeVRpZnpGMzk2cEhwbjBMYVZOMG5rNEdDaUZr?=
 =?utf-8?B?N0gzcFVTeWh4ek96VDArOU9ZWkt3cENTSXFDeGI0RlYxdTBCNXhCN0F0d2hQ?=
 =?utf-8?B?aE14T0dBL09HZEdCc3JENlpkMERvb0hteE82Snd6UFBuZFR6czdLWDN6dFhN?=
 =?utf-8?B?T05YQnJjT0lRU1RuVHlpMjd3VEZzcjB3R0prdGUveHZrZGpkeHNzNUloQzNl?=
 =?utf-8?B?b3ZtMHpJdDJmM1dFVmZES3lkVE9ndzNvalF0NFZldHh0T284a3RlcmsvOXdu?=
 =?utf-8?B?SEx4Mm9BYi9iMnBtK1VMNTRvR1Q3d2ZMTWlMUVBLS2NJWVZsYkNHMjlHdGZo?=
 =?utf-8?B?N3lnMkE3elhyS1dreCtkZEJGK1pMbzZhVTdTeXpka1lETEtSTi9nNVNjSU54?=
 =?utf-8?B?Y2VLZ3FKSkdOQ245bENZT0ZGVklqcm5wQnNEbTZpeTJBNG03M0tHeEJSeHpP?=
 =?utf-8?B?dUtKWi95RmRsNDN3YlUxbUlNMFM4dTdXWUUrYVRHQ0tGR3BXM0RWNUQ2d2ox?=
 =?utf-8?B?VHN5a2t1Zm5JNDJnclgxbVcvQlc0dDRjbE1QYXBKWTlaZkRDVnpVYkFBSkY1?=
 =?utf-8?B?Q2xTQloyQllMNTNHY25HM0xlZXdHVXpLNHRmSFVhVEFqZnVXWE8vOUF3WFM3?=
 =?utf-8?B?SFU3VWZuNi9WV2lJUFNBZ0N2R2JHbThPYUpWZXVrbjQ5U3RHMnZKNVVRUmNj?=
 =?utf-8?B?OUZPY1VwYlJPeDVsVjhod3UveE85R1pFUFc0eGR0ejBKS2dMc2ovbG4wMlZ0?=
 =?utf-8?B?dnhoTGNQNk85OVJhSFpvUTVMWHF3WWdsUHNEY0lNaTJMMFFnOUZDM0Z6ajBs?=
 =?utf-8?B?Mm5teUJIY3RRaHNyR3QvcnhWZ0RGRmZwSnk4aTJjMVgzd3hZVUVtRkZsRnVi?=
 =?utf-8?B?NFVUWFhLN0FnNGxDY1NtaWFDWEdJSzdJaFRBL2ZlZG9IeHE4VEFxZjJSTDcw?=
 =?utf-8?B?Mk4zT2dONThkNkd6RXJPZU1yUDZtNzdTZ0hRMFpTTmtKMHd2amZwVlQxVFli?=
 =?utf-8?B?c1BhZldaemdjL0RQcnFuUlhtNVdvbmUvQWtvQ0lyeVBnUzBXRUlHQT09?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f9770a86-dfbb-401e-6d9c-08df59e888c0
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:45:37.3156
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ROwB7eLhImCdOk1kwsf2iwXSJtpk0BHmY7DYUsNSKGt5j3hYm+7D5ghM2EzfmNLQ/gYkfBLnEQMCndOdUafvzCjCQjejC1x43KdF07Chjfw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR03MB7226
X-purgate-ID: tlsNG-ebf023/1797255942-C20D5B50-69517FA0/0/0
X-purgate-type: clean
X-purgate-size: 524
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14/12/2026 11:33 am, Jan Beulich wrote:
> PREFETCH and Grp16 are documented as ignoring 66, F3, and F2 prefixes.
> Hence including them in decode_twobyte()'s opcode ranges having these
> prefixes ORed into the canonical representation was an off-by-1 mistake.
>
> Fixes: ab082ffa87 ("x86emul: generate and make use of a canonical opcode representation")
> Reported-by: Teddy Astie <teddy.astie@vates.tech>
> Signed-off-by: Jan Beulich <jbeulich@suse.com>

Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>

