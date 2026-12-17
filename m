Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33BC606A33B
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=o2oY5FOU
Received: from list by lists.xenproject.org with outflank-mailman.1538160.1717414 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZx-0001ue-GR; Thu, 17 Dec 2026 19:55:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538160.1717414; Thu, 17 Dec 2026 19:55:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZx-0001uI-6O; Thu, 17 Dec 2026 19:55:53 +0000
Received: by outflank-mailman (input) for mailman id 1538160;
 Thu, 17 Dec 2026 19:55:51 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZv-0001RN-7U
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZu-008Z2Y-KI
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:50 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-22
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:50 +0100
Received: from [40.93.196.29]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e39-b4ea-0a2a45070019-285dc41dc1f1-6
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:50 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:55:44 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:44 +0000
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
 b=iHSoiyU7h0qqVxiKYQ6OgUQPMvQpomzdGILlhm7xexX0lI1EKAwIOPhlXIzuleD9PLH/WWulYHL8+TI6XzsTQq9sbsu6UYeOcNuKiVIhjoDA5SnJD2Dqu3fiR6KmwjY2+yFEZRgDiee3B1ToanabpCV4CW6cj03glpqeQZpEEtSWaJETxXMCybB2CQtsAphMlU1tigqdCoW0CseF3ZSVNuE+j2zYi8lVeSa/i835IunLPO99QOU0XfHqhQ3b6g2k524ftRe76OdFDHbVSmEV7ATCVuxYcbSh3zC+jl3fGJ1B0JL5PFlplb43jUdZwrYeP3JFj60mkJO+E5MUAZy0KQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8E/Mcpf4yc2hpfkg7All1nMufdmZEId1TZZWVOrXsA=;
 b=UQByMV1XcV/DFme58XHodWa+JlRvrsqw8NIk8DGHa4sSlbk/W/3KCsARacyz8Js6pIW++9zX3EKKtmyoJ1wJrjthhUhLzfkxd2E7YoNORphv919fzVHfrQrpi709y9Ws4APoDQrLzaYgvbj99IxZhKFSjJP9no0BV2uMILHLNhr2ygfvFS2HwrvsN+Bfpu6sIRw03glY/SXN8lCxRvKrFYKrkZObZEC82DhnQffKwDno0GgWjwcqLtynmFaHh0rcHlO6rfbvkOI+E395TaPHJl0XIwBF0UWPyA7ADXbv4u14QYhx+1UzPUQzwUardQ8D4TTgSigpyazpaGf4+2F0Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8E/Mcpf4yc2hpfkg7All1nMufdmZEId1TZZWVOrXsA=;
 b=o2oY5FOUF4v4IUh/62J+HAUvsHyenZPDawmVVJdXCB02SfuyYe1nbvef0u0IepFwPch7iAmDqVTLSs/IBjlKhn0UwpnRpSL70ye3G52Biu2v5kH3qduvkaxXGZkdU39O6EmqmHj3aYEcAEdX6J+bJg76cbSqLB+l6tV9hKVROU8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 19/39] x86/p2m: introduce common lookup logic
