Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41358606A686
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Aofz5Q13
Received: from list by lists.xenproject.org with outflank-mailman.1544131.1719486 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYU-0005Fw-AS; Mon, 21 Dec 2026 13:35:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544131.1719486; Mon, 21 Dec 2026 13:35:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYU-0005Fl-7F; Mon, 21 Dec 2026 13:35:58 +0000
Received: by outflank-mailman (input) for mailman id 1544131;
 Mon, 21 Dec 2026 13:35:57 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfdYT-0005Es-Cf
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:35:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdYR-0097CQ-VG
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:35:55 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b23-bab6-0a2a0a5309dd-0a2a4501858c-20
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:55 +0100
Received: from [40.93.195.22]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b3a-5bcc-0a2a45010019-285dc316e99f-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:55 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS7PR12MB6096.namprd12.prod.outlook.com
 (2603:10b6:8:9b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 13:35:46 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:35:46 +0000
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
 b=UhKzuL0Rn3umLIRya+uXAAGxSJVkRAX8QCZhm4YtadyEk1uiv2tmqnxzfumtly5+6iJEYDCX+AUM/nJGnBr/q7vf0C63GkwsJk3f4uSlbQbBliKaNFK6ly4YaGGVuncP1DaJn3qh9wQ2EDo7+7OaVI6RYXHKwanF7pTpC4vcCKdD8CPOuWHxfmry384EnZVRX3+kv9KFGA+xiPxB8I6iDhDAhK6mOr4WNCJT93Qg2fuUKQwHWuvZkaM3/kZp/L+iZ7A3ERSzDJN7of/i78SgdSex6EGhRVbdSjcPUP73pg1j9SeMfN475Fjpm85xodyHYhS+fRymRQU00Ekm4sEcoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2Iun3/BPYkJZq1l0TXgpnD+SLxVKjao4Aie2msGoS4o=;
 b=UFVSVUnByElEHZeFGbo9RX9JX17IN/LaoOzxAg7SBhL/U9v2kD2SdKql81DRPTtOB8dfDHk4HDl5SB0+JEAFaIJvTJpVl48gSD4QhkD3CNAt7EWero7/eQZUuM9uXwkUqEo4M1KZ4ADTA59jKF3O9c1DOFUIlGx2wOxypO+ppzmW97D9mL9bsA41fwCVqAw00LIKxOk0mbc/J75GU3XSGrQbktjSTlDgXRdIdr9i/c2DZwp7F4Sm30+d7dQUzXEcyFA3/N7F0SQ6qnc5Svg1WV3wkhreNjVcCm2G0WP6j/7q2R6ymsJF2hg7w1C2rOUvuLWHs3DhU0wWsoiWGQPFNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2Iun3/BPYkJZq1l0TXgpnD+SLxVKjao4Aie2msGoS4o=;
 b=Aofz5Q13eOZtIOtUG1mi6XufmQLscARRua8BMyhqVYQQ6I4flPbfN2TBStWqw/6OtF97S8JVpPS/HXTU5JU24RgnvWTCLXI9ikxxvkma7VhnLIZQt8jasmTgBxj2Wg0fQBKGUn5mzVr4j1GFBZsTEySrbA/thguFqzciKPZFklg=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: alejandro.garciavallejo@amd.com,
	Roger Pau Monne <roger.pau@amd.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 1/4] xen/rcu: introduce the concept of RCU epoch
