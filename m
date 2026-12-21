Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50215606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=iyQkDsV3
Received: from list by lists.xenproject.org with outflank-mailman.1543850.1719156 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSk-00006M-DR; Mon, 21 Dec 2026 11:21:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543850.1719156; Mon, 21 Dec 2026 11:21:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSk-00006A-A9; Mon, 21 Dec 2026 11:21:54 +0000
Received: by outflank-mailman (input) for mailman id 1543850;
 Mon, 21 Dec 2026 11:21:53 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSj-00004q-5T
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSi-001PoG-IP
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:52 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc2-8faa-0a2a0a5109dd-0a2a4501df86-46
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:52 +0100
Received: from [40.107.74.125]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bcd-5bcc-0a2a45010019-286b4a7d7bbc-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:52 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:45 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:37 +0000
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
 b=ZFxZn9wwGUKoRn2bg8xwdJcI+E+HMBV32aZNI2e96CdtpS4f6z1vOx/vtuQcetnsSvTXrDKifNJAUllGi1+Qw/8cpM2aw7Hr1rNgp/1kOZlMkslAejCmPOZ4bGhL5LcgBtVmddqd4DKO1o2RhjISBvN6B7+hZYMpghCinhHwI8+F+SmPQ5WrEbcv/ht15WAjvO+GX0t2R7fV7FTox40sK3xDy+LOpyoBwsmsSeNUcb8pH3M/JUXgGWGPu2h+drSlmG6vl9aBBj0WE3IY5NG/3qv/+WwkE45Zgbb3/dd6PZwomHpTvRRo+gI1oImCoGwg0XliF8ZukkZQ69Ky4O+qiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bBEDcs8Pl7jBtQ43ijJ/voCo53jWjcMk/0obPN0au/Y=;
 b=gVYlJMdQXDts0cVUmBpWZ1oJ63y//M9b57vBPxq6s5RggwiWkai9ttk/kc4vUOgGUKWX8RAy93YASNeAPYOLQJVAysGF1aPgA+Sc3D4/gIblZnB7Ne0W7zdW5qI0gBIaGveApgOtGfJCGh653t2uFL+3c0xUtRxq9/YicX0B9LJyvQW/soFXuKNBcNLlZofyalvqrmIZzPAvBtFM7ei7qAAlvyNSBaKsy7zjbvItXa74yIFpMYoNoyzVKEIzY9vSUTtDXQ7p4WrzisNNiHWT0vAOT3ZA5o5JMYix/6bBbvbbsUdYnu3t77ZMxE5Jjm5SRbsy74UXNZ+ZZ6D/+rUN2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bBEDcs8Pl7jBtQ43ijJ/voCo53jWjcMk/0obPN0au/Y=;
 b=iyQkDsV3idO0OqW04oNMVDzj3XUT42MkHsyCq5T5Pf6kIlWX446uJTB9Iv2UJab27YvsqQ8jH3JBxbUq9nVd76oWnga0hRxCWvqbby1id63icQgzU+UMfSdEJk3DPOy9aKzKUNtjRD4W/yY38Lbf6qoMCL1HyKp+sasqdLd1kng=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Julien Grall <julien@xen.org>,
	Bertrand Marquis <bertrand.marquis@arm.com>,
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v4 03/30] xen/arm: Map populated CPUs to their respective NUMA nodes
Date: Mon, 21 Dec 2026 20:20:39 +0900
Message-ID: <20261221112107.338468-4-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0123.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 310f1146-afe0-4073-bee0-08df5f5493f4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|10070799003|1800799024|10067099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|261026140227099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	v/PM2H5ztUEywWXX0Yu34zg26T+e0D+yrqBCQQQPHFibX0tAArUzc559R1c3T4dC1NuSsEpYXxZnYjcMYqfcPqabFn2CrL0h9ECNLUiC4A3IQVcNwHFIwcoGzIbCJgC53mAsSUFwOqtVJW+XZfnjVs2bur7nUUBcrzx0CW8AFoH7G20MXze8FztBLUiZeDjtspNuJMfpfpYK1sB0pwWf7sJ2/vnSw9eXeKOQmx3iE6n6N5WaTZFoutxbny/jVa1yW3sz6bOvF3AsuFmSAYsfM1nvq7hkDAdu4H5hi6UOlRSy97fjzbKbNTimaPFnZBA53nNAd10cUut2cXc9ZemYIwTcCUYZLVyG4bwD7myXtnofe925GiLXmWgFiD17MpEA94YMPgxj4PXq89/NIv4uX+by4lEB3e8gZBa0DVWZIv4MPDGViSbHXAmDZQCn4EVITMg4U6RL/AqvorkQc943amcC4TFYRG/j/Fmq+viinyhhN0DfObLe3vir4day2coSGBWzrnp01JdJdKpXmkz1WsglOorIK/WXQW4RtZBY+l2QEycGTd8L6KBlgr+dDd6/tRIQhSSoJBLWlfbUo3gs2LJRQ+NgnK/F8goUwUIXm47yzeIHPLDzYDVNVEUKGlWdxWr+RD/ooPnKU0DK+u1JEtnbyAXp8aMXi6l1NksGaGg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZrbAn/jXwwcfP9aQQ+g1pPd1xM5IGylYystt/XOHpecQ+7iFo4JO9ppAp3Iu?=
 =?us-ascii?Q?3v3S+8BOYs54ZATxFWNeKtJpyoo6WVA+VV8ml+ZUrlyABEhacbjO+pOVQpxF?=
 =?us-ascii?Q?ikIX+WOxSFH8xlAuy3SWVBxUQz4l1KA9PA5q5yKkKkHulTBS3PAVVt36xiY8?=
 =?us-ascii?Q?qqBx6RdOqFkGXpjwytPR+29kleeOwPsTjhwj3W9krteTFbz/6mJFHJH6Ffup?=
 =?us-ascii?Q?uVdWoPoLqAqkWW/wXjXgUZCxDjuBqP44E9mu/4bCHMhmhdyTVmBa120DBP3I?=
 =?us-ascii?Q?kbwMgLrR5NRXRVa7xWcO62W1Dkb2u6BveD1Gj6ij1Q447vnTh5rSvSzx4PnA?=
 =?us-ascii?Q?J2UoihVaB7NKByYwbM90FgJaZbTrMtsU0hR6xWo3Ua566h2m5oMS1Jh/w8+X?=
 =?us-ascii?Q?8depuLGYfYWE4TsuEXYeSb0TPm4zzEo1nNxc4ugSka2l3eIP4Gg/hYyJnEss?=
 =?us-ascii?Q?gdr5yi92bBgpOCtCLH6GgPFXAzH+a0xDh4UieHbrl8Yjo3FHWTSNF4xXHWo6?=
 =?us-ascii?Q?8BZOvZP+E78407+KMhrXv8pgMiu/geT8nXe1hkOkmXjQ5qIPqFvtBpAc8dX/?=
 =?us-ascii?Q?KSTspJJ0X/Fgmz5a4I9EzjeDKWStE55yyAEy5/eBJzFG+le4RWH685htf04K?=
 =?us-ascii?Q?7zuAxHLSvwwNYnByXn8WIppW99dIom3hODHjYPEA75CWiyhB1naptKf+ohKt?=
 =?us-ascii?Q?V7b8uviL+xsaxceE66Dl4vUfwk1l9jxlawYikI75dZyNhfjNgN+dR/WaF4CO?=
 =?us-ascii?Q?K1MXYN5kDAHTnGfcJILbRXdCMrM+kFIhVJKc5OpJsKfOHOdXLf5gy9Fj9OpY?=
 =?us-ascii?Q?4ljQYM9r4akpBjezsi+HqGN2ionDywnoaJnFXqQxCNOjJ40RZiGH1gJfoF0O?=
 =?us-ascii?Q?+QEL5EZzGQwhwdGcTDIdNGlyJViRyvZy+DB5yqDK9u1iMgjp7TwPR+GaK+IA?=
 =?us-ascii?Q?D+0qwRhJtqih2w6I/HHUTDKSvXs3bbtj4O8PY8mXnduNC8ji5v2MZOCee1bi?=
 =?us-ascii?Q?HwrBP53kzxZ54qr8zlh7mrT4ud+0aR9Y+C1TLKngCRhnVvGPgQe6nXDs2arF?=
 =?us-ascii?Q?mDPtFuuaSGVclvOVCdoJNCKEmrhtwafX3UZO/8xTpZ2QjW+HDvKbO9XaeBK1?=
 =?us-ascii?Q?4jgUOpudeHhkuS0+ZbWETqvSM/lOLml4SFwSRTnb+WtSAdzlKDbj40ktKskI?=
 =?us-ascii?Q?UUSJU24lYAwuelXKYudYfyUMi1vfHK0VENRUvW1J3H8RQcDsJexI9HSZFp3b?=
 =?us-ascii?Q?KUOS+n94a2IselgTeZH0UMcNVLA4Ao8ogimfKb80Icyoftjn9tNNqNtAVwR7?=
 =?us-ascii?Q?r8E8Etm5Op8TSgH2a8+1P7ivB1D8/gEJUd3B+qFTA3JNNY7nA42wOn9rLjT5?=
 =?us-ascii?Q?SOC/d+BStCi0TLa+QLTYIlAwFukmTcxWqDC/xqhdpMhxLbnxp5S34rjloxPA?=
 =?us-ascii?Q?Il0WBzAdlKbQplE/1lDM6PRZHbWCbnYe0HmE2BqfpjbS8iguc+WnSDCZJEb9?=
 =?us-ascii?Q?/MERZYVBmcJwYIAIF7pS4NMxKUKKjz1EMBwIPyejp2WIGtglkEBKKmakInrr?=
 =?us-ascii?Q?vvJWnkUGH9wvOby1BqV4iWcSRDByLS5aek2HWa1HNqBWwnWIUuVj5qChGE4g?=
 =?us-ascii?Q?6LFCrvVw7A++Bou9kqs8wDXA+5zR8y03ktqaMPBo6iuWEnT69BYPWq8AUON+?=
 =?us-ascii?Q?cScjeXF9Do6vfRx37Ep5kFk2dhTmyH561grPxp0yoFRPctuCEgM5ud8p/h7X?=
 =?us-ascii?Q?R1sB9ET5KLZWbOYnPayKen09WSD9+xkXAt4VJViueNToLEqrmEvrKwm/83PV?=
