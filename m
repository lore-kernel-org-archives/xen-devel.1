Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899D8606A31F
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=txj7H3v5
Received: from list by lists.xenproject.org with outflank-mailman.1516914.1705807 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaJU7-00022x-0E; Sun, 06 Dec 2026 21:09:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516914.1705807; Sun, 06 Dec 2026 21:09:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaJU6-00022q-Rw; Sun, 06 Dec 2026 21:09:26 +0000
Received: by outflank-mailman (input) for mailman id 1516914;
 Sun, 06 Dec 2026 21:09:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xaJU4-0001i9-Pp
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 21:09:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaJU4-005hnk-6r
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 22:09:24 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15cef8-bab6-0a2a0a5309dd-0a2a450795be-14
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 22:09:24 +0100
Received: from [52.101.125.129]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15cefd-b4ea-0a2a45070019-34657d8196ff-5
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 22:09:23 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYXP286MB5622.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:2a2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 21:09:20 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 21:09:19 +0000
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
 b=TziypYmmAJSMRFfUNVB3awFD3cXNkqeKnq0TS4n8mzM9QFXP64p3f+8bG3YAUpsr694a9dyZipWoujvY/y7+hhUNUoSsIdsTD/i+c0BqQBqcWsFm4rRQVCM1L0sZGZS3pIf+WHkJRo/D6lqD4tCdSzgth56ngr6ufofLJ6IvaeSVGd4L78HK02TOogf/rGj1oLFWVIn+rIn7VsaAwhHoshK9V7E5Cw5upYIg0hP57OD7O6z9IiATV0EuGEmkYOIdvZjvVb4yK9oZVGUIrIHQzuwhIUux6ALmY37EzhLNfPfEnKp3DqozBtg+I7t2eRku2bdf7pI/d8WIcW32xbkkiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9jIYAlKN0BuuscnSfcEiS+PiXiQuA7j4sTLOnoMIk1w=;
 b=mlAcs7Bp8X0y1V0YTzvjqxe/5kDODIl+D622FTIe7YmdptvsHUGfgMKP3gXVvS4HPfUAYuVfKYTdG237Rb3wphvNVzfV3XB/mw7xYq3V0pjRlmJZ3vtC+yLog/JNCoCDf2rMVs+fJ4h7r3mN+8nLAJgkHjCM45WhaFPoVUjkoPAPSCZ1A3SQ/XTRFK2DBZlNxf62M/OYCp8+X6bQck+IpLcuIG1GpAwpLbrWBPJgDdCqjwk1dQVzqLnGt2+BN1ImSjgLrBanUv1NrHNMz5v6lTBfdpkVjbEOzy5HwX1FnWdqNh3u7nRt8KYOitZETaV1vwSqrEWpQhaChnYdomdXhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9jIYAlKN0BuuscnSfcEiS+PiXiQuA7j4sTLOnoMIk1w=;
 b=txj7H3v5Uasr8bncszUwyK4ovHpprxvfiW7Aoaci63pUeAsI64iJ6A63fnk/XmKEFRkS+21wtWpVs3TgvtsnXIzpa57kgpWUAPzrTuOCWgRFJvdj+OcbvDXl2QWbShy3auId4axvTJwmNyIUF408IwePMeeDCmZtnTwFfvtvoVM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Timothy Pearson <tpearson@raptorengineering.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v15 2/4] xen/sched: Link CPU topology to scheduler
