Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47C1606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=tOVOgkjC
Received: from list by lists.xenproject.org with outflank-mailman.1538241.1717537 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaW-0007e2-ES; Thu, 17 Dec 2026 19:56:28 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538241.1717537; Thu, 17 Dec 2026 19:56:28 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaW-0007be-0Y; Thu, 17 Dec 2026 19:56:28 +0000
Received: by outflank-mailman (input) for mailman id 1538241;
 Thu, 17 Dec 2026 19:56:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaU-0007QR-7Y
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaT-001wrA-Jy
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:25 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e4c-8faa-0a2a0a5109dd-0a2a45088758-40
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:25 +0100
Received: from [52.101.56.52]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e67-f659-0a2a45080019-3465383420d9-5
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:25 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:23 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:23 +0000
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
 b=kwVkSFVRjoR9CqvXQSU8E3PE81Ch+5Y09h/yornw9AWQdFMh8SGs3uGnbVBNt+rabWs/1YxifwDhjs+G5haZ0iHO07xLuHO4wyUpKxQ4p7xDSvCbHXAhWePVBfK3Zb/Qqq6WkLkSfv/IOL/ZjGT4d/vs8aV0dVZtOaEzWOl5Lyvdw66pFVYtmHoorx6rWa9TKDaI/MNJ6gccDTVYyCozW0MIIzGon70ahq99rU8ahpl8F1KoHVylfcOldlttE8yDdjqFv5OTWsOO2N4Z/kOZpDnVv3cVQpAOH/sgMLFvwzjDOkm3e3B7Gpc+rcjxepYTaahSteHRjd1yHVs7Sd/c8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Kl617g+qKXnzsdqvpPpI2QgPd4gNA6D0nCsbNp5jmeE=;
 b=dlorwiAK++KsGsAWs94z3BPWeYjcig1SYUGJfyWI1J232dqiCNeddNlK5brOHEpt+MHaPJNkTcSEEgdi+V6b+A5tZBAu+ivgy+drJ8Kqxgp65QAktK0gw2tlYxHgWu5g6dXDdoMZ3sHSlFJeCKF3j6uQ5X0nIwD0zUke0qKmVnJfWAz7jCWciqQZjPm4R5hf+azr48W0dtYvkuAEq/gKlu7XoM3bBk5pA8lVNPUgqNN3p0BRcbQxpUDprzLKEEn2pqd7hesq/vokQiAX5fAL50y2wr219AEi8/7mHene5SCfEUKy9eEBxH3jQhCfX9qGapzMe3lznVzoDG9MBVTxAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Kl617g+qKXnzsdqvpPpI2QgPd4gNA6D0nCsbNp5jmeE=;
 b=tOVOgkjCkAZd/KfOSfLHwC7rY1T4+5IENbQ1nnErydXg20q0quNWKP1KA0xjq9PNuUSzxS824jasWc7EopA0bmRz9YMjzkXca852MMyvr2AgGJzZJTNqmHfEYn8b1w5iaRfnnDyYRed+H/lt46TQcGxv0ngZVt1eLHe/1Ouy1QY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 33/39] x86/p2m: introduce common re-calculation logic