Date: Mon, 21 Dec 2026 14:34:37 +0100
Message-ID: <e0440e04bfd09b6935d1c1553c061a7d5be1c059.1797859711.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797859711.git.roger.pau@amd.com>
References: <cover.1797859711.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1PEPF0000EF8C.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::731) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: 863ce29e-1423-46c1-7b40-08df5f675167
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	mmQVSvP2+SY4GuW/aKvxK0I84vvL3aoBF1VF4vme/9o9nHpHXGn6s76e4LZXnsKrreWrfnt+tgMsXNqXQqXedL9jsZHpBI/W6CvaOD0S4rADFy94rZbD24dkHdl/RFhUsL3zYbpBBQAZPQlewHSYiMFxX9BAC8qFErkWS5QMHuROJkLaYOqRgLRllLoFPCbr+n2qFtkzUMcOSpekWctgs/BOQ6Oz/IWd2jI9BrmnsyGaVcW/c6Tt8yF4Q/Ru+sfxreiHPPOcTnR/kaA9ucAdWQwo2Yr+NWaGLIQNtRke/y8LmVoDVJZ5/RBjRIGKZaRVzQl6UchR1yymMsJVBuzmasPWhucDol5uKouHl9Sc7F8O1NVo6ren2vZ7qUxe/9TcmLHWreqhDUkN1oCNA9rkzLEHCMTdq93rReY6NanO518tj8+eJinPn0ImeBQN5aDbHAcQQ0wjPcLAcvl4Wts+VPmJx+zcCJICoHhywOt5+WRCRI82vp2UG0yybDlhnIkj0+tJqdnxCN9WyddXQ128qkvpJvFgMEBR5NPNPW2yjwuibDuFSmCxe9+5H2dIrT9rwuarldXVmR+Os23TiG2LUkjA7GFaN0FFhpTx/bvzfB4uQ9us25zmn/YR78vwEOLo+CAQCyHHnFTILgEaTqb/3EzHEkdwOdW28Xvysy3jQvo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SStGSTRFTUhvdHYwRFMzakl3cmk5cGlwRGluZHg3RXlVUkxlUit0TU83a0xq?=
 =?utf-8?B?cElOYmxGamk5dDMrNG9HdXNCd1ZGazFYeEFiaVpRWHIrQjZhSDBXNXRaWXk4?=
 =?utf-8?B?UVpxbnBlWHhqNG02WHZZQVlzOWdGTnFrTEljMGdLWWI4NTFaRDVMV2g3MWRO?=
 =?utf-8?B?V1BOTktPalk1UDIwSzFFNjlUZFBVZnA1ZWxLM1J6QlN6YkVjSmxMMEdnOWhW?=
 =?utf-8?B?VDFZZnNaY3hxSGNaei80K3lDYWFqWS93MVRtYjR4K1R1UTBpQ2VzV01QUzhP?=
 =?utf-8?B?OHg0dmhNODNxUkxXa1ZKS1lZNHFYNUhrbytLYVJMWnRoV2NXTC9lOUlMRzZl?=
 =?utf-8?B?Ryt3eUYvajc4c1EyaGVEamhPUzVrekk4L1M3QUZaZ1cvaTBoQi9nZDBwUnNX?=
 =?utf-8?B?TjRRUFgwZjA5b2lxczBFYit0V3hVM0wvdElFWGxOZmZsWmRoMU53dlhpODZQ?=
 =?utf-8?B?bzI0M0tKMVg0eGJveURjbmxkLzV1ZzFpdjRWTXFOb2F1RWVlWi8za3IvQjZY?=
 =?utf-8?B?THdEVDY2dEI1a1dmMjJNbUduSC9XdDRCNE9NbWVucFlsWi9uTmdrckk1SVRh?=
 =?utf-8?B?MXh3VTcwLy81cldWU1pJd05POFp0R1RwNGQ3dCtiTGtnUjJGOVpRWko5YXV1?=
 =?utf-8?B?T3pTZkw0ZTkrQXRheU9WRDdrNFl3QitOUnI1dytiSSsxdXZYZVdkTzVjTm11?=
 =?utf-8?B?N3NITWM4QzN1ZHkzS1FuSmJpM3hwRDhrVDJianZFaXRXSGh2bEZ6KzdvYld6?=
 =?utf-8?B?TmxBRnN1UVZkeDRicW5HVUdrcnFHZVMzd1BPREJrK3JReml1d3pRZ3ZmNVlB?=
 =?utf-8?B?YzlwQmxFWmRKRnRCSGRNRDlUanJUNFNjQVYxejhhYVBiZk10aHNwRXpzQSt0?=
 =?utf-8?B?UEVYNzNhQmRwMzZ5aTNUVG5VWXdsWm5tVVBwMndGUEZHUGpydEVKYnllQjFT?=
 =?utf-8?B?NEdaUFdQbGJ3TXh2VEh3OXVpNHVtYXJ1U05uTkppRVlpU0tTNGU2cnE5c3RN?=
 =?utf-8?B?NW5SQUdyZlRMVEZxWTVYZHNMNGNUTklhbFFvck9hZysxQmhiS016QXY2bGE2?=
 =?utf-8?B?bWkydEs4NkNvYjZEV0lkNG0zK1pLUmhLM2syMno2bHNnNzROSURPQkJrSVha?=
 =?utf-8?B?K1I3WHJFUTUrSUFCSWJ1cWtoZWQrWmRCZndBc3BJeG9mWjdJczNXNy84TXJO?=
 =?utf-8?B?OC83QjdtcHR0UUhDSGVWcXNVaytkN29QNjFqMnpzMDFrMDViZjVuZ0JFNjdY?=
 =?utf-8?B?dGJOZUIvSTh0dXdYclZWZUFncEFHUVdPSUVTMnowckcyN2hCS1lXZWRkc0h6?=
 =?utf-8?B?V3FPcGZuTXdGL25BVlJ4OUZBTGxhNEM4Zm9GU2tYTm5XYXBoNzdyTHV6K21L?=
 =?utf-8?B?b2lOZFFMRUhNNDhmMm9sdnJEdVNqdHpNV3h2NjU4T3hmK2F1cHBMTTViUWpX?=
 =?utf-8?B?Q1hzQzlwbkhUVjgrcWVqMVBEeWdCRkg1Q0hpR1ZSSDdLdjNWSzJISENtbmRT?=
 =?utf-8?B?Yi9kM1FqSFJBemNOMlJwZk1rclRBT0x3NjdNSUgxamNycDJtUm5RNjNqNzVW?=
 =?utf-8?B?eHJpNXRWd3dEK1o4MXRMVDVVanJmSFQ4aVhCeHJTblNxWWlNMHhpTWdnZWhX?=
 =?utf-8?B?VDE3TXlmRHlscGlyaDY2R0pXSktRUThMbDg2K2xqdlBMejAxY0lxNFpESnUw?=
 =?utf-8?B?bDFmeUtEY3c1dFVuOTh2dWdPakwyVlZjTGVtVFpqUTlGR1dTRjUvWGU5L3pL?=
 =?utf-8?B?alllRkFzQ05iMjNVeFFZSDEzSEQ3VGVVRGxkQmhGc1luZzc2YWZGOW5UTkZq?=
 =?utf-8?B?dmhCNnpnMmFKLzlmVWxORmh5empSNklBdzFkZTR2UVhKQmVRdnJUbld4Zkx1?=
 =?utf-8?B?NGxIcjREY0IvU0NFZGF6cVlTS0pjZktCYWJtMUJ2d0RxUUQ0L2dNSzE4Rk1R?=
 =?utf-8?B?a3dCcjcwdG1hY3ExTWw1M09JcEMyZnJRQ0FiK0NSV1lydy9jclBlc3lEUEJP?=
 =?utf-8?B?bW1EL1BBdml3bHNiSWdSdGxYdGtiK0dHYStlRHlTUFI5bnlrYmZXY1VKMkZp?=
 =?utf-8?B?cVZWdFlnUWtMa0xaRzhsN3VwQW15cjhlZ3lTK2xBaW5nODBtR29JUjRaU2Ir?=
 =?utf-8?B?b2lST2hGVFRmY2N3ZmxrN0FKYzI2cTk4aUhQTmlXcG5qV0hud3o3NjAwTmI2?=
 =?utf-8?B?SDJDSFdKdGxUQ3hSelJid3lGVXZvZVYyZGRzdDAyUDQ3RVJIU3hPYyswOUtF?=
 =?utf-8?B?OEJ6MytKczRqaXlxOFpTQk1lbmVYcnpkNFUyV0kwcXVVNjV0NlNCZEdZZVNx?=
 =?utf-8?Q?RplEgs0g8nXROMvg4+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 863ce29e-1423-46c1-7b40-08df5f675167
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:35:46.3528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xTmQDhg2xBk2Ahk1JmQqgR/s/MTZOaWcxPRev46e6ae6sEtx8wDMgs6J2n37YXJjpni/rYzBjsvlr50vr79/4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
X-purgate-ID: tlsNG-d62444/1797860155-4C5555FD-B10A67A3/0/0
X-purgate-type: clean
X-purgate-size: 4226
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An RCU epoch signals the lifetime of RCU references.  Each CPU records the
epoch in force when it enters an RCU critical section.  When a callback is
queued the current epoch is stored in the callback and the global epoch is
then bumped, as a way to know when all CPUs have moved past a specific
epoch.  At that point there can be no remaining references to objects
fetched during the callback's epoch.