Date: Thu, 17 Dec 2026 20:50:41 +0100
Message-ID: <20261217195101.15369-20-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0215.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:56::15) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 1456d97a-4cc9-4adb-01b4-08df5c77bc3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	PmPNpPyIOWWa81DxZGnxjBiigtDZO2Mmsf8Ou31Iru/YhZ5IyVPKu5m+hJlrF2QdEV1GmIf72l1ME0VUMDnUCrvyfYf8HPKQqOBjPyaAOT5VslCVz2gFu5UhVX76KZG4Xrsgc5cTI2DOEnJrdhxQnLxNRPSpmseqHOZrhFvPo62ZFBnjVkZpMm8FFrRh3IgXybQzfT8IWvQ8U/pCLU7wdV0TwnsRcC/MQLItn9WjZw06P70e5QBgeOmwDtTIXZjOpDfL435judU0znUtsJ7zvWZm4M/dPdfrZ/oBrH8v5J7L/gJxAQsNEyS7cplLT8oPCmzkI5BNm6kWkQ/5uInVKF2XvU8GMCxJbu3AT6N6nVr2An7ze04NXyHdG3VKwGApkrDRJGtHlVcRFX6X4Gl2++Ht5YW+Gk/ySUzxS7lARzGqVdE2/lpBtaInwCbsBfGNRocZRFQskipdwUnlbuzi/lQ8+9V+6kwLhCn+jyMutHtzdIGTv84L4VgLF1ddUzIzBSCfjKY2JrNrzVqM9KUc/51l0uli7eAmeAPazGT99zpi4E6TLPc6XzZpxoInvWC9JGY/1sRj7YShxjH2D2A1vk01oHlJwMpt/ywVi5fmPuHmEtNjd3Adl5IXQryVj0lkLhf4M2uDS1ft67qPXuv2VDMCG++8oYnj8NQQhlQueUk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6qcmE+nnFJfCO5g7yO3zG3kPyl6Up3yijd5NNNRvIHs2pmrv377DoPWVdyU3?=
 =?us-ascii?Q?GybaxxAkKM5CK0mSCX8UBtH34ZEX2ERcjIN7FFfkXsfIxPtrcl3EbhWLH9uA?=
 =?us-ascii?Q?DLaXN6ZCWbUR8z4Si32ua2ZwOUBTOqT2CxmGudLwD5PsvUFmzHLFTe27ddhA?=
 =?us-ascii?Q?Tkdv44eMoTLQcvZMBdF5DqGTx2baYZvZevh9CJ5NANtk9Sjay+mrl12cHMFo?=
 =?us-ascii?Q?JT02egKJDqa8zl/0H8B/hZoL0NPQyzx+Hs9cJTw7KlvboecM2G99bcBLLdiW?=
 =?us-ascii?Q?OuD6kQUodHaHG/sp26cMr/wsBvipV12bnz7YVAWASmyPjpO0dyuVpVDDTfiA?=
 =?us-ascii?Q?h6ag7EoDUFhI2+pxL0fKd5/qJas2e6egWNWtP322tr0BH3UrZa1cYUtty9UB?=
 =?us-ascii?Q?foLN0FkQ1SxmnQDNuNm/VzJKmDX0AXlJhvB+cYsTzAexms/01XvwPdbKGVjT?=
 =?us-ascii?Q?FOYgUs8P5YyHHLcgEN8kpCTQWxLLXC5FvTRCU7BL9CXS57aZSjUwycRIk4Ry?=
 =?us-ascii?Q?qRTA33OlCFSwWZUFirDfx3RKHZW2nrBZ/jF71De6orw2ojy1cctpioxlfGdx?=
 =?us-ascii?Q?Zfk9apAbczyz8OxYOlqPbziAmnrj1gBbo4P1zWXdZs049bDpHMEeNlSuDUes?=
 =?us-ascii?Q?GKeEXVb3p0kdirxrYQqGQChxxeefz1q/AsLCVPUzdxeDkouMIlAKND0LQsFt?=
 =?us-ascii?Q?DDNE0xQ4emv9P0xeMxTGnfSwIPxTDYvbPqANxLKYFO62KU67d1TIbo3sZJYx?=
 =?us-ascii?Q?WfCsaH5ofd+9eF8cXcka3A25SLcTutQIZ9rVPt/SrCP6EaP7u3ebEZSfI2gA?=
 =?us-ascii?Q?Kj/0ErZQ1IgK/bC0AaaxQtBM9UrW2UORZlH4f7QgCCPkv3hOifK1opzpAJ75?=
 =?us-ascii?Q?50YcZPK8mynUn1+SF4xfixXa9AnYBvMJOBJCMuNe46mP3f1BY+AYaxlr4Hjw?=
 =?us-ascii?Q?QiTMfYmMYx2ORpo65TSJmad/VGbGNQsXKbb1LtCr1xoMFxfJd+PefP29aXof?=
 =?us-ascii?Q?GTQy0+mD4yOtGQSb90b8b1u1+kbUt3irgcQw3Pl6RLymcE5416rKiNhUH/jt?=
 =?us-ascii?Q?DISjCxVy5T55/ZLReEERVPCiAifcSsHT/H5450I1kX0nKZnBdJHp9szLeGBM?=
 =?us-ascii?Q?1amtyAUI07JZUAXWyD8SLIElyEKKUg6w554Bufrd1I2GXuZW+6NYj3yhxied?=
 =?us-ascii?Q?x0/FA6NVwR8RzIBVM7Ick3AN62X2sgxKVgWZh+npdqVq0jAA5VeHgzOzfu7o?=
 =?us-ascii?Q?Zl/UfM7Lah6VIWJEuPkN9oQp3ZpyjkNIoEhbryrPDM86cFTTRMQMl1ss7cdK?=
 =?us-ascii?Q?RlzVSPjMwy/lLwKcAI48YY2vExE5dX3wNzOv9FHXgfo0Q0te6DobfRgQVa3c?=
 =?us-ascii?Q?rymOsvKHMrMpaqvFeKWj0DGz6Bbpb9O16fB5B7h+3zbsAhU2PnupFJtF6/jK?=
 =?us-ascii?Q?Z3o/ZvSct+BqRTjTWxQmDmOpIscRGTzJzW/4pcrAG2qiESB9Ezh/BADh0YWX?=
 =?us-ascii?Q?YwmO7boHljeZ/LknzwTRhNJf2t1jUaU0vLgwdGqa/mK4KRQkfkINNStfzRIi?=
 =?us-ascii?Q?G+pOw1899dK91Mwee4kkY66DQVfNngONZ3kRMpl9UbAnSoNHg2MQnf93ylI/?=
 =?us-ascii?Q?+6RWuw7IWfOPIvOSntx9WpPGiMSvi2tJbcIN/xsobHrcfqF9QDUYwe8temf6?=
 =?us-ascii?Q?PdSXcZsrLUlZ74CKbJuej/kclvwY84gbhAOnHRMj57HQ2QSd?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1456d97a-4cc9-4adb-01b4-08df5c77bc3e
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:44.0204
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UTnO4gBT+9A7WGUhvBUDCfjiwwXWMcrbAvW8meqT5dtP/SwM/kO0QKlAh32fGUwwzDzg5pn8a2DEDqZ5sZzT/A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ef75cf/1797537350-36EDEAE4-ED1FF27F/0/0
X-purgate-type: clean
X-purgate-size: 18265
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m_pt_get_entry() and ept_get_entry() walk the tables the same way:
down to the entry mapping the gfn or to a hole, collecting the pending
re-calculations, and populating a populate-on-demand entry if asked.

