Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109CF606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 06:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=WdJ3plNT
Received: from list by lists.xenproject.org with outflank-mailman.1507342.1700359 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLn-0001WO-0a; Mon, 30 Nov 2026 06:58:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507342.1700359; Mon, 30 Nov 2026 06:58:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvLm-0001WD-TU; Mon, 30 Nov 2026 06:58:58 +0000
Received: by outflank-mailman (input) for mailman id 1507342;
 Mon, 30 Nov 2026 06:58:57 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xXvLl-0001TB-Lu
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 06:58:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvLl-004Ibw-21
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:58:57 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1ea2-8faa-0a2a0a5109dd-0a2a450bb5a6-18
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:56 +0100
Received: from [52.101.228.88]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0d1eae-b7e8-0a2a450b0019-3465e458a9d2-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 07:58:56 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1730.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:187::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 06:58:53 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 06:58:53 +0000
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
 b=KwJpAfjxnoGeRKR94dEKJ9UoHFfRM+NS4n3q647vLkL4/ii9iXu0LgeDgpHY6LkKIpQrboUy01t72udn5Ng+gvap/VseE5isdNm//+BmPKzz+gxGnIV4hfavwhY5Q1PkJgCX+4YHbyDUeSd6kESFlfq1o1M+hh3gn+IXdlwJkQ/giMerNSL9TUf5cDe24D/AY4bOXnsKVyrwcflClwSVbjw8fV7y7PxT7jBQWOlZd+vbwMcFRHKcPYGDoTkQM0mF0aSMv0rGV6xPDfmxtn6JaR5+/KCkLLisd30jS9m94tcBA4/XrQmS7pJEySGlbNJOtuh6HqbpT6+r1WBBQIumiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=pbCK9Iww9Xq9OqXHh0TSU2v6d+2MAIrk3pZuiDWeKE3scimPOOx7MMP9hHJKhQXVieUoK0y3qNtxbcdT8/sauzL/nuoV6OYtCYyDRSSyNTKIQsFvHFebktVuGXh95t6DJbNjXhsiTYJGBEeX/rxSiFRyWETw4bJiieEUd0OdNbu0oX4cQ37+VKyLqbVP5PmbaTOkiggBzgcNh3+kIfxZRaFlaQA7xcxfN0dASEzHDmFTRx8KEe8ZDUWgMt/Yu3SFXkVnzdbqx3rGFBCYl2IIpch2K37JS+MdRXD2dnU25ZUiwq1PW0etRsgOSD7PXIGKcYV3r1dEtKkjaBoTlQWiJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=WdJ3plNTkv5/7qiW5CUQ1as9Xn79HC8f/EpQX/3KZGVTrlnciY1nJEc1Km9IO01mJ1nR2LD2B2KMSTFu0mNK5MlD+0HX5CpK1Pl6oNto2+nEyxESenwiNHLlXSKWWRRxExDQyweta7CipdKX5HX07dFIInr6s7kCv2BopKlSqac=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>,
	Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Julien Grall <julien@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Dario Faggioli <dfaggioli@suse.com>,
	George Dunlap <gwd@xenproject.org>