Date: Thu, 17 Dec 2026 20:50:55 +0100
Message-ID: <20261217195101.15369-34-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF0000090F.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::32d) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 909d1b45-da4e-4280-4139-08df5c77d39d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Tjmi33mQixepOX3RDyuvsHu19W3z0YSQd3V054tSUh4xQzzTy+XLz0laGT7nbxq/KfUNlF3LN8yRL/tIDuhZtJa0n0EYTbH65Eit85U4di+t0FDkIjnZQQ84YNSrX4SeE8r02muyWDWZ25Ne3A+2nH2AkTG8cI0jJLHaOL6+z/THJBgKdDC9ZZ1vzVbWFRQ2EdCwg1OyXwjwJ4XPzqocWw5fDofj5PHhAarGim4IJEaCKN1CppZ4bI+hgEes4A5E1h7WkjaPiMPwarMrSyUEl/KcvRU+SFt77EX9PHixCuzftMN4Q86R1vmcIirrJR7xaO3Ih93RceGeO4ssEC7c3C46IqHVBKggpBvQK4I6N2LvuwrNzcefPVfTBp23iB+wuvr5vEddeXqrgyieXgFEJP7s2PZIADW5HYkuWHiKQiN6oXMcyz6zF7MtXZPseqIUMU2CsNemwK29f/hJpEVYlt2mnU5Ep49G3fZHeN3hAqwPwgD/Q0yV31iuycqXER4md5X2YOSSv6LDVGa1i1NBzpmcq3L5cG4cHbT3hS21uHPboh0HYzSehTAbyCMsRCuo9zysvoEbEnhLZEkFoW3AapLAPdG3oGgTRXW6PrdGAus+2b3ai5bujfIhN9QFyQmT9bI0a68Q/dqo8etlnBjkavXIE2IwAomlt5EZ137eQpQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?URZSGoF2KSII/WHjr/ZkqaXKhWzCXTUSrUQeA5v7lToAj+8bYITJlgS9D4Y6?=
 =?us-ascii?Q?FhsFJH9p483seWvJWiICFV4I5ieILaX7GXcXHbtAeIxzmBRsBNYzoYxSYu/7?=
 =?us-ascii?Q?5bk6eO8wBTiuoPv7nSrmTK2fbKJn+5XRhyOlpy0AxieIIhrSocDNTpI3Jlzl?=
 =?us-ascii?Q?KWksPU7U5/Rf3iT5psEBzH4YgNa9ujxYRHZNEqcZzrfll9HZHXFJ+bR0GHDq?=
 =?us-ascii?Q?n5OaWuZDz2C68w7KzszNqAnAS08EIeH0NB6RnMUVNFm30YkhgY4o9CMmYjYZ?=
 =?us-ascii?Q?leQN3s5KLxEM2hqCRUN7x9h+P9WTqjnGa1ud5HkARthMDpJsv8zxsJfHcL66?=
 =?us-ascii?Q?rx4/wyhsMgwPzNYoogoEirhvTZiZGTYGymZtfk7XwdA4pTqX1NpoYceXi/6D?=
 =?us-ascii?Q?uBLiFrR4y7yUSPuLYg+6vPIgRTB4hV1WLykVP9Riz1FSqtdWZ7ZO++ONuRJD?=
 =?us-ascii?Q?jW29qSyfmefrZr9BWuaT75dMp/qgSMiIMm5jNLqQKTnm3Fm11gAfdQvbtpfw?=
 =?us-ascii?Q?nfHgp3DZcwODXM6BvGZTWQcP5kiKHJ4zaa5N8HlPzi7hvJF2HdfS57tZr9Wo?=
 =?us-ascii?Q?k95aFtX06tz/MXNulrupUkGiCfO10EbOEXQJwQuZQZv48rWE2PdH4VBy8ywK?=
 =?us-ascii?Q?wkPoSiURHjNFU/da9zGWY5CpU9dbU20VkUnIPOKnxlU0nAJ0Yj0uloQK04+i?=
 =?us-ascii?Q?ltYJyWMoUv7xh1M9HTssPSOjs0FVhqdHhYIzRlMrAh8pwsQeu/IsmIeyEQ14?=
 =?us-ascii?Q?vCAvAYxcgWNLPjDyRQJiWjY2vKnQHf1XMhKO7CvbbSvJyc63gGRle9GiGQip?=
 =?us-ascii?Q?m6Y/EHbSx/xFu5o5Fw2WFkaV9KAeXHgA2oB/zQ1yBH2P1LHNAw1EzwHRuC5d?=
 =?us-ascii?Q?PchmxQrWVGWBhEiBCWsORCgTPzgmrJbvzpc/6TKlLcN4WfY0x3D9xlCq4iDQ?=
 =?us-ascii?Q?6nfWgNM+TSIjYgsvJthzvPgRI0kLPqLrQYg1xijSOjwmDvGxZmV1kQiwxgdY?=
 =?us-ascii?Q?rbTZrErL4Bjzi5h/Q/+VFprNhgxXGkrgtk/J/95E2CtMn4HOhDl5hH3+fT3J?=
 =?us-ascii?Q?NlJlAPQVjt4FjDrDWPK0r3eQLfdRydqq14HaOzIub3ceMHMRmcNaQratz+uj?=
 =?us-ascii?Q?vkYH2gJHwPi55r2Pem4/g0FPQy1FZr32r1/RnbynAACr/NPCPTsPjKiToSd+?=
 =?us-ascii?Q?5vy85+3u3VubnNdmXXebJpFaIGS3u1L6iq4Gu+aeW8NIeI+bqgDs+iKew74y?=
 =?us-ascii?Q?CbL+auKuFoZgi9a0mGr1bAiX9SdX0MlqiNs9znkpChSh0svIVxAlmScOZ5JV?=
 =?us-ascii?Q?ntf0AHzKQa5sTCavCC6rvrV/E+X2mECFVwF5SneqBjtkiNmbn0a+dTyLGUyj?=
 =?us-ascii?Q?g6XFjaWJObczdUlgVYBGzPdY3/VfJftgGVS5bDtW7V1wgp1syjSoZ+6ZFJUW?=
 =?us-ascii?Q?6TVebsjo8UahULJ0yVEysKE0MQyP095FfJSmrhMrUj5zn7CSV/QHoI3GFOVL?=
 =?us-ascii?Q?brVfulbzvD3+L4K6cKFI6sjk+/gxTZPIvKQF7iFjonlpsUrzxCFeLYjxyBks?=
 =?us-ascii?Q?kJpTy3MIUkC/k5l+43YsafBbhjprpsSksNZ5PImcyF5XV3t5mebFZB8VfWU4?=
 =?us-ascii?Q?OQ4m6MjO6FSostiyprs1TcupJ/9kVSf0FzB5xvoklgQtwWequ4x9EQ2gvLeD?=
 =?us-ascii?Q?56xVh8HhlWLT8DIXuIsPO6KKnA+6YJK588nvlRey+dIOVeS7?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 909d1b45-da4e-4280-4139-08df5c77d39d
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:23.1972
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7HijJmQQtsxXwdPzlERs9VCqJN2vRjZw9Iy+fGwfDBwHq/xPDdh51X22FOijRCPgS+7gzD7xMbcg+wYUloyhnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-c1860d/1797537385-CC77387B-E649715F/0/0
X-purgate-type: clean
X-purgate-size: 15988
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Each format has its own code for the re-calculation pending on the way
to a gfn.  do_recalc(), for NPT and shadow paging, re-calculates the one
mapping of the gfn.  resolve_misconfig(), for EPT, re-calculates every
mapping of the level 1 table reached.  EPT also re-calculates the memory
types this way.

