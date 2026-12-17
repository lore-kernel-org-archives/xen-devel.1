Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD738606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yKY/DEcx
Received: from list by lists.xenproject.org with outflank-mailman.1538103.1717333 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZR-000655-C5; Thu, 17 Dec 2026 19:55:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538103.1717333; Thu, 17 Dec 2026 19:55:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZR-00064n-6k; Thu, 17 Dec 2026 19:55:21 +0000
Received: by outflank-mailman (input) for mailman id 1538103;
 Thu, 17 Dec 2026 19:55:20 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZP-0005xF-UB
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZP-00A4XK-B8
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:19 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e1e-2eae-0a2a0a5409dd-0a2a450ca508-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:19 +0100
Received: from [40.93.194.21]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e25-f479-0a2a450c0019-285dc215197b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:18 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:16 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:16 +0000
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
 b=OfrsrjvuwzeaOah1KNMNVqR6D5bBvmYtTDMC1R9KWkCcrIed5Lw6R9bpFCCbwvHeJ5X00H+n10BXCN72JMi0lA7VdAcg7OTG+JGnQSpa2T9xetl+s5Iy2aixsmYzWeJvZIB97g6O3mQS5nlGE8vxlh6JoEG0v/JYUiSLVgGtlZBj/rzzRrVMP2eTJ5qe+pdXD9PwTvj1kYdrKRK8LLjX1KNavlB61fQTPdbfM2Pd1c4aoK6m2BqbYNb3PCf6K3ckABOFQZ/mKuozlBXYZbkm/hG1XJKNzWnuTYIMVeNMpz8owI9pYflqY1ih9DbnmERp6Cfj8BDv995QIyAQ5JUekA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Y1fjRbAIY3NhPTZGP7P1TFvtfMWBZv12i+cVlosGqP0=;
 b=oUY8X2c+4nWupa12lWqQtAt8mLz33V56EwewU5tDq4gABSQPHAYPI6E6d29JKllhSNHN5zP5NBT6czq/Rb3Jja+conpY98y6lGjdLfyoNjxLiGHxndAMQBtuhFBnV9YGQle24yfKOe/mQgHXDm09SNqgfBxPA6NocgMY8qxNft5pBk8NDeZPqagqUGR1KeLrN8azSKqHjfK4Yx6WC1nSkR2CNMtJCRXZfxEKtIrUDWhy+ndq0NOy17r3U3uAQ2i+GFRCAnlZGzxW/nn4SOh3n/WshZYcNtycEgP3rQIGnz+3e3q3TynADwanTE0ZiZxv23HqQ7JkPAOBCaV1LfMMNA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Y1fjRbAIY3NhPTZGP7P1TFvtfMWBZv12i+cVlosGqP0=;
 b=yKY/DEcxJZ4+rMFA6mX0qh/D+mhCk0BW113KcxYii8YzkdFFl1MMrVMRmnEf0sk6sOSbUMlbkXXy7exeRKyEM/ODU7CSc5zDZkcgYd4qIexN2JxODlm7Zgd8Lihl/73r8Nx46Y775ix8p+wU7UZaDn+90js4PFOQM+gksWBClPc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 10/39] x86/p2m-pt: account for a write whatever the paging mode