Subject: [PATCH v13 3/5] xen/sched: Make cpu_nr_siblings() architecture-specific
Date: Mon, 30 Nov 2026 15:57:19 +0900
Message-ID: <20261130065721.95202-4-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130065721.95202-1-taka@valinux.co.jp>
References: <20261130065721.95202-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0350.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::16) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1730:EE_
X-MS-Office365-Filtering-Correlation-Id: a7ebb8d4-b21a-4602-0f40-08df4eaf64fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|10070799003|366016|23010399003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	MUlh+HEro081AGmZaFL+eLpCK/Z09CsfEjW4Cio1HEkheOnzNCGaUecdtz6Vj2auhahqVyrI+rDo+9+pzlm2ydpBfGyiQK8B13F7I/VXRZYz2RjjjCOV4if9mg6KLW00RlS85OvUt6hrOkGPDRGJgzH5r/8GENdafSajMJiL9/TRKGbI80gkFDYEh0PHjFhV9pfSU9A50rA9XsXngT1snJ+dGL7XxmUIYROrGyBykuXvHYtuS3K4rqiAMNIB4o7AC4xTdTP4wjpFb4TuJIVIp9VdMfJv6a3PDSpfp0/qe1RbDt0i2yiwrUyy/wmKyoPcrd56wNWNzIJgnb+q1UjFCHJzkWUOCw1Bjjv3iLe5OlRyufIdFVzZV1kMr2yRPAooVEowB+crXYp4nbxQaXPR3K62V9lawtnWfeuAZaYhMvp++xoEfp/6LJKDJ305cxYv14OZB4Iz+Ur6opglvmhpCCgdRB1auQG+kPgMJx5twNSTMi/hlx0QVZFTdJPWzGdvHuzmXYd8mrvZ5n+8Yg0SW8jhS0f4ncBGZK3dehsb98X/qIreXwzc5LCuY3be78j7PkAfnwxB1qQKb4z3zh6M183bUKDFpLkBbr02T25DQ8GN5cp49kv0yM7XZfQ99dU32BYdxz7aHCzJDgj6/ICAHsQo/C12L/PtPyWu0kYTlKk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(10070799003)(366016)(23010399003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qRu848m1SC6RTBM8QPFD16LflMAdlvAMUNvla/i0dikwU7sQ+fn3i4zMFCGz?=
 =?us-ascii?Q?gP0QHUDNEF+KOmfNzCQ9rS7YZJZ/pUmr4r6yK9jDqdjDJzBIJrer0UacAOIT?=
 =?us-ascii?Q?I9yQmlqRa6ojCkioyrzwjR6WD0aJkj0uAhj43u9pAw1FQmGlCl+JKD+zPw+t?=
 =?us-ascii?Q?g7pQvlXAE2ETAVAhP50zrAukbhAIpmsoaSFopN7uUj2Yrkouubt/5QM4Q3Cn?=
 =?us-ascii?Q?nZhsZXVa9QqtwfXbn2Eik1xukjgWH2wtL2qbXi1gUcLlY2hffZsbk8bIB3Pd?=
 =?us-ascii?Q?gNyGQ354H5lfh/ox5w50qtYrOJ7olFWD/NUMjfWQaHMAOfjQevqAkv8WKB2b?=
 =?us-ascii?Q?AyS2CUr5rVmnKmeW/JySdKv0LoL7MA0mnCyAmwyaMK4eB8JZLlm3P1Hnxrm9?=
 =?us-ascii?Q?9R/ISbVTmXXRtItWYi+t8S/pULGgfvApNuzfofdfyUh8qzOtA6jo421G7Q2T?=
 =?us-ascii?Q?XKVBfVQz7XNqejq+eHf93NfCGSg56JsL8IS6tUp0h+Fws6FYVc+W027nPkkX?=
 =?us-ascii?Q?7ipsED/NjlSQbeiBU3vqWNKa0LbOkCQB2zUeinJ6U026AHfA4lkRUsTxJL9k?=
 =?us-ascii?Q?ry57OM+6uy57mHISEYQEcPxE7AKmuiZxDuEKXBZf7fgLQpZhNbrWon9WBxCc?=
 =?us-ascii?Q?wjBqqZHolsP/vL/UH0jCmKvQnuAH6KW5JYij+9wiTzkpHClhTVBaaGKk+Apt?=
 =?us-ascii?Q?r2mvT9tqnJtdgyuO4kzfO723sTa8Gz8AK7yY/FbXA+F7lRv9ceXLQSxWjfyP?=
 =?us-ascii?Q?FRhDm/EUJydVndslMV3E59Wtu3nEOhHLfG8X71HxFKuk+JsesFAgjtZVttK6?=
 =?us-ascii?Q?zTnxb2Tkg81Sd+XtOo1ZD/oybRy12rkot3uxfUcLhH3BXX10KukG+CVUJeCC?=
 =?us-ascii?Q?SFPIk6DHJuVps5AUbT0HC9pGcxQ5xkluiR/T7FV9jvLJXcL2lHM0OPuKSh7r?=
 =?us-ascii?Q?TDKJMFk22T6pHvI0EyTBCNgOw/YQ8rxPCY9M0+FRdaXT1ThKKYHFO99qP8Iv?=
 =?us-ascii?Q?70xVoCwYrbbwTgbrU2SqffdFGlm1KjGSo8MB+8i2J8xgmrFL1Aaguqj9/467?=
 =?us-ascii?Q?uT50Cm0VrNlW73YmcYQbs5cretBa2Po6aZZnIpfFC6ff6UsQf6BfvhPvyzhy?=
 =?us-ascii?Q?BzRz5QrygdhjL7/fwBGoV3xl09I3NXTlx1iZJQlN7mCQZkfty34bHyOcIelK?=
 =?us-ascii?Q?Cyg0w3+iXwCPhjGgNsgGDIwa2k030yULSGi2mwkUVXbwrSiBGsFVi5ijMJCV?=
 =?us-ascii?Q?xznrBKuqk5rnRDoX+W396MGLtETo0W/ynSFX+ZG4VNVfB80P5rMAWVCa85Vv?=
 =?us-ascii?Q?cor3EYVm5blbBzqa/5PCdyyh1tvlcj88tHjPrmjJ9I8PsP5sIf1SR7BxCF3F?=
 =?us-ascii?Q?I3gEWE5rzdrsLbC5wd7vott2HubcmgEBM87+P+KGASULpAeULlNy2vF17foF?=
 =?us-ascii?Q?Nq5IQ4l9PT2PeOKopMAE+3nCUIxOXd8hzjHRgJ5cHn3OKbKjI1E6aE8Y4RwD?=
 =?us-ascii?Q?MYtUIzD7vGXjpMFdRxI1nIf/rVBHL+zFic2tKhDWUTc6iPvVRTezm+RjvsQ5?=
 =?us-ascii?Q?CCRQdEtuWtuirqtXoMPGukh5pIbj32wsus7yP1L3NwdqBk5vgX6ve71oLgrl?=
 =?us-ascii?Q?mW1rOkdadorIubK7pS5bg5DP1sd4GYH4b3D6REWYwmVtI/GXar3uNlB7JqLG?=
 =?us-ascii?Q?bi3rh3njmFFMNc8M+JbT/TIKwEk943+DYw0QpFYhMx9Oq/TFEn6BEU9Ftaor?=
 =?us-ascii?Q?UarJG6V+EVVKvaYK7VfuDlfzhNPNCUK4Mmv6LKKMUkwVKqacPbo/?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a7ebb8d4-b21a-4602-0f40-08df4eaf64fb
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 06:58:53.2167
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: geFdL1CbX6n3BhW4m5RoUSHFlZaaQydU8EytX7qk9yHSxyInkFS+4bgT8/2JXUo6MVspSaZUbPyFO3XByjOHtQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1730
X-purgate-ID: tlsNG-42698a/1796021936-A8CCF9EA-DCE288A4/0/0
X-purgate-type: clean
X-purgate-size: 3435
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make cpu_nr_siblings() an architecture-specific function.
This patch provides the implementation for x86 and a common
version for Device Tree-based architectures.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
Reviewed-by: Juergen Gross <jgross@suse.com> # scheduler part
---
 xen/arch/x86/include/asm/processor.h |  1 +
 xen/common/sched/credit2.c           | 25 +++----------------------
 xen/include/xen/cpu-topology.h       |  5 +++++
 3 files changed, 9 insertions(+), 22 deletions(-)

diff --git a/xen/arch/x86/include/asm/processor.h b/xen/arch/x86/include/asm/processor.h
index 4b17e13a97..049b917c49 100644
--- a/xen/arch/x86/include/asm/processor.h
+++ b/xen/arch/x86/include/asm/processor.h
@@ -106,6 +106,7 @@ extern void intel_init_arat(void);
 
 #define cpu_to_core(_cpu)   (cpu_data[_cpu].cpu_core_id)
 #define cpu_to_socket(_cpu) (cpu_data[_cpu].phys_proc_id)
+#define cpu_nr_siblings(_cpu) (cpu_data[_cpu].x86_num_siblings)
 
 unsigned int apicid_to_socket(unsigned int apicid);
 
diff --git a/xen/common/sched/credit2.c b/xen/common/sched/credit2.c
index be20ca316b..0ccd469e0c 100644
--- a/xen/common/sched/credit2.c
+++ b/xen/common/sched/credit2.c
@@ -29,25 +29,6 @@
 /* #define d2printk printk */
 #define d2printk(x...)
 
-/*
- * TODO: Abstract this properly, and figure out what Credit2 wants to do with
- *       the fact that x86_num_siblings doesn't even have the same meaning
- *       between x86 vendors.
- */
-static unsigned int cpu_nr_siblings(unsigned int cpu)
-{
-#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
-    if ( cpu_topology )
-        return cpu_topology[cpu].num_siblings;
-#endif
-
-#ifdef CONFIG_X86
-    return cpu_data[cpu].x86_num_siblings;
-#else
-    return 1;
-#endif
-}
-
 /*
  * Credit2 tracing events ("only" 512 available!). Check
  * include/public/trace.h for more details.
@@ -885,9 +866,9 @@ cpu_runqueue_match(const struct csched2_runqueue_data *rqd, unsigned int cpu)
 
 /*
  * Additional checks, to avoid separating siblings in different runqueues.
- * This deals with both Intel's HTs and AMD's CUs. An arch that does not have
- * any similar concept will just have cpu_nr_siblings() always return 1, and
- * setup the cpu_sibling_mask-s acordingly (as currently does ARM), and things
+ * This deals with Intel's HTs, AMD's CUs and ARM's SMT. An arch that
+ * does not have similar concept will just have cpu_nr_siblings() always
+ * return 1, and setup the cpu_sibling_mask-s accordingly, and things
  * will just work as well.
  */
 static bool
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
index e70d14b581..5beb52c6c2 100644
--- a/xen/include/xen/cpu-topology.h
+++ b/xen/include/xen/cpu-topology.h
@@ -27,6 +27,7 @@ void init_cpu_topology(void);
 
 #define cpu_to_core(cpu) (cpu_topology ? cpu_topology[cpu].phys_core_id : 0)
 #define cpu_to_socket(cpu) (cpu_topology ? cpu_topology[cpu].phys_socket_id : 0)
+#define cpu_nr_siblings(cpu) (cpu_topology ? cpu_topology[cpu].num_siblings : 1)
 
 #else /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
@@ -40,6 +41,10 @@ static inline void init_cpu_topology(void) {}
 #define cpu_to_socket(cpu) (0)
 #endif
 
+#ifndef cpu_nr_siblings
+#define cpu_nr_siblings(cpu) (1)
+#endif
+
 #endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
 
 #endif /* XEN_CPU_TOPOLOGY_H */
-- 
2.43.0