The compiler barrier is switched to a full memory barrier, as future uses
of rcu_lock_cnt must ensure the count is increased before taking a
reference to any RCU protected object.

rcu_lock_cnt, rcu_lock_epoch and rcu_epoch are going to have remote
consumers, so each access must be a single, non-torn memory operation.
No special accessors are used for that: all supported compilers guarantee
that aligned accesses no wider than a machine word are not shattered.

The epoch must be stored ahead of increasing the count, so that an
interrupt which takes the RCU lock never finds the count raised together
with the epoch of an earlier critical section.  Use a compiler barrier to
keep the two in that order.  The ordering as seen by other CPUs is covered
by the memory barriers.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
Can possibly be folded into the next patch, as it's lacking context on its
own to understand the need to introduce the logic.
---
Changes since v3:
 - Store the epoch ahead of increasing rcu_lock_cnt, so an interrupt
   taking the RCU lock never runs with a stale epoch.
 - Drop the usage of ACCESS_ONCE().

Changes since v2:
 - Rename the rcu_head field from added to epoch.
 - Remove stray newline in rcu_quiesce_enable().

Changes since v1:
 - Do the setting of head->added in the interrupt disabled section.
 - Unconditionally do a memory barrier when enter/exit RCU critical
   regions.  Attempting to do selectively is too complex.

 xen/common/rcupdate.c      |  6 ++++++
 xen/include/xen/rcupdate.h | 17 +++++++++++++++--
 2 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/xen/common/rcupdate.c b/xen/common/rcupdate.c
