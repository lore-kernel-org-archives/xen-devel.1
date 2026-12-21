Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09360606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=bee1MFPr
Received: from list by lists.xenproject.org with outflank-mailman.1543865.1719241 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSv-0002Gr-29; Mon, 21 Dec 2026 11:22:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543865.1719241; Mon, 21 Dec 2026 11:22:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSu-0002CO-K2; Mon, 21 Dec 2026 11:22:04 +0000
Received: by outflank-mailman (input) for mailman id 1543865;
 Mon, 21 Dec 2026 11:22:02 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSr-0001WH-Fg
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSq-0057vu-Rm
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:00 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-44
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:00 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-10
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:00 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:58 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:58 +0000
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
 b=PyjoaVx88/95KVruARSQ/68plw/mbhfoJ2jtmwt16QKUZ42j/OQY+YvMEwXJ49YrXYK6WnqecUJ+YaWp8QKGYWz0t99Xp32n+mj8i+S2yFnOHd5x1KUwtSf89hI2kkKtGOijIXl7NoN4pBZWWYwBz3PhkMYtBxvJMnUPbiMzoQeudyD+hiskTyJdgqATFA7F/IFnmJUIUjIuJ+YVzPfEv69+SQKRREFFVECRoS++gZcWqouMvKGXBAa6gxh07XtqmuS7+zRw4X8eM/TapCuUNeJNW1XajdBPbJ6WnVoq0Gd9qtMwqGzMO7aQDLZOJrLFrII5V8f0M4HMIurEjMRDGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WR2KZRl7XDJsUL33s+0mJcia89DNHtH9xg3WMrvY7bQ=;
 b=agkpfLvVk4OtAQv/nPFIpaAreL6/81XXFGl9xOD2OAugWUJOu2/3KeO8dxyIm4NKoD3cmAOT3laEmi3yNfMwEME9FPEuh6zTa2RksfS7HBnFl6S7F0RLgSZkVyB8B4mWWlUumhVkYlt0L9g3UL02LD2TM3F+2LJ7+8kZs1HPGOecfmxxLw5nDhTgHM1ONi8JJjMV7V3b4iH9d8YwFDrQLdWSd8RtUgn1zTxutuiCrGi2AeT23UwqKXwcoYUpoP6/BYpKDaiyf60g4ZgDpuzF941Yo/pZavUSP6DGTd9c9x9aWVzbQztYa2XMTrCYsP9H30d24yk//PMo1uIKh3ST+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WR2KZRl7XDJsUL33s+0mJcia89DNHtH9xg3WMrvY7bQ=;
 b=bee1MFPr+twgFpEH65UkbKN9AlWFPzIg+KtfoDNAr1rB9peBTIfst4dQcEVpLMxpi4kTHPcg2/Wne4JE6ft6/qZyE9cmeiRdo0c6iw5DGhgCHgrSlqvMVIQw2qjMBLvTnb6EexLYW9jLGXRGmPmdaR4IbG+PAmvNM+rT/DFdbGU=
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
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Subject: [PATCH v4 14/30] xen/arm: Introduce dom0_nodes boot command option
Date: Mon, 21 Dec 2026 20:20:50 +0900
Message-ID: <20261221112107.338468-15-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0048.jpnprd01.prod.outlook.com
 (2603:1096:405:372::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: b1d3c5a8-e183-4118-92f5-08df5f54a072
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|3023799007|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	F+pQIIgqYhyVNS/rmg89cITeEFcu3wyUIr86OOi7ZnAoiPmv7kktPwkgfGORKTw3IPpzzwF1i7408ADvPzn2loAieLsTn3uWG9zgpOve8FTcz+ap4+dE0yGNvOFk7O5pIS3B8tqlBKAHJPuTcjA5yCyFlxm+9R81btjw0lUqxFb6kFGFlX0g+9EiZn63wnv6BgNjHgW0l2y7NKO8DM2D2apRO2yh6MAyEYEIHN8SsW3lj/cN7135SpssJhs0YLWeB25DKnRo8ueGF+q+lvteiwAEMX8J1G9VfH0lZtAJ6sQFqiQHFCXbxQ980TGxrUG0sXDM3Wjgru38u+Q3W7p9IefPNf2yjr0+O581/GupIWzATKLG8+wgT0aZJDE1NNI9YXYITiQinKUnip1xsFrzmGIRX4okxvp2BVcSmtNVGCdUELqptFLWeo++jaQVI+5bPdFMgFwII4Nu9XkZWi/eoTzgyJc+QRsulk+dcHA8plwl3HUjycr6Nda+d9fxUir370Qg8tpz1BD60p9+ffh37xvf1JIAa5M25EriePyd0oYWCmfuQF+zE9xRUp9HzCmBrHcEOoRUZ4BA/IP9Phhw1xqXA9JkYeJVpHMYL5vrSxkjivuX9KZzCNx5WCJDziT4EkA7PJWhFKRwm2UTsFr1PwAXndus87ttV6cJ+1e/WBI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(3023799007)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HqjLRDwo9phIccNvEi9gjKVOX2pob+gL7RwsLBqA3IKYk6t8nzFabsmuTy1c?=
 =?us-ascii?Q?WbeRzawdM4zdVjQ0tUqHxSObA6+sx3TfNwlwMMdrArlBKnMI77sqWoPhTzNt?=
 =?us-ascii?Q?Kn8WVzgY/LADjPGBLoVTmVwhVdoyRZ7D5pcVx9igZSP7zKlv0JGWD3TLTave?=
 =?us-ascii?Q?G5x+XArvchUj5uBTTHA24tMF+Nli61J+U/fffjl9AeRZGMFIyKImpaEvRlWb?=
 =?us-ascii?Q?8oVvmZyGq9Yf2nTaZOXW8q2f3ikt812FYgRTm0hpQCCTNV5Cemg71DCnWww7?=
 =?us-ascii?Q?4Ak1ZtpfzRi4i1EMDztk5Cde1+BhFnZPVkmfVBh1VLbSl1YaWWzj/xocR2ic?=
 =?us-ascii?Q?JQeaLrTAKpSnMhdxKv3cQ2gnUQwh9sZRvizHv6QGYkAM7IEc6JmsSHF8bkX6?=
 =?us-ascii?Q?cwqjhRQRH6P8hkaX5PfIT3kdcut4FGrsytWqYfgAGQgFXFUgriYGTRrXPNuA?=
 =?us-ascii?Q?lZVqojk62zJZeLOvkEuzXgPB7LG1ZPWurYrscFrLlNDIgrdQw6fBkztlfjKE?=
 =?us-ascii?Q?BwopGWJOf1i01od8dKa3F+bftgMdjhGsS5BlcqdvVq+hwBrNwGbI4LN+DzfY?=
 =?us-ascii?Q?VYP9wBY/DYcA/NCUe9B0O6KL+p1mxHtZIVY4UeIaAys7h2RITZNbJ0P14n9U?=
 =?us-ascii?Q?bY7ZIkAzsfzI+6M99797o/o6RzGkInUTgNOR+rXL29uZ1i66OknhpdQbyqQy?=
 =?us-ascii?Q?3vYmkRfb2vJ1b3JMQL08bmmMJyzaZQvisDw2+EFfV7o5N/JEM8PzDsrjtLTC?=
 =?us-ascii?Q?j3Ewzv3u1NsL9tSGaRAFU0aneOtfVpIuyN0kIAmhMi5OcAwY32bG/L/pgTWh?=
 =?us-ascii?Q?GuBB2kEkfAtHXHYI8hD+cKPyq4JppnQul1Scy8df+pxi/o2rFQ5YbLYCo6BS?=
 =?us-ascii?Q?deT722C2S5/vsD7iVKGFPV9ATa1QphAzQJ+aIusqRkeVP4yl9QInjUFMpkyZ?=
 =?us-ascii?Q?yBDx2rg+svZYU5GdVo3SjYKY9EDFeAUff+yppQ8CyGaKAXpGFv/usaoB6IxF?=
 =?us-ascii?Q?8X+4wXW+r0RBARq1Z6f3SU8wXCBBF0BDaZ5uRmY88/0LJOyb/ICz/WxD+puX?=
 =?us-ascii?Q?a+JQHqgjeYRy9DvSyWDTm1N+a7oad1TdFXEM35Yz/ge8N7lIemp4xzyP+39e?=
 =?us-ascii?Q?Z6eecJieRutD2O6BHzUHFr0jkcZ6vo+4IzxIamAjk3ch+V7Ek4OUIgWhPXVs?=
 =?us-ascii?Q?Siib5Ki8bDXVFjR11HDYwky+lfUTt8IelZRLLHhu1p5xFQo/YNIN/12E4XaL?=
 =?us-ascii?Q?dV7RPdytWKBYLCTVmwmgB1RnSeRt12MzxU5wC0Ms/fa6Y4h0eZ04+q1y7bgc?=
 =?us-ascii?Q?sM/W7nf520TAyR0HsIvPQSgUp1nhatbt8YTwQ3oGnB0fMtvERwDq7YdtfRL7?=
 =?us-ascii?Q?Btax1DOfImtMGsJnth7rw+s4OU0DGe+ard8DQe0K4En8K5y71uTA5LxdGAAk?=
 =?us-ascii?Q?QxEVVmT0LhLeHiz9+syAXSrPg1URdpwQY+MW8Qlh4JGhQK0xqYdT/LP9+xK4?=
 =?us-ascii?Q?lrqi9VC/SZ2Vyffhw0ydP8c472HUl05og+1KR8+0vL+9z+GLvjz+Il0Sl1dr?=
 =?us-ascii?Q?KDIOvkJliT+gD94FynOJCOLIVNFdo9cAz+SKYVVDWwyCIhFf7wEKgLu5fQlw?=
 =?us-ascii?Q?hi6ZuwzGXcoAxRatM8TuPbYaWBItUI4l7IL8Q4Ic9e3wW0qEm4pyk3qkYoke?=
 =?us-ascii?Q?mGodZUZDMhgUbxzwoWLqlVilLqj/jEl3aH+/zZINHeuql+Oa3Gbhed/ca7xV?=
 =?us-ascii?Q?AacoqqbpRhQJkkLIgMApRuKBNkZxjXIqhCQVx+00zE2zqmOKogbuc7+mAfoZ?=
X-MS-Exchange-AntiSpam-MessageData-1: AIpj9sqcsb8Kcg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: b1d3c5a8-e183-4118-92f5-08df5f54a072
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:58.4961
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9SEDdxfVYpMYdUBeeucZgcBVzJu8xwjU9fLpmBj5HT6pcrTIGZ1zWUGynAKfPQfCm+GwnlW7Y8TNK5tKumPgqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852120-3BED6034-6BBC4A9A/0/0
X-purgate-type: clean
X-purgate-size: 2314
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow ARM Xen to accept the 'dom0_nodes' command line option.
The syntax and format of the parameters are identical to the x86
implementation. The logic that actually functions based on this
argument will be provided in a follow-up patch.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/domain_build.c | 45 +++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index 0c46a1b4d8..e14cf4562e 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -2,6 +2,7 @@
 #include <xen/init.h>
 #include <xen/bootinfo.h>
 #include <xen/compile.h>
+#include <xen/ctype.h>
 #include <xen/domain-layout.h>
 #include <xen/dom0less-build.h>
 #include <xen/fdt-domain-build.h>
@@ -9,6 +10,7 @@
 #include <xen/lib.h>
 #include <xen/llc-coloring.h>
 #include <xen/mm.h>
+#include <xen/nodemask.h>
 #include <xen/param.h>
 #include <xen/domain_page.h>
 #include <xen/sched.h>
@@ -67,6 +69,49 @@ static int __init parse_dom0_mem(const char *s)
 }
 custom_param("dom0_mem", parse_dom0_mem);
 
