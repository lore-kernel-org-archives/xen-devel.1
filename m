Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 236CA606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 03:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=wbxvnBrl
Received: from list by lists.xenproject.org with outflank-mailman.1539152.1717743 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeOO5-0002mV-J8; Fri, 18 Dec 2026 03:12:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539152.1717743; Fri, 18 Dec 2026 03:12:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeOO5-0002mO-Fz; Fri, 18 Dec 2026 03:12:05 +0000
Received: by outflank-mailman (input) for mailman id 1539152;
 Fri, 18 Dec 2026 03:12:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xeOO3-0002mI-QP
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 03:12:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeOO3-009PtS-40
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 04:12:03 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b24a45a-8faa-0a2a0a5109dd-0a2a450ac414-6
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 04:12:03 +0100
Received: from [52.101.57.25]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b24a47f-f2d2-0a2a450a0019-346539191c9a-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 04:12:02 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by IA1PR03MB8214.namprd03.prod.outlook.com
 (2603:10b6:208:5d6::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 03:11:57 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 03:11:57 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q2RG2Ka7r08fny1y0O3y/IOf+uL8nvW22wsaSEC7H+6Bs/qT1vKaTDMXVCV7g1s3cRE0du019NeNSY5/y+67kO+4pBfDIfh21LEop4g6nYog88zDWV5ZR1ni30fvMXNNUfvnr1yFVuIiy/9OIPob0G8HabdUNcd9C5XimsHqtax9jWWhLoFmIXGnT7MvhiHCl1K6wAdC9rgSrcN4BkwZWpV+o1DC5g2QBZkLL4Y9BEj/3U+H+jMgurc7GCZCcVcE7NCgDvmwbv8RJNQ5O3cCmEZ1dxm6u6kTdCqMIPHkDaDCkj+Q+fLc4Fe/jmwHz4tYwwsRUKPyUP2TVokkpCWeXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yYJ3hNJxkb+FkVOgbbPsQLyaEasmhqXuzF5LJNGzG1g=;
 b=noZQvV8Kimz0CG48CDUwIGzT89vzBHUCNwuXabEVuLSNYEl3b2GFf8cy6/R6mOJ+v4rgqM+0DyNL5sfQLuLMfgeYrDV/zPpuUjoA1KZ9vI5cgQ+BgD7t5bpnQrZeMXYrq3UDH3pG1f/xO9+A6SjoQ/ClETkyQypXGelfWhZZKbW2L/ZVrc1P5M1Es5uFbL8dyO/idSMg68L16wFjvDgQXOB+DkZv289zgUjhV12chBoqcwFMCSVXOax58qSm/Qlxj/PtQSoHAjjCgrweIEOU31obOVTys5L9M8uwNAbR1Vj6LqCCa+rA5COaaDYpQunwAGQ9erll6ZtzUIiF5D3bHQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=yYJ3hNJxkb+FkVOgbbPsQLyaEasmhqXuzF5LJNGzG1g=;
 b=wbxvnBrlNvlNA0fjcK/YK5iDOxiQR3PkQXcYRHIQWAjmAQlkxraN6iNrkBSz+A/d0bTYFo9I+57LgXYeARdPU2ca8KpIxAam6asi8oO23BdxqOT27qBM5Zs1yHIuEhkIQM0aeb+t+POeH9gTW7gvHSVruc8KTtJA0eVB7VyfckM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH] x86/smpboot: mask interrupts via TPR when taking a CPU offline