Date: Thu, 17 Dec 2026 20:50:32 +0100
Message-ID: <20261217195101.15369-11-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0032.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::19) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: d3884d4e-0001-4602-0693-08df5c77ab75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	d+QrD3amlkoI+3dwmj1rsIRrT5R9DdMmxfAdvc1xBMzbipwara4bQYP3j4kA9HQsdcQEwxUi6aLSfpTejX8ReCI8VEIdrqKnAPwM4L/f05nPYdt2q9A61cC/scYLOuVgXAtLVaud03jEwgwsmwp9EWdFREBTQiXCpwtSOhL/1fBQgeqyek74V7uInm3HyooiMHhstNUyB+ZDrLKoIrsr5pC8UyigbSPUcAC3bMfBAE6YlDupoPs8ycHWO4zwTF6EHGEzWSvt+CbcxzDYPLuLbqyYoTITK+BtOQl8lSdkj3vjh/6fDTmEvPzdF6/+KWQNCI5oidjDyy3umOHpP/1KNGy7Qe1zX9KE+ostFUjfT/cSvqDeDUuj5PR+nPh5Njbf72kcIZlfoduuSmFB+cZtYq8P4ljQ9ffeCqwyLhwUcHriaOgicctiWfe0+f4wSchJeJcVhVS17jPlazUCfDwczHqFWdSjkTALVlFHIHHeNlgbn/aHy+zO9RdhurHt3tNG92MTuNDKzayxSJM5Bqmjaju52/C2w86PewVXDHfKnVbycO2H5g1gNyvq77Gs7EJb5QElaAugD74lLF0O/p62pi293VmWjl+19f+znAogfNpD+CipBqAyUINXmrH3BLswzzUxy9KK//eg+Uw6Ccdd3fzFqpb30cvS2UlORm9ap/k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KiHyun38HDCSu3+Df9NcGCpnhUjotqc6MvHPMUO9DeXJAgLtgC6gxjV484Eq?=
 =?us-ascii?Q?i+U/XG9We7ZopyK63p7HP7jfQhh8nPMMtj6cTdHPI7RZ+K5zx0Wl8VniNKTg?=
 =?us-ascii?Q?rJBNsV7XSvQUqIeUAZQ5vpURb5U1swiEG5XT1QkHGJ6+8NWhPyBgV1OhM/QW?=
 =?us-ascii?Q?5XZ9vMYBWH3H+Qixw0gTFPTEyH2P5DOfqenN96a5k8kTGz1UAfQbY1TKa3qn?=
 =?us-ascii?Q?GagSdkyVgGXLNOy/2V/tJ6HN/0dVEVSw6uLNadi9pZZQkhuUI9BpHqYtgoyk?=
 =?us-ascii?Q?2u4aJII4CvpcYr5LexEa0Xn7LYtlE2kqZVNR7BFVI/aDJhBPD+8qTAtoGAW2?=
 =?us-ascii?Q?7BkFYJDHITeLDGifWGankzlNbh2aR0gCBT4xC7owQ7lCNd/RsK1St4mYO9U3?=
 =?us-ascii?Q?jwHrgWnTWjYx19oEJ4Ev7bUM46rq4536uNFNxt4jHw8yIaUVN1MQ1/DhVKvz?=
 =?us-ascii?Q?QZunGlgjauLO6mtUJYIwTx73Skolj0Rhgx6tLHC9EoR3FBk8ZTmcIi1WE0RJ?=
 =?us-ascii?Q?74whlv2k5X3GQnOtO5nXPulA5C96HsSmHkG3fLxoSndbstKBb2Oi+ozCTNl2?=
 =?us-ascii?Q?lpymrSlKEcVuNKJS8suN1QTPZaEcSgy6rTRoP35LYoLoIP+JGODP3kEmeyOS?=
 =?us-ascii?Q?T9FhugJaC3LxGexUgYlnPgii8ewHazYq3gLuJBEBpOO/gjA/E189DGV4RIuN?=
 =?us-ascii?Q?MiKF39G1cKPYarfq584NJFvl1LLGKsF8K/thf0yyhWDmSKMBuZpfsTFaWYEE?=
 =?us-ascii?Q?dwcu0W5Mxj4B+wUX3oQCiWWHJjS1dALUzgs4zE2BOxR9PCS/oOc+oFoRO966?=
 =?us-ascii?Q?/vPZ4xBtb9TfictH0ZzdkY+BmndLlbWreyA3Agc2mlqlmefPX37xmcrMuT9T?=
 =?us-ascii?Q?8ms+RESHG3cPT59xjUBTXLnWKckZE6gctK5l8Hnsjnj+wL2Nt9dnIMY2LJ4e?=
 =?us-ascii?Q?AqEkobS84q4TZNLWunM7ZAIDnLzrs4vL/ij9HourHStE7Ir3zEKBzGrJi2c4?=
 =?us-ascii?Q?wxfegTQdUB5nkHp8DCGHcA9S/r6KbSN09KFvc3sGroJLgrdb8f/fIvTL/dFb?=
 =?us-ascii?Q?KIBDHQKjbIHxpBIVMC6Q0VKcITHjlbVNbj/ykLTDKDL8wnw7561EUlrpRqbF?=
 =?us-ascii?Q?BOkUvABffP24hm74WTs4ENb6/bhCqqhbhrF1SOAGaNiObtvOGdOtfmJz3Q13?=
 =?us-ascii?Q?ZZiY5j6TK6ttmTCWHhfieSv+oz1iIu008gbNsoUOrVm7d1NfLGFoZR4AiehV?=
 =?us-ascii?Q?HxOAAhoq58weIIo0vEivh9o95Fb2Wdk+qtZhvDTmBsSSNM5knTbyZBUi7+jq?=
 =?us-ascii?Q?v2m9+5Z6UmSD5p7YUyMw8KoY6+JxJY2FQVsG5Lc+XsYhMOy2Rq6SL7uuRiKj?=
 =?us-ascii?Q?tlTLHpb9NnD+Z5mYQ3fJcPkUaytIfaT46m3pm2wU09jrZLpSY/LCCmKSPEyT?=
 =?us-ascii?Q?T93TjVVQl/pdd+wnF8PxuC3EkxcekrX1r+hs8+waUnzRwWmxeKJ4LwH5DXKg?=
 =?us-ascii?Q?HtJhu7tq67VfMEtxjCgny/E5rQwqHHOCAtXiwa6i/J29dhia14K5WK4Iq0TG?=
 =?us-ascii?Q?Y9/T/rS6vBZtuwxgglMLfeFNc8TXAGWV3XV2vT5f/E5jUFSsrD4viDYhU5wL?=
 =?us-ascii?Q?XJ16ECcYbwH1VZKcVhj+xHotJLeS2aoAnhMDRiEtbYkcs5yJkM/q8vtcP0Cs?=
 =?us-ascii?Q?qttlkCoe2w6e/Txr08K6pgpGZ+WYtP2Yp7tMjh7QI/726jg8?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3884d4e-0001-4602-0693-08df5c77ab75
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:15.9015
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z0BCMQ8Hogackbn1XWRLLGO45t+iN8obPjMspiAMLdIUR0kphkcaS0dB2J0ta/InCxsy+6RMtA4HhcXtKjUlHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-d25034/1797537319-026DEA5B-DFA0BB2D/0/0
X-purgate-type: clean
X-purgate-size: 2691
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

