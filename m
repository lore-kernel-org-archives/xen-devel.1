Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580E4606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=d9Q5B0e5
Received: from list by lists.xenproject.org with outflank-mailman.1543858.1719202 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSq-0001AM-1t; Mon, 21 Dec 2026 11:22:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543858.1719202; Mon, 21 Dec 2026 11:21:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSp-000193-Mz; Mon, 21 Dec 2026 11:21:59 +0000
Received: by outflank-mailman (input) for mailman id 1543858;
 Mon, 21 Dec 2026 11:21:58 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSo-0000nm-I8
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSn-0057rF-UV
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:57 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd0-2eae-0a2a0a5409dd-0a2a4507c948-22
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:57 +0100
Received: from [52.101.229.95]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bd3-b4ea-0a2a45070019-3465e55fd8a1-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:57 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:48 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:48 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SPerI3NUMTKnmRBf3wO5eZ0JLgX23GQaikE8UYmw9KVtlYQQTWJLqpYBdPLBXrSwf6oiOwlS2JJoLV3goE3N1ZQQFTPA4fHiHnOecc9jkHZEBYZtxtRlxtv9i+mfizSCX3xnInw+xJiiDhZGvkaLMIjPzGCH9o6vbJD6kPLu1KZwF1H3QFoiyjdusYRSdjmnV+Piaz4XhWEuXftTNja3PPPtS9JYymFqLoc7/eFlC+rK17WngY2igzO4iOtfu0I9AgBzs/0UgJUf/7nZ9/tLvV6iQJxnix4GzeNm+nwcl3g0NN2LDuNvaTRL6eGVRrJTORezPY2Z3w6ycge4i12/nA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QDgfzvGfyHpwMCDci4JxOJAnTAUuXEWgGC2IfgMMxeE=;
 b=a4olsMsWgczQMBcfxCDKxhdpWYEdp4npvdvxvH2xo4I5Q5iZwItJiz9PXBmEFt7hZVYKFPSLRC3Ku1fLuQJhcTvuZ3VPGf8ZjYiDZ6W8022wLqdPE5AI245eQnPxG9R8i+AHktp6yp496nZjV+QzES4CwATsZ8KljUu+/6gXq0Ua/rK1s0bRmkIbZQK4FczDKIm3VdR8WSn+Xt/NvaVAFNCE7zDt2SSv+P0Kyo4reeWrxdOeOCEK0ckDTfxUAtSgeUh9nsrc+05kwaif1N55FvJymQjBKaHBN7ogHMJn8LZ6fZ9/2q+yg7lNqH48321Btyu7tdItzrU/AeRyGCclaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QDgfzvGfyHpwMCDci4JxOJAnTAUuXEWgGC2IfgMMxeE=;
 b=d9Q5B0e5J3J7opLd40+kRmQ4u0iSRSh1aTlM7ZamqzYz6A4ji6HYJ2j2+hAQMSUYtrSWB4mZfI7sFbWrnCN4dXfPl/zstj9siTlDfGtUOGrfcmQ5drxhV+2NRYpCOitoRE9BtU9lp/IBu3AWhtjLghZu2Rqoy02PrwxstyfA8Ss=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Ryoji Okamoto <okamoto@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH v4 06/30] xen/arm: Enable PCI passthrough on Device Tree NUMA systems