X-MS-Exchange-AntiSpam-MessageData-1: VnTyJc4k5uNCgA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 310f1146-afe0-4073-bee0-08df5f5493f4
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:37.4825
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8FBfNA4idGgCsqGEXQyDXmTrdFchwfDBwBke86UTi3gacGx9ujVtXNUJ7vCeBq45Z6tWOhVL7DcXuMJei0arEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-d62444/1797852112-BCEE25FD-A0DF0B8B/0/0
X-purgate-type: clean
X-purgate-size: 3374
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Map the populated CPUs to their respective NUMA nodes. The NUMA
node ID for each CPU is retrieved from the Device Tree.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Allow the boot CPU to belong to a NUMA node other than node 0.
- Validate `numa-node-id` values for memory and CPU nodes.

 xen/arch/arm/smpboot.c | 40 ++++++++++++++++++++++++++++++++++++++++
 xen/include/xen/numa.h |  3 +++
 2 files changed, 43 insertions(+)

diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 9db1021ea6..1ae1dde3b8 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -151,6 +151,8 @@ void __init smp_prepare_boot_cpu(void)
     cpumask_set_cpu(0, &cpu_online_map);
     cpumask_set_cpu(0, &cpu_possible_map);
     cpu_logical_map(0) = READ_SYSREG(MPIDR_EL1) & MPIDR_HWID_MASK;