Date: Fri, 18 Dec 2026 11:11:47 +0800
Message-Id: <20261218031147.85225-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI1PEPF000008C6.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:298:1::428) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|IA1PR03MB8214:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b4afc98-a8d0-423f-9df3-08df5cb4ace3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	J2AI2PkET0CrvD59DN6fQMn/CG7YJBz6Ch8PsViYLP7fPg/UmVoQ7o2FUeaB0eokpVamH0N4LZHPoV2IH6Txl6BfFU2ILklAPPSSVFPLQyhszWUFeFILWWzegnYY/IgoBz2psDLXTrDBek6pdEnD+l6CdwmY0L+f41DtRR6QdyEMzm+u2tU/OlpO5ag7CCNGDorHQQRmSc66vJF2hM9XkI9rY9LtgIDyQaQLmbUt2OnG8q2eBLP4KlQesvZPOtHZHvtQKr3cTI7pxrLtqUs+aT5A+7bN8oXDqp0SSduQVQkKeiWVFRkWCQaSbCZ0fm3fA9VOgBbrLEvFJI1jLun63zgR3mUmy2dKCvCPnse1381faneIranIhBdQ2lhdBLonIWfZzvg0jVh8U54gkwMw/Foo08lkbGdvNpolw0xG08skPS5JwSFYkWvfcuigU7ywr/k3ZOV8C7gFfvLqindQBBfH9jveW9RJ6EFJowkZna3SvLNzMyttyyjZ4M2H3pzAbsCfQAG37ZVYjcYanb3qwsD8Sn8j9dsfmcTnQWVDvXYQgKYOlD0BGUMlWr86dAzIcajuTkrxjf/O962eIyjI1zixl7eC7hjnBhP8ydkCw5Gxc7sE71r0YuoSf3Bx7ZHNJvtY95Cj/G1ZANuCrmhfDBSE5OlTwHAab2sXsb6XzKY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lQpetEPkLQr3HC6swrsutCc1Ne9VFJnh5h8Pk9EAn9hNS9aZKPN1MJfFWskD?=
 =?us-ascii?Q?X3KSN/oCptaaO2EquIAOekDzAZKzP1XhD9I4k53wERfksEMBSQFYN5aTLPpr?=
 =?us-ascii?Q?/G5+upD0+UZnE9TUWmFhxx3eMZ6tUYAtBmlTxOL4LKR5Sh02Jq0uVeWu1WLM?=
 =?us-ascii?Q?nCXN5cA/ZXcgP7k8xF4fwUHpKTpLUlaq8n0SS0zN6VKsoXLyvxq+oOWEHbRa?=
 =?us-ascii?Q?41fRfqffSgXdqHjKLUzgZ7TysnDqS7Pk2PNDOCReadU6+3YtTV8YTXuB8eE2?=
 =?us-ascii?Q?kaT10JXkeQpliuhkgLCyptlkYtKoHr4Pt0tmu0UbXY19oSmNStFK+zcH+Oe7?=
 =?us-ascii?Q?VdvkHI1nVHgJB4HUnFcUbLey9UFbZ67Db91ehM9rG72XSPt5op9dDmcSjiFE?=
 =?us-ascii?Q?fBXd3/FWIpvu3q2pLnypJnbfsYa74m/hlO+TWEDJlYuZD+TklD2f2PajXi9W?=
 =?us-ascii?Q?7cgP/BtBJcxjkleo5RzbvVsHZgYt705J7koMv5tT2eTOIABxw8vxcGujei9k?=
 =?us-ascii?Q?oi7emFJTH1puik3U8J8A35D/6CSExreiFJqcXG/Lt5iFF9yFzWoE4719MEtI?=
 =?us-ascii?Q?/WVzErnwSxVSeRLTX1F1Yj3qrdz6mWqG8BEQ63ATsmcodCccU87Gm3lNbuYV?=
 =?us-ascii?Q?Zt977n8HT7wjWdjBbnFpc0ApIslTZxG1V0sd1cPU/WahAHWTe6pjbvxAjMDU?=
 =?us-ascii?Q?NRq9D5//Fos7QDm8SuCON65cnTDzJTcugvLVzWy/S43iEJRbvA3R619UAG/w?=
 =?us-ascii?Q?g+UaukOH2rmJAWvTirkWPo0AZaQx025jt1G/fpqYybjk9ZM/6cdq62E/WIdN?=
 =?us-ascii?Q?SC7L987JvnQuKArdnN/w0FKKbVDKEPjYBQmWNERy/J/3RRhTyfU9mUoVfwCD?=
 =?us-ascii?Q?54CtXmUVa1cu2LquAhyGXB8Artd4dsn1oGHtFAkf+IBSaalU7K/rDJBam0XT?=
 =?us-ascii?Q?4Gso5OecUjkFQbzZJg9vcDTZkvt5QTZ1Y3zvyAn+KAz8O1yQFqe7AN7pi7Ox?=
 =?us-ascii?Q?T9x6mZkg9TyVmKxn0NLgiAsS304Fu2FsdgTMJmyE5OVNbhMVXnyq8ZCU2iRi?=
 =?us-ascii?Q?eL/uQMibbOYoDrJg/yrIRGlrgqfme6yHylAQFDU8a25nc2+xF9WM3iDvJ+DX?=
 =?us-ascii?Q?tWDsXaKoQOv/Ld5vqKRkr6MJsqrLjI6RxWTGf22v0RtqQS5l9VDwUuUlI/fp?=
 =?us-ascii?Q?pBUSiRcg+cZHYT2qswevMpynu3fxSGyVf3q4ACKT02WCJDYyTITzb+9MTax7?=
 =?us-ascii?Q?k0Lqy2kXIXAAJpVtfd9bzoEEl6lxF+Jdn2kSzTAs8yAPLlujoQvDN7xNlZZ/?=
 =?us-ascii?Q?NJita9vbWIfPiC8ac9mDM2h50ndPzXRt6lW2G98+sdZKYvamw24lTDGiCyFb?=
 =?us-ascii?Q?+tUTtl9TDxt8XV3jCSOJkMOGshkGq/mJ0W/1t/pesN1fs6bGrJGBFC81DWMq?=
 =?us-ascii?Q?PbV562kP9jxTVlgPdEB9zBV4snzVgd47NuCihOdfQbKMMOqMCKl7nCDqVDVb?=
 =?us-ascii?Q?Zs0DroL+FYQwYV8ce6PMvHCwgrnMjUKX/zEFJ+7BdgJ8i2EBNox1WapxV4BJ?=
 =?us-ascii?Q?ZRRtUewlXccp3e7jfn1vDDDXDho2u38KaHe1zGnMgFWzLDTMX2geisSqTj8s?=
 =?us-ascii?Q?ojtTDY9+T3D4BxJf1kW3u7wzvgEzrFDEHri2jkAswnCXivlcYRC8UT2pTAT3?=
 =?us-ascii?Q?/i3mtS+WxjyC06/cQAjl4SUOG+VKQ8ApD0VjydEfPVDYKdPYy47vV7FNgELr?=
 =?us-ascii?Q?WTNw4O6QcQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b4afc98-a8d0-423f-9df3-08df5cb4ace3
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:11:57.8124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MzDo4W3yqT1Th6gdzRVVi9WisBJR6BNkEoc8kv1aRMX9//4+Vc6dK6cAe7CsHUHu1WpqHSDTOWERVg5AwnX5MA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR03MB8214
X-purgate-ID: tlsNG-4011c0/1797563523-518C5CFC-8687F2E2/0/0
X-purgate-type: clean
X-purgate-size: 3002
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