Date: Mon, 21 Dec 2026 20:20:42 +0900
Message-ID: <20261221112107.338468-7-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0021.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::12) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 0117ea9e-05e1-4b70-8980-08df5f549777
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	WJDCGBGTJvPjpuBcy4A2SozcKDeId+O6eF74kwIEcqv7vvqXGoJj/WM16IUr5jxAVeeNCSzvJFkiP8v3hsqfTSWPi93zQV+KFKnkwaecYB/iG4/UFr3hlHGEIjod7WCi0k8K3L3dhivemOOakhWV1jPtGH47Tu8swD5RfjnuPWHCFrPhWRWANUfh0svyJSXax5sP2eKogOE3IdLlHT5J+nFBkP/FmqMFeK1eRHp+DPRLAo1zELHt5q1IZTXwa9M0D2ZtHFD/Ag9BkYcY+SvDlZ0MmZXoVCzOsIbNThg1cuwzQjxDTQ4ydHhw1L42rcpKi7JU/NTFLXyC3EoiXVOcTYoK+by31kHdgJWuimVng3vWxkOXJTV/2voEGxH9LIyUmnXAn0jM0o7QYH54522gE59Ivmpt3i7cKL+SIDXuE4uKc9Lz5yph0oFcE6LMTBuDC9T70b8KlHo6pKzr9EtT0bayiS9y2PUFcu5EHBBdkfb7zhQitHr2jxuJRyKHTQtN+fcZ+paBTPWbCFVS42NjOxVMleNxfOa0bdOfts4FxQ8DFmW1JiCWZJ1iNxos+EWSNd/UNOiTpKLOO9xIwTTNlhSeIDhiEMfF1zSVsLf2sOXxBCdKq+Q1dvCVEjHhdeYzoAyCUF407yBcgFLXZlwBi/exsyaV/6uinkYwDZWA6SI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?UpMHse4wy+iqEAV6KVoxfgBi5yd55CJTya01QeHOpoHD7ybSWDepKnOvuBCi?=
 =?us-ascii?Q?zReYW/9TNqXrXBSE7ijKxC6sWzNdCEkIZ9+tOcnCdNFEGBBFcOq/abbtusTm?=
 =?us-ascii?Q?ObzcIL+vgg/99IaKjqaoZX/xCRWvbUWnCYbJhJF+hiZ0ZPsH9qqFyLmz6j6q?=
 =?us-ascii?Q?uyxBUIE5x2e460QRp5YCUbaaKlXwV2EL/xCDfr9V9l3KqwoWopTdgP3cgQjt?=
 =?us-ascii?Q?TK9iUNRdbakSisjjpt0tZ1FczxJj8Xr6kWe2kUHvXORdgkNDf8+aJF8VH7/v?=
 =?us-ascii?Q?HbhH6RWP9R4+206LXc7ba7Brp7UswI+U6ihwotNDjnwIH++YqfKOoq4V8I2F?=
 =?us-ascii?Q?Lm1VEWIbb2DqSqnwu2ZAW8eS9QUHBFmDUQcyUVETvZeLRR2Is3iGqoRCRcGA?=
 =?us-ascii?Q?UOUCISCdvZJxv4fNhSSrjGRvv+jtzFfrb7ZW8k84/9sMoNQTpvmcXOY8WRGG?=
 =?us-ascii?Q?z2b2APiQm4dCCHFSIs/h6aNohbyTt+kRwkz6Lnc06JaBA2pYV9q+GOWaDl/W?=
 =?us-ascii?Q?Faah9E844mgLTM2GIBZwMZ+BI+n668Q/nmET7odT4bUkW9nR+wOXM39jqSD6?=
 =?us-ascii?Q?H9TqQO89/aYMqt6bp4UEBvmhqnKosarLq5yOl8GmbH71yh/OtVjIwks5Lrgu?=
 =?us-ascii?Q?Wun+P0runQNGNNO3pAyNP1OttghN456LxrWQWz/Ls9JNtt+gaN3E2DLG6H5M?=
 =?us-ascii?Q?U0UXh/1iiI+XIh+S3rSNHUVFku9KIteFHA4HhxbKTvSTmXlmyM+oDjcodJMY?=
 =?us-ascii?Q?1kD4yAH1t1pfWaJG8Z3ahR6IFmoNYeuUe8XE/94aODXnJ5hjZ00SolHz4Cs6?=
 =?us-ascii?Q?10kZh7caT53xKCVh1u9VBx/+rXagT0Gr1SfaOUXtTO+B0gvurfb4znxWt5DU?=
 =?us-ascii?Q?ZvA/5e064lX9NaaQDHzZu2pRdxn8jD9bF70NB1grfHy85zAfrs5DEZT3/H1T?=
 =?us-ascii?Q?DvH0i1gFZNE1ux9ZkSdPAz2PfeL90yhzc/UKpFX7skh48aiChWACY+GKs6ci?=
 =?us-ascii?Q?2nt91T4A8n/9G9kcttvddDoSptqPF7D8tY/VoJEWXE39tm2HRQ+69m/tjI53?=
 =?us-ascii?Q?BW15MgUTpRTB1c9yYgW7pFOtO7xTGigzbMY0PxvLuRpozLO5bus8KxgAT3OF?=
 =?us-ascii?Q?tJycFHzHEvTA0dGsv9ne0CohbZu6BWFzLvlpfpru0KniAk56jl4eXKAf33yM?=
 =?us-ascii?Q?iWSuWzMqg6pp7qRAPOad1qeHs+jRmJ83qkXh0AukcJOlsVg0gLKvdtoq5Pl9?=
 =?us-ascii?Q?feYQLIYtnA2uicpbD9DFDzda6OuOCY9zrn4USCscT9Es1ZgMPwEtHKmZ2Oii?=
 =?us-ascii?Q?rvjq2Zh8LZS0deahUzxyQ1Ee7GXxZCHEkhhajNZDbkENK+lJhjdWe96hMUI9?=
 =?us-ascii?Q?E+FGu0ubQt/Z7in80px2SJ2LW7ULAPJ40e7pR9dW59rtETzXjG5Zv7TM02aJ?=
 =?us-ascii?Q?KW/EKzgiFwt8pRN4JpG8t3yG0GS3i73QTTpNS8jtbHnJ2YNX1g+28vLgJNSY?=
 =?us-ascii?Q?R893s+KEVQiDwg6iRuOxBhwVyPbWG93NOZUjdgyTV7qAtbYOzNC0GCiuyNMu?=
 =?us-ascii?Q?THtaOaXzTldeODVKNqzHkr/4Gb+ioN7m2WfXPxtD1TA+cw3tZDrr3LOCAr1Y?=
 =?us-ascii?Q?ZRJ2N6yY4sr69J6MrRHlBDUPGcavI/5EZS/kdTKccM0Z6sUt5h7SmVuKGRSq?=
 =?us-ascii?Q?fUmd95nrmi9Fsm1ZSLGfFbfPGXTb/jmbhgfHMjfD7LNOVUV1Mq/3G2CQ0xLp?=
 =?us-ascii?Q?715t6e8s8uBWWX/E/ZA1EWfo3CDRjCHEyejjTF4FB1zVMBqu9JAN9tRgFTpM?=
