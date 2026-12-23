Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1780606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=U2NbTPRd
Received: from list by lists.xenproject.org with outflank-mailman.1546286.1721245 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHnm-00087f-8w; Wed, 23 Dec 2026 08:34:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546286.1721245; Wed, 23 Dec 2026 08:34:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgHnm-00087U-6J; Wed, 23 Dec 2026 08:34:26 +0000
Received: by outflank-mailman (input) for mailman id 1546286;
 Wed, 23 Dec 2026 08:34:24 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xgHnk-00087N-OB
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:34:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgHnj-005bqA-BG
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:34:23 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2b877f-8faa-0a2a0a5109dd-0a2a45079d20-42
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:34:22 +0100
Received: from [52.101.46.21]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b2b878d-b4ea-0a2a45070019-34652e153b5f-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:34:22 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS0PR12MB6533.namprd12.prod.outlook.com
 (2603:10b6:8:c2::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 23 Dec
 2026 08:34:18 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Wed, 23 Dec 2026
 08:34:17 +0000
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
 b=bHoWume9lTDkU+s5PBam/ap8VdeWLO6PzOTXM67LesutajAoa3deoR6VIMGr+P0ZeTjmhzVpJ91M81qdNkJK1UP7oRZUuJZwKlVtaG8X3DtHX8Dc/wUWVCWhKlUA+t2pm1n1/wiMKvUnXk0TjBsQ+eKe49dlTliIEWgZ+s1QI5K9h/WLMo4OxrchSx3Ji9uLcHh6i+5/JTfhnC7Vekqv37c6if6I6GWLtAGbe0u/qFhpnSW9b32PVZWZ2CIrg6/yXh1F/os4CU1VEEFoNI+E4/+FkfqyUwLSgc2c/VqGCIpMuwDhk7o+noQteRwVytWnly4YCmkoEqm3h86v2Jnzsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7XeL4DQC8Ldc82SzPL8kpdyB7yWAVLgbfY/ztp2GHes=;
 b=c1hIv80X04/zGxNYOFdIxV0yakjA0y1rzRFHXNI2dAZBw1Svfix9Sl2ieJde7UEkCUFc3tMFWhHlRlFqkmAgUMVH0Hdi0OhzBz1qbYpY7Fe6fqX65d//skJKczONfvS9V7r9BKtCVMMR8KfQjcHAmQN1nwSb6s9Rz9pvVtxobVAsnjGW/xaSAFCygzLqiF4j8zAfvUW7QKhRZMOhk0hwpNdArfx9byUN4pqRaaOyyimOv5Wndfajq8FOH+eh3LQSznc00kUa9zyETBXfwiwTGAOunuHZniYU2tAFsRHhiEV0YrG77gUVL2LrwNVmSANZV6Zai7qGZKKjt5ch4JBAFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7XeL4DQC8Ldc82SzPL8kpdyB7yWAVLgbfY/ztp2GHes=;
 b=U2NbTPRdy5e7+bq8XBwNKI7p4WXxKuoChCN4hcW9BoRyR2kXn0aIg5jQLJ32eFMX6Fld+w+BZr6rKIHge0lw4zJvAYipPRhClMT2qY5yw9rFEfPtYNgjE97HT/YtceXf0sLYK9yhoR9stT/F8rZm99XJVfQLSRZpUnr5uoLjkyQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Wed, 23 Dec 2026 09:34:14 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Jan Beulich <jbeulich@aol.com>, alejandro.garciavallejo@amd.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
Message-ID: <ayuHhlnPJ2Iu9c8c@Mac.lan>
References: <cover.1797620983.git.roger.pau@amd.com>
 <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
 <392db27e-c24f-4717-a1c1-f4593eaabfbf@aol.com>
 <aykKXhjL5TLMCH6p@Mac.lan>
 <e7ef6910-e3ad-d654-5d43-e0758539faa0@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <e7ef6910-e3ad-d654-5d43-e0758539faa0@kernel.org>
X-ClientProxiedBy: MR1PEPF0000EF7A.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::734) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS0PR12MB6533:EE_
X-MS-Office365-Filtering-Correlation-Id: 23a99237-2248-4bc2-4f8e-08df60cf88a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|18002099003|261026121527099003|10067099003|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|22082099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	K9nSXeioUsxnRz4gqcJzjq3/uJ9eX6dXaN3S4X+XT40/09kWE66cpOMYfAIWO7weNzf/ubmIzieAFeg6YBo2pFzTEYm/CUdC1wrgCB/YosokPI1XrhD9dk2pLiVS0WOnRH0p2FBUIhjZpf3BXKY41y96uU2IHrbnamWqK6ghEOAnRhm6HIkdpg55KIt76LiRRqOPdCmrxYQYMXWwsxb9j0m6OCsnM3xUJedfoqbx+t3tcBouzTWZBPfMjrFUf+LvtlI5+RW/M+BMCVMlErLMQ7WyhmUfohLMP/9DuGCirPaLEsgx+UuvvPxuxkGuHWii7Vx4RKrJYKEgE97Xfe2wDZNWXEzKxZpCnJGY/nPBOXxKvg53dAPCH+u11CSbBS+W6L0VsHnEdGiliHj9ajOIJZrQpwHJw763H28Vx6Wg6XqNg3fj0k5Cf9bcDysmM3zUHgtSBH4XAQoxUrd2aqTqXmv6ZmhA9cv3d0HrZbyqD0ryXoyiA1HmUGYkGDQLoZ4V1MnKwzU48489E2zsCxuqR2enef12NP8Ork03Sy4LR2yn4vUz/SwgeoSV9Ix2r3CAQPnw/z7jOuxP0EiyRW+UdS8IgMycLB9Cx+LqQK55CjlOlLG/ZC6iyv0wxCD/qhtvIbcw6HmPhnUcF2nQt3LnmeioBTgY42U7g0dQqox32U0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(18002099003)(261026121527099003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(22082099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZnBoU3QybU5EMDJNRTZHUUtHUGRSa3FuS2hJT0hDU2JSQUpzdVlNVWRvbi9h?=
 =?utf-8?B?TG41LzBxakhXRWpYeFZsL1FLdVZVbnlzNnpuMm5PdERpbllBR2xoWlVvWms3?=
 =?utf-8?B?UDRQSS9wK1NnM3VuYU14SWZyY3ZCNWI3TUVqS0x5c2srcU9YOE1nd3RiV1JC?=
 =?utf-8?B?MmRWd2RmRkZsREEzeXVOR0trdGszTGxXQVIvNGFoVjV6OTIvbG9uYkpGYk5j?=
 =?utf-8?B?a1B6bXc2WTdlTFNQWExOdXJrbFk0UktRNllrNityRjJtV2lndjUyTHlLOTQr?=
 =?utf-8?B?ampvZllBdkpyZW9XQXpGMHpKc1FVeERDTWo1WUt3ZERMY2sxbEJBN2tmeG1U?=
 =?utf-8?B?YlRqaVN5UVhsZ2pPd3RTUGR0blgzSHlvcStWS3pQNS8yZEM3REpJRExRUFU2?=
 =?utf-8?B?L3BpdFcwTXVXZXFHOEp5SzRxNGtaRHU3REFCVm5tYjFFdTQvbUM5MFpQN2FJ?=
 =?utf-8?B?Qnp3Z20rOW5lZms4UUsyK0ZYZk1TMkgyWVl5c3p0d2FmanJZaEo4M3lZQVJM?=
 =?utf-8?B?eXhtbmdHNlhaaEZibjFCMVBLZjk1UXFkdlBYbkR0NXkxSTV4R3NtVXpGS2la?=
 =?utf-8?B?VkFtK2FQUjRrMHJaeWZDQ3JPcmNuM3ZHNEF6TTRzWVVWMG9jTUxQck11WTly?=
 =?utf-8?B?QVRTbzdLTjhUcE93NDNWZnFFUFUzTkNWS2h2TlNqWkJMeUlkUHdDNW91YUky?=
 =?utf-8?B?MTJTTEd0VE5UeGVTbDcxZlMzUmhCb3hrZElVcEg0b0ZGN1JYV2lHOFF6dXlR?=
 =?utf-8?B?eWtvY0JaaEp2bGY4QWlMbkdEWHdOOTBiTW9VYTFkbi9vWHM0YXpVMkd2TWsz?=
 =?utf-8?B?bFI0TkZGMzR3TC9Ga2dFMElZOWtoelRKeSs1R1k3cmhUSHZXRFJyMGMydGRR?=
 =?utf-8?B?YkR5dnpieTgvMk5FSllzQ2YyVEd3d1h0aDdlazYxUjNSM0hqRXhWeGJEWXpo?=
 =?utf-8?B?RThDQ0IrTS8xRjdFMDQrblFGOXRFTG1DeXJhaVdvKzBVOTZDVFl2Y2c1OHpk?=
 =?utf-8?B?RmoyMGRCYk5OS3ZZZXl3RFYvYnlIQm43czl5SkppczNvN2JFQnJLUGlzYWRC?=
 =?utf-8?B?U1ZncjFGL3hxR0lHb09vclc0L0lMTFIyQ285SnZXcFZXeGp2c2hjeFlad2Er?=
 =?utf-8?B?cWpRQkI1elhOY3dEdVdiY2J6OWxWZkRrWjVXODNkenpObWE5Qm5DWEYwdkNW?=
 =?utf-8?B?WWYwd0NiTmt1WXpOQ0tpcC9qc2RnejMzRjhhQUlSUHdkZXlYTFhhYjJSUkhw?=
 =?utf-8?B?cDlVanhZZ1AvQlFEb3V0Vy9EQjBzVzg2QXBKV0tNSVlPUlA3d2Y5TnltcUVy?=
 =?utf-8?B?cUVMSHl2K1VXMmtJWk5BWDVrOWhjMTlNYjFHMTVBWm13QmQ2cmlleWJoT3lZ?=
 =?utf-8?B?Z3BBQ0U0Sy9BMXdCYjZGTTBZb0x4bkc2TTFDV3pQOUszNFBIbExVQVVMSWNF?=
 =?utf-8?B?RkhaUlo0SmVncWZScUZySHVLcGIxaWJ1MUhRMlVwZzNQR1JNWTdRSkVHSUdk?=
 =?utf-8?B?aUpRRFVidlc1a2tiV2FuZ1JDZW14alQxU2tHS241QklTSlBJbkEvdmNXOTNp?=
 =?utf-8?B?VElySUYwR0R5eUl6ZmxsTFpXY0hHSGdZMGw5QUNZdFZ1SEZNd0toQ1hiaGt5?=
 =?utf-8?B?b0Y3T0U0N2hhN3ZvR1NHWVp3TEcrcUdta1JuOHBUeFdENXM0c1h1aWpVVDNL?=
 =?utf-8?B?dE15MkZGYWU3WEw2SzFERmdZdWlUeTV4S3NBU1N2VHdKVnZmTUpKaTd5a2N2?=
 =?utf-8?B?ajdtRzFCUjNTZklvVFRJNlk0OG4yd0cvd0dlR0VDRDJTWWNRS3NlbWpUV0lm?=
 =?utf-8?B?T24rZndVRkFPR2VSQStxaGtIU1ptMkUxUTQ3T3BoM010UXp0citNSXBzWlZS?=
 =?utf-8?B?QlF4SmNSaGVzZ0wwdU05MVZFdnFPaGhhMTNiczZBbENiNUVKeTZ6dUF4U3pU?=
 =?utf-8?B?L3U1ak11aWxqcS9YbUlFKzJwUlVQcldzNjAzcFJxSXdHTDRuM3B6NGRNdTlF?=
 =?utf-8?B?Yk05Umt5Y1RqTFpSWFg1cDAzRlg2NkR5Kys2c0k2NzRsRWNHeWxDSC9GSitS?=
 =?utf-8?B?ZGhUYlZ2QVNBUUM3RjdTMXZaWGN0R3RtaVRrUFBGcXNYdWt6cmpxdEVWeTgv?=
 =?utf-8?B?Z2MzdVAySFpsYzZFcTRkZmUwdUhHMGp1T1ZwR1NGamJLOW9OUStUVElOUHZV?=
 =?utf-8?B?MnNVbjk3dE82UXJHalNuWFhBL2dFMHloMU5WbnNZZC82K3pjay9uUWEzSjNo?=
 =?utf-8?B?ZEsxTFI5eHAyVzRiZ0VOMUg3bkpVR1RnaHN3dHBOc3Rlb2FTdFNObkJEMHlZ?=
 =?utf-8?B?VXJpV2UvNjJMYjgyODE1Qlk5dmxQZjZybTVBSkFBZEtiaC9XS2tSdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 23a99237-2248-4bc2-4f8e-08df60cf88a0
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 08:34:17.8687
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1a53xIUj8qT3roprbZfHd2AkcMQZ2Xsw7q9HRVHidz9DA3JYRslHKGqVUlnCCWik71TAOlgId585gFIwaNM+8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6533
X-purgate-ID: tlsNG-ef75cf/1798014862-A4CCFAE4-279336D6/0/0
X-purgate-type: clean
X-purgate-size: 3896
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 03:16:52PM -0800, Stefano Stabellini wrote:
> On Mon, 21 Dec 2026, Roger Pau Monné wrote:
> > On Mon, Dec 21, 2026 at 11:28:46AM +0100, Jan Beulich wrote:
> > > On 18.12.2026 21:31, Roger Pau Monne wrote:
> > > > An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> > > > epoch in force when it enters an RCU critical section.  When a callback is
> > > > queued the current epoch is stored in the callback and the global epoch is
> > > > then bumped, as a way to know when all CPUs have moved past a specific
> > > > epoch.  At that point there can be no remaining references to objects
> > > > fetched during the callback's epoch.
> > > > 
> > > > The compiler barrier is switched to a full memory barrier, as future uses
> > > > of rcu_lock_cnt must ensure the count is increased before taking a
> > > > reference to any RCU protected object.
> > > > 
> > > > Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> > > > to stop the compiler shattering the loads and stores.
> > > 
> > > Didn't we say several times though that such shattering is guaranteed to
> > > not happen with the compilers we use, even if this isn't clearly written
> > > down anywhere?
> > 
> > I think we do, but I couldn't find any reference.  I also recalled
> > that at some point we said ACCESS_ONCE() was assumed to provide such
> > non-shattered access guarantees.  I'm happy to switch to plain
> > accesses plus barriers for ordering when needed.  I just want to
> > avoid this becoming another discussion about ACCESS_ONCE() vs
> > {read,write}_atomic() vs plain accesses.
> > 
> > > (As long as the datum is no wider than a machine word and
> > > properly aligned, that is.) As I think I indicated earlier, especially
> > > ACCESS_ONCE() in read-modify-write operations look suspicious to me, at
> > > least at the first and second glance.
> > 
> > OK, let me switch to plain accesses then and note in the commit
> > message that supported compilers guarantee those to be non-shattered.
> > There's one barrier() needed then, to guarantee the ordering.
> 
> It came up in 2020 on "x86: restore pv_rtc_handler() invocation": Andrew
> argued that ACCESS_ONCE() guarantees a single access for natural integer
> sizes, pointing at Linux's memory-barriers.txt, while Jan argued that
> volatile only guarantees the number of accesses, not that one isn't
> split into several instructions. Then again on "evtchn: convert vIRQ
> lock to an r/w one", where Julien asked for it for virq_to_evtchn[],
> which ended up as 8be06d7055dc.
> 
> In theory, ACCESS_ONCE() is needed: the C standard gives no guarantee,
> and the cases where compilers do split accesses are on non-x86
> architectures. The example in memory-barriers.txt is a 32-bit constant
> stored as two 16-bit store-immediates, which GCC really does on
> architectures that have such instructions. On x86 there is little reason
> for a compiler to ever do it, which is why the plain accesses have never
> bitten us there.
> 
> That said, we have never been consistent about it in Xen. Some places
> use ACCESS_ONCE(), others {read,write}_atomic(), and many more rely on
> plain accesses, including the RCU code Roger is replacing.
> 
> So I would have preferred to keep ACCESS_ONCE() for the variables that
> have remote readers (rcu_lock_cnt, rcu_lock_epoch, rcu_epoch), but
> given the state of the rest of the code base I won't insist.

IMO using ACCESS_ONCE() or {read,write}_atomic() is helpful because
you can easy identify variables that require atomic accesses, and so
are subject to unlocked accesses.  However that's a fair amount of
code churn for real benefit apart from its documentation purposes.

I think we need to write this down.  Otherwise we will be discussing
the same in 6 months.

Thanks, Roger.