Date: Mon,  7 Dec 2026 06:09:00 +0900
Message-ID: <20261206210902.275491-3-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206210902.275491-1-taka@valinux.co.jp>
References: <20261206210902.275491-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0062.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31a::7) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYXP286MB5622:EE_
X-MS-Office365-Filtering-Correlation-Id: 59d84e9c-252d-45f2-7aa5-08df53dd31cd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	sIEZs8UMNXpv4YfF/W5Mu1ftG4mCrmk9hpMpBAr0tpchF3XwARXy2gcZ1pVGt0DeHkSqnaEMsYnyUbj6BB/sFxlmRVPnDC4g6HK9ShOB8EvM/WAnGDr+uPvzqdluKoBPTX3XTbQcO4Fv5queqSv+W2Mv5McR/znU06R/FJjI9SzaHArkLldYijkBoXamJiQ4L9c2tNAbY5XMpdE1LmOzLTuOBhcD3B2Was4N5oCLMnpRXykid2TvQEtPdk0nYkw0WotlJNHhCkv1HyiOiU/V7iRE3fV4FbuQydoM05O1oL9rfzqUJqoA1Kd5T1WiR2cN2sWoy2k3/4R58CPBcp+cZHF74NPRbQ1sx+HL97zsrC/A+lC+xgwE9cD6ZmR6spm1RSgR2S9aPuQnCC8wthE0vLBcC/ybL8guj+RLko4cmDVXWPV+ceQDVC+sESfXdi1KkMX/JNwJupK9dTJqf9ty7mXGpuMNz2DFM8Kd8QO2rGlEx4o5BhlVILrEGYLfzwHo5HsOWFMZFZY4sdDqRIvapOgsFrmI2Q+81wsUb6IXIKQVCn+TZCOWRLfpKXs61fXyLxVBoddSSr/IT7qHYsqkS8LPN+lM2ZhwoJopYfYniIMIzIxLOTkLO55DeyRx6gOqhAt9YrOQO7PShpXHgUWjO1QVu2VVYMQDLQFPGZf4Iik=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LsnrKB6o3Mh9pqkdWK1CMV+3i2Phh02C/760TMeHiqxPRugVOoXPCCnb1ok0?=
 =?us-ascii?Q?dFlAaPh6++wyvXs7zmTRWbi+prF4HIrIgIk+TOoOsmhbkgdJQ33Rez6eu641?=
 =?us-ascii?Q?Gy2mBEBQsDts6sGeCmogD3YUghzKnDxqU8QicP5ktXQcR0OwqDHgmaJHmmr0?=
 =?us-ascii?Q?XwD+TtmFFAIZ5wvD0cog+1xmFCeOTGPhqAKT0Y7dq8X4JPpHZZpPkBKAMexQ?=
 =?us-ascii?Q?YxWC5IKnMdM7zawKTBZRGaNInAuvWcH1ewNMPFS9HHl9fUxKwYEevYRaqhvL?=
 =?us-ascii?Q?qwzhmk0jMotLTkhAFTCDj8YWx5FcapAIstAJJNF5IKFJauYOBLl5Zd9PY9TQ?=
 =?us-ascii?Q?HqAuOzdCNgQPP9QBYuDsrkG+Rv3yfwI9enRoEgLyFPhtgH0EPQk0ed/XwFJy?=
 =?us-ascii?Q?zKHuxhJzms1YHuy0G3lfwrQCf5tRbWzKYkVe4d1//OZlUmQz4LUpMIOjccis?=
 =?us-ascii?Q?R8QE5QlOF5EPP+3cSYXdVqAj62QrEdw6S1UM1Rtw+eCdPf98kbnHvWGd+ONU?=
 =?us-ascii?Q?j9TUToH49Ruc+foX4yV/QVQwmrwU8AWtQ4rX9DVB+YdB5hTOcPNi9+nsA1Gc?=
 =?us-ascii?Q?rHqKGOczPkyTb/8y8MggcZltd31DB8+wQdBtLyauS/HHfGe/aihZgn2Ksz5k?=
 =?us-ascii?Q?gmafF55T5+OPwcWifDzN5hSSikUFYf36PBmm2jNxUMCeqFoSfX9quQ/Ewgie?=
 =?us-ascii?Q?alTCx8KvyJm22ZE69nRbGA2AZyOQzquCzVqXzgY2tSFFklZRcVaMTU+Id1xW?=
 =?us-ascii?Q?RJmo+vmb8tkGACmIWkz8/SAO0WHibDVJK6b4FZ/L+rDl95f0slKx/EUbuISd?=
 =?us-ascii?Q?AN9Bb85XQx2OI+v0lY4tZVIjEnhh0w/Vx/rzkB2Tw0pfKMcugbgnP4kGnaFI?=
 =?us-ascii?Q?ATSqIw9IHdBwBcLfM4RXRwFAF5FwtQKjEGsS35akGSr9bUyTY0Eu/rBuliWS?=
 =?us-ascii?Q?sZZ63jnnoZqFmFEHLz1dxxCK/ROeVQNR44mpkgcyabkUkJJX+WTig9zjKUzj?=
 =?us-ascii?Q?mrKnzxxZBzPa1w82ZGNqoEGikyLIwVrpheqhC8XNZ7+M8gWYgU/RtT8twQEY?=
 =?us-ascii?Q?Hbq2r0LqZai6uoNWkzC92LOFCc2E8qNSyMq/GRIIHggyLTzxwy5mmLofbQ4e?=
 =?us-ascii?Q?ER6folNnl9pWckIxRk3kHRI8AqRnPzZTLDdqjY3NJmM+4PXLv+Iv+pDRkZDX?=
 =?us-ascii?Q?tvifVpPeUfkEu+f++JUnUQ68gxnKinX32jH5zlgXwBByxzpM+jqvtAFwIk30?=
 =?us-ascii?Q?9GOvBG7cKitMaNL1TJwiIv/eKho0yr80H/jQymGBCrOUTsEU8SM8WYx4ZDvN?=
 =?us-ascii?Q?917z6hlxsTz9hDeLZ2AmkmtXgnsTLfy2eHB8kU4MoHGdbUZ6D4JBtauPBZwy?=
 =?us-ascii?Q?b3PvBYiUfUjpSMWIv+qTScAxQ62X/QCWCXUvYE4APS0vEzCeofe2eovE8Q15?=
 =?us-ascii?Q?hGvjmqfLhcO6FDB5jWNmmmM0AYDPqz6HkRE0ECLl9Q8hVVSafKzaZ0uejxiU?=
 =?us-ascii?Q?ZMw20u2uGF1rztJP1vq84qARpuyGTB1WnT/UXml+dR62TXvvhrcnTC4J2wtq?=
 =?us-ascii?Q?SfCqBLS1sPr9DsR9EdrRvM5EhfRE4tgEBZS+O5FJB4djnvCnqpmsOPDZYvyM?=
 =?us-ascii?Q?b5JJaw7bW0lvYwSN24nzJHLHYRhrTKI8VmrVSc5BgmuE3lhUoBLyCjZWlUDz?=
 =?us-ascii?Q?7BOMdyI9odJ7rSCMvxBH04Ha3gMQykq3Bmg8zl6pVgNhX2LM6ATIHSlpt25F?=
 =?us-ascii?Q?ZGbnuxI+9ZHr+N+TaBKi/TN5Qh6Zvj5S7jHGBZ8dMEK4vAjXtz00YLvmYFZF?=