index c1b6b2ae768b..ebd6df756c87 100644
--- a/xen/common/rcupdate.c
+++ b/xen/common/rcupdate.c
@@ -49,6 +49,11 @@
 #include <asm/atomic.h>
 
 DEFINE_PER_CPU(unsigned int, rcu_lock_cnt);
+/* Store epoch when CPU entered the RCU critical section. */
+DEFINE_PER_CPU(unsigned int, rcu_lock_epoch);
+
+/* Current RCU epoch, bumped every time a new callback is queued. */
+unsigned int rcu_epoch;
 
 /* Global control variables for rcupdate callback mechanism. */
 static struct rcu_ctrlblk {
@@ -283,6 +288,7 @@ void call_rcu(struct rcu_head *head,
     head->func = func;
     head->next = NULL;
     local_irq_save(flags);
+    head->epoch = arch_fetch_and_add(&rcu_epoch, 1);
     rdp = &this_cpu(rcu_data);
     *rdp->nxttail = head;
     rdp->nxttail = &head->next;
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index c57f628107cf..44873c948e17 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -40,17 +40,29 @@
 #define __rcu
 
 DECLARE_PER_CPU(unsigned int, rcu_lock_cnt);
+DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
+
+extern unsigned int rcu_epoch;
 
 static inline void rcu_quiesce_disable(void)
 {
+    unsigned int cpu = smp_processor_id();
+
     preempt_disable();
-    this_cpu(rcu_lock_cnt)++;
+    /*
+     * Store the epoch ahead of increasing the count: an interrupt taking the
+     * RCU lock must not find the count raised and a stale epoch.
+     */
+    if ( !per_cpu(rcu_lock_cnt, cpu) )
+        per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
     barrier();
+    per_cpu(rcu_lock_cnt, cpu)++;
+    smp_mb();
 }
 
 static inline void rcu_quiesce_enable(void)
 {
-    barrier();
+    smp_mb();
     this_cpu(rcu_lock_cnt)--;
     preempt_enable();
 }
@@ -68,6 +80,7 @@ static inline bool rcu_quiesce_allowed(void)
 struct rcu_head {
     struct rcu_head *next;
     void (*func)(struct rcu_head *head);
+    unsigned int epoch;
 };
 
 #define RCU_HEAD_INIT   { .next = NULL, .func = NULL }
-- 
2.47.3


