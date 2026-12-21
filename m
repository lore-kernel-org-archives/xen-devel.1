Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC58606A680
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tqwy1lEu
Received: from list by lists.xenproject.org with outflank-mailman.1543768.1719024 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaLu-0002Gs-Rq; Mon, 21 Dec 2026 10:10:46 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543768.1719024; Mon, 21 Dec 2026 10:10:46 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfaLu-0002Gl-OE; Mon, 21 Dec 2026 10:10:46 +0000
Received: by outflank-mailman (input) for mailman id 1543768;
 Mon, 21 Dec 2026 10:10:45 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfaLt-0002Ge-Bi
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 10:10:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfaLs-002RgJ-2x
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:10:44 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b28fb15-2eae-0a2a0a5409dd-0a2a4507e010-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:10:43 +0100
Received: from [52.101.52.38]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b28fb22-b4ea-0a2a45070019-3465342670a3-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 11:10:43 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by SA1PR12MB6918.namprd12.prod.outlook.com
 (2603:10b6:806:24d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 10:10:39 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 10:10:39 +0000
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
 b=vA/8jk7aEDuAFCOiaO9/+8gdkIz0tG4vUJqcHPfBT5AaoV20pAzY8bCPh8tQnNEXqGozriDuuEYDNKG/a2XJuqLN6bUX2IWszMEPBhFW+bVwPIckPsJ3+8e59EYrfEFdgRW2kurwFNPxn6OrJKqEeqwyNGI0GcL6x+GpYJKwuwVYKLBBf3w3VZW+EN27zXrUHKV3okSwAc7KUeMyw/gKKpSkqEivkGrM5hehh3gHwWTCcW4PZ0N1TeANsQaMNH1qt60dey2LZSEe6yF7DyGO3oRA5VoqhLiLigBRzJai+S9ujuArZLS30NGyvrYkGEK5Z10xdX6PUXi6Bqj0zj95qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=o02F7D/mZlXn5GNlj1N9J2qmZutF/nDOmei80RLrjCI=;
 b=Xek20G5jcbRisLizvFqtkVwY6Y663lBnzlRysV27YKS56Ur5LvyjRqGraSnCDjCvChAtamh4lngjySIjosmb1L/o9jvb4ODihG7Xnz9xbOnp4FL0mLGkCmAIpjt4a6b/oyDOnHMhyp9ehmaJT0imkPSewIWCjQz0OSx9SWGAf0zkAQpcfbz0dstbz4gZ7BWGuCOVbxonlKK5zazV9u9W0iveTZN0GR80Dd8gwK0qMnyBFhFVR26vQD0gcBJgvEIFPkOoz6L3k6XIZlgyD+VOcDbjv0fUChirZJJouutCsD2BV+h1qDKXenJpYdl4Mm4IODat4E1crsFhKKX5Uc4ctw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=o02F7D/mZlXn5GNlj1N9J2qmZutF/nDOmei80RLrjCI=;
 b=tqwy1lEutYbCeD4Vpjl1sjGufzjF8gXLXjHAMYgWaceONfifk3IhagGgTkYk7Yqy4prarDx8wAp/P+4EcCfAyJMMMTKAmOb4mjEeWHYOFW4CkS6Hgy0rCRRGTO1FbDvL0zDZaBlCt12OG8deYq0H3Zcj6j2FSwnt7Clx05fVY0w=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Date: Mon, 21 Dec 2026 11:10:36 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@amd.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: xen-devel@lists.xenproject.org, alejandro.garciavallejo@amd.com,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>, Julien Grall <julien@xen.org>
Subject: Re: [PATCH v3 1/3] xen/rcu: introduce the concept of RCU epoch
Message-ID: <ayj7HCgYhwfCPNK4@Mac.lan>
References: <cover.1797620983.git.roger.pau@amd.com>
 <f7a050b98cc52699b77d3c4a89fd7f8ecc85c4a6.1797620983.git.roger.pau@amd.com>
 <bbd87bec-3bf2-b80d-2275-d2054d9ba862@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bbd87bec-3bf2-b80d-2275-d2054d9ba862@kernel.org>
X-ClientProxiedBy: MR1PEPF0000EF81.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::739) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|SA1PR12MB6918:EE_
X-MS-Office365-Filtering-Correlation-Id: 5eb3f1fb-aa57-448e-8b53-08df5f4aa9d5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|18002099003|22082099003|261021121427099003|261102123227099003|261009223027099003|261021123027099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	1VZy5X9BtRG14kpSV7a2MxUhWZmUW95QCRDhyJVW4r468rjabynHka7G7k4jvSfwThGai6e1ME3B2Juk34OjDKURfSbGiW5Vdqn2bkV/d5tMPO5Ck2rwUJh1F/J7LO3HEA8ud+xBQbC7hBR0CnMu2JS+PIRNlbrreTf65vmCjQOiOAiZ9KdXSZ0znJRd+LibYnR2oeL5j4psCoyrR7HmW6ClQq86c/nMcjCzVwifOUGd4neHgpVhUp3b4mpetW5z9sBEdWwj4/Ua50XTS8G4GFHK8KmuX38Uy71FX2SUCTbe05bahHN78PVq49k1J6WatVRsGV+rsHDFr1ykeyQcDY0HuES0Jd9UfLJhAujlcjLUrDcz4TKnMGGqlL2EE7EsYRisPRtL4wFdzyTITr1MsGxILNbp7mAoJBezXLarbqC25g9riGKvePCqU0fWCz5gK5flAcOyEqtqpBtXlcpp9+d+hoNuKB6fbjvBMc0NwfWdII4mB04HwIWuAeMjBlJQh5ElY3QCJCMttAPDENuHRUGwc4iMefFddEabPRxcjih68xs4bizvrOVmqrCr9oc+q6X+IZ4HHCwA4YQKNPQH5T7CWGm9BvWb6FWebfCOs5PQ3qojSlVGCu9TXNcD3oFadCtqSn0MF90ceXu3deCgqFreCHrHVSVG4QIk3E17JdQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261009223027099003)(261021123027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NUVxaURmaDQycUNaaXpSdlFpNG1na3gyVE94aC9sZ2IwS0d5VzNJL0Rob0Rh?=
 =?utf-8?B?RFJ2UEZUUGF5M3Y1bGZQMGFmaDhnSlBycFJ6Nk40MDRjZmluRFRFM0JkK0pX?=
 =?utf-8?B?UjBadGdFRHZGWmhuQVFQM2VYOUhueUhuWDVCK2JIaHpZbkRadjd1Z2kzN2NE?=
 =?utf-8?B?OUR2a0ZxVlhwbUxMUTUvMlZYMHEyd3U1bzY0ZWg4Rjc3RFBYQlBqS2Y1Vnll?=
 =?utf-8?B?NUROd3VqRTQ4OWpCTlgwOG9nQlBlYnc4NWl2UTRFYXZrSFlkSjZsMncxc3JK?=
 =?utf-8?B?L01PMHBWVVFKVnlpZlJUcGxRbFZBb1Y3OEI2RjFrelNZQ1YrdzJGaGUrem9u?=
 =?utf-8?B?UTlXYXM1V1VtQVZrS0kwL0ZiNTJIWEhJZjVuSUdQNExLZGNPWVpTK3FwTXcz?=
 =?utf-8?B?bC8yTTErdHc0UzJGY3lBZVRZaTM1OWZqWEtFRlpFY1dwbmlqNjJsRmYrZHNw?=
 =?utf-8?B?WHN1OHkyT08wNUh3T1p6aXA0YnUwRkJhWXV6ZEwyT1ZFZVN5MVBoQkppU0h1?=
 =?utf-8?B?aG12UU0xenJQN3NrVlZ0VkQxaDdLVG9UVzRNbmxJNDQrVCtodmNBWkxQaksw?=
 =?utf-8?B?dUFTcnFsT0R4N1hhd050L2xTMFg0WUs3QURJL3AzU3BFbDd4Wlc0ck5uUXJO?=
 =?utf-8?B?TEFsTXdyV04yMy9HbEhsamZEKy9RcDVZNEVkZ2tFRnlseWovSVdBaEdWWHQy?=
 =?utf-8?B?a1NTcm9YQlNwbis2c2hCNFJkVnFPWHh3aEhaQzVsY3VodDV2eVVmZHNXdW1r?=
 =?utf-8?B?UnVaNDBtbTVBK3BTVjJOWmRwa3VCaHZqazNzbXBoODF1Q0xpVi9pZXNnd21Q?=
 =?utf-8?B?ZkJBcXQxenUzUUFCME8yMFR1cjVjVjJDVG9ZRHgvSXBuNmx4NHZXbUMyWnFr?=
 =?utf-8?B?aDRxcFMrdzllT0pmWXl3cHpyUGhhNGFsSU14QzlnR1RFWi9LdERFVitUSFlp?=
 =?utf-8?B?MlIyVHA1dStaNXZNbEdyU2pRTG1ibWJpUVgxaWlDQm5LZnlvcnh0blQ3Z1dQ?=
 =?utf-8?B?SEZkd2VTUWEyRVFXSGViR2EwZmY1OE5qd3o0M3ZPVXpjT0Z6KzRtU25EWXpr?=
 =?utf-8?B?bm9IdXlFRE50ZVp0Slp1RnQ0SHVoSFRkZDlEZnJ3U3locDFnQUxiZVlwSHQx?=
 =?utf-8?B?R0s4d0pvTnRDditKLzVlSWNBd1U5UVhzY3lZTVViRmNCNVFGeEZjMnM3MExV?=
 =?utf-8?B?TzZYNVVLOHExS0VEcEFEYkQvNjl5b2RjdElYbUVLQUx4SHEreFJkZGZuNWNF?=
 =?utf-8?B?NmFaSEdkemxtenVJTXF0ZGwwNmsvVnYrd3BzWlcyZU9CeG9iZTh4NFVhZHFY?=
 =?utf-8?B?bHFFL2FmZWVRT1A2N3lHRS9FN0NPNjd6ZzVVcDZQbDN1cHhLby8vbWdoM2F1?=
 =?utf-8?B?V2JMYWllTFRJa0V5eDlnTG1VUnptYmdHN2ltajRhT1dwc24vL2xmSng0cEZI?=
 =?utf-8?B?c0lGaEhlSXBhM1Z4dFpZalk2WkFwZW9XQzk0ZTRqcDlmd0g1ZmNtdUVyYjho?=
 =?utf-8?B?VXVHaWgwbWNjZFZGczA0Mk1BTXczSkx5NHFFbWxtNzJwcDFRV2VUQmM5U2dM?=
 =?utf-8?B?VDNwUWxnL2ZYeVpiTksrdHlqVEZXaXpIdkNWclo5MW1lVXJjSHpyUHpVTHZF?=
 =?utf-8?B?b0dLeU1JQ3kyV2VDRWFiTGZ4Y0k1OVV3dG9EQWpnempNZ1pjWDZlMStudHVr?=
 =?utf-8?B?YVc3UGIzbnRidEVEbUZHMnU1LzRIeGxxcEttMktBb1RocHBpMWx3MVVOakJx?=
 =?utf-8?B?bEJLbVR1WGdEZk8yRFoxazB2QVhXS2dNY3BLaGhqa01OeU5CWDV1ZGRsNitk?=
 =?utf-8?B?MVQ1dHlQRWU3RkNOWWlKYklSelRzaTNvckkyNDhaRGJvNE4rOUZSN29nZ2ND?=
 =?utf-8?B?QmI2c01yUkFPOGlwMzdhRURKKzI2K0FnWlRwQ3RiNnA1Ny9La3pYUHBiWHVp?=
 =?utf-8?B?dGJlWVY2TXdhKzZjNXRWaVRSaHpKOEN2SjRvelJMKzhPSVZrZXAyek1Yc3Fy?=
 =?utf-8?B?eXFicVJ5T3MvRUkyMlpKaU42Zzl6QmhTcHFOcDNGejNWY3RZZ2dlT005SDJT?=
 =?utf-8?B?TWxSa2hmV0N2aWx5QUdUU25XVHYvNHkvTzRQaGhzMmp2RVRtUGc3bWNvWk8r?=
 =?utf-8?B?VDV2bXBmYm1vL21CcHBmV0N0cFdhNUJQTEZnYURyK2JkWHN6YjhTbytJV3hG?=
 =?utf-8?B?UWVKTDM5aGNWRWpiLzAwS2R6WG1Ib3pOQlNVazcxODVCdzI2M3ZidTRwWDA3?=
 =?utf-8?B?dWZRVDRYd21YSGNETmprc3dUclo5SkprQXFrVjViakxmTGpkV2pPQ3RLZWVS?=
 =?utf-8?Q?qa8GzRB3hF2DnSpJQb?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5eb3f1fb-aa57-448e-8b53-08df5f4aa9d5
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 10:10:39.3373
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s8V2B2lVX08JUJIu2H+YRd4jXXFfM1P/n65oErXAuF/UiS+RWcbxBlKpz2ZxKl1eGXd0NFchP3K8MSAMhZ0Vmw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6918
X-purgate-ID: tlsNG-ef75cf/1797847843-378D1AE4-80BC49AF/0/0
X-purgate-type: clean
X-purgate-size: 4911
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 03:34:18PM -0800, Stefano Stabellini wrote:
> On Fri, 18 Dec 2026, Roger Pau Monne wrote:
> > An RCU epoch signals the lifetime of RCU references.  Each CPU records the
> > epoch in force when it enters an RCU critical section.  When a callback is
> > queued the current epoch is stored in the callback and the global epoch is
> > then bumped, as a way to know when all CPUs have moved past a specific
> > epoch.  At that point there can be no remaining references to objects
> > fetched during the callback's epoch.
> > 
> > The compiler barrier is switched to a full memory barrier, as future uses
> > of rcu_lock_cnt must ensure the count is increased before taking a
> > reference to any RCU protected object.
> > 
> > Access rcu_lock_cnt, rcu_lock_epoch and rcu_epoch through ACCESS_ONCE()
> > to stop the compiler shattering the loads and stores.  The reordering
> > prevention aspect of ACCESS_ONCE() is not what we rely on here (the memory
> > barriers cover that); what matters is that these variables now have remote
> > consumers, so each access must be a single, non-torn memory operation.
> > 
> > Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
> > ---
> > Can possibly be folded into the next patch, as it's lacking context on its
> > own to understand the need to introduce the logic.
> > ---
> > Changes since v2:
> >  - Rename the rcu_head field from added to epoch.
> >  - Remove stray newline in rcu_quiesce_enable().
> > 
> > Changes since v1:
> >  - Do the setting of head->added in the interrupt disabled section.
> >  - Unconditionally do a memory barrier when enter/exit RCU critical
> >    regions.  Attempting to do selectively is too complex.
> > 
> >  xen/common/rcupdate.c      |  6 ++++++
> >  xen/include/xen/rcupdate.h | 16 ++++++++++++----
> >  2 files changed, 18 insertions(+), 4 deletions(-)
> > 
> > diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
> > index c1b6b2ae768b..ebd6df756c87 100644
> > --- a/xen/common/rcupdate.c
> > +++ b/xen/common/rcupdate.c
> > @@ -49,6 +49,11 @@
> >  #include <asm/atomic.h>
> >  
> >  DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
> > +/* Store epoch when CPU entered the RCU critical section. */
> > +DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
> > +
> > +/* Current RCU epoch, bumped every time a new callback is queued. */
> > +unsigned int rcu_epoch;
> >  
> >  /* Global control variables for rcupdate callback mechanism. */
> >  static struct rcu_ctrlblk {
> > @@ -283,6 +288,7 @@ void call_rcu(struct rcu_head *head,
> >      head->func = func;
> >      head->next = NULL;
> >      local_irq_save(flags);
> > +    head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
> >      rdp = &this_cpu(rcu_data);
> >      *rdp->nxttail = head;
> >      rdp->nxttail = &head->next;
> > diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
> > index c57f628107cf..7cb950eb27ae 100644
> > --- a/xen/include/xen/rcupdate.h
> > +++ b/xen/include/xen/rcupdate.h
> > @@ -34,24 +34,31 @@
> >  #include <xen/compiler.h>
> >  #include <xen/spinlock.h>
> >  #include <xen/cpumask.h>
> > +#include <xen/lib.h>
> >  #include <xen/percpu.h>
> >  #include <xen/preempt.h>
> >  
> >  #define __rcu
> >  
> >  DECLARE_PER_CPU(unsigned int, rcu_lock_cnt);
> > +DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
> > +
> > +extern unsigned int rcu_epoch;
> >  
> >  static inline void rcu_quiesce_disable(void)
> >  {
> > +    unsigned int cpu = smp_processor_id();
> > +
> >      preempt_disable();
> 
> Nit: read the CPU number after preempt_disable()

I think the proposed way in the patch is more compact, and Xen is
non-preemptive, so the call to smp_processor_id() will return the same
on both sides of preempt_disable().

> 
> > -    this_cpu(rcu_lock_cnt)++;
> > -    barrier();
> > +    if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++ )
> > +        ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
> > +    smp_mb();
> 
> An interrupt between the increment and the epoch store that takes
> rcu_read_lock() sees a non-zero count and runs with the previous
> section's epoch.  An older epoch is only more conservative, unless
> rcu_epoch has wrapped in the meantime, and then the (int) compare in
> patch 2 lets the callback run early. Storing the epoch before raising
> the count should resolve the issue:
> 
>     if ( !ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu)) )
>         ACCESS_ONCE(per_cpu(rcu_lock_epoch, cpu)) = ACCESS_ONCE(rcu_epoch);
>     barrier();
>     ACCESS_ONCE(per_cpu(rcu_lock_cnt, cpu))++; 
>     smp_mb();
> 
> With this:
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>

I've dropped the barrier() as I don't think it's necessary with the
usage of ACCESS_ONCE(), that already guarantees the ordering of the
accesses.

Thanks, Roger.

