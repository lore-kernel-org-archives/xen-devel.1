Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8D960A2613
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=lvbfGUbA
Received: from list by lists.xenproject.org with outflank-mailman.1544134.1719505 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYX-0005kO-2F; Mon, 21 Dec 2026 13:36:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544134.1719505; Mon, 21 Dec 2026 13:36:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfdYW-0005kE-Up; Mon, 21 Dec 2026 13:36:00 +0000
Received: by outflank-mailman (input) for mailman id 1544134;
 Mon, 21 Dec 2026 13:35:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xfdYU-0005Lh-R1
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 13:35:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfdYU-0097CQ-7N
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 14:35:58 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b23-bab6-0a2a0a5309dd-0a2a4501858c-28
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:57 +0100
Received: from [40.93.195.22]
 (helo=SN4PR2101CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b292b3a-5bcc-0a2a45010019-285dc316e99f-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 14:35:57 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DS7PR12MB6096.namprd12.prod.outlook.com
 (2603:10b6:8:9b::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 13:35:52 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:35:52 +0000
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
 b=eW4+CD8MiydCoJNkq+YpiyLyBYeZlfgNv2Edjp/29nWS/drENAyIYaXCh16M3oBeQynt2xAN49DyuPEEtz7/JC+6jbfpZEk6LXLHpBWkBcxF6u4ZbNV6bscTy9mZ1ibhg23jBXU6G3NO+lretjdCYL950V+9w0Dy6Skzev4z/bcirL6OziPtrY/KJp6p7J3L+1vdYrf3DRDWRzguasariOPZU8W4/S+4j0bw9l5wxsgpnjcks/LrkReDGBhSTORX6BbUCAxIaDFheqmfowDy2po/k6qHMGiPsgz2Sc1xUxxBJ9jx9ZWDJhnFpOwP8SC54oIs44+V/MRHaWZN1yqfFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7Qg9z8cPlkkmJ5QWoQut9NTvLd463AbMzEbhWIRl5Cs=;
 b=C6hxxv7Hv7ypEv44WuE3qpP8FwWjkoXRjhsZdwJNGxR3VCMclpclb200JeC5eYnE1VVKmnG6v6aIFMDOKqNXonASxr1bX4GJX/Q4ygb6jonlZIYObf8YYJSc1xQG1Vi16TBoJIjexEFlFOR+nMYE7MZ8LLWqKQhgI/o+082a7UG/xWmY1Phv0rDMkX3QEKrbq1gAyjpOaJK/cIiXUHTdZvTDrsgryuU0fqw+qphLqezp6l/lEfSLjviry7RLDYdL0hfYlaSJiWkcdfwrOaFQWbPawhRAJcr8+ro6LFiwhVqf79Hy9jJltEIasuiHFFneA5B1SqkVM6Q5l9JGJ7Lz9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7Qg9z8cPlkkmJ5QWoQut9NTvLd463AbMzEbhWIRl5Cs=;
 b=lvbfGUbAxwzLLen3yjIFw+XgNrikETD/ivWNEiWTFIk943lINDCqY5e22UaQV7W0TzfX96sQ4WLogO1exqGXAnqLCqVE3KUSmwUoMdP2zYhutJV5OtC7DneXIvx+fMRWNb+Ea38U0hawX/BPwql65mREl1aHapuKYtQGIRhHq8A=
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
	Stefano Stabellini <sstabellini@kernel.org>,
	Stefano Stabellini <stefano.stabellini@amd.com>
Subject: [PATCH v4 3/4] xen/rcu: remove rcu_quiesce_{disable,enable}()
Date: Mon, 21 Dec 2026 14:34:39 +0100
Message-ID: <87c64ca100c592c2ad0a46d47622c4ff7cd6a03b.1797859711.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797859711.git.roger.pau@amd.com>
References: <cover.1797859711.git.roger.pau@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MR1PEPF0000EF59.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:508:1::747) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DS7PR12MB6096:EE_
X-MS-Office365-Filtering-Correlation-Id: d7a3a993-3683-4c2c-6353-08df5f6754be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261102123227099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261009223027099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6smE2HtJw8XhUcuq7I9zf7mGU2IGIKPk0QElKWBCCXHTSPlFPIVfuVUfJJifSsNg/fWdp6jGNU1Z7d/SRs4bogsy5/mI4HHwALyPmX+d2t3D2ASpjRdYLC8rjwhsMuIyNFxk412liPVy8m7rQC43Z2UAKPORPNoFhDTOTCrfCND3LOT4+eKHi7/iuNaS4dz/MYhovx6F/BIsyeqkqG5aA9lC1Zk7kGAQHlWoMiX2ubigbhQ0AANQZjpseesWvU6B/KtqsKW77ZKOyeiwpHsQsIo1k753R5LJVOf6vNymBZEF2yiGp7MrkXe2iPP2jcZNes861cREn58lgPW5xn8yLwPM8ot7+Jw5KiF6eVkQ9jmNtPCGmPTcA5OcSF0e4vq3QMYWNzVvUP4QBGwJIafbp9aeyeHGunglMJ9Kf9q28CNA0UhC0mU7fa9/HCvN3x1uHgs5RBoZTEBgLDu4IVkivM431MgK+KZccmIhGLISD4F3Huz4NxJj+kdbekDB+NBnYlAdQKcdjtGbT2j34Dge3YLbxT/6MZeKzWtEXwct5KZgg/w3gDyCnPu8oSCMQGHMaU/p4B+3UxaaoWf1LjyQNPrIrS6ryzeDD+B2LgkDz6jaRuKRU4vNCY9De0HGd1JfZVLPMqIzzfrLf3Y+rQP2LlViLhk+9+OuK8rHDj/CzXo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OUhWaXhTbHVWL0pFSXBpbHllU1FlUVQxWlYvNURpcWlMQjhsVERXejVlaUVw?=
 =?utf-8?B?UG9DTEhvUHpxK1RaVUw2QVhqcjRkVEViM3kzRGk2czN2N1FFMlRUdUF4dUEw?=
 =?utf-8?B?TVFpa1BoZGJma0pqRkFLUGk0R0tKbG9ZV2ZjRlpsUWVDN0EvUnVjV2dWTXdQ?=
 =?utf-8?B?bDQ2L3pubUV0L21hMlJJajBjTVdNbFFTU3BOdnlsRk1HaTNHbzAzR21DMHd2?=
 =?utf-8?B?elFBQUhDTllObW80dTE1cTk0ZVRvWlFieU1mSVhGeU5UejhXNWFVVlhpakNW?=
 =?utf-8?B?UUo3NFQ0TXBsMXdIMkE4REpyR1BPY3NwRlVJNmQrRkMvaDlIM3k1TmZQK1ZX?=
 =?utf-8?B?Q3NpRzlpdG5pMlRYeVVFamZzZlE3ZnRPWitab3o4N25pT0NCS3VxRXo1a3Bl?=
 =?utf-8?B?RUhxMnpHdjkxTUZjM1dadmxjTXVxc0RTTnFNcHhHWE41aWs3S2pSUFU2SjFj?=
 =?utf-8?B?dUpkNUtzcDFiUndwcU82czFnbUpLaG02ajlFQlpVTCtZejFmbklLU2gzcDBw?=
 =?utf-8?B?N2c2cWdDVzZ2OWhIT0RYK3NxTy8wWWFHRFhVS2VyWCtrLzNFZVBrZnhhamFY?=
 =?utf-8?B?a2xQU0FFUE1IQXoyZmZ0Q3NLRHRSTnM2aFhGamlqaW4wVHBGRTY4NGttcTZN?=
 =?utf-8?B?U2U4b2ZZdjJPSGk2Z3NQdkJBcDArRi9HTTQ0NkpZNGhOdjFmQmdHRFJkTlY4?=
 =?utf-8?B?dDkvWTNjNEVJaDc5RWZFQS9HRFZOQkZLTVU0bVNHVG95SXljSEh5MjdNTnBH?=
 =?utf-8?B?RU5SRmo2L0lkQlZqQzBjejNPT3IyNkNxZ08wdmpDaDMzRzRNdk5JRFBESDJr?=
 =?utf-8?B?V3FoNG83M2JUVnFDUGl0RHVIejJvdTBudHllV1BRT2JlcFZDTEhMNWp3am12?=
 =?utf-8?B?cGpaL2FQMmRGd0dBYzBlVlYvK0lvN0dKWmpvSk5MdmxpMW1kMjh6RjFNWkQz?=
 =?utf-8?B?YTgrU1drTlltYmoxUldkQVNReXpicVRCT21wc3hNMDI2WDN0K29FUUkrT2JE?=
 =?utf-8?B?dk95UmJBMUY4QUhxcm9wdkJOUFZjcTFxUCtwOVhLdjRjVjVLTGI3bGNKT1pY?=
 =?utf-8?B?T0pKSHBibGgwYTZETUpiVHhiZ2V5anZYZVFxdmF0RmpFdGxFZUlTOVZxTEZO?=
 =?utf-8?B?N25mSHBRTEZZOVVvN0g2Q21FaENvbHlqQWJaVGtLb25oMmhLNjM4dkNQZ2ly?=
 =?utf-8?B?YlVFc2NrUWx5MlppVUNjeDZDcWVMWmFubEx4NWgzN0U2KzgreXQzL3AyUGR0?=
 =?utf-8?B?YTJ0US8xSmxKLzRhNGR2TS9oV08yUTFhN3hDbjFjSWlTeVZDcXAwc1VZSEdi?=
 =?utf-8?B?LzA1TGEvSzREQ0wzYTZjQ3ZHeW5WK2VDTUs1YlhYOHFDT0pPQy9HMVd6QUxv?=
 =?utf-8?B?N29mSGhTS0xYNUQ2NzdWUHVlU3VqSk9LeGV5NWZqeDVBZWI2OGJYQXA0T3Fy?=
 =?utf-8?B?emwvNWdtclpyRUZmZ0NqYmVqMVp0eVhQQ1I1NU02a2RPcEJ3Y0NHb2tHZzgy?=
 =?utf-8?B?Sm1aNDFEZGo0QmpvT0RhUlcwT1VoWHRFZ01MTUtGV09rL01qNUQzOURGOFdO?=
 =?utf-8?B?dFFKeWlRNi9rOEduNFYvVzRrc2QvaXlvTEQ0WHp3M0p6WCt3U2tzeGNyd0ZN?=
 =?utf-8?B?d3R1NHhHdUNZT0ZlNS9ZZ0NPZ2EvSUk4QnFIWUFvOVA2YnNOeTFJcHRpeWN1?=
 =?utf-8?B?ZHQ5a1pSMjVVUUNLd054UlV2bFBIZlJEMDgvdHFqTi94SEpjdk40dFBPUnFQ?=
 =?utf-8?B?UytaRDB1ZXl5eWl1YnZTbjJvUkd6QTN0Z0lLVXJKWXNXTVIrR09vMEdKSzFi?=
 =?utf-8?B?Z1NBdVpYLzQwY0I3MytKVTBjNVpYNFBNanFjQi9UNW92MTFKMEZmelhlS0NO?=
 =?utf-8?B?ZE9PMTBZeGxqa1krdUFpUG5aby9aNzc5MXkxc1BOOElsTDdzbXZQVjdkaUpz?=
 =?utf-8?B?WDc5NVhXUnRRUi9KUWFnVjFTU1JkVlZVMi9uSVVuejNxVkxiMlRxTUk3MExi?=
 =?utf-8?B?cFkvdFcvZWljRXE2bDJBR2FWakpZdytnODljTXJFTXBNWEFXenBEZkttaFdK?=
 =?utf-8?B?eENqbStkUnBDWmhQZm9uRVlBZGF6OTdzWlI2bzNBOTdGb0kvamZBa3FLTzI1?=
 =?utf-8?B?QVpxNnFvbTN1ekxIUXhsZGVVVTBzRStOT3dHYkVKc1JKc2d5MXIrcWNJb25N?=
 =?utf-8?B?MG1EUGwyNDRZT1IzaGpKVnJvVkw4OVV1RWRHZE1RZWt3RlhwODY3UUdrOVkr?=
 =?utf-8?B?MFRreS9VcnJMQVc0TjRWL1dNanp2QnU0QXU5SmxMaWtTVzJIczh4NHFSMWZX?=
 =?utf-8?Q?98AAlvwPklCGKAXDdv?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d7a3a993-3683-4c2c-6353-08df5f6754be
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:35:51.9544
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3IIs3gvzr3g3CdPyK4StKikXLc7sntZW9Xd92KD/K79+UOwZWbgMBms5qJHxa91sidfkkbeUjgD/f/ExyjqqZA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6096
X-purgate-ID: tlsNG-d62444/1797860157-BD0ED5FD-48BFC94F/0/0
X-purgate-type: clean
X-purgate-size: 3428
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fold the code into its callers, having them as separate function just makes
the code harder to read.  Rename rcu_quiesce_allowed() as the RCU
implementation no longer has the concept of quiesce periods.

No functional change intended.

Signed-off-by: Roger Pau Monné <roger.pau@amd.com>
Reviewed-by: Stefano Stabellini <stefano.stabellini@amd.com>
---
Changes since v3:
 - Carry over the changes done to rcu_quiesce_disable().

Changes since v1:
 - New in this version.

 xen/common/softirq.c       |  4 ++--
 xen/include/xen/rcupdate.h | 44 +++++++++++++++-----------------------
 2 files changed, 19 insertions(+), 29 deletions(-)

diff --git a/xen/common/softirq.c b/xen/common/softirq.c
index dc3aabce3330..39e1a9844afa 100644
--- a/xen/common/softirq.c
+++ b/xen/common/softirq.c
@@ -31,7 +31,7 @@ static void __do_softirq(unsigned long ignore_mask)
     unsigned long pending;
     bool rcu_allowed = !(ignore_mask & (1UL << RCU_SOFTIRQ));
 
-    ASSERT(!rcu_allowed || rcu_quiesce_allowed());
+    ASSERT(!rcu_allowed || rcu_processing_allowed());
 
     for ( ; ; )
     {
@@ -61,7 +61,7 @@ void process_pending_softirqs(void)
                                 (1UL << SCHED_SLAVE_SOFTIRQ);
 
     /* Block RCU processing in case of rcu_read_lock() held. */
-    if ( !rcu_quiesce_allowed() )
+    if ( !rcu_processing_allowed() )
         ignore_mask |= 1UL << RCU_SOFTIRQ;
 
     ASSERT(!in_irq() && local_irq_is_enabled());
diff --git a/xen/include/xen/rcupdate.h b/xen/include/xen/rcupdate.h
index 3916f80e8d0c..e1512f74bf2c 100644
--- a/xen/include/xen/rcupdate.h
+++ b/xen/include/xen/rcupdate.h
@@ -45,30 +45,7 @@ DECLARE_PER_CPU(unsigned int, rcu_lock_epoch);
 
 extern unsigned int rcu_epoch;
 
-static inline void rcu_quiesce_disable(void)
-{
-    unsigned int cpu = smp_processor_id();
-
-    preempt_disable();
-    /*
-     * Store the epoch ahead of increasing the count: an interrupt taking the
-     * RCU lock must not find the count raised and a stale epoch.
-     */
-    if ( !per_cpu(rcu_lock_cnt, cpu) )
-        per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
-    barrier();
-    per_cpu(rcu_lock_cnt, cpu)++;
-    smp_mb();
-}
-
-static inline void rcu_quiesce_enable(void)
-{
-    smp_mb();
-    this_cpu(rcu_lock_cnt)--;
-    preempt_enable();
-}
-
-static inline bool rcu_quiesce_allowed(void)
+static inline bool rcu_processing_allowed(void)
 {
     return !this_cpu(rcu_lock_cnt);
 }
@@ -134,7 +111,18 @@ typedef struct _rcu_read_lock rcu_read_lock_t;
  */
 static inline void rcu_read_lock(rcu_read_lock_t *lock)
 {
-    rcu_quiesce_disable();
+    unsigned int cpu = smp_processor_id();
+
+    preempt_disable();
+    /*
+     * Store the epoch ahead of increasing the count: an interrupt taking the
+     * RCU lock must not find the count raised and a stale epoch.
+     */
+    if ( !per_cpu(rcu_lock_cnt, cpu) )
+        per_cpu(rcu_lock_epoch, cpu) = rcu_epoch;
+    barrier();
+    per_cpu(rcu_lock_cnt, cpu)++;
+    smp_mb();
 }
 
 /**
@@ -144,8 +132,10 @@ static inline void rcu_read_lock(rcu_read_lock_t *lock)
  */
 static inline void rcu_read_unlock(rcu_read_lock_t *lock)
 {
-    ASSERT(!rcu_quiesce_allowed());
-    rcu_quiesce_enable();
+    ASSERT(!rcu_processing_allowed());
+    smp_mb();
+    this_cpu(rcu_lock_cnt)--;
+    preempt_enable();
 }
 
 /*
-- 
2.47.3