X-MS-Exchange-AntiSpam-MessageData-1: /fh5DNSCv5XPmg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 59d84e9c-252d-45f2-7aa5-08df53dd31cd
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 21:09:19.9147
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UlVXmZcuATb7qD1yJ6o7NlQIhdxm6yHTVriEwFhrs+wDgOYM3KNqboReosRhMeQt+4MY9Y+64Bef+H9jk6Eh+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYXP286MB5622
X-purgate-ID: tlsNG-ef75cf/1796591364-362C4AE4-0DF45C44/0/0
X-purgate-type: clean
X-purgate-size: 10199
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make CPU topology information available to the Xen scheduler.
Additionally, ensure that this topology information is displayed
when executing the 'xl info -n' command.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
Acked-by: Michal Orzel <michal.orzel@amd.com>
Reviewed-by: Juergen Gross <jgross@suse.com> # scheduler part
---
Changes in v15:
- Move setup_cpu_topology_ids() back to patch 2 where it belongs.

 xen/arch/arm/include/asm/processor.h   |  4 --
 xen/arch/arm/smpboot.c                 | 39 +++++++++++++-------
 xen/arch/ppc/include/asm/processor.h   |  4 --
 xen/arch/riscv/include/asm/processor.h |  4 --
 xen/common/device-tree/cpu-topology.c  | 51 ++++++++++++++++++++++++++
 xen/common/sched/credit2.c             |  6 +++
 xen/common/sysctl.c                    |  1 +
 xen/drivers/acpi/cpu-topology.c        |  3 ++
 xen/include/xen/cpu-topology.h         | 24 +++++++++++-
 9 files changed, 108 insertions(+), 28 deletions(-)

diff --git a/xen/arch/arm/include/asm/processor.h b/xen/arch/arm/include/asm/processor.h
index 8ee8f88fb4..fe4125cd75 100644
--- a/xen/arch/arm/include/asm/processor.h
+++ b/xen/arch/arm/include/asm/processor.h
@@ -614,10 +614,6 @@ void show_stack(const struct cpu_user_regs *regs);
 
 #define cpu_relax() barrier() /* Could yield? */
 
-/* All a bit UP for the moment */
-#define cpu_to_core(_cpu)   (0)
-#define cpu_to_socket(_cpu) (0)
-
 struct vcpu;
 void vcpu_regs_hyp_to_user(const struct vcpu *vcpu,
                            struct vcpu_guest_core_regs *regs);
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 97e227cd92..baf1136fee 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -70,11 +70,6 @@ static bool cpu_is_dead;
 
 /* ID of the PCPU we're running on */
 DEFINE_PER_CPU(unsigned int, cpu_id);