After __cpu_disable() returns, stopmachine_action() re-enables
interrupts, and the CPU goes back to idle_loop() before play_dead()
disables them again.  If the stale vector belongs to a guest IRQ with
ACKTYPE_EOI (level-triggered IO-APIC or non-maskable MSI), it gets
serviced in that window.  Interrupts that arrive after fixup_irqs()
has checked the IRR are serviced there too.  do_IRQ_guest() then
re-adds the CPU to action->cpu_eoi_map and pushes an entry onto its
pending EOI stack, after fixup_eoi() has already cleaned both.  The
CPU then dies with the EOI still outstanding.

When the guest later EOIs the PIRQ, desc_guest_eoi() sends an IPI to
the offline CPU, which triggers:

  Assertion 'cpumask_subset(selected, &cpu_online_map)' failed at common/smp.c:54
  on_selected_cpus+0x9c/0xd4
  desc_guest_eoi+0x162/0x167
  pirq_guest_eoi+0x29/0x35
  do_physdev_op+0x63e/0x144b

On release builds the IPI targets a dead CPU instead, the LAPIC EOI is
never issued, and the line stays stuck with Remote IRR set in the
IO-APIC.

Fix this by setting the local APIC TPR to its maximum in
__cpu_disable() before evacuating IRQ and EOI state, with interrupts
still disabled.  The LAPIC still latches incoming vectors into the
IRR, so the IRR checks in fixup_irqs() keep working.  The CPU just
can't service any maskable vector from that point until it reaches
play_dead().  NMIs and #MC are unaffected.  The TPR is reset when the
CPU is brought back online (INIT and setup_local_APIC()).

Fixes: e2bb28d62158 ("x86/irq: forward pending interrupts to new destination in fixup_irqs()")
Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/smpboot.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/xen/arch/x86/smpboot.c b/xen/arch/x86/smpboot.c
index cc542ca233d2..4898ea4da31a 100644
--- a/xen/arch/x86/smpboot.c
+++ b/xen/arch/x86/smpboot.c
@@ -1353,6 +1353,22 @@ void __cpu_disable(void)
 
     remove_siblinginfo(cpu);
 
+    /*
+     * Raise the TPR to block delivery of all maskable vectors on this CPU.
+     *
+     * Once stop_machine_run() exits, stopmachine_action() re-enables
+     * interrupts and the CPU returns to idle_loop() before play_dead()
+     * disables them again.  Without this, a vector still latched in IRR
+     * (fixup_irqs() only reads IRR when forwarding) or arriving late could be
+     * serviced on this now-offline CPU, and do_IRQ_guest() would re-add it to
+     * an ACKTYPE_EOI action's cpu_eoi_map after fixup_eoi() has cleared it.
+     * A later desc_guest_eoi() would then target an offline CPU.
+     *
+     * The TPR is reset when the CPU is brought back online (INIT and
+     * setup_local_APIC()).
+     */
+    apic_write(APIC_TASKPRI, APIC_TPRI_MASK);
+
     /* It's now safe to remove this processor from the online map */
     cpumask_clear_cpu(cpu, &cpu_online_map);
     fixup_irqs();
-- 
2.34.1