+static nodemask_t __initdata dom0_nodes;
+bool __initdata dom0_affinity_relaxed;
+
+#ifdef CONFIG_NUMA
+
+static int __init cf_check parse_dom0_nodes(const char *s)
+{
+    const char *ss;
+    int rc = 0;
+
+    do
+    {
+        ss = strchr(s, ',');
+        if ( !ss )
+            ss = strchr(s, '\0');
+
+        if ( isdigit(*s) )
+        {
+            const char *endp;
+            unsigned int nid = simple_strtoul(s, &endp, 0);
+
+            if ( endp != ss )
+                rc = -EINVAL;
+            else if ( nid >= MAX_NUMNODES )
+                rc = -E2BIG;
+            else
+                node_set(nid, dom0_nodes);
+        }
+        else if ( !cmdline_strcmp(s, "relaxed") )
+            dom0_affinity_relaxed = true;
+        else if ( !cmdline_strcmp(s, "strict") )
+            dom0_affinity_relaxed = false;
+        else
+            rc = -EINVAL;
+
+        s = ss + 1;
+    } while ( *ss );
+
+    return rc;
+}
+custom_param("dom0_nodes", parse_dom0_nodes);
+#endif /* CONFIG_NUMA */
+
 int __init parse_arch_dom0_param(const char *s, const char *e)
 {
     long long val;
-- 
2.43.0