Add p2m_tbl_recalc() to do that for any format, with the shared writer,
split and marking.  One more hook is for the hardware: memory_type gives
the memory type of a mapping.  A superpage whose memory type isn't the
same all over gets split.  Only EPT is going to set it.

Once an entry was re-calculated, the vcpus are told that a pending fault
may be spurious.

Use it for NPT and shadow paging.  do_recalc() stays as a wrapper, for
the recalc hook and for p2m_pt_set_entry().

Functional changes:

 - When the entry of the gfn at level 1 needs re-calculation, every
   entry of its table that needs it gets it too, as EPT does, which
   saves a fault per page.  A nested p2m is then flushed by each entry
   that loses write access, where it was once per fault.
 - No TLB flush is requested when the mark of a table entry is passed
   down.  No access can have used the entries below since the flush that
   came with marking the table entry.
 - The writer gets the first gfn of the entry, not the faulting one.
   Only shadow paging looks at it, and shadow p2ms have nothing marked
   for re-calculation.
 - A p2m without page tables returns 0.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h |  13 +++
 xen/arch/x86/mm/p2m-pt.c       | 132 +---------------------
 xen/arch/x86/mm/p2m-tables.c   | 199 +++++++++++++++++++++++++++++++++
 3 files changed, 214 insertions(+), 130 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 645047ab1d27..eb1b64a3181d 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -305,6 +305,9 @@ struct p2m_domain {
     /* PAT bit of a superpage, if the format has one. */
     p2m_pte_t sp_pat_mask;
 
+    /* Bits that the memory_type hook returns. */
+    p2m_pte_t memtype_mask;
+
     /*
      * Adjust the permissions 'perms' of an entry of type 't' at 'level' to
      * what the hardware needs.  NULL if the format needs no adjustment.
@@ -312,6 +315,15 @@ struct p2m_domain {
     unsigned int (*adjust_perms)(const struct p2m_domain *p2m, p2m_type_t t,
                                  unsigned int level, unsigned int perms);
 
+    /*
+     * Return in *bits the effective memory type of an entry as described by
+     * the function parameters.  Returns false if a superpage would need more
+     * than one memory type.  NULL if the format has no such bits.
+     */
+    bool (*memory_type)(const struct p2m_domain *p2m, unsigned long gfn,
+                        mfn_t mfn, unsigned int level, p2m_type_t t,
+                        p2m_pte_t *bits);
+
     /*
      * Write a p2m entry.  The caller does the bookkeeping and the cache
      * write-back for the IOMMU.  NULL if the entry only needs to be stored.
@@ -948,6 +960,7 @@ int p2m_tbl_change_entry_type_range(struct p2m_domain *p2m,
                                     unsigned long first_gfn,
                                     unsigned long last_gfn);
 void p2m_tbl_memory_type_changed(struct p2m_domain *p2m);
+int p2m_tbl_recalc(struct p2m_domain *p2m, unsigned long gfn);
 unsigned long p2m_tbl_audit(struct p2m_domain *p2m);
 
 int p2m_pt_handle_deferred_changes(uint64_t gpa);
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index ad07ff7b5b05..58b3abc094a3 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -49,10 +49,7 @@
         (_PAGE_PRESENT | _PAGE_USER | _PAGE_DIRTY | _PAGE_ACCESSED)
 
 #define RECALC_FLAGS (_PAGE_USER|_PAGE_ACCESSED)
-#define set_recalc(level, ent) level##e_remove_flags(ent, RECALC_FLAGS)
-#define clear_recalc(level, ent) level##e_add_flags(ent, RECALC_FLAGS)
 #define _needs_recalc(flags) (!((flags) & _PAGE_USER))
-#define needs_recalc(level, ent) _needs_recalc(level##e_get_flags(ent))
 
 static unsigned long p2m_type_to_flags(const struct p2m_domain *p2m,
                                        p2m_type_t t,
@@ -312,132 +309,7 @@ p2m_next_level(struct p2m_domain *p2m, void **table,
  */
 static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
 {
-    void *table;
-    unsigned long gfn_remainder = gfn;
-    unsigned int level = 4;
-    l1_pgentry_t *pent;
-    int err = 0;
-    bool recalc_done = false;
-
-    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
-    while ( --level )
-    {
-        unsigned long remainder = gfn_remainder;
-
-        pent = p2m_find_entry(table, &remainder, gfn,
-                              level * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER);
-        if ( !pent || !(l1e_get_flags(*pent) & _PAGE_PRESENT) )
-            goto out;
-
-        if ( l1e_get_flags(*pent) & _PAGE_PSE )
-        {
-            unsigned long mask = ~0UL << (level * PAGETABLE_ORDER);
-
-            ASSERT(p2m_flags_to_type(l1e_get_flags(*pent)) != p2m_ioreq_server);
-            if ( !needs_recalc(l1, *pent) ||
-                 !p2m_is_changeable(p2m_flags_to_type(l1e_get_flags(*pent))) ||
-                 p2m_is_logdirty_range(p2m, gfn & mask, gfn | ~mask) >= 0 )
-                break;
-        }
-
-        err = p2m_next_level(p2m, &table, &gfn_remainder, gfn,
-                             level * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER,
-                             level, 0);
-        if ( err )
-            goto out;
-
-        if ( needs_recalc(l1, *pent) )
-        {
-            l1_pgentry_t e = *pent, *ptab = table;
-            unsigned int i;
-
-            remainder = gfn_remainder;
-            for ( i = 0; i < (1 << PAGETABLE_ORDER); ++i )
-            {
-                l1_pgentry_t ent = ptab[i];
-
-                if ( (l1e_get_flags(ent) & _PAGE_PRESENT) &&
-                     !needs_recalc(l1, ent) )
-                {
-                    set_recalc(l1, ent);
-                    err = write_p2m_entry(p2m, gfn - remainder, &ptab[i], ent,
-                                          level);
-                    if ( err )
-                    {
-                        ASSERT_UNREACHABLE();
-                        break;
-                    }
-                }
-                remainder -= 1UL << ((level - 1) * PAGETABLE_ORDER);
-            }
-            smp_wmb();
-            if ( !err )
-            {
-                clear_recalc(l1, e);
-                err = write_p2m_entry(p2m, gfn, pent, e, level + 1);
-                ASSERT(!err);
-
-                recalc_done = true;
-            }
-        }
-        unmap_domain_page((void *)((unsigned long)pent & PAGE_MASK));
-        if ( unlikely(err) )
-            goto out;
-    }
-
-    pent = p2m_find_entry(table, &gfn_remainder, gfn,
-                          level * PAGETABLE_ORDER, 1 << PAGETABLE_ORDER);
-    if ( pent && (l1e_get_flags(*pent) & _PAGE_PRESENT) &&
-         needs_recalc(l1, *pent) )
-    {
-        l1_pgentry_t e = *pent;
-        p2m_type_t ot, nt;
-        unsigned long mask = ~0UL << (level * PAGETABLE_ORDER);
-
-        ot = p2m_flags_to_type(l1e_get_flags(e));
-        nt = p2m_recalc_type_range(true, ot, p2m, gfn & mask, gfn | ~mask);
-        if ( nt != ot )
-        {
-            unsigned long mfn = l1e_get_pfn(e);
-            unsigned long flags = p2m_type_to_flags(p2m, nt,
-                                                    _mfn(mfn), level);
-
-            if ( level )
-            {
-                if ( flags & _PAGE_PAT )
-                {
-                     BUILD_BUG_ON(_PAGE_PAT != _PAGE_PSE);
-                     mfn |= _PAGE_PSE_PAT >> PAGE_SHIFT;
-                }
-                else
-                     mfn &= ~((unsigned long)_PAGE_PSE_PAT >> PAGE_SHIFT);
-                flags |= _PAGE_PSE;
-            }
-
-            e = l1e_from_pfn(mfn, flags);
-            ASSERT(!needs_recalc(l1, e));
-        }
-        else
-            clear_recalc(l1, e);
-        err = write_p2m_entry(p2m, gfn, pent, e, level + 1);
-        ASSERT(!err);
-
-        recalc_done = true;
-    }
-
- out:
-    unmap_domain_page(table);
-
-    /* A vcpu may fault for an entry that no longer needs re-calculation. */
-    if ( recalc_done )
-    {
-        struct vcpu *v;
-
-        for_each_vcpu ( p2m->domain, v )
-            v->arch.hvm.p2m_spurious_recalc = true;
-    }
-
-    return err ?: recalc_done;
+    return p2m_tbl_recalc(p2m, gfn);
 }
 
 #ifdef CONFIG_AMD_SVM
@@ -459,7 +331,7 @@ int p2m_pt_handle_deferred_changes(uint64_t gpa)
 
     p2m_lock(p2m);
     spurious = curr->arch.hvm.p2m_spurious_recalc;
-    rc = do_recalc(p2m, PFN_DOWN(gpa));
+    rc = p2m_tbl_recalc(p2m, PFN_DOWN(gpa));
     curr->arch.hvm.p2m_spurious_recalc = false;
     p2m_unlock(p2m);
 
diff --git a/xen/arch/x86/mm/p2m-tables.c b/xen/arch/x86/mm/p2m-tables.c
index 673e9f7c5934..3fb3b5b3a96a 100644
--- a/xen/arch/x86/mm/p2m-tables.c
+++ b/xen/arch/x86/mm/p2m-tables.c
@@ -729,6 +729,205 @@ unsigned long p2m_tbl_audit(struct p2m_domain *p2m)
 }
 #endif /* P2M_AUDIT */
 
