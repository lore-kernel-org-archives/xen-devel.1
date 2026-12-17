Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C0C606A329
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z9TJ9Hjw
Received: from list by lists.xenproject.org with outflank-mailman.1538197.1717486 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaI-00058e-8G; Thu, 17 Dec 2026 19:56:14 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538197.1717486; Thu, 17 Dec 2026 19:56:14 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaI-00058O-3r; Thu, 17 Dec 2026 19:56:14 +0000
Received: by outflank-mailman (input) for mailman id 1538197;
 Thu, 17 Dec 2026 19:56:13 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaG-00051L-VU
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaG-008ZEY-CJ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:12 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e54-bab6-0a2a0a5309dd-0a2a4507a290-24
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:12 +0100
Received: from [52.101.43.69]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e5a-b4ea-0a2a45070019-34652b450550-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:11 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:08 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:08 +0000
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
 b=yfS3egJl1RQBk0OJdKy2nd2A9zv92Lj8Y+DZZyICthJFsiCwESyT/98ThJcS/ov5HyFiXqOq9uhgYgsM4nVS99Wvc6krRXffOFDHgQtgQ3Tk1S75j03y3AxQsIAlKDyWx/CkAQ743pyIRDeh0XTlxg03MM1euZ2JoNkiEYH7xjb/qIqxNGdXP/k7Q/5xkghAlF8awYXLspCfjlGYb4M+IWdqG0n0zm3MwJpXBW3vcPEBPEO8BtSFTPXfevcL5e5WPmqC9e4+8d/sPJjm28F41Y1UX/c0IO4dKsO85Zt2WLVh9KWjR/XFYDW4ZFNDBAiY8oLWz85Mj8/W9Lbz+V+ybw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HazBlXTi8l3kUGpvQMiRrN1PjhKIeuhUfXinqOO6jLo=;
 b=bxnxpx73EpKsByR3J2sqI1y8SYoHF67MM6sGB2xito2gUcVKke1ci0eJ0CfHW3zTDXHxv6HVJdTNMTHWdOqY7YtztzvQPJNGptEIhbrofK25PvHrF0Ubq7cziAFiOS3i7OBi1c4WQz8+BX1aEWB/K55ERBmu2N2CL3l8oKXd6rrDzCr9uyh4W6CHE2PDUkPjQMGYoisOUd1AnJmAy1KVDX6EHQAZ7blD6OkG9AOfznQk6b6fMF9/e9dzgq0vd1YWbUuaP5ZR5Czqr8pQc1wxOhMHqsBK3vvHb2dx9WgNvfIu+zMoWnoiF2Z9ftwRpSS5U99CwC+kLW4BU/RYnfNaJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HazBlXTi8l3kUGpvQMiRrN1PjhKIeuhUfXinqOO6jLo=;
 b=Z9TJ9HjwYcU4nKMGmviAp30M3/dNoDsRT3uAqX1ZICujTX4b0pnHCKtXrvFSok/AkHZ+BuU3TwyvHBBkrdX9hDgEiLaq3VJgLU6sWUZ9g4IYMpGmgSljG5x72i9XrAqIcRNeyHKqebT8w7gKl4lb+7NRZofmnjz872+e+fH6R3k=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 27/39] x86/p2m: request a TLB flush through one helper
