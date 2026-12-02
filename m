Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70DB606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=kcJnXXEv
Received: from list by lists.xenproject.org with outflank-mailman.1510923.1703487 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1v-0002hY-US; Wed, 02 Dec 2026 18:26:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510923.1703487; Wed, 02 Dec 2026 18:26:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1v-0002hQ-QT; Wed, 02 Dec 2026 18:26:11 +0000
Received: by outflank-mailman (input) for mailman id 1510923;
 Wed, 02 Dec 2026 18:26:11 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xYp1u-0002g9-Vq
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:26:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYp1u-000zyD-8l
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:26:10 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062b2-e002-0a2a0a5209dd-0a2a4504aca0-26
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:26:10 +0100
Received: from [52.101.201.21]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062c0-b57f-0a2a45040019-3465c9157b6a-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:26:10 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by CHBPR03MB588800.namprd03.prod.outlook.com (2603:10b6:610:408::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 18:26:05 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:26:05 +0000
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
 b=cuw4Uy2tXM69/71ocAWldKEWlwtyigTaAy+5z4qxLYbMlWRwko/e89w/AQfhPRKqQMcwFgc6LcifB3XIHJt2Flg8T3xI6KXeiw+rH45V4YIUJtOWLDbnwTfLkCq2tNTn+8i/2sMi3u3U0ckXuZcA9w6pPrRxIcRLEZlCK5E8t6KY+KnsoFumJJ+JOXxT7nvhtx/S157OizzBM4szkmc00t2rq3+/5Y2oKB1Xdt6HjjznHbutMMxho0jfejh+bvyjWLF2b2kRE1UFesbFyKQUnlcGjVf6N8jo0ax12Ono6kO9x8ttv3a0pWVxuyQa6Eg2123TVZH0NJaWj+2s8OC52Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nFOj2IsKJn4jA7ZWczc86fI9hfd43/lfjLmP/+0QRvk=;
 b=dXi5LtprMh3eGtcGzt439yA7ep4tQ7yyl4+RUppWksUQzoLbY5JqCCAbhRtGdJBMEegdXgL+lfMVfxNMi71I/A0IWK1UU89oLiw1GLahDaqJVzz2fmsyQ5xXj9SV1S5ZeL2K56Iq1N7POGw4+9I1k0BGOvfkgpy1Zr8B4c6llRl9emXgutLommnknQj5fU8PPUhyHh3FYpemS/9UT2sRsimZtTRfuWEJSo1cGL1pI6gjeJtZyuUhstGMH25XjmaDQ+dAqXTZVRQJM7wgJqDkioccakUZWsV4Xnsmnvz/BAZnP+7ewgH1Jh+Kadii7LLnFuiYpTiS9M+bso5U3wg1Gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nFOj2IsKJn4jA7ZWczc86fI9hfd43/lfjLmP/+0QRvk=;
 b=kcJnXXEvytaLIOx/CC1aBIHsZoZPWsYWzm+tRdd8wcsq8cldO7eBqj1VqdkPGol/awPJFVOM5sx8N1z26vd53nznj39zsocsgm5ZW1ZlzLoisk32GHy7ktq7jwhKB95ZChxUiaCBNR9IJ4oTkYo7ENN4XzQNvpUMwEry/gAVpJU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Kevin Lampis <kevin.lampis@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Kevin Lampis <kevin.lampis@citrix.com>
Subject: [PATCH XTF v7 4/4] Add test mmu-pt-update-swap
Date: Wed,  2 Dec 2026 18:25:36 +0000
Message-ID: <20261202182536.2452477-5-kevin.lampis@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202182536.2452477-1-kevin.lampis@citrix.com>
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LN2PEPF0002029B.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::5d2) To BY1PR03MB7996.namprd03.prod.outlook.com
 (2603:10b6:a03:5b2::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR03MB7996:EE_|CHBPR03MB588800:EE_
X-MS-Office365-Filtering-Correlation-Id: c6e63822-3281-458e-2154-08df50a1b9cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	967c/3UX+TZ1GJC3H5TIKkFnHPXjTc2vUWteAzjrEU/rPg1CLYyU3hzUBSiHXhAU2p+hT8jf7Vt9VeGXs00fwb6iUMdRHzlAA2hNtpH7JgeD5DBcWt5Q6jlCRknwfzs0QFhNbimYb3/fBfMddHJzFMwy9SawmBsAy320MXVs1Yul0qXUXwFmGiqTHEOy5tMGxMUQgtjqSY+W/tFtgiBBVk8ZNwOPbEfuNM08KZ7MDl3gC93n5Vyhgyeyl14Ur8UhaMNswo07Vcdnppsczf5+4nfm1jxfEeiUyHLOBpU6H9+7FAVutEHDuWjePIuf1F5lwsQqQIhp+PWxp2gbnG8AO9QhvlEFAnS4cRMeeQ5bm/uqpkiucH5kscyE4EEpUXwGk2/wtSujHiztwNdSztH6sTvveTVbgiZG3Ugb+2rbhlvavU5eH04xvMsUkIu8Qfgo7QrZ3k41enwKsAHcLFvq90QLMx/TqMvqyhbfY8bbgYorgm/aoXpd/JXw0EqjY0RwRJFLwKLWvAUEV696f867+TrfFpJDbIRz3Sx+cPiirXhyVu8L5dvSfPEhWGtw9igbcglYCDBARqQ0Yn1z/pBJ/q+AVPmncGN/ho0S0dYz2BEuNPtswgcoceoF2NCUY0VTHShxy848APllUTbrBq34eS4oI0FVEwLKaesumGZSWVg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+3I5y+Rs6AvcidYOb5tbfgpCc3h7BLzfIF18M4uzEODB/lFiOS1sE0JuhFaM?=
 =?us-ascii?Q?NAMOOH2oCV4z/GeV9vb6ZP5MAmrSRZln9765PPRB1GyOmrERvYbbz1nyBbKc?=
 =?us-ascii?Q?890/c1PQlNwT3OHdJCiPRP+ZunQnuS/eek+mRCqYUA/IT2Oti5WyvVkMRgqm?=
 =?us-ascii?Q?vr5boUGgVEfU4pDSDMjVV9DmWCR8C8PmQhlXq7x6+HDmRsMlD4VklAOQkxfB?=
 =?us-ascii?Q?OP3lxFLAcQMhx4fypeT+HEHgH1v/2XOaZj1Wvec6/Yk+lr4Uhx9cdi+rFqlN?=
 =?us-ascii?Q?nJcNBo1FGCQGc7O5y0xl7vWCPBjFVnMlycJL2Zp2ekvMjlpanyj0DQWmQxI0?=
 =?us-ascii?Q?r3ULidOkd5KFcvLf5VS8uSgEx+RIEiAgenBuWk8kElZoxqyBJFfqCYxSyU8o?=
 =?us-ascii?Q?Eu5Hs5FVuDWv1ImqkN8VeUMPBxB5+i7vXimY12zUb/9iQBAUg/xXi+5I631i?=
 =?us-ascii?Q?XJaC3M1iYp2JuOESvrDJiqFOs7piJhQth8MrlHV7J0xMeI5dQNxU/8UjiX6j?=
 =?us-ascii?Q?Hb7VjcxdfMu8vRZRB5SeQv7cU4SqEdgV+XBw4YpwgFu2RdNBo7JRIgPACqY2?=
 =?us-ascii?Q?ZC3XqHNPWgZXqihjhaa8/rXRHsNwk2iRPf2++PEBqsD2h1LOwe2jPFRyudEj?=
 =?us-ascii?Q?/ajJcn+846y1eKr8iQYjAVX5EuKfmMsU3NWCXDYto7oRx1/IIGtQuaKPUaVr?=
 =?us-ascii?Q?N5Z7iG66Pd+KNSkTgfQgaGqWgjnnUYqc8C2cr1d0Rlv61Hpcr7LY4b4chPWT?=
 =?us-ascii?Q?xIfvNajuBuDET6+EcEpoJgYTQwQ3zzQzPdJHxrgLKTuyMMgX5rB61X5M3zUR?=
 =?us-ascii?Q?MSf8ni797NcWxW0rKPuj+sYsxoqEWEOnQtxnG+/XXhZoYy0DwyQsoKxu/sFi?=
 =?us-ascii?Q?vS/Ov+owZUOYVsFLImKacoP7U9o/GP/iaFy+ve8DOM0xAjgTOcw+6LI6Rg/d?=
 =?us-ascii?Q?XVXrRdDoHnzdlb0H7dC31wrLaHgfFTo9dfg3pE/KBrXenYpz788TGg7xCyvq?=
 =?us-ascii?Q?vYhGK8tZQwQdffVk/J382YVyrWsXhWfjUz2kpYhb/dJJXB6ANskttsjDOgMh?=
 =?us-ascii?Q?R9oXHozKO6waJ5x6nKxDUNzBYPmujdnSm9NQnRKhUGq414pRwRVXZ7Y6aI/P?=
 =?us-ascii?Q?OQ11d0t+UNgGEcB/nnebBG1gS6JEPTomdhMvqdeHpBOgzGrd6aXtqRyJZ/y8?=
 =?us-ascii?Q?cmKb5rrdXMqL9DXk0jsklNh2RfDHfNn/Z6rpKvMHiQ/coYc4gRUUWXybaFHS?=
 =?us-ascii?Q?ub3QfYyCHL1igpWlbfOgBGVlBE/J2VNGMs5+UyJObRE8n0aBGyj3KNwkZxvs?=
 =?us-ascii?Q?Z3p8BeRPdDMGaF1PII/bKaK4JB4cpLtI7ehLS/HCgBvfGttJr4ft/z71aGrR?=
 =?us-ascii?Q?UJ3jXkJ5c+yZFyto0VKISOtS0+FNHjtNoSHWNtjghWztTsUIlJ5zf0DUnvb+?=
 =?us-ascii?Q?yl5IAsxaBeg8lxgrCPMgwNkmFlXr/1s/D2GEZFmC8Ucty03n8JM7tAmAhYFX?=
 =?us-ascii?Q?oYFHLEspjjkfSI4cIsaKEK5JruT/KOIputHrgHWRhsgEPTUZwUDmqecFXTws?=
 =?us-ascii?Q?/ztLZduVhfsYRXi7VXYMLaOMdjuYbiSNxLTtSMZT5nTxJE1EzV6aUZp+6cyh?=
 =?us-ascii?Q?Su0/qkGSeKub3hiAfi9g3ay6ZMJ1GBaelUQh9zzid04uxz+Nn1nYkm/T+/Zr?=
 =?us-ascii?Q?8WuC/B003CFaLMT9eMtzyE2eW0T4ReWiT6S3s+Lwk37xYEtYh+0NSBDBedOe?=
 =?us-ascii?Q?VDdhQ5DfUw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c6e63822-3281-458e-2154-08df50a1b9cb
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:26:04.9241
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LndX1SCzNMI7/a7IZ/y2w4utK2ny432ebI/03EcKgMHpd3eTXTYBMDpiHdIUZooH5nxHiKAP07WZFqilXG8WAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR03MB588800
X-purgate-ID: tlsNG-ebf023/1796235970-508D9B50-BB6A614E/0/0
X-purgate-type: clean
X-purgate-size: 6137
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Test for new mmu_update subop MMU_PT_UPDATE_SWAP

Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
---
Changes in v7:
- No changes

Changes in v6:
- No changes

Changes in v5:
- New patch
---
 include/xen/version.h             |   8 +++
 include/xen/xen.h                 |   1 +
 tests/mmu-pt-update-swap/Makefile |   9 +++
 tests/mmu-pt-update-swap/main.c   | 114 ++++++++++++++++++++++++++++++
 4 files changed, 132 insertions(+)
 create mode 100644 tests/mmu-pt-update-swap/Makefile
 create mode 100644 tests/mmu-pt-update-swap/main.c

diff --git a/include/xen/version.h b/include/xen/version.h
index 45ce490b4b8f..73719a358c9a 100644
--- a/include/xen/version.h
+++ b/include/xen/version.h
@@ -24,6 +24,14 @@ typedef struct xen_compile_info xen_compile_info_t;
 #define XENVER_changeset 4
 typedef char xen_changeset_info_t[64];
 
+#define XENVER_get_features 6
+struct xen_feature_info {
+    uint32_t     submap_idx;    /* IN: which 32-bit submap to return */
+    uint32_t     submap;        /* OUT: 32-bit submap */
+};
+typedef struct xen_feature_info xen_feature_info_t;
+#define XENFEAT_mmu_pt_update_swap        21
+
 #endif /* __XEN_PUBLIC_VERSION_H__ */
 
 /*
diff --git a/include/xen/xen.h b/include/xen/xen.h
index 11af167702cd..8a239ea2b046 100644
--- a/include/xen/xen.h
+++ b/include/xen/xen.h
@@ -246,6 +246,7 @@ struct mmu_update {
 #define MMU_NORMAL_PT_UPDATE      0 /* checked '*ptr = val'. ptr is MA.      */
 #define MMU_MACHPHYS_UPDATE       1 /* ptr = MA of frame to modify entry for */
 #define MMU_PT_UPDATE_PRESERVE_AD 2 /* atomically: *ptr = val | (*ptr&(A|D)) */
+#define MMU_PT_UPDATE_SWAP        4 /* Update and return the old value. */
     uint64_t ptr;       /* Machine address of PTE. */
     uint64_t val;       /* New contents of PTE.    */
 };