X-MS-Exchange-AntiSpam-MessageData-1: ks6KC9iNnQieUw==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 0117ea9e-05e1-4b70-8980-08df5f549777
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:43.4041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E/KM3Ds2cmn7bVcPYcm+83UWzlZ4g9w+7RaxUcNWkmW6o4VMf0e3Q3SOU/Jq7cgt16ACCkS3xl/dYfkEGtOGvg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-ef75cf/1797852117-3C212AE4-5F257A06/0/0
X-purgate-type: clean
X-purgate-size: 7976
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When NUMA is enabled via Device Tree on Arm, PCI passthrough fails to
work properly because PCI devices / host bridges are not associated with
valid NUMA node IDs.

Update the Device Tree PCI initialization to parse the 'numa-node-id'
property and assign NUMA node IDs to PCI host bridges and devices.

Fixes: "f9187cf17597" (xen/arm: Add PHYSDEVOP_pci_device_(*add/remove) support for ARM)
Signed-off-by: Ryoji Okamoto <okamoto@valinux.co.jp>
Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Assign vPCI devices to appropriate NUMA nodes.
- Move prototypes of functions required when NUMA is enabled from the
  x86-specific header to the common `xen/include/xen/numa.h` header.


 xen/arch/arm/smpboot.c               | 14 ++-----
 xen/arch/x86/include/asm/numa.h      |  2 -
 xen/common/device-tree/device-tree.c | 55 ++++++++++++++++++++++++++++
 xen/drivers/pci/physdev.c            | 36 ++++++++++++------
 xen/include/xen/acpi.h               |  5 +++
 xen/include/xen/device_tree.h        | 17 +++++++++
 6 files changed, 104 insertions(+), 25 deletions(-)

diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 1ae1dde3b8..3c3757d16e 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -300,18 +300,10 @@ static void __init dt_smp_init_cpus(void)
 
 #ifdef CONFIG_DEVICE_TREE_NUMA
             {
-                unsigned int nid;
+                unsigned int nid = dt_get_numa_nodeid(cpu);
 
-                if ( numa_disabled() ||
-                     !dt_property_read_u32(cpu, "numa-node-id", &nid) )
-                    nid = 0; /* default node */
-
-                if ( nid >= MAX_NUMNODES )
-                {
-                    printk(XENLOG_WARNING
-                           "Numa node id %u exceeds maximum value\n", nid);
-                    nid = 0;
-                }
+                if ( numa_disabled() || (nid == NUMA_NO_NODE) )
+                     nid = 0; /* default node */
 
                 if ( (i == 0) && (nid != 0) )
                 {
diff --git a/xen/arch/x86/include/asm/numa.h b/xen/arch/x86/include/asm/numa.h
index a1365526c4..6ac4abc420 100644
--- a/xen/arch/x86/include/asm/numa.h
+++ b/xen/arch/x86/include/asm/numa.h
@@ -7,8 +7,6 @@ typedef u8 nodeid_t;
 
 extern int srat_rev;
 
-extern nodeid_t pxm_to_node(unsigned int pxm);
-
 #define ZONE_ALIGN (1UL << (MAX_ORDER+PAGE_SHIFT))
 
 extern nodeid_t setup_node(unsigned int pxm);
diff --git a/xen/common/device-tree/device-tree.c b/xen/common/device-tree/device-tree.c
index 0b5375f151..f7eb8a36e3 100644
--- a/xen/common/device-tree/device-tree.c
+++ b/xen/common/device-tree/device-tree.c
@@ -17,6 +17,7 @@
 #include <xen/lib.h>
 #include <xen/libfdt/libfdt.h>
 #include <xen/mm.h>
+#include <xen/numa.h>
 #include <xen/stdarg.h>
 #include <xen/string.h>
 #include <xen/cpumask.h>
@@ -2315,6 +2316,60 @@ int dt_map_id(const struct dt_device_node *np, uint32_t id,
     return 0;
 }
 
+#ifdef CONFIG_DEVICE_TREE_NUMA
+static unsigned int dt_get_numa_nodeid_locked(const struct dt_device_node *np)
+{
+    unsigned int nid;
+    u32 len;
+    const __be32 *value = NULL;
+
+    for ( ; np; np = np->parent )
+    {
+        value = dt_get_property(np, "numa-node-id", &len);
+        if ( value )
+            break;
+    }
+
+    if ( !value )
+        return NUMA_NO_NODE;
+
+    if ( len != sizeof(*value) )
+    {
+        printk(XENLOG_WARNING
+               "%s: invalid numa-node-id length %u (expected %zu bytes)\n",
+               dt_node_full_name(np), len, sizeof(*value));
+        return NUMA_NO_NODE;
+    }
+
+    nid = be32_to_cpu(*value);
+    if ( nid >= MAX_NUMNODES )
+    {
+        printk(XENLOG_WARNING
+               "%s: NUMA node ID %u exceeds maximum value\n",
+               dt_node_full_name(np), nid);
+        return NUMA_NO_NODE;
+    }
+
+    return nid;
+}
+
+nodeid_t dt_get_numa_nodeid(const struct dt_device_node *np)
+{
+    nodeid_t nid;
+    bool need_lock = system_state >= SYS_STATE_active;
+
+    if ( need_lock )
+        read_lock(&dt_host_lock);
+
+    nid = dt_get_numa_nodeid_locked(np);
+
+    if ( need_lock )
+        read_unlock(&dt_host_lock);
+
+    return nid;
+}
+#endif
+
 /*
  * Local variables:
  * mode: C
diff --git a/xen/drivers/pci/physdev.c b/xen/drivers/pci/physdev.c
index 5695c300f7..b9484c98c2 100644
--- a/xen/drivers/pci/physdev.c
+++ b/xen/drivers/pci/physdev.c
@@ -1,4 +1,5 @@
 
+#include <xen/acpi.h>
 #include <xen/guest_access.h>
 #include <xen/hypercall.h>
 #include <xen/init.h>
@@ -36,19 +37,30 @@ ret_t pci_physdev_op(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
         else
             pdev_info.is_virtfn = false;
 
-#ifdef CONFIG_NUMA
-        if ( add.flags & XEN_PCI_DEV_PXM )
-        {
-            uint32_t pxm;
-            size_t optarr_off = offsetof(struct physdev_pci_device_add, optarr) /
-                                sizeof(add.optarr[0]);
-
-            if ( copy_from_guest_offset(&pxm, arg, optarr_off, 1) )
-                break;
-
-            node = pxm_to_node(pxm);
+        if ( !acpi_disabled ) {
+#ifdef CONFIG_ACPI_NUMA
+            if ( add.flags & XEN_PCI_DEV_PXM )
+            {
+                uint32_t pxm;
+                size_t optarr_off =
+                    offsetof(struct physdev_pci_device_add, optarr) /
+                    sizeof(add.optarr[0]);
+
+                if ( copy_from_guest_offset(&pxm, arg, optarr_off, 1) )
+                    break;
+
+                node = pxm_to_node(pxm);
+            }
+#endif /* CONFIG_ACPI_NUMA */
+        } else {
+#ifdef CONFIG_DEVICE_TREE_NUMA
+            struct pci_host_bridge *bridge =
+                pci_find_host_bridge(add.seg, add.bus);
+
+            if ( bridge )
+                node = dt_get_numa_nodeid(bridge->dt_node);
+#endif /* CONFIG_DEVICE_TREE_NUMA */
         }
-#endif
 
         ret = pci_add_device(add.seg, add.bus, add.devfn, &pdev_info, node);
         break;
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index 9788586be4..ba3f08f33a 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -58,6 +58,7 @@
 
 #include <acpi/acpi.h>
 #include <asm/acpi.h>
+#include <asm/numa.h>
 
 extern acpi_physical_address rsdp_hint;
 
@@ -152,6 +153,10 @@ static inline int acpi_init_cpu_topology(void)
 
 #endif /* CONFIG_ACPI_CPU_TOPOLOGY */
 
+#ifdef CONFIG_ACPI_NUMA
+nodeid_t pxm_to_node(unsigned int pxm);
+#endif /* CONFIG_ACPI_NUMA */
+
 int get_cpu_id(u32 acpi_id);
 
 unsigned int acpi_register_gsi (u32 gsi, int edge_level, int active_high_low);
diff --git a/xen/include/xen/device_tree.h b/xen/include/xen/device_tree.h
index 76ae1e674a..44e2277ab5 100644
--- a/xen/include/xen/device_tree.h
+++ b/xen/include/xen/device_tree.h
@@ -17,6 +17,7 @@
 #include <public/device_tree_defs.h>
 #include <xen/bug.h>
 #include <xen/kernel.h>
+#include <xen/numa.h>
 #include <xen/string.h>
 #include <xen/types.h>
 #include <xen/list.h>
@@ -917,6 +918,22 @@ int dt_map_id(const struct dt_device_node *np, uint32_t id,
 
 struct dt_device_node *dt_find_node_by_phandle(dt_phandle handle);
 
+/**
+ * dt_get_numa_nodeid - Get the NUMA node ID of a device tree node.
+ * @np: device tree node.
+ *
+ * If the node has no numa-node-id property, walk up the device tree
+ * until the property is found.
+ *
+ * Return: NUMA node ID on success, or NUMA_NO_NODE if the property
+ * is not found or is invalid.
+ */
+#ifdef CONFIG_DEVICE_TREE_NUMA
+nodeid_t dt_get_numa_nodeid(const struct dt_device_node *np);
+#else /* CONFIG_DEVICE_TREE_NUMA */
+#define dt_get_numa_nodeid(np) 0
+#endif /* CONFIG_DEVICE_TREE_NUMA */
+
 #ifdef CONFIG_DEVICE_TREE_DEBUG
 #define dt_dprintk(fmt, args...)  \
     printk(XENLOG_DEBUG fmt, ## args)
-- 
2.43.0