write_p2m_entry() only calls p2m_entry_modify() under the condition
guarding the paging hooks: the domain has a vcpu with a paging mode, or
the p2m is a nested one.  The bookkeeping doesn't depend on the paging
mode.

A p2m_map_foreign or p2m_ioreq_server entry written before the domain
has a vcpu is thus not accounted: no reference is taken on the foreign
page, and neither nr_foreign nor ioreq.entry_count is incremented.  Its
removal once the vcpus exist is accounted.  It drops a page reference
that was never taken, or fails with -EILSEQ, or underflows
ioreq.entry_count.

Do it for every write, as EPT does.  The bookkeeping is then done under
the p2m lock only, and ahead of dropping the shadows of the old mapping,
so a refused write no longer drops them.

Fixes: c7a4c088ad1c ("x86/mm: split p2m ioreq server pages special handling into helper")
Fixes: ce0224bf96a1 ("x86/mm: handle foreign mappings in p2m_entry_modify")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 24 ++++++++----------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index f96732f52729..28a9f252139d 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -111,33 +111,25 @@ static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
 {
     struct domain *d = p2m->domain;
     const struct vcpu *v = current;
+    unsigned int oflags = l1e_get_flags(*p);
+    mfn_t omfn = l1e_get_mfn(*p);
+    int rc = p2m_entry_modify(p2m, p2m_flags_to_type(l1e_get_flags(new)),
+                              p2m_flags_to_type(oflags), l1e_get_mfn(new),
+                              omfn, level);
+
+    if ( rc )
+        return rc;
 
     if ( v->domain != d )
         v = d->vcpu ? d->vcpu[0] : NULL;
     if ( likely(v && paging_mode_enabled(d) && paging_get_hostmode(v)) ||
          p2m_is_nestedp2m(p2m) )
     {
-        unsigned int oflags;
-        mfn_t omfn;
-        int rc;
-
         paging_lock(d);
 
         if ( p2m->write_p2m_entry_pre && gfn != gfn_x(INVALID_GFN) )
             p2m->write_p2m_entry_pre(d, gfn, *p, new, level);
 
-        oflags = l1e_get_flags(*p);
-        omfn = l1e_get_mfn(*p);
-
-        rc = p2m_entry_modify(p2m, p2m_flags_to_type(l1e_get_flags(new)),
-                              p2m_flags_to_type(oflags), l1e_get_mfn(new),
-                              omfn, level);
-        if ( rc )
-        {
-            paging_unlock(d);
-            return rc;
-        }
-
         safe_write_pte(p, new);
 
         if ( p2m->write_p2m_entry_post )
-- 
2.56.1