diff --git a/tests/mmu-pt-update-swap/Makefile b/tests/mmu-pt-update-swap/Makefile
new file mode 100644
index 000000000000..9e01c6bace63
--- /dev/null
+++ b/tests/mmu-pt-update-swap/Makefile
@@ -0,0 +1,9 @@
+include $(ROOT)/build/common.mk
+
+NAME      := mmu-pt-update-swap
+CATEGORY  := functional
+TEST-ENVS := $(PV_ENVIRONMENTS)
+
+obj-perenv += main.o
+
+include $(ROOT)/build/gen.mk
diff --git a/tests/mmu-pt-update-swap/main.c b/tests/mmu-pt-update-swap/main.c
new file mode 100644
index 000000000000..b43fcef57ed1
--- /dev/null
+++ b/tests/mmu-pt-update-swap/main.c
@@ -0,0 +1,114 @@
+/**
+ * @file tests/mmu-pt-update-swap/main.c
+ * @ref mmu-pt-update-swap
+ *
+ * Test new mmu_update subop MMU_PT_UPDATE_SWAP
+ * - Create a minimal l1 page table
+ * - Create a page table entry for a test page
+ * - Swap the page table entry with 0 using the new subop
+ * - If the feature is supported by Xen then
+ *   - Test the new page table entry is zero
+ *   - Test the old page table entry was returned by the hypercall
+ * - If the feature is not supported by Xen then
+ *   - Test the hypercall failed
+ *
+ * @see tests/mmu-pt-update-swap/main.c
+ */
+#include <xtf.h>
+
+const char test_title[] = "mmu-pt-update-swap";
+
+static intpte_t nl1t[L1_PT_ENTRIES] __page_aligned_bss;
+static uint8_t target_page[PAGE_SIZE] __page_aligned_bss;
+
+static bool check_pte(intpte_t value, intpte_t expected)
+{
+    const intpte_t v = value & PADDR_MASK & PAGE_MASK;
+    const intpte_t e = expected & PADDR_MASK & PAGE_MASK;
+    if ( v != e )
+    {
+        xtf_failure("Fail: PTE mismatch got %"PRIpte" expected %"PRIpte"\n", v, e);
+        return false;
+    }
+
+    return true;
+}
+
+void test_main(void)
+{
+    long rc = 0;
+
+    rc = hypercall_update_va_mapping(_u(nl1t),
+                                     pte_from_virt(nl1t, PF_SYM(AD, P)),
+                                     UVMF_INVLPG | UVMF_LOCAL);
+    if ( rc )
+        return xtf_failure("Failed to remap nl1t as readonly: %ld\n", rc);
+
+    /* Turn nl1t into a L1 page table page */
+    mmuext_op_t pin = {
+        .cmd       = MMUEXT_PIN_L1_TABLE,
+        .arg1.mfn  = virt_to_mfn(nl1t),
+    };
+    rc = hypercall_mmuext_op(&pin, 1, NULL, DOMID_SELF);
+    if ( rc )
+        return xtf_failure("Failed to pin nl1t: %ld\n", rc);
+
+    /* Add target_page into our new nl1t */
+    intpte_t test_pte = pte_from_virt(target_page, PF_SYM(AD, RW, P));
+    mmu_update_t req = {
+        .ptr = virt_to_maddr(&nl1t[0]),
+        .val = test_pte,
+    };
+    unsigned int done = 0;
+    rc = hypercall_mmu_update(&req, 1, &done, DOMID_SELF);
+    if ( rc || done != 1 )
+        return xtf_failure("Failed mmu_update: rc %ld, done %u\n", rc, done);
+
+    /* Confirm target_page was added correctly */
+    if ( !check_pte(nl1t[0], test_pte) )
+        return;
+
+    /* Try to swap the target_page PTE with 0 using the new subop */
+    req.ptr = virt_to_maddr(&nl1t[0]) | MMU_PT_UPDATE_SWAP;
+    req.val = 0;
+    rc = hypercall_mmu_update(&req, 1, &done, DOMID_SELF);
+
+    /* Check if Xen supports the new subop */
+    xen_feature_info_t fi = { .submap_idx = 0 };
+    if ( hypercall_xen_version(XENVER_get_features, &fi) )
+        return xtf_failure("Failed to run hypercall_xen_version\n");
+
+    if ( fi.submap & (1 << XENFEAT_mmu_pt_update_swap) )
+    {
+        if ( rc )
+            return xtf_failure("Fail: MMU_PT_UPDATE_SWAP rc=%ld expected %d\n", rc, 0);
+
+        if ( done != 1 )
+            return xtf_failure("Fail: MMU_PT_UPDATE_SWAP done=%d expected %d\n", done, 1);
+
+        /* Check the new PTE value is 0 */
+        if ( !check_pte(nl1t[0], 0) )
+            return;
+
+        /* Check the old PTE value was returned by the hypercall */
+        if ( !check_pte(req.val, test_pte) )
+            return;
+    }
+    else
+    {
+        if ( !rc )
+            return xtf_failure("Fail: MMU_PT_UPDATE_SWAP unsupported but didn't fail rc=%ld\n", rc);
+    }
+
+    xtf_success(NULL);
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
-- 
2.52.0