Date: Thu, 17 Dec 2026 20:50:49 +0100
Message-ID: <20261217195101.15369-28-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
 To SAWPR12MB999315.namprd12.prod.outlook.com (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: ac398c2d-21c8-44ce-d8fe-08df5c77cace
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261009221227099003|261009223327099003|261009220027099003|261009221727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gFWb8lXWDABJC9YfqEmwxD1y2mzocipymPjvZ+tVuWtziVkl1SiahnntGMRLK9o2auwjSgtIQgH+tghDzHhMc3u125JnlXcaOjc3RTrBnFTXioR9lFAbLkfNdEfVNESEjbR66729j4QR4nnqmrebktwkSmDS0qN25Zvn3LxKC7/+L8Q7FIBaCZ0OqLGvAhcZFwsSDeD95p+XywrCWUHcspyDYdEEbeDxKmMGqdGWvMmURiwktLYGtLP4cai0/ThKaVyoI/MgVNe3901DBLFNpQwQlOQ+HOpMfcnkRntA9n0f0uH9ici6IIqVkwQZLgO/KgeWkIEijdt+bIJCjwnykmFHR5ReEXS0vdVCquLB2tZHXBYS/8z9Wb3zLVazJHfT1EZ3UXPbiveNBzhKGiXlrdApY7XibA3ivXsNET/BWdESUai1Vyw946vipIbsPOmRHX2toY2Zf0PIaA7BFfTP0Wni861YmxbkQjOrPNDvyv1FnJehjQZpcXZ/eEJsCGwXLA44kYaaMNwKB15fXWzNi6hBpvFBSA/OjO9SBzdEIkO7w5uXR9htutcGdEj6s/mYe4huuq2ZwuyQg3H1/lLfMwaYtr4UpbrDuwfD95dEVNOmLIxMuzgL9ooDztYRl52iUadw5RIAchcLJH3fgraXE8MVTZkpdiWRE13SElBxf5k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009221727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?R/+AiO+0oFbm4SpLjQ0M8wDSKhSfsL+sIejKldAUKuFGQrgF1+rM2tZdrPxY?=
 =?us-ascii?Q?OK3h/5Ab17HJwQIQevaeZST4PuF7PhDkzeho9VyzFeVBi+v4Cmz0ZHeNQ3gm?=
 =?us-ascii?Q?F8t4ve0/iFYFrSA+Vp6jFET73fbXYuLqGd8q1QvQsAKJ/MuPjANZt4E8m+Fw?=
 =?us-ascii?Q?nmO9H2VdjpNcKPQy/Ne5pmSB4PKCyKhvnCI7GY+FQkv5X6fxIHak8+kFIYHW?=
 =?us-ascii?Q?HIV0IGTcuP7D2QjTuNILejMYjnMZnEbK+W5u2Q/ZjSxGiJQIzwPdJl2XwAGV?=
 =?us-ascii?Q?LnjYDK2eTgM1fzUcUmyjBTUFaKw13L7t0dHJT5tdLRuesUueNqDcCNfeCHeb?=
 =?us-ascii?Q?10zaVMtjvacz6RWy1zgHQCOWIj2xBrZCHqO84cXnemfOcKoyclECavXXDZau?=
 =?us-ascii?Q?000xFU5QRHM9UFYgeeoTk0aRvKU2o7bdf3DznsoOXIkFhb3POp+vgUqHecy6?=
 =?us-ascii?Q?3I7Sp3Twtepdly76xFMv4+/96VfRWbcxI92ru/W68x7Q2UA3LUQdvDnkui5o?=
 =?us-ascii?Q?7L04g1VyOOxVSThEwLStUDz9rjSBlql3E2o5JReH/O3DT8d4tV1XAHC6onny?=
 =?us-ascii?Q?R1wD/68DTBYR8bqyTIKXN4pDLSZ4s5IXyAtJ/twSoAnsiingX5xduIdmHvr4?=
 =?us-ascii?Q?Z74bJGBAklNAW7xu47vBVcN/UXnclMAGuqbkWbWdHQipZXBVwPTm21euq7hO?=
 =?us-ascii?Q?KBvwzZO/yvN5xeVQeVeCdsxfmCj8G46sfQrBI82H/ApzaUjRWlcc7rQELt9U?=
 =?us-ascii?Q?onIt5lUx0A2ZGgLkZumtVtfgNGHZomP7aB2+dP3yduM7YAuk6kVaP14/k0N0?=
 =?us-ascii?Q?zn0/DtH/6EGWksplbehkusyle9HFiEnF24UqT8N9kaKksqHt/Wl3IIBIVBGN?=
 =?us-ascii?Q?8N15pJ/VyZjfOF+T8HWEJsXxHTXo2H3XuW/Bll+Or3iN2SiHoB2GSKtiUPNd?=
 =?us-ascii?Q?lssDIqPnDrSfGsueXJ7K3iIvluKLGa3/CUpl9+57i0s8YsFV3q9TkkpalKVv?=
 =?us-ascii?Q?hvwQQUCCgvCEBZ/kPxlYMWN6BtKV3WS8D+BxKW3ksdmbL4e/AXgnoTkZ3mPD?=
 =?us-ascii?Q?5xtEKRsXMoRN8gewTTOfrQ7FfM8ka8Po0IfQiDqZbMXYR0GZVm6zKwBHsy1m?=
 =?us-ascii?Q?ahyPAMiiQtiFAXHWr2l7ThLH6K2mRs3W5z2cZqMwuQlhlMR8cvyvzillcnqy?=
 =?us-ascii?Q?PJn3rfrqsW8TmyQQEHLuAziA+iYtMRPDQurpOWqSTopbTdFh5Y+pDzz/Xe+t?=
 =?us-ascii?Q?S1yEZCByIJOpSRAfYB1wVeyZhSSp4nl5zbIlnJKyYrLTUrs36SJ52jtEXU1r?=
 =?us-ascii?Q?QXND++6LQuIoONwBtnAwLTaaYjgMlT4e0MQcam9X0dlgi9XVWzuENLicymmQ?=
 =?us-ascii?Q?LyE4X+v2Oa4WuzqXbxp/3DrZ0dbde0DSmceG1VQ/oZFByiPGEAPOR6pi1eFF?=
 =?us-ascii?Q?NE6dT495ozE7Zv5aWQGptKzRNpPKe92hM6tKAqMx97OSOIlPyOYB9+g9WpZw?=
 =?us-ascii?Q?6G3XUlbseLRVkhDpqfaR82hNSIyrmywym16Ee8U18gS3DA3g7XXh7l/0coqX?=
 =?us-ascii?Q?YX5NS9+YJCqs5rE9eJh9tgVzd0nx3GNhOdvtrDuLezbUFR8PLjrLDJrtuzby?=
 =?us-ascii?Q?ZwFiWIJ7v6xR/4+I5SORE4ZnL6wB3kvpT/++3FuOELXgcyEDqDZxg1dkhZUX?=
 =?us-ascii?Q?oJBK495OOAUi6aF6aYwyRo8DXCxsiYBMtFYqrRYwPs+x90aA?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac398c2d-21c8-44ce-d8fe-08df5c77cace
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:08.5047
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I+fJJaXk/H+nrVJXq/7F5KUdRYt/TZddHkWg2J0gnq++2HvkAn16VRNWPRQKo1uUTHlMA7AuwywbEjMm30Q25w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-ef75cf/1797537372-34AC8AE4-00FC5276/0/0
X-purgate-type: clean
X-purgate-size: 4336
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The NPT and EPT code each decide whether a TLB flush is deferred to the
unlock of the p2m: hap_write_p2m_entry_post() and ept_sync_domain() set
need_flush if defer_flush is set, and flush at once otherwise.

Add p2m_tlb_flush_request() to do that for any p2m, with the tlb_flush
hook as the flush, and use it in both.  A p2m without a tlb_flush hook,
as the shadow p2m is, gets no flush from the helper: the shadow code
does its own flushing.  No caller passes such a p2m yet.

No functional change intended in release builds.  In debug builds,
hap_write_p2m_entry_post() no longer asserts that the flush is deferred:
the helper serves EPT too, where flushing at once without the p2m lock
is legitimate (vmx_domain_update_eptp() does so with the domain paused).

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h | 10 +++++++++-
 xen/arch/x86/mm/hap/hap.c      | 15 ++-------------
 xen/arch/x86/mm/p2m-ept.c      |  8 +-------
 xen/arch/x86/mm/p2m.c          | 12 ++++++++++++
 4 files changed, 24 insertions(+), 21 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 0bc9d684fdd2..44136c598edb 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -314,7 +314,9 @@ struct p2m_domain {
      * If 'defer_flush' is set, flushes may be deferred by setting
      * 'need_flush' and then flushing in 'tlb_flush()'.
      *
-     * 'tlb_flush()' is only called if 'need_flush' was set.
+     * p2m_tlb_flush_request() calls 'tlb_flush()' at once if 'defer_flush'
+     * is clear.  Otherwise 'tlb_flush()' is only called if 'need_flush' was
+     * set.
      *
      * If a flush may be being deferred but an immediate flush is
      * required (e.g., if a page is being freed to pool other than the
@@ -488,6 +490,12 @@ pagetable_t p2m_get_pagetable(const struct p2m_domain *p2m);
 void p2m_tlb_flush_sync(struct p2m_domain *p2m);
 void p2m_unlock_and_tlb_flush(struct p2m_domain *p2m);
 
+/*
+ * Request a p2m TLB flush.  It is deferred to the unlock if the p2m is
+ * write-locked, and done at once otherwise.
+ */
+void p2m_tlb_flush_request(struct p2m_domain *p2m);
+
 /**** p2m query accessors. They lock p2m_lock, and thus serialize
  * lookups wrt modifications. They _do not_ release the lock on exit.
  * After calling any of the variants below, caller needs to use
diff --git a/xen/arch/x86/mm/hap/hap.c b/xen/arch/x86/mm/hap/hap.c
index 0ede4181a0f8..d37c174f05b0 100644
--- a/xen/arch/x86/mm/hap/hap.c
+++ b/xen/arch/x86/mm/hap/hap.c
@@ -814,19 +814,8 @@ static void cf_check hap_update_paging_modes(struct vcpu *v)
 static void cf_check
 hap_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
 {
-    if ( !(oflags & _PAGE_PRESENT) )
-        return;
-
-    if ( unlikely(!p2m->defer_flush) )
-    {
-        const struct domain *d = p2m->domain;
-
-        ASSERT_UNREACHABLE();
-        guest_flush_tlb_mask(d, d->dirty_cpumask);
-        return;
-    }
-
-    p2m->need_flush = true;
+    if ( oflags & _PAGE_PRESENT )
+        p2m_tlb_flush_request(p2m);
 }
 
 static void cf_check
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 1a34803c27b7..2ed050314e71 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -1214,13 +1214,7 @@ void ept_sync_domain(struct p2m_domain *p2m)
 {
     ASSERT(hap_enabled(p2m->domain));
 
-    if ( p2m->defer_flush )
-    {
-        p2m->need_flush = 1;
-        return;
-    }
-
-    ept_tlb_flush(p2m);
+    p2m_tlb_flush_request(p2m);
 }
 
 static void ept_set_ad_sync(struct domain *d, bool value)
diff --git a/xen/arch/x86/mm/p2m.c b/xen/arch/x86/mm/p2m.c
index e339f5853954..568376089d06 100644
--- a/xen/arch/x86/mm/p2m.c
+++ b/xen/arch/x86/mm/p2m.c
@@ -278,6 +278,18 @@ void p2m_tlb_flush_sync(struct p2m_domain *p2m)
     }
 }
 
+void p2m_tlb_flush_request(struct p2m_domain *p2m)
+{
+    /* A shadow p2m has no flush: the shadow code flushes for it. */
+    if ( !p2m->tlb_flush )
+        return;
+
+    if ( p2m->defer_flush )
+        p2m->need_flush = true;
+    else
+        p2m->tlb_flush(p2m);
+}
+
 /*
  * Unlock the p2m lock and do a P2M TLB flush if needed.
  */
-- 
2.56.1


