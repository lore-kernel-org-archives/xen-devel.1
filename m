Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2853606A31F
	for <xen-devel@archiver.kernel.org>; Sun,  6 Dec 2026 21:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=dHwolI4J
Received: from list by lists.xenproject.org with outflank-mailman.1516915.1705810 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaJU7-00025T-7S; Sun, 06 Dec 2026 21:09:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1516915.1705810; Sun, 06 Dec 2026 21:09:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xaJU7-000255-3h; Sun, 06 Dec 2026 21:09:27 +0000
Received: by outflank-mailman (input) for mailman id 1516915;
 Sun, 06 Dec 2026 21:09:25 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xaJU5-0001qZ-Qq
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 21:09:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xaJU5-005hnk-7t
 for xen-devel@lists.xenproject.org; Sun, 06 Dec 2026 22:09:25 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15cef8-bab6-0a2a0a5309dd-0a2a450795be-18
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 22:09:25 +0100
Received: from [52.101.125.129]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b15cefd-b4ea-0a2a45070019-34657d8196ff-6
 for <xen-devel@lists.xenproject.org>; Sun, 06 Dec 2026 22:09:24 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYXP286MB5622.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:2a2::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 21:09:21 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 21:09:21 +0000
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
 b=Pdr+py4wvDI50FmHlpv2F22tSUfecZ35Xxjvxe8IE6aVp6jpWYwt/pwAGhI9BXbPpxJ02dFc3p3D9nS4N80nbpaVIJW4sDZSt7jd1yOrRQ/38uKHOe8jSIDTAdqVUjE8zq8f+poCTH4KOLUyWMHabnElic0q3WlhyR5SQVZ3bHtIjOuMBIXedKC4XWC88OAx0msxMiZrc7OxlNw+yBlQB7ha4mcyRXOyuSG8DJ7AL0itsqMQJ+r3x6IXNJyLpD2oyiQZb0M8PQ1Q6lqG38w6tRzEkj3D82RIXCBvt0MuIBQusnq8s5C6Uuw1u9OmB/rCTAUbAvjCrp3PKREi9Gyh7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=SL/zmZsIj9XoL7cRJZpd64IbMgnWNYVyNs9U0jpSF3JePHZ+8t/b9v/9b6IinzEQNT4yfLRf2XrJ57hrz2FXx1TZJAAxCU6DIIibOyH8VkRcCQlaClDscJZgYK6NQ3C2FK05Kkyi1Z7nX/C3BmYy7bDdFWjrqKX9ithn25/vNsBq75/oC86sv7JknP3N/5XZv+G7IaPV+WuDvvEdO38I1t8W83r2F/7dtCOV2QnyT5lbF8DyZTuW3phKI41G5sL253QhCvbeegJEQfY+SQlwugttHcP2p3B54EsYfAK+Sh5IgtszRDTuteKTMiRxRRpq2keVyuNL5wZZBNfSjdJJ/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4nykLJsCuzOVOum0DhlQSkCjGC6EAL3ZVLStPuYF1Bc=;
 b=dHwolI4JNI92L4v2pLhoVvKYRH81ch2eem52/nEncviznpQGg+yQCEC6FkDE3sWf8aJomfGv+vjEeiRewCqmfAtvNq48VvKgH95NTDdgK5t8nCmAyOAoTF6T2ij3JwbAKwBn36hHVa+402tRaeB50FpaJE7d8OWW+P2axnDdIbA=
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
Subject: [PATCH v15 3/4] xen/sched: Make cpu_nr_siblings() architecture-specific
Date: Mon,  7 Dec 2026 06:09:01 +0900
Message-ID: <20261206210902.275491-4-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206210902.275491-1-taka@valinux.co.jp>
References: <20261206210902.275491-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0068.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:31a::8) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYXP286MB5622:EE_
X-MS-Office365-Filtering-Correlation-Id: 8305e46a-8477-4728-d530-08df53dd32d0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|10070799003|376014|7416014|23010399003|366016|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	986bY8b2F68FcqhvpIyPgsZULeVmDzUmFYCykE0xmcAUNNaCz8ivMPPyymghCuygnLvAEWz5sTY/keGqPG3ggisuInIq+oPpQokWnjlQcqwVUvcT8niHRMqkOqYE2I4ucAiX5xmGEp0+wlfIXIv9eqs2oS1Snr4qM+ulaGseIOV+wi5ANvz57dge4jZXHtsNZ8IWC0bT8jeUb8Sji+WKyJ21c5bQAA9JjO2BFot54DNBnErw9G1Not4xzeI1/DsepnGDKYLYok+38Yf574OTzvhUPNusybojf5KTbqGdr55S8y/PblSP3Q4jaKFBAxA3wMfaT/HuQSxhAxQ4cJxo9Z860Bi6Iz803ukTbH4gj6xRCaDwHCYjzfjgueypffC0PVbrHAW+7RS/aB1oUKL8hr4CJNNEvgjx2NuxOKYlpvN5HRRZI9R0F5vbnGgNJ/19KibTL7sn4BYL2DzzT2lq4JJ7rQJXUIcRT3iNPDpWiA5k7/l7cReCZMpIWN8yfX7rtaqmOsSgGzUwctcGPYknkO6VZ2k8J/zSqmo0azUuVlWpkF/V8jzgJtuxpUMcMr6gfEMu64/Lp/DjaGu1FrvtNtNhguw6hWoh7Kdas4C1PNKPZMSDIb0ajX+TKOF8bdWotihRFpvDF7B3qWGGpyCq2Kq5eb8qyUCAQPdQNaZAv48=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(10070799003)(376014)(7416014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?6CeH1z7L3JkEpaW2EY0jQXK9sy/djd7sgy1/QiRWvry2D997IQ+SCL3iWhHq?=
 =?us-ascii?Q?FsAlwjOKi5FElx5vmnhnSJj93yGA77+dzyKinVVQYzjvwuUMYrY3zjnzCAWN?=
 =?us-ascii?Q?ybSkW5QfFxjRFrO5vnOndS0fx/cIfG0Fz9Fk06Ohq8/n0rYexR+FlIktchro?=
 =?us-ascii?Q?MEdorzbWu0r/BL72Ozjm2s6+rCpAIIKkuzWbQYdN4XHj3VoZEb6AhMn5f0iV?=
 =?us-ascii?Q?fi++rd6eco5Nj0NAvfErfp4UzV3PMwqaZJkTzfBcRWGcDYvaM3E1W9ci8bSC?=
 =?us-ascii?Q?K412yE5Fy7O8FBOQrGPeAyTjTUzlwS7/u9A3ULga2W+NB2AGPYeYeFtGLOhi?=
 =?us-ascii?Q?tN8z3hq83fjW4vSAPb+bC6aDaomtIefDbOAHVaNF1p6GY3ix9lm/Ure+KV1r?=
 =?us-ascii?Q?ybeiBmfOO4OeS6t6iiynZ6lPtqzqyJ9XBAeHMm0TAicZU5NSdi/SAd714x0j?=
 =?us-ascii?Q?cPDNSZa6OPvqTsuO27ayMZqA4kS9ULcRk4vsrYHrCm6S4e+uBpp6FdCEsbfE?=
 =?us-ascii?Q?fshkAuCdh19/vBYz0ELa/7wb0NNo2WH2iAnaJFdBFYhPh/5bndIKQkhO7wGp?=
 =?us-ascii?Q?wJaDFTe3AL4//SgnckzURu6n1k7M8zeVT5OOXOTRKwXns8eQVwRAIQiGaqfW?=
 =?us-ascii?Q?MhqYfUj556tww/XkPz+i04+OY886BqRNsVa9X9LNUMFfTpQBIISyi2Va7uRg?=
 =?us-ascii?Q?IsVv/A11w/UuEVlFXN4JShttOpyppj08AAHVfvlE9lBqdph9fUi9L44atisl?=
 =?us-ascii?Q?WMVhX8M7m8hp+zRVB2feYrRxPI2kOGEDLcND7QuDrEGRlxlO0Mr63rKEhyhT?=
 =?us-ascii?Q?tLMICOYnMsKaWW82k6yY4OO59Tc0Nw0vDTn+Umgin+IsjN7IcXfYc8cscUVZ?=
 =?us-ascii?Q?P3hvau/qial/b2NTXSvvEixBmF737dAmUeuZuCyfNgSm74wPPfUqIFE7/8Cv?=
 =?us-ascii?Q?niV2VRftuM+6CLKvZC7THhWHV9slUPVfF88gRbIQ+ktt8Wd0p7RpONE0N3eq?=
 =?us-ascii?Q?7iZr6nzd/QWmk5gnFHPTCkt521A0WVvL1TYagiZQPRrSYGVYMYZjuxN3r3xb?=
 =?us-ascii?Q?9PP7R/+M9UzMVE/9CsY6MXDuiq5SoaLFoj67Og90avigZA1nlQWHYRirVw4O?=
 =?us-ascii?Q?ENtArrA2yyaaw3NybVPzbnDtW1nvbCIgclmkncGyZv2EYpftyfzJvY5uJ6Pf?=
 =?us-ascii?Q?mQJoHs82iGqIfoLRkLl6v16gUOwmW7j880ZoNnA3Pv8hC7ZKuH7K3OajFwRl?=
 =?us-ascii?Q?SHsOnOCBKOduBKdanv+CeFAgux2IlXmnKqSntON85XrMsQEQwcWfYlpLXmtj?=
 =?us-ascii?Q?qRwCXgCBLVErNPm8o2k6wpCittGiCKM+EHo60nNcTrs0unbgS/40ILqBYNYW?=
 =?us-ascii?Q?ja2upOG7275wDSmYJds6/B5MY3zbyaXJn3fK/PYa+qwfOQXT7rm6mawEEd13?=
 =?us-ascii?Q?k+nKW33xu8XRQfXjYxwu179vpEgamVkpsSQDbFhRZ3Bz5OMKNlseIkaAY53N?=
 =?us-ascii?Q?maV9yx4+oJn/8BHgIStmiP5jGjuLZP/DIGpHpFR6MGO3TRISA+GBLlPEPXib?=
 =?us-ascii?Q?Por3UoKAjCrH0rvu1IBl3xtHdmL4THqWRkjLnaFnp9f88bS3vcwRQq3KgpS+?=
 =?us-ascii?Q?ZfdzUN5SUnvoi6MocBnisCQPJZ7E3RfRRFZ5zQIllxG233bw3WJQqphd7JlW?=
 =?us-ascii?Q?ynOy0WzFU8O3UxqjGYaexMtXZwJuAw8DCH2OhPR3q2N/+tT6/cEBMm7iBj2s?=
 =?us-ascii?Q?2J/E2NApIZp42Hh2VshsbSZy+Zr6sIKGw7Pe+FmTMoEHNaurSRXz0czVtoD5?=
X-MS-Exchange-AntiSpam-MessageData-1: aQUprXvcBiLrvQ==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 8305e46a-8477-4728-d530-08df53dd32d0
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 21:09:21.6266
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mFm8A/oxYOulnds2VJw7vMQ8Bf2cWdAsOVygj9xEYWhXdoQBJUF5wB6ZWzgVIGEsURlbeNmU3ofrt1lX5LNZHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYXP286MB5622
X-purgate-ID: tlsNG-ef75cf/1796591365-A4ECEAE4-1CBE2CB1/0/0
X-purgate-type: clean
X-purgate-size: 3435
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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