-/*
- * Although multithread is part of the Arm spec, there are not many
- * processors supporting multithread and current Xen on Arm assumes there
- * is no multithread.
- */
 /* representing HT siblings of each logical CPU */
 DEFINE_PER_CPU_READ_MOSTLY(cpumask_var_t, cpu_sibling_mask);
 /* representing HT and core siblings of each logical CPU */
@@ -103,17 +98,30 @@ static void set_cpu_sibling_map(unsigned int cpu)
     BUG_ON(!per_cpu(cpu_sibling_mask, cpu));
     BUG_ON(!per_cpu(cpu_core_mask, cpu));
 
-    /*
-     * Currently we assume there is no multithread and NUMA, so
-     * a CPU is a sibling with itself, and the all online CPUs
-     * are supposed to belong to the same socket (NUMA node).
-     */
+    if ( IS_ENABLED(CONFIG_GENERIC_CPU_TOPOLOGY) && cpu_topology )
+    {
+        cpumask_and(per_cpu(cpu_sibling_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].thread_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
+        cpumask_and(per_cpu(cpu_core_mask, cpu), &cpu_online_map,
+                    cpu_topology[cpu].core_sibling);
+
+        for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+    else
+    {
+        cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
+
+        for_each_online_cpu(sibling)
+            cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
+    }
+
     cpumask_set_cpu(cpu, per_cpu(cpu_sibling_mask, cpu));
-    cpumask_copy(per_cpu(cpu_core_mask, cpu), &cpu_online_map);
     cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, cpu));
-
-    for_each_online_cpu(sibling)
-        cpumask_set_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 }
 
 static void remove_siblinginfo(unsigned int cpu)
@@ -123,6 +131,9 @@ static void remove_siblinginfo(unsigned int cpu)
     for_each_cpu(sibling, per_cpu(cpu_core_mask, cpu))
         cpumask_clear_cpu(cpu, per_cpu(cpu_core_mask, sibling));
 
+    for_each_cpu(sibling, per_cpu(cpu_sibling_mask, cpu))
+        cpumask_clear_cpu(cpu, per_cpu(cpu_sibling_mask, sibling));
+
     cpumask_clear(per_cpu(cpu_sibling_mask, cpu));
     cpumask_clear(per_cpu(cpu_core_mask, cpu));
 }
diff --git a/xen/arch/ppc/include/asm/processor.h b/xen/arch/ppc/include/asm/processor.h
index 242346cab9..1bf6f6c66c 100644
--- a/xen/arch/ppc/include/asm/processor.h
+++ b/xen/arch/ppc/include/asm/processor.h
@@ -141,10 +141,6 @@
 /* Macro to adjust thread priority for hardware multithreading */
 #define HMT_very_low()  asm volatile ( "or %r31, %r31, %r31" )
 
-/* TODO: This isn't correct */
-#define cpu_to_core(cpu)   (0)
-#define cpu_to_socket(cpu) (0)
-
 /*
  * User-accessible registers: most of these need to be saved/restored
  * for every nested Xen invocation.
diff --git a/xen/arch/riscv/include/asm/processor.h b/xen/arch/riscv/include/asm/processor.h
index 007c22d2e6..5a0d351974 100644
--- a/xen/arch/riscv/include/asm/processor.h
+++ b/xen/arch/riscv/include/asm/processor.h
@@ -52,10 +52,6 @@ struct cpu_user_regs
     unsigned long hstatus;
 };
 
-/* TODO: need to implement */
-#define cpu_to_core(cpu)   0
-#define cpu_to_socket(cpu) 0
-
 static inline void cpu_relax(void)
 {
 #ifdef __riscv_zihintpause
diff --git a/xen/common/device-tree/cpu-topology.c b/xen/common/device-tree/cpu-topology.c
index 0655cea018..41d77bd939 100644
--- a/xen/common/device-tree/cpu-topology.c
+++ b/xen/common/device-tree/cpu-topology.c
@@ -348,6 +348,55 @@ static int __init parse_dt_topology(void)
     return parse_package(map);
 }
 
