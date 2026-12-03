Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED87E606A32C
	for <xen-devel@archiver.kernel.org>; Thu,  3 Dec 2026 21:59:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=mtcZhRbG
Received: from list by lists.xenproject.org with outflank-mailman.1513269.1704943 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEq6-000851-Lt; Thu, 03 Dec 2026 21:59:42 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1513269.1704943; Thu, 03 Dec 2026 21:59:42 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZEq6-00084u-Hi; Thu, 03 Dec 2026 21:59:42 +0000
Received: by outflank-mailman (input) for mailman id 1513269;
 Thu, 03 Dec 2026 21:59:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrew.cooper@citrix.com>) id 1xZEq4-00084o-Kq
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 21:59:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZEq4-0038Iq-1f
 for xen-devel@lists.xenproject.org; Thu, 03 Dec 2026 22:59:40 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e5f9-2eae-0a2a0a5409dd-0a2a450ce760-38
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:59:39 +0100
Received: from [52.101.85.59]
 (helo=BYAPR05CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrew.cooper@citrix.com>)
 id 6b11e64a-f479-0a2a450c0019-3465553bbbeb-3
 for <xen-devel@lists.xenproject.org>; Thu, 03 Dec 2026 22:59:39 +0100
Received: from CH8PR03MB8275.namprd03.prod.outlook.com (2603:10b6:610:2b9::7)
 by SJ0PR03MB6876.namprd03.prod.outlook.com (2603:10b6:a03:43b::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Thu, 3 Dec 2026
 21:59:36 +0000
Received: from CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37]) by CH8PR03MB8275.namprd03.prod.outlook.com
 ([fe80::a70d:dc32:bba8:ce37%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:59:36 +0000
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
 b=Pa5pQ6/U3zmSbqxlZ//vtu3M0YiE+eb664zFNER/cnTGP0Jq+rPUHBXG7rl735dq1FJdbesRcSvXSmFhFi3Bl4PuAzPur5MRneF2b81mev1Q9JlUbXUc1CoUYBhLbvF2sOUwxWpUW9tdnWweZ6/g0r6GRSHHkl08Z13h4xmXEotxS/vzDwEw5ZgzubAFNl+aM9wDVibBze7P7C//HBkGe4aQVhjK4H9eY6Q1H0YwuT6gGq4sS4sANvx9lYgy0SNOlMnH7FDln1eC5bTW77RbUq7setUY0+LXRnd3CYzdehdkrYbULzvern5VbgHr5irB82zEQlTfyjP9BeJjyDg5Ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bVR5PaI/O3we9Hf7wv6CZEZmjU+GsAC1Y8Gx3Rrmbbo=;
 b=H2zYAWQnCR6yY/cibrlVdNXiIDi0u/9x+Xd+scfcA+LrAJSIGvEqU4nwfREjmUt+93TXrhsOGJzFCeqwctIWz8Mb/4axr3LqZisp4O/OlCjwPaLxh/PuG1MPOrgtc3kk5H+aFVunvZUDsj5W3gnCw6wXeYbOKt7Bky3EMZlxsqg0pz3WWLM/+H64c914FjMZXpUizno3U/ARDOxsmqw5iWIYMUhpMB0OSdCSCXVnlbptK+N7/3hklwGdb2ILxhHVj0XtA8d0079roU57xnyqEArsmM43wrthfQ0ShCJ/mmMOG/FieTbKJSmcQE9+gelvgwyetWcOx5X39mhOGXRcmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bVR5PaI/O3we9Hf7wv6CZEZmjU+GsAC1Y8Gx3Rrmbbo=;
 b=mtcZhRbGwXffRjmEwa2/WkbM5PXB3g79e/HMHiESNWsu0kKq44r3/nxpJok8Q4nrGJAqMUnuFucJ4LxgZdbICJcUcIcKhZTFgJ29ix9P8nmiCR/FY4IwKwriaWUPCrxDwROhic/+rp/3LmO53lKZrI+vMyESboP3lacxDg1/+14=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Message-ID: <5cadfa6c-f1b4-414f-a63d-abdf5a2b693b@citrix.com>
Date: Thu, 3 Dec 2026 21:59:32 +0000
User-Agent: Mozilla Thunderbird
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Alejandro Vallejo <alejandro.vallejo@cloud.com>,
 Jan Beulich <jbeulich@suse.com>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?=
 <roger@xenproject.org>, Teddy Astie <teddy.astie@vates.tech>
Subject: Re: [PATCH v8 15/65] x86/mpx: Map/unmap xsave area in read_bndcfgu()
To: George Dunlap <gwd@xenproject.org>, xen-devel@lists.xenproject.org
References: <20261201-asi-hvm-v8-0-ccdab7ae3032@xenproject.org>
 <20261201-asi-hvm-v8-15-ccdab7ae3032@xenproject.org>
Content-Language: en-GB
From: Andrew Cooper <andrew.cooper3@citrix.com>
Autocrypt: addr=andrew.cooper3@citrix.com; keydata=
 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
 6+ahAA==
In-Reply-To: <20261201-asi-hvm-v8-15-ccdab7ae3032@xenproject.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA7P264CA0014.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:2d3::20) To CH8PR03MB8275.namprd03.prod.outlook.com
 (2603:10b6:610:2b9::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH8PR03MB8275:EE_|SJ0PR03MB6876:EE_
X-MS-Office365-Filtering-Correlation-Id: c4188fe9-977e-4aaa-4760-08df5188b86e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|6133799003|22082099003|18002099003|4143699003|10067099003|11063799006|261022075727099003|261021121427099003|261102123227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	eSlt6U7iBBPiSRt9yOo378pxh+BXOa6wZdiKMl9AaAiBaFrT4tnH65SIYFrXRYvoka5CNxpOhLvfqWJ87/lPFcZ7Lj1jkvztBQnp9dWVdCtGJNYwrvDfuTWCU+dJeFwoKvCPq23pskc7tCUuCclW2wgi5sHH9yc11G13HbpNeTjg2v5WaG0e5fWLZZk6QmpojS7xvKnVGRqZUrf0mVL7VDFGAUhGxyxGw1JwlhzIi+Q5m0Ej/CojbnHLxk7zvPPqpMh8oIcyc3MaSPYzpkv4yKxjmlDz0o8msNNl3jkZTvnWfRYbYDoVC6/askv+2W2bHoC4AwYDRrqudeU+FXwayzbgcLMGSjGOvyDBecT4j5nCCXORzBbwdSIdm2g61GA38TjAT2gmQdgTPfZXsNj08+NmBioVzJ47eC1/7o3B1VZcmI4A30Myaj2wR6fABLOWcsXdVzfbi2EG0z9hQWRxkH89iIdHcCEnbeFM/NaBeZaZC7LLWy9jofI2/fhvoxAdumZPZN8OTxmW8MEgPiy27miJrP/W3CYmc2UepWSpRotDw+J1L+MQUKZtpquj6/2upURrWWiaKSvQ3X6PKpnVCzC9kR7xbCmul2msyZjEu7CHykb9EZZirFIpHps8MPEW/og9E3wCOgu0Fa5HFwEW3EQsIEsP55hzJi/sAgrsp20=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CH8PR03MB8275.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(22082099003)(18002099003)(4143699003)(10067099003)(11063799006)(261022075727099003)(261021121427099003)(261102123227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?eGZxR0oxQXo1YmlXbnp2YVdDa1REWjB5Um0xTWprbnpJQzdVcHh0Zk9jbFEz?=
 =?utf-8?B?VFNSQ2E4VE9ZQ01nSDE5alZ4L2prenJ0K3B6UlJYL29qMU5qNkxpZjJGbUNE?=
 =?utf-8?B?L2lzejZpMnNBdWJUVjkrdHFTLzVmWHU1ZElVVytKeEdKRHBiQVhvYmIzSnVS?=
 =?utf-8?B?b29jYnRwSVlkRE1jQkFGb1BBdW81TytRdkp6RTB1TlNWL2o1Zy9WaXBNQTdx?=
 =?utf-8?B?d3hwb0tVZkNDVy9FTmZOYUllMzM1ajR6MVdxSXJReFBFeldjMDNTT0Q3UkZt?=
 =?utf-8?B?aXVGN1JKRmp3ZVV1MFlPY28yTlRZbHF5VzAwTGhMMFI1TjlQOXhGZjYzNnAx?=
 =?utf-8?B?N1FNY0V2Mmk4YTE2TlZnQ3pEVFNaVHlPMEIyRFVjNWJmUXEvVzdWTWlZWS9R?=
 =?utf-8?B?dlZWL3Y5MHp4QXNIRlFkQmV0U2dRcThDRkliekZsQnRvR1kwYWIrK0lMSHd0?=
 =?utf-8?B?eDVIeE9xYy80djdNVFNhRSszelc1MFptZTVXdU1WQzNuZ241ZmJQbytPdFFD?=
 =?utf-8?B?YjVoYUZIVVpxTlYwSHpLbmYwNGNibkx3ejB0Um1YcEwwOXhMcFV4Y0NyMFJT?=
 =?utf-8?B?bnVvMUJNQVN6VFlVb2taeTZqRlQ0ZEZSd0RUZGIrZUNyRm9oWU9WY2NLU0RI?=
 =?utf-8?B?VklFM1hRT0V1SWR6WS8wdnJQN1IzaHc5dk1VSTgwTUF3aWNUZG1QdUhNRmU1?=
 =?utf-8?B?WHBqdWRyd2YyZXpLVGtXbmZxTlk2QkVJOEJEUDIzTXhoc2p2VGVwQUFqb3Fr?=
 =?utf-8?B?Z3RwSEVIS0FMTVNLTnh6KzdXZmdYdys0YUExWGVDNFdZamY4VklnWWVPNWg4?=
 =?utf-8?B?bExhV3VxakNjWjIxa2Q0WXNCR29sbFNISENxa3ppdlFjenRocTBPZkUvcUwv?=
 =?utf-8?B?TXBCMk9iTG1PczUyRE5XR21uOTR1Z3ArRjhGZ1g4ZlRDSmx5eHF2d3JCQXdr?=
 =?utf-8?B?aW1sM28zZjhDM2R0Znh6NU54ZnFQNzBkQTdNZUFJcjVoUllJY0dib1dyOU9r?=
 =?utf-8?B?Z0tySEU0azNoSng0UlNEeERJd2xFUFB6TGtLcFdpMkpnUFpnOE1CemhDeW5D?=
 =?utf-8?B?QWdwQlVYSGV2WUF1Z3E1eVYwU0gvKzhJc3lNZ0VHa21yTXJ6bDllKzVRdThY?=
 =?utf-8?B?cWJiNXM0RTZFS1J0UWdBMm1mWGhPalJESmo0ODNEOGowVi9mS3dudU9VZGgz?=
 =?utf-8?B?OVp3TFpxZWlVb3JuU0ZlenArbG5mV243MGtOcGQwbjM1aHZRNkZIVEZHQ3Zw?=
 =?utf-8?B?UlVkcmZhSDV4S29KSWlXZTlyTVg3ZlN1MmMvNlZYOC92QjNmeVdGdFRXOGRW?=
 =?utf-8?B?Q1RsZWhLRHpxS21iSnN0UkV0d21SSC9TM3hpZFRXa3UzTXd1T1JsSktVa3VO?=
 =?utf-8?B?TUlXUVZwaCtTWnR1anpSd1Z3NVBURWNWQmNYeCs4U1N0dHQybU13SHRUNEIr?=
 =?utf-8?B?RENkQUoxaCtueVEySjFCbGZOUEhqZ0hsem9wWGRZWFpEK2FaZTkzWXIyOFJx?=
 =?utf-8?B?cDNvMEk5L29BSm0rdzYxcVRNMXVlcTJJem42SGoyV0E2WXVYWTlQb3NoNUVQ?=
 =?utf-8?B?eHZBbElCMGpPSmFjU3VhOStLNE54U0lQTExGMmQ1bXdLc1dRQ2RRNWpsTGtI?=
 =?utf-8?B?UG41TWoyWUYxNERTaXNxeWNGK3MreERhR2RtbFJVblMxRWFaeThEclhic1M2?=
 =?utf-8?B?YU9ocCtPN0pVM3JuVnVTUnBqYW52L0ROVVpOQ3BtcEx2VlJQclJlMkYxT1JP?=
 =?utf-8?B?b0lOMkczWHVXUXplc1F1SUNGK3VyU3RwcTBXdWhmVzRtUlFPSUE4UHcwMmJM?=
 =?utf-8?B?OUxYSW1sNDJ5alp1RWp6M2gzSkhIN3NKOHdWOHZEeUlmUVJPRlFDRUxwakV6?=
 =?utf-8?B?dHdjZkRBWSs0Q0VEOTJDSmZ0U2c1aXR3cVZ4S0FRRFJ5eHZsTmVnOWlVckc5?=
 =?utf-8?B?YjZ1ZUIrMG9UVC95TDZwdDlnL1FJY3FBQ01mTHdFTkwvYzAyRUwwWmxxcXBz?=
 =?utf-8?B?WjVxNjdiaWRnd0ExcmVXY2NrODgzQjBIcXZ3ajdkdFFhTGhPV2dSTGNHR09z?=
 =?utf-8?B?V3NWZmNnYWxoY0h6YUtXeSt3NWhxNkdyV3pyaXVzeUZkNllBeXhnbTZzOXpQ?=
 =?utf-8?B?VUJ1UU5yZ29aVk03ZDZUR2w3T1RSSHBFT3o0UGVsREhTZ3pma1NWQ2FKV1Fw?=
 =?utf-8?B?L0Y0QWdwOTlrMlVoeUt3aG1rZnozMUhOY0lpb2QwMWI1cjFQQk14eTA3V0Jo?=
 =?utf-8?B?ajljSjJ3VmgzcTRkbW9Sa0kyY3FGK3ExUDNJeUJjOTdDUE1tc2V4OWNxSmQz?=
 =?utf-8?B?ZUJIU2lOOUlvU3ZaVVRabTFubFFiK2hPZ2ZzcWQ3Y2hYTFhnYW1pTmhSTTJs?=
 =?utf-8?Q?TholkJED2dk74yAw=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4188fe9-977e-4aaa-4760-08df5188b86e
X-MS-Exchange-CrossTenant-AuthSource: CH8PR03MB8275.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:59:36.2414
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1DoFOZys7D+y819fih/8/Kxg05Vdeb39vf4C4ZUh7l8eZbUcWJo3OyARA7ltuDUVAMQsv05c3JjgBumVIvIae5bkiH2+k2IxSqZn2mC5Vzk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR03MB6876
X-purgate-ID: tlsNG-d25034/1796335179-020C1A5B-724B7698/0/0
X-purgate-type: clean
X-purgate-size: 791
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02/12/2026 11:17 am, George Dunlap wrote:
> From: Alejandro Vallejo <alejandro.vallejo@cloud.com>
>
> The BNDCSR read executes XSAVE into the local idle vCPU's save area as
> scratch space and pulls BNDCFGU out of the result.  Fetch that buffer
> through the VCPU_MAP_XSAVE_AREA() seam rather than a raw dereference,
> so the function is indifferent to where vCPU save areas live.  This
> was the last raw access to another vCPU's save-area pointer outside
> the seam.
>
> No functional change.
>
> Signed-off-by: Alejandro Vallejo <alejandro.vallejo@cloud.com>
> Assisted-by: Claude Code:claude-fable-5
> Signed-off-by: George Dunlap <gwd@xenproject.org>

As discussed, I've merged 219ace1a6002 "x86: Fully remove MPX support",
so this patch can be dropped.

~Andrew