Add p2m_tbl_get_entry() to do that for any format, in a new
p2m-tables.c file.  A format describes the layout of its entries as
masks in struct p2m_domain, so that the walk tests an entry inline.
What the formats have in common is used directly: the read, write and
superpage bits, and the frame.

Describe the layout NPT and shadow paging use, and use the walk for
them.  p2m_pt_get_entry() stays as a wrapper, for the get_entry hook.

Functional changes:

 - A failed 1G populate is no longer logged.
 - Above level 1, an entry that doesn't refer to a table is only a
   mapping if it is a superpage, present or not.  NPT and shadow paging
   have no superpage that isn't present, besides the populate-on-demand
   ones.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h |  42 ++++++++
 xen/arch/x86/mm/Makefile       |   1 +
 xen/arch/x86/mm/p2m-pt.c       | 182 +++------------------------------
 xen/arch/x86/mm/p2m-tables.c   | 160 +++++++++++++++++++++++++++++
 xen/arch/x86/mm/p2m.h          |  57 +++++++++++
 5 files changed, 273 insertions(+), 169 deletions(-)
 create mode 100644 xen/arch/x86/mm/p2m-tables.c

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 5566ee9627ad..5e0b01371b08 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -196,6 +196,9 @@ typedef enum {
     p2m_alternate,
 } p2m_class_t;
 