+static void __init setup_cpu_topology_ids(void)
+{
+    unsigned int cpu;
+    unsigned int next_core_id = 0;
+    unsigned int next_cluster_id = 0;
+    unsigned int next_socket_id = 0;
+
+    for_each_possible_cpu(cpu)
+    {
+        unsigned int first_cpu;
+        struct cpu_topology *topo = &cpu_topology[cpu];
+
+        first_cpu = cpumask_first(topo->thread_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_core_id = next_core_id;
+            next_core_id++;
+        }
+        else
+            topo->phys_core_id = cpu_topology[first_cpu].phys_core_id;
+
+        first_cpu = cpumask_first(topo->cluster_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_cluster_id = next_cluster_id;
+            next_cluster_id++;
+        }
+        else
+            topo->phys_cluster_id = cpu_topology[first_cpu].phys_cluster_id;
+
+        first_cpu = cpumask_first(topo->core_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_socket_id = next_socket_id;
+            next_socket_id++;
+        }
+        else
+            topo->phys_socket_id = cpu_topology[first_cpu].phys_socket_id;
+
+        topo->num_siblings = cpumask_weight(topo->thread_sibling);
+    }
+}
+
 static int __init verify_cpu_maps(void)
 {
     unsigned int cpu;
@@ -381,6 +430,8 @@ int __init dt_init_cpu_topology(void)
     for_each_possible_cpu(cpu)
         setup_siblings_masks(cpu);
 
+    setup_cpu_topology_ids();
+
     return 0;
 }
 
diff --git a/xen/common/sched/credit2.c b/xen/common/sched/credit2.c
index 042168e531..be20ca316b 100644
--- a/xen/common/sched/credit2.c
+++ b/xen/common/sched/credit2.c
@@ -9,6 +9,7 @@
  * Based on an earlier verson by Emmanuel Ackaouy.
  */
 
+#include <xen/cpu-topology.h>
 #include <xen/errno.h>
 #include <xen/init.h>
 #include <xen/lib.h>
@@ -35,6 +36,11 @@
  */
 static unsigned int cpu_nr_siblings(unsigned int cpu)
 {
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+    if ( cpu_topology )
+        return cpu_topology[cpu].num_siblings;
+#endif
+
 #ifdef CONFIG_X86
     return cpu_data[cpu].x86_num_siblings;
 #else
diff --git a/xen/common/sysctl.c b/xen/common/sysctl.c
index dd21b6ff7e..2e36c1c76b 100644
--- a/xen/common/sysctl.c
+++ b/xen/common/sysctl.c
@@ -28,6 +28,7 @@
 #include <xen/pmstat.h>
 #include <xen/livepatch.h>
 #include <xen/coverage.h>
+#include <xen/cpu-topology.h>
 
 long do_sysctl(XEN_GUEST_HANDLE_PARAM(xen_sysctl_t) u_sysctl)
 {
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
index f9836447b2..32f5b97c3e 100644
--- a/xen/drivers/acpi/cpu-topology.c
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -24,6 +24,9 @@ int __init acpi_init_cpu_topology(void)
     {
         struct cpu_topology *topo = &cpu_topology[cpu];
 
+        topo->phys_core_id = cpu;
+        topo->num_siblings = 1;
+
         cpumask_set_cpu(cpu, topo->thread_sibling);
         cpumask_copy(topo->core_sibling, &cpu_possible_map);
         cpumask_copy(topo->cluster_sibling, &cpu_possible_map);
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
index 27b9bd443e..e70d14b581 100644
--- a/xen/include/xen/cpu-topology.h
+++ b/xen/include/xen/cpu-topology.h
@@ -3,23 +3,43 @@
 #ifndef XEN_CPU_TOPOLOGY_H
 #define XEN_CPU_TOPOLOGY_H
 
-#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
-
 #include <xen/cpumask.h>
+#include <xen/percpu.h>
+
+#include <asm/processor.h>
+#include <asm/smp.h>
 
 struct cpu_topology {
     cpumask_var_t thread_sibling;
     cpumask_var_t core_sibling;
     cpumask_var_t cluster_sibling;
+    unsigned int phys_core_id;
+    unsigned int phys_cluster_id;
+    unsigned int phys_socket_id;
+    unsigned int num_siblings;
 };
 
 extern struct cpu_topology *cpu_topology;
+
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+
 void init_cpu_topology(void);
 
+#define cpu_to_core(cpu) (cpu_topology ? cpu_topology[cpu].phys_core_id : 0)
+#define cpu_to_socket(cpu) (cpu_topology ? cpu_topology[cpu].phys_socket_id : 0)
+
 #else /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 static inline void init_cpu_topology(void) {}
 
+#ifndef cpu_to_core
+#define cpu_to_core(cpu)   (0)
+#endif
+
+#ifndef cpu_to_socket
+#define cpu_to_socket(cpu) (0)
+#endif
+
 #endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 #endif /* XEN_CPU_TOPOLOGY_H */
-- 
2.43.0


