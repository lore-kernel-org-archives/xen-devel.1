Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B11606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sas5U4bP
Received: from list by lists.xenproject.org with outflank-mailman.1543803.1719068 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb1O-0001JX-IP; Mon, 21 Dec 2026 10:53:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543803.1719068; Mon, 21 Dec 2026 10:53:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfb1O-0001JQ-FF; Mon, 21 Dec 2026 10:53:38 +0000
Received: by outflank-mailman (input) for mailman id 1543803;
 Mon, 21 Dec 2026 10:53:37 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfb1N-0001JK-3N
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:53:37 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfb1M-008XvM-6a
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:53:36 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b29052c-bab6-0a2a0a5309dd-0a2a4501d0f8-16
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:53:35 +0100
Received: from [40.93.194.63]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b29052e-5bcc-0a2a45010019-285dc23f8462-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:53:35 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LY0PR12MB331121.namprd12.prod.outlook.com
 (2603:10b6:404:226::23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 10:53:32 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:53:31 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mIJ6iCJr/9XNey8JNKxF9z4NeidBsfddcv+SMGK6hovKUSwhMQBqfdiAWOqhBlkz3i10vozWtXFf+5VYAfINUeinT5qFh3MC9MNngJ8Z/T40PwD6PXHKuyU92ETuLpl6r8u/Q3yJcHdsu++h2XCa/qMuUBliHVdMgdVffnlNwFlx0M3bSfkARKsJ9lDBGoEpIY8Z3aBqTfZNdSI8PPnJKqnZEKf2TxSbKjUbQS/s+rLIggm24xnbsX8f/Bi6WvGC83YIz/8gUXQ5YpKO9Bm/1yqAHiUVk4NbE/ERBArzSDgchg3HK6MRxVYTi1xH+NYdm+ZfWynVmWP9UI3WqKtTFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sIazRcQk1kGPsIuBtBRLXZqn9Y3738w3yTbUEg7B0v8=;
 b=MulKzgCYIk42rRv6WnZ/nTayXoc7tKzfLuq6uhj+Gvxhp8CQjc+o7oR4D+A1nTq3UU0hTb7zI2mXdcbfJ8+ELl9b7+hqI4/as5mmW2y1lZk/n0gWqmo2Vh8EcGe2Q3lt6drezukZ2cyU670g4HUyBYmFQCkxoDxOnegD1UXFcp6Gt3qtD/N5QnmGhuiWdkjwMkMHQ1Nl2kNfsi+YXChbe1bcZ5xijr0D29GGVMn887IsEW5bnQmO4XfcSunn5Mu4OCoqtoaXFHhHbYbt4IV51Sh8HWoLQuWM4MIZ9mtUjjC3EMyp4zvDpOTxE+/J9p9BlDzd22rLfIaCZrqGE7JI4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sIazRcQk1kGPsIuBtBRLXZqn9Y3738w3yTbUEg7B0v8=;
 b=sas5U4bPkY+I1g7wmiUkRBT9y4xIuh1QwnlqesvePQoKiBx5EEuYRdj/Wakn7polGD21BPZV4nPzSosDehoTuDsFRWSL86BozEK+FfB1mQhyBxwhbs2kamavZRf1NqjsBC7dCHf7XzYFQKK1vhqgtAz02FmqUadCD5j0fCTuM1c=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Mon, 21 Dec 2026 11:53:28 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>
Subject: Re: [PATCH v3 2/3] xen/rcu: simplify RCU implementation
Message-ID: <aykFKFcehEmlkPT9@Mac.lan>
References: <cover.1797620983.git.roger.pau@amd.com>
 <eb546bd34cbcb4aec2c0a333ae181ff330e2f58f.1797620983.git.roger.pau@amd.com>
 <80148889-fddc-a87e-a363-571f50921108@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <80148889-fddc-a87e-a363-571f50921108@kernel.org>
X-ClientProxiedBy: CPH0EPF000005F3.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::62c) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LY0PR12MB331121:EE_
X-MS-Office365-Filtering-Correlation-Id: eb0a48f2-07a9-4de5-42a9-08df5f50a726
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261026140227099003|10067099003|261022105027099003|261022113327099003|261022075727099003|261021133027099003|261021121427099003|261021123027099003|261009223027099003|261021130227099003|261021135927099003|261022115727099003|261028144727099003|261026121527099003|261026130827099003|261102123227099003|261026135527099003|6133799003|56012099006|5023799004|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	Z/gXNCyZ8T9lCNbIlJIvxpgogevJD99cjH1/TpQ+GK/1jHcn/do5y1a9FlQr37rRLrgn2uDZ/G4xo5fuL7NJ3FkfGmxSEbpJ/y7lVPhZWJKgWo8AKGaZOVNCn06DPbg1qT6vDseoaWQW8dGFAtYtlI5Usa/aqLEbSY7cFiP0n5gRqzCfqwrAB/test3Vn+B03aZxcgjkHI8YuQPnO8q6n5QlFlNZcTVZ3hKqWyXkNHaQ1QOxq86YSy7q50/0kTdqmzNvckgOpbeVyTsILWVE5oND6j5RKn5X+YnAbexBAvDL0xkx1737OU9qEKeYZR1C0gCaKhAuKkPPrNV2IjBrveLbqiu29R0NmHBxppqKOEXcZXXh0ef3mdZLYb+6j9j6X3RwDGMC1DvG0OYhjBy5om+QuaLawxSN5e/RHdUsY7LXGdaoh46nGp1m6lO9PLNu4WZh7ynbqPK1q04qmZCP6PX5Wtw3XUjApOqKRBJWHIVVqOUvswogsEmHdW08caHqnVa1GzWnNwi3O7eOCnkbRVUonLnNFYL1SILpC9dWgamKlnENCOs9xnn2ZtxsQ44dfyDDq8VRcPWT0xcjoaxu3qe0lcgkvCprVISjJCFwEqwZSsvuxkxUmIRvkUJ5MszgoZVy20NRld22N8P6LiZoWD+UzhuT/pjfIbqXdQPXKFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261026140227099003)(10067099003)(261022105027099003)(261022113327099003)(261022075727099003)(261021133027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261021130227099003)(261021135927099003)(261022115727099003)(261028144727099003)(261026121527099003)(261026130827099003)(261102123227099003)(261026135527099003)(6133799003)(56012099006)(5023799004)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVVJc29LSnp1aUJIR3R5WGZnUnF6U0o2M1hoYjhIQzVkeVFyZEZ0b1B4QU5D?=
 =?utf-8?B?OHVTT3VlU0NUTEs4RHFLZ0RwZk5NeHNDQVNhVDNaSGVqSy84OVk1MFR2VGNr?=
 =?utf-8?B?b0hhbkM5R3dwZ095MiswTWp3b0VMQVNOQk5zK3B1ODN3YVZIWm5jOEdvVURS?=
 =?utf-8?B?R0lqOHhGaWp2YitiSDAybFc0WVpKdWlWUTN4cWxnOWhyL3NkN3NlU21lVWlj?=
 =?utf-8?B?dTQzN1BsYWlJVXR5TGx5dGZQUE5KaXloZTNhQ0Rqc0JKUXVvOHRxWjVCVUxo?=
 =?utf-8?B?dEZrS08yUkhuQTEva080bXBmRVJmWURsbXRzWmNjcTVMeUpqZEdrcmFCQjN6?=
 =?utf-8?B?SjRZYmdTYVJhOXphSFNPVnJQaStiUnJ2ejZsbzk2VmZOMzlNZlZUZjhIOHlZ?=
 =?utf-8?B?aTVnWlZYeEZ5NkNoc1F0ZG9OclJxckp5NndLR0d5TjdoMld5Z3pkbEh1N3Q3?=
 =?utf-8?B?dmNEakNVQ0NraC8xdWRTSzhUWmxWbTNsZnZrS2ZOV0trYUgrQmZtdm9iQmFo?=
 =?utf-8?B?MEpQUmZXcktVWFhpUVl2VS9nVXpOWkg0RUZvUXVvbU1XZkFVVXBzWGp4SjRM?=
 =?utf-8?B?cFp4VFlpWWdaNnNUUysvYlhHWDBDWHJEVXJ6RHBqNFVOMkFBUDU2VzBzcUxn?=
 =?utf-8?B?ZjNHSVoydjk4RDBhQXN2MVI5NXM3UGN4eWxJb1h2dG9MSkVFczEwcW55cGt0?=
 =?utf-8?B?Q3FGWHhrUzZ4ZENWZlVJcU43S1VITmRFNnNySnlOSFBaWUNrYmZ6U2lsN0Np?=
 =?utf-8?B?d25jcllJZTZCZWZKbkVFTHB0UFA4S2lPZFNqeExia3lwWlNBNGFWUFZBUFhK?=
 =?utf-8?B?TG8wc1Fld0xGWFlpY2drYXFiWHkwVHVlbkNwQ2VMNlFWRmRpMXRaUmxwZUpu?=
 =?utf-8?B?dXhHWXZoTXE4RHpnS1IxTUpmUHNTZWpTdVhTbVBZOTRoSWtibDJBcDRWRHFm?=
 =?utf-8?B?SWFWb0lWK2VuQTdIWUhxalp4UWMybG94NFg1ZmpXM3Z6NU01dVhQMzBBbW5D?=
 =?utf-8?B?YnAvSDdyRjlhR0lpcEtNTitwYUkrOUFzd1RQVE5YUHdTUUdzSmU5cUZuSzhx?=
 =?utf-8?B?VU51cmdMUVNFTTdZdnlPWkFpMlRjTjR1Uk5Qa2JYWjdibkFZL3hqVk5KNDcv?=
 =?utf-8?B?eEpBeFVSSEdQb1JjN3VLZnludkpha1ByQTNwbjhCYURwQ2lydGlWdjZlQzBz?=
 =?utf-8?B?YU05R3pKS2ZjbmEwUjg2SHFWYStJRzVwd1lpQ3NXc2E0M1pYMllMSkxPTjVh?=
 =?utf-8?B?MVdhZ3p0YnRLWTRMRmRGazNZUnZ2MG1NT2ZDUTZ2SWpVa0VaUjBzZnRFMmJV?=
 =?utf-8?B?UkR4cGxYOWcvMUxiYVZBam9zYVZiY0ZMS2tPdjRnc2lCTC9JMHYwOC8rR2c4?=
 =?utf-8?B?MjNHZjRTSlp5VGFHdG5zRnZsUTBXWVd4ZTNWQlkxMkdCcFQ1NzV5djNjVXo3?=
 =?utf-8?B?Q0ZMYUZLUUZCQkVhSnpHSWY3d2QvRFdaZ2ZPWUpJSEJGNHZvemNIaHFTM25k?=
 =?utf-8?B?R3lXMW52ZmpGYlhYdjVRM1h1TkcyTDkwL0JTdHJKaHFUUzU4ZHBTR1QwRjIy?=
 =?utf-8?B?Yk5GV3VjUWIyTDRnZGtQQlNWZnhsQWI2T1o1SVVESlUyNTROMVk1OFJoM044?=
 =?utf-8?B?czVHQ2krY01BS2JRU0JjckxSekJJWi9uTmtMWVc2eEs5aXRDRWh2NHYxbUh5?=
 =?utf-8?B?cVhkUDFrZFNJNFBUS0U5OFZMWE12ZFpGSGdUWFF5ME9tK1lhUXB2YndpcnJk?=
 =?utf-8?B?anlyY2NIV3dFNzlXTGlLTDlheXpNZkdKVFNCQm9vUWxzcHJZU2paRFJBN1Jv?=
 =?utf-8?B?aWhwZlhHamJpU253UFRtaEFoZUx4SmRLNU1FM0xta1NncjV6Y0Vqak5vZTY0?=
 =?utf-8?B?Vk15eG9Uajc0L2JEdXZ6MFo4UThxM2FkMlZOMThNdzNNN1R4ZjZLdmNUejlC?=
 =?utf-8?B?anRzRlg0RStNdHNVZ2pjT1QzOGU3NEsvTlRuV2VBTFY3c05kNFgyRzVHZW1a?=
 =?utf-8?B?Q2RXZksxM2xQQzJ1RS8rQTRrMFc4ei81QUhJanc0YWlobG1McDR0ZGlQUEZP?=
 =?utf-8?B?cng4QkRld0Z3Vm1Sc2pWWU9saDZob0dLM0Z1SFIxVHlQb2lUcnNEZDhQaVhL?=
 =?utf-8?B?WS95YnNqVEVOcnhROFRpT2hMVk5PT1FzYUdST3lzbmhKNmNMV01VVmlrNEps?=
 =?utf-8?B?QnFkY1NZTFZhcXFNT29JajBzR1I0V2hxVUlkTlgyT1dVWTBkV2tFWkdTVmJr?=
 =?utf-8?B?WHVreTdsNThjWkVWSkptQ2FhY0pncGpES3YydkxEV25PV1piRG1rMmRxSDRu?=
 =?utf-8?Q?qi9D/8ciODQ4jRK5xz?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb0a48f2-07a9-4de5-42a9-08df5f50a726
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:53:31.8029
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W2sDp7o8746lYj2QWHyRr9Jy8nBaHyPQ7QK9rdpri63AYVK6XiwLTVQsv67qJ87aUY7pzPnv5nSO7KUtPg4jvQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR12MB331121
X-purgate-ID: tlsNG-d62444/1797850415-4FD495FD-3F212510/0/0
X-purgate-type: clean
X-purgate-size: 4144
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:38:05PM -0800, Stefano Stabellini wrote:
> On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> > The current implementation has two shortcomings for certain Xen usages:
> > 
> >  * When using the null scheduler it's possible for a CPU to never enter Xen
> >    context.  A CPU not entering Xen context can block other CPUs from
> >    executing RCU callbacks, as there will be no quiescent state observed if
> >    the CPU doesn't enter Xen context.
> > 
> >  * If a certain amount of callbacks are pending, RCU will try to force a
> >    quiescent state, by sending an IPI to remote CPUs.  This causes unwanted
> >    interference.
> > 
> > Keep track of the RCU epoch when a callback was added, and only execute it
> > once all CPUs are either outside of RCU critical regions, or any CPUs
> > inside of RCU critical regions have entered such past the epoch when the
> > callback was queued.  Knowing whether a CPU is inside a RCU critical region
> > is done based on the CPU rcu_lock_cnt value.
> > 
> > This removes the grace/quiescent period state tracking entirely: the
> > control block, the per-CPU quiescent bookkeeping, the batch lists and the
> > forced-quiescent-state IPI all go away.  As a result no RCU-driven IPIs are
> > sent to remote CPUs, and callback progress no longer depends on every CPU
> > passing through Xen context.
> > 
> > Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> 
> [...]
> 
> > @@ -492,52 +309,48 @@ static void cf_check rcu_process_callbacks(void)
> >      }
> >  }
> >  
> > -static int __rcu_pending(struct rcu_ctrlblk *rcp, struct rcu_data *rdp)
> > +bool rcu_pending(unsigned int cpu)
> >  {
> > -    /* This cpu has pending rcu entries and the grace period
> > -     * for them has completed.
> > -     */
> > -    if (rdp->curlist && !rcu_batch_before(rcp->completed, rdp->batch))
> > -        return 1;
> > +    struct rcu_data *rdp = &per_cpu(rcu_data, cpu);
> > +    const struct rcu_head *rcu =
> > +        list_first_entry_or_null(&rdp->pending, struct rcu_head, list);
> > +    unsigned int rcpu;
> >  
> > -    /* This cpu has no pending entries, but there are new entries */
> > -    if (!rdp->curlist && rdp->nxtlist)
> > -        return 1;
> > +    /* Modifying rcu_blocking per-CPU mask is only safe if done locally. */
> > +    ASSERT(smp_processor_id() == cpu);
> >  
> > -    /* This cpu has finished callbacks to invoke */
> > -    if (rdp->donelist)
> > -        return 1;
> > +    if ( !rcu )
> > +        return false;
> 
> This might deadlock rcu_barrier() with core scheduling. A CPU waiting in
> sched_wait_rendezvous_in() only leaves it when rcu_pending() is true.
> The old code returned true while a barrier was in progress; this returns
> false when the CPU has nothing queued, so it never runs
> rcu_barrier_action() and rcu_barrier() never returns. This should
> resolve the issue:
>         
>     if ( atomic_read(&cpu_count) && !rdp->barrier_active )
>         return true;

Thanks, that's some complex synchronization.  I've adjusted to avoid
deadlocks with the core scheduler.

> 
> > -    /* The rcu core waits for a quiescent state from the cpu */
> > -    if (rdp->quiescbatch != rcp->cur || rdp->qs_pending)
> > -        return 1;
> > +    for_each_cpu ( rcpu, &rdp->rcu_blocking )
> > +        if ( (int)(ACCESS_ONCE(per_cpu(rcu_lock_epoch, rcpu)) -
> > +                   rcu->epoch) > 0 ||
> > +             !ACCESS_ONCE(per_cpu(rcu_lock_cnt, rcpu)) )
> 
> A CPU stays in other CPUs' rcu_blocking after it goes offline, and its
> per-CPU area is freed via call_rcu(), which can now run almost at once.
> This then might end up reading freed memory. We should check
> !cpu_online(rcpu) first.

I don't think we have a path on x86 or Arm that actually frees the
per-CPU data ATM.  x86 has park_offline_cpus defined as true, and
on Arm the only path that offlines CPUs is system suspend, which
doesn't free the per-CPU areas.

I have adjusted however, as this is generic code and we could gain
uses that do free the areas.

Thanks, Roger.