+/* A p2m page-table entry, of any format. */
+typedef uint64_t p2m_pte_t;
+
 /* Per-p2m-table state */
 struct p2m_domain {
 #ifdef CONFIG_HVM
@@ -238,6 +241,39 @@ struct p2m_domain {
     /* Alternate p2m: count of vcpu's currently using this p2m. */
     atomic_t           active_vcpus;
 
+    /* Layout and hooks for hardware-specific p2m format. */
+
+    /* Level of the entries of the root table. */
+    unsigned int root_level;
+
+    /* An entry is present if any of these bits is set. */
+    p2m_pte_t present_mask;
+
+    /*
+     * An entry is empty if none of these bits is set.  An entry that isn't
+     * present isn't necessarily empty: a populate-on-demand or a paging entry,
+     * for example.
+     */
+    p2m_pte_t used_mask;
+
+    /* Type field. */
+    p2m_pte_t type_mask;
+
+    /*
+     * Access field.  0 if the format has none: every access is then
+     * reported as allowed.
+     */
+    p2m_pte_t access_mask;
+
+    /*
+     * Suppress-VE bit.  0 if the format has none: #VE is then reported as
+     * suppressed.
+     */
+    p2m_pte_t sve_mask;
+
+    /* Types need re-calculation if the masked bits match the value. */
+    p2m_pte_t type_recalc_mask, type_recalc_val;
+
     int                (*set_entry)(struct p2m_domain *p2m,
                                     gfn_t gfn,
                                     mfn_t mfn, unsigned int page_order,
@@ -866,6 +902,12 @@ static inline p2m_type_t p2m_recalc_type(bool recalc, p2m_type_t t,
     return p2m_recalc_type_range(recalc, t, p2m, gfn, gfn);
 }
 
+/* The operations shared by the page-table formats. */
+mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
+                        p2m_type_t *t, p2m_access_t *a,
+                        p2m_query_t q, unsigned int *page_order,
+                        bool *sve);
+
 int p2m_pt_handle_deferred_changes(uint64_t gpa);
 
 /*
diff --git a/xen/arch/x86/mm/Makefile b/xen/arch/x86/mm/Makefile
index 960f6e840945..55bd985081f3 100644
--- a/xen/arch/x86/mm/Makefile
+++ b/xen/arch/x86/mm/Makefile
@@ -12,5 +12,6 @@ obj-$(CONFIG_HVM) += p2m.o
 obj-y += p2m-basic.o
 obj-$(CONFIG_INTEL_VMX) += p2m-ept.o
 obj-$(CONFIG_HVM) += p2m-pod.o p2m-pt.o
+obj-$(CONFIG_HVM) += p2m-tables.o
 obj-y += paging.o
 obj-y += physmap.o
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 095da09bbade..fd91ec9219a1 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -26,6 +26,7 @@
 #include <asm/hvm/nestedhvm.h>
 
 #include "mm-locks.h"
+#include "p2m.h"
 
 /*
  * We may store INVALID_MFN in PTEs.  We need to clip this to avoid trampling
@@ -779,175 +780,7 @@ p2m_pt_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
                  p2m_type_t *t, p2m_access_t *a, p2m_query_t q,
                  unsigned int *page_order, bool *sve)
 {
-    mfn_t mfn;
-    unsigned long gfn = gfn_x(gfn_);
-    paddr_t addr = ((paddr_t)gfn) << PAGE_SHIFT;
-    l2_pgentry_t *l2e;
-    l1_pgentry_t *l1e;
-    unsigned int flags;
-    p2m_type_t l1t;
-    bool recalc;
-
-    ASSERT(paging_mode_translate(p2m->domain));
-
-    if ( sve )
-        *sve = 1;
-
-    /* XXX This is for compatibility with the old model, where anything not 
-     * XXX marked as RAM was considered to be emulated MMIO space.
-     * XXX Once we start explicitly registering MMIO regions in the p2m 
-     * XXX we will return p2m_invalid for unmapped gfns */
-    *t = p2m_mmio_dm;
-    /* No access for a hole.  Any other entry reports every access. */
-    *a = p2m_access_n;
-
-    if ( gfn > p2m->max_mapped_pfn )
-    {
-        /* This pfn is higher than the highest the p2m map currently holds */
-        if ( page_order )
-        {
-            for ( *page_order = 3 * PAGETABLE_ORDER; *page_order;
-                  *page_order -= PAGETABLE_ORDER )
-                if ( (gfn & ~((1UL << *page_order) - 1)) >
-                     p2m->max_mapped_pfn )
-                    break;
-        }
-        return INVALID_MFN;
-    }
-
-    mfn = pagetable_get_mfn(p2m_get_pagetable(p2m));
-
-    {
-        l4_pgentry_t *l4e = map_domain_page(mfn);
-        l4e += l4_table_offset(addr);
-        if ( page_order )
-            *page_order = 3 * PAGETABLE_ORDER;
-        if ( (l4e_get_flags(*l4e) & _PAGE_PRESENT) == 0 )
-        {
-            unmap_domain_page(l4e);
-            return INVALID_MFN;
-        }
-        mfn = l4e_get_mfn(*l4e);
-        recalc = needs_recalc(l4, *l4e);
-        unmap_domain_page(l4e);
-    }
-    {
-        l3_pgentry_t *l3e = map_domain_page(mfn);
-        l3e += l3_table_offset(addr);
-        if ( page_order )
-            *page_order = 2 * PAGETABLE_ORDER;
-
-pod_retry_l3:
-        flags = l3e_get_flags(*l3e);
-        if ( !(flags & _PAGE_PRESENT) )
-        {
-            if ( p2m_is_pod(p2m_flags_to_type(flags)) )
-            {
-                if ( q & P2M_ALLOC )
-                {
-                    if ( p2m_pod_demand_populate(p2m, gfn_, PAGE_ORDER_1G) )
-                        goto pod_retry_l3;
-                    gdprintk(XENLOG_ERR, "%s: Allocate 1GB failed!\n", __func__);
-                }
-                else
-                    *t = p2m_populate_on_demand;
-            }
-            unmap_domain_page(l3e);
-            return INVALID_MFN;
-        }
-        if ( flags & _PAGE_PSE )
-        {
-            mfn = mfn_add(l3e_get_mfn(*l3e),
-                          l2_table_offset(addr) * L1_PAGETABLE_ENTRIES +
-                          l1_table_offset(addr));
-            *a = p2m_access_rwx;
-            *t = p2m_recalc_type(recalc || _needs_recalc(flags),
-                                 p2m_flags_to_type(flags), p2m, gfn);
-            unmap_domain_page(l3e);
-
-            ASSERT(mfn_valid(mfn) || !p2m_is_ram(*t));
-            return mfn;
-        }
-
-        mfn = l3e_get_mfn(*l3e);
-        if ( _needs_recalc(flags) )
-            recalc = 1;
-        unmap_domain_page(l3e);
-    }
-
-    l2e = map_domain_page(mfn);
-    l2e += l2_table_offset(addr);
-    if ( page_order )
-        *page_order = PAGETABLE_ORDER;
-
-pod_retry_l2:
-    flags = l2e_get_flags(*l2e);
-    if ( !(flags & _PAGE_PRESENT) )
-    {
-        /* PoD: Try to populate a 2-meg chunk */
-        if ( p2m_is_pod(p2m_flags_to_type(flags)) )
-        {
-            if ( q & P2M_ALLOC ) {
-                if ( p2m_pod_demand_populate(p2m, gfn_, PAGE_ORDER_2M) )
-                    goto pod_retry_l2;
-            } else
-                *t = p2m_populate_on_demand;
-        }
-    
-        unmap_domain_page(l2e);
-        return INVALID_MFN;
-    }
-    if ( flags & _PAGE_PSE )
-    {
-        mfn = mfn_add(l2e_get_mfn(*l2e), l1_table_offset(addr));
-        *a = p2m_access_rwx;
-        *t = p2m_recalc_type(recalc || _needs_recalc(flags),
-                             p2m_flags_to_type(flags), p2m, gfn);
-        unmap_domain_page(l2e);
-        
-        ASSERT(mfn_valid(mfn) || !p2m_is_ram(*t));
-        return mfn;
-    }
-
-    mfn = l2e_get_mfn(*l2e);
-    if ( needs_recalc(l2, *l2e) )
-        recalc = 1;
-    unmap_domain_page(l2e);
-
-    l1e = map_domain_page(mfn);
-    l1e += l1_table_offset(addr);
-    if ( page_order )
-        *page_order = 0;
-
-pod_retry_l1:
-    flags = l1e_get_flags(*l1e);
-    l1t = p2m_flags_to_type(flags);
-    /*
-     * Report the frame and the type of an entry even when it isn't present,
-     * unless its type is p2m_invalid or populate-on-demand.
-     */
-    if ( l1t == p2m_invalid || p2m_is_pod(l1t) )
-    {
-        /* PoD: Try to populate */
-        if ( p2m_is_pod(l1t) )
-        {
-            if ( q & P2M_ALLOC ) {
-                if ( p2m_pod_demand_populate(p2m, gfn_, PAGE_ORDER_4K) )
-                    goto pod_retry_l1;
-            } else
-                *t = p2m_populate_on_demand;
-        }
-    
-        unmap_domain_page(l1e);
-        return INVALID_MFN;
-    }
-    mfn = l1e_get_mfn(*l1e);
-    *a = p2m_access_rwx;
-    *t = p2m_recalc_type(recalc || _needs_recalc(flags), l1t, p2m, gfn);
-    unmap_domain_page(l1e);
-
-    ASSERT(mfn_valid(mfn) || !p2m_is_any_ram(*t) || p2m_is_paging(*t));
-    return mfn;
+    return p2m_tbl_get_entry(p2m, gfn_, t, a, q, page_order, sve);
 }
 
 static void cf_check p2m_pt_change_entry_type_global(
@@ -1180,6 +1013,17 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
 /* Set up the p2m function pointers for pagetable format */
 void p2m_pt_init(struct p2m_domain *p2m)
 {
+    p2m->root_level = 4;
+    p2m->present_mask = _PAGE_PRESENT;
+    p2m->used_mask = ~(p2m_pte_t)(PADDR_MASK & PAGE_MASK);
+    /* See p2m_flags_to_type(). */
+    p2m->type_mask = put_pte_flags(0x7f << 12);
+    /* The format has no access field and no suppress-VE bit. */
+    p2m->access_mask = 0;
+    p2m->sve_mask = 0;
+    /* U clear: the entry needs re-calculation, which only covers the types. */
+    p2m->type_recalc_mask = _PAGE_USER;
+    p2m->type_recalc_val = 0;
     p2m->set_entry = p2m_pt_set_entry;
     p2m->get_entry = p2m_pt_get_entry;
     p2m->recalc = do_recalc;
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
new file mode 100644
index 000000000000..f57386ddd228
--- /dev/null
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -0,0 +1,160 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * The page-table code shared by the p2m formats.  It uses the layout and the
+ * hooks each format sets in struct p2m_domain.
+ */
+
+#include <xen/domain_page.h>
+#include <xen/mm.h>
+
+#include <asm/p2m.h>
+#include <asm/paging.h>
+
+#include "p2m.h"
+
+static inline bool pte_is_table(const struct p2m_domain *p2m,
+                                p2m_pte_t e, unsigned int level)
+{
+    return level > 1 && p2m_pte_present(p2m, e) &&
+           !(e & P2M_PTE_SUPERPAGE);
+}
+
+/* Current HAP implementations only support 2M and 1G superpages. */
+static inline bool pte_is_superpage(p2m_pte_t e, unsigned int level)
+{
+    return level > 1 && level <= 3 && (e & P2M_PTE_SUPERPAGE);
+}
+
+/*
+ * Return the frame of the entry, and set its type, access and suppress-VE.
+ * Returns INVALID_MFN for an entry that is empty or of type p2m_invalid.
+ */
+static inline mfn_t pte_decode(const struct p2m_domain *p2m, p2m_pte_t e,
+                               p2m_type_t *t, p2m_access_t *a, bool *sve)
+{
+    p2m_type_t type = p2m_pte_type(p2m, e);
+
+    if ( type == p2m_invalid )
+        return INVALID_MFN;
+
+    *t = type;
+    *a = p2m->access_mask
+         ? MASK_EXTR(e, p2m->access_mask)
+         : p2m_access_rwx;
+    if ( sve )
+        *sve = !p2m->sve_mask || (e & p2m->sve_mask);
+
+    return p2m_pte_mfn(e);
+}
+
+/*
+ * Look 'gfn' up.  Returns its frame, or INVALID_MFN if it has none, with the
+ * type, access, suppress-VE and order of its entry.
+ */
+mfn_t p2m_tbl_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
+                        p2m_type_t *t, p2m_access_t *a,
+                        p2m_query_t q, unsigned int *page_order,
+                        bool *sve)
+{
+    unsigned long gfn = gfn_x(gfn_);
+    unsigned int level = p2m->root_level;
+    p2m_pte_t *table;
+    mfn_t mfn = INVALID_MFN;
+    bool recalc = false;
+
+    ASSERT(paging_mode_translate(p2m->domain));
+
+    /*
+     * TODO: This is for compatibility with the old model, where anything not
+     * marked as RAM was considered to be emulated MMIO space.  Once we start
+     * explicitly registering MMIO regions in the p2m we will return
+     * p2m_invalid for unmapped gfns.
+     */
+    *t = p2m_mmio_dm;
+    *a = p2m_access_n;
+    if ( sve )
+        *sve = true;
+
+    if ( gfn > p2m->max_mapped_pfn )
+    {
+        /* This gfn is higher than the highest the p2m map currently holds */
+        for ( ; level > 1; level-- )
+            if ( (gfn & ~((1UL << ((level - 1) * PAGETABLE_ORDER)) - 1)) >
+                 p2m->max_mapped_pfn )
+                break;
+        goto out;
+    }
+
+    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
+    for ( ; ; level-- )
+    {
+        unsigned int order = (level - 1) * PAGETABLE_ORDER;
+        const p2m_pte_t *p = table + p2m_tbl_index(gfn, level);
+        p2m_pte_t e;
+        p2m_type_t type;
+        bool present;
+
+ retry:
+        e = read_atomic(p);
+        present = p2m_pte_present(p2m, e);
+        if ( !present && p2m_pte_pod(p2m, e) )
+        {
+            if ( !(q & P2M_ALLOC) )
+            {
+                *t = p2m_populate_on_demand;
+                break;
+            }
+
+            ASSERT(order <= PAGE_ORDER_1G);
+            if ( !p2m_pod_demand_populate(p2m, gfn_, order) )
+                break;
+            goto retry;
+        }
+
+        /* A pending re-calculation applies to all the levels below. */
+        if ( p2m_pte_needs_type_recalc(p2m, e) )
+            recalc = true;
+
+        if ( pte_is_table(p2m, e, level) )
+        {
+            p2m_pte_t *next = map_domain_page(p2m_pte_mfn(e));
+
+            unmap_domain_page(table);
+            table = next;
+            continue;
+        }
+
+        /*
+         * Above level 1 an entry that is neither a table entry nor a superpage
+         * is treated as empty.
+         */
+        if ( level > 1 && !pte_is_superpage(e, level) )
+            break;
+
+        mfn = pte_decode(p2m, e, &type, a, sve);
+        if ( mfn_eq(mfn, INVALID_MFN) )
+            break;
+
+        *t = p2m_recalc_type(recalc, type, p2m, gfn);
+        /* The frame of 'gfn' within a superpage. */
+        mfn = mfn_add(mfn, gfn & ((1UL << order) - 1));
+        ASSERT(mfn_valid(mfn) || !p2m_is_any_ram(*t) || p2m_is_paging(*t));
+        break;
+    }
+    unmap_domain_page(table);
+
+ out:
+    if ( page_order )
+        *page_order = (level - 1) * PAGETABLE_ORDER;
+
+    return mfn;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/arch/x86/mm/p2m.h b/xen/arch/x86/mm/p2m.h
index 635f5a7f45cd..105f1cd01dd9 100644
--- a/xen/arch/x86/mm/p2m.h
+++ b/xen/arch/x86/mm/p2m.h
@@ -33,6 +33,63 @@ int ept_p2m_init(struct p2m_domain *p2m);
 void ept_p2m_uninit(struct p2m_domain *p2m);
 void p2m_init_altp2m_ept(struct domain *d, unsigned int i);
 
+#ifdef CONFIG_HVM
+/*
+ * The NPT and EPT page-table formats differ in the layout of their entries,
+ * in what a write means for the paging code, and in how the TLBs are flushed.
+ * The page-table code is otherwise shared, and uses the layout and the hooks
+ * each format sets in struct p2m_domain.
+ */
+#define P2M_TBL_ENTRIES (1U << PAGETABLE_ORDER)
+
+/* Common to the formats: the read, write and superpage bits. */
+#define P2M_PTE_READ      _PAGE_PRESENT
+#define P2M_PTE_WRITE     _PAGE_RW
+#define P2M_PTE_SUPERPAGE _PAGE_PSE
+
+static inline bool p2m_pte_present(const struct p2m_domain *p2m, p2m_pte_t e)
+{
+    return e & p2m->present_mask;
+}
+
+static inline bool p2m_pte_empty(const struct p2m_domain *p2m, p2m_pte_t e)
+{
+    return !(e & p2m->used_mask);
+}
+
+static inline mfn_t p2m_pte_mfn(p2m_pte_t e)
+{
+    return _mfn((e & PADDR_MASK) >> PAGE_SHIFT);
+}
+
+/* The type of an entry.  An empty entry has none (p2m_invalid). */
+static inline p2m_type_t p2m_pte_type(const struct p2m_domain *p2m,
+                                      p2m_pte_t e)
+{
+    if ( p2m_pte_empty(p2m, e) )
+        return p2m_invalid;
+
+    return MASK_EXTR(e, p2m->type_mask);
+}
+
+/* Whether an entry that isn't present is populate-on-demand. */
+static inline bool p2m_pte_pod(const struct p2m_domain *p2m, p2m_pte_t e)
+{
+    return p2m_pte_type(p2m, e) == p2m_populate_on_demand;
+}
+
+static inline bool p2m_pte_needs_type_recalc(const struct p2m_domain *p2m,
+                                             p2m_pte_t e)
+{
+    return (e & p2m->type_recalc_mask) == p2m->type_recalc_val;
+}
+
+static inline unsigned int p2m_tbl_index(unsigned long gfn, unsigned int level)
+{
+    return (gfn >> ((level - 1) * PAGETABLE_ORDER)) & (P2M_TBL_ENTRIES - 1);
+}
+#endif /* CONFIG_HVM */
+
 #endif /* __ARCH_MM_P2M_H__ */
 
 /*
-- 
2.56.1