+/*
+ * Re-calculate the entry *pe for the type 'nt'.  Returns false if a
+ * superpage has to be split first.
+ */
+static bool recalc_leaf(const struct p2m_domain *p2m,
+                        unsigned long gfn, unsigned int level,
+                        p2m_pte_t *pe, p2m_type_t nt)
+{
+    p2m_pte_t marks = p2m->recalc_mask | p2m->type_recalc_mask;
+    p2m_pte_t e = *pe, memtype = 0;
+    p2m_type_t t = MASK_EXTR(e, p2m->type_mask);
+
+    if ( p2m->memory_type &&
+         !p2m->memory_type(p2m, gfn, p2m_pte_mfn(e), level, nt, &memtype) )
+        return false;
+
+    /*
+     * The permissions follow the type.  They are also refreshed for a
+     * superpage of a changeable type whose types need re-calculation.  The
+     * types are marked for it when adjust_perms starts to give other
+     * permissions.
+     */
+    if ( nt != t || (level > 1 && p2m_pte_needs_type_recalc(p2m, e) &&
+                     p2m_is_changeable(nt)) )
+    {
+        e = (e & ~p2m->type_mask) | MASK_INSR((p2m_pte_t)nt, p2m->type_mask);
+        e = pte_set_perms(p2m, e, level);
+    }
+
+    /* Set the re-calculation bits as in an entry referring to a table. */
+    *pe = (e & ~(marks | p2m->memtype_mask)) |
+          (table_flags(p2m) & marks) | memtype;
+
+    return true;
+}
+
+/*
+ * Re-calculate the entry 'e', read from *p.  *split is set, and the entry
+ * isn't written, if a superpage has to be split first.
+ */
+static int recalc_entry(struct p2m_domain *p2m, unsigned long gfn,
+                        unsigned int level, p2m_pte_t *p, p2m_pte_t e,
+                        bool *split)
+{
+    unsigned long last = gfn | ((1UL << ((level - 1) * PAGETABLE_ORDER)) - 1);
+    bool type = p2m_pte_needs_type_recalc(p2m, e);
+    p2m_type_t t = p2m_pte_type(p2m, e), nt;
+    int rc;
+
+    if ( level > 1 && type && p2m_is_changeable(t) )
+    {
+        ASSERT(t != p2m_ioreq_server);
+        if ( p2m_is_logdirty_range(p2m, gfn, last) < 0 )
+        {
+            *split = true;
+            return 0;
+        }
+    }
+
+    nt = p2m_recalc_type_range(type, t, p2m, gfn, last);
+    if ( !recalc_leaf(p2m, gfn, level, &e, nt) )
+    {
+        if ( level == 1 )
+        {
+            ASSERT_UNREACHABLE();
+            return -EINVAL;
+        }
+        *split = true;
+        return 0;
+    }
+
+    rc = write_entry(p2m, gfn, p, e, level);
+    if ( rc )
+        ASSERT_UNREACHABLE();
+
+    return rc;
+}
+
+/*
+ * Re-calculate the entries on the way to 'gfn' that need it.  Returns 0 if
+ * no entry needed re-calculation, a positive value if any entry was
+ * re-calculated, or -errno.
+ */
+int p2m_tbl_recalc(struct p2m_domain *p2m, unsigned long gfn)
+{
+    unsigned int level = p2m->root_level;
+    p2m_pte_t *table;
+    bool changed = false;
+    int rc = 0;
+
+    if ( !pagetable_get_pfn(p2m_get_pagetable(p2m)) ||
+         (gfn >> (level * PAGETABLE_ORDER)) )
+        return 0;
+
+    table = map_domain_page(pagetable_get_mfn(p2m_get_pagetable(p2m)));
+    for ( ; ; level-- )
+    {
+        /* The first gfn of the entry, and of the table holding it. */
+        unsigned long egfn = gfn & (~0UL << ((level - 1) * PAGETABLE_ORDER));
+        unsigned long tgfn = gfn & (~0UL << (level * PAGETABLE_ORDER));
+        p2m_pte_t *p = table + p2m_tbl_index(gfn, level), e = read_atomic(p);
+        p2m_pte_t *next;
+        bool split = false;
+        unsigned int i;
+
+        /* Not present: no entry below needs re-calculation. */
+        if ( !p2m_pte_present(p2m, e) )
+            break;
+
+        if ( pte_is_table(p2m, e, level) )
+        {
+            next = map_domain_page(p2m_pte_mfn(e));
+
+            if ( p2m_pte_recalc_pending(p2m, e) )
+            {
+                rc = mark_table(p2m, next, level - 1, 0,
+                                P2M_TBL_ENTRIES - 1, egfn,
+                                p2m_pte_needs_type_recalc(p2m, e),
+                                &changed);
+                if ( !rc )
+                {
+                    /*
+                     * Mark the entries below before updating the entry above.
+                     */
+                    smp_wmb();
+                    /* The table entry no longer needs re-calculation. */
+                    e = (e & ~(p2m->recalc_mask | p2m->type_recalc_mask)) |
+                        (table_flags(p2m) &
+                         (p2m->recalc_mask | p2m->type_recalc_mask));
+                    rc = write_entry(p2m, egfn, p, e, level);
+                    if ( rc )
+                        ASSERT_UNREACHABLE();
+                    else
+                        changed = true;
+                }
+                if ( rc )
+                {
+                    unmap_domain_page(next);
+                    break;
+                }
+            }
+            unmap_domain_page(table);
+            table = next;
+            continue;
+        }
+
+        if ( !p2m_pte_recalc_pending(p2m, e) )
+            break;
+
+        if ( level > 1 )
+        {
+            rc = recalc_entry(p2m, egfn, level, p, e, &split);
+            if ( rc )
+                break;
+            if ( !split )
+            {
+                changed = true;
+                break;
+            }
+
+            /* Split the superpage.  Its entries need re-calculation too. */
+            rc = alloc_table(p2m, egfn, p, &e, level, NULL);
+            if ( rc )
+                break;
+            changed = true;
+
+            next = map_domain_page(p2m_pte_mfn(e));
+            unmap_domain_page(table);
+            table = next;
+            continue;
+        }
+
+        for ( i = 0; i < P2M_TBL_ENTRIES; i++ )
+        {
+            e = read_atomic(&table[i]);
+            if ( !p2m_pte_recalc_pending(p2m, e) )
+                continue;
+
+            rc = recalc_entry(p2m, tgfn + i, 1, &table[i], e, &split);
+            if ( rc )
+                break;
+            changed = true;
+        }
+        break;
+    }
+    unmap_domain_page(table);
+
+    /* A vcpu may fault for an entry that no longer needs re-calculation. */
+    if ( changed )
+    {
+        struct vcpu *v;
+
+        for_each_vcpu ( p2m->domain, v )
+            v->arch.hvm.p2m_spurious_recalc = true;
+    }
+
+    return rc ?: changed;
+}
+
 /*
  * Local variables:
  * mode: C
-- 
2.56.1