+    numa_set_node(0, 0);
+    numa_add_cpu(0);
 }
 
 /* Parse the device tree and build the logical map array containing
@@ -170,6 +172,9 @@ static void __init dt_smp_init_cpus(void)
     };
     bool bootcpu_valid = false;
     int rc;
+#ifdef CONFIG_DEVICE_TREE_NUMA
+    static nodeid_t __initdata cpu_to_numa[NR_CPUS];
+#endif /* CONFIG_DEVICE_TREE_NUMA */
 
     mpidr = system_cpuinfo.mpidr.bits & MPIDR_HWID_MASK;
 
@@ -289,8 +294,39 @@ static void __init dt_smp_init_cpus(void)
          * even if arch_cpu_init() fails (e.g. due to a missing enable-method).
          */
         if ( (rc >= 0) || (i == 0) )
+        {
             /* Pass the info to dt_init_cpu_topology() */
             map_cpu_to_dt_node(i, cpu);
+
+#ifdef CONFIG_DEVICE_TREE_NUMA
+            {
+                unsigned int nid;
+
+                if ( numa_disabled() ||
+                     !dt_property_read_u32(cpu, "numa-node-id", &nid) )
+                    nid = 0; /* default node */
+
+                if ( nid >= MAX_NUMNODES )
+                {
+                    printk(XENLOG_WARNING
+                           "Numa node id %u exceeds maximum value\n", nid);
+                    nid = 0;
+                }
+
+                if ( (i == 0) && (nid != 0) )
+                {
+                    printk(XENLOG_WARNING
+                           "The boot cpu belongs to Numa node %u\n", nid);
+
+                    clear_node_cpumask(0);
+                    numa_set_node(0, nid);
+                    numa_add_cpu(0);
+                }
+
+                cpu_to_numa[i] = nid;
+            }
+#endif /* CONFIG_DEVICE_TREE_NUMA */
+        }
     }
 
     if ( !bootcpu_valid )
@@ -305,6 +341,10 @@ static void __init dt_smp_init_cpus(void)
     {
         cpumask_set_cpu(i, &cpu_possible_map);
         cpu_logical_map(i) = tmp_map[i];
+#ifdef CONFIG_DEVICE_TREE_NUMA
+        numa_set_node(i, cpu_to_numa[i]);
+        numa_add_cpu(i);
+#endif /* CONFIG_DEVICE_TREE_NUMA */
     }
 }
 
diff --git a/xen/include/xen/numa.h b/xen/include/xen/numa.h
index f58f9f9326..0c24b65bb9 100644
--- a/xen/include/xen/numa.h
+++ b/xen/include/xen/numa.h
@@ -158,6 +158,9 @@ static inline nodeid_t mfn_to_nid(mfn_t mfn)
     return 0;
 }
 
+#define numa_set_node(cpu, node)
+#define numa_add_cpu(cpu)
+
 static inline void numa_initmem_init(unsigned long start_pfn,
                                      unsigned long end_pfn) {}
 
-- 
2.43.0


