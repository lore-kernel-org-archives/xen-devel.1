Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0563B606A335
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=fb4XxFi7
Received: from list by lists.xenproject.org with outflank-mailman.1543900.1719304 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTB-0005Xu-Ki; Mon, 21 Dec 2026 11:22:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543900.1719304; Mon, 21 Dec 2026 11:22:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTB-0005W5-1x; Mon, 21 Dec 2026 11:22:21 +0000
Received: by outflank-mailman (input) for mailman id 1543900;
 Mon, 21 Dec 2026 11:22:19 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbT9-00052h-1f
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbT8-00Gcr4-C8
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:18 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bde-e002-0a2a0a5209dd-0a2a45029088-48
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:18 +0100
Received: from [52.101.125.96]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be5-4900-0a2a45020019-34657d601216-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:18 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:16 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:16 +0000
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
 b=rSDK+gwEagKag2ng3BZ/9GOSliQGeiXkkFNN9oDdOShtBBLqKDB9ZxwW61OkdNJYQqrxgI2+sIcDYKOZOqcN9zMILAnh5FLXW9/qPIf2GWv+nZXkIE4QHU+OT8nxMP/CcZxdpTBQ+w4GJsOgG/cysQGiQxdJxqLWFCa57trS+GIz5/ch6dgs2FR14Btim9zdQoqxMakF+RRFgBuKXDuJyvPQiP6lSlkxhJMhWhF6m04v976Yjdeu78fbO6AoepCNP6WXIY6XxiqI+/MflbvdlN04tmUerUPgxAjy6NZhwtn1KRXAPK39c1OUIJMFzEbe9QCF6AzoQHcyJznAQHqDWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XF9TSh2mrhNeYJsoUrrHC+P5Skf1Sph60l3PfKEkjcU=;
 b=SdhMkGzJlHIEZJ//ELT23ud6Q8rEI2nVxFC8yPFKeog/cpwsxOY962AI1l/cOBcQDXVy1cttIwpetZ4DAxg1AKG2igcvhxzEVYUM04aP452YexDSJc0dWw61B52qDbB8WprWzvJDK9g0DMDiGLwLUfWOv5i5hd/1/ImyremWVQTLLtGBkUvovdRu/ovs9OWlhHVB4zBodpnjDczdaGrH+ASw0qztWUaX0w6N8vrGj8pdzgD31HHl2vf4RRjMcB5BrdQz4xoa/reTvMpP+wSEBGAgXb9u7RiNd5OJcLI50JGlgc7heyfy1chqNWViKChlTdidn9sxpvcA5Jn67XIMHA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XF9TSh2mrhNeYJsoUrrHC+P5Skf1Sph60l3PfKEkjcU=;
 b=fb4XxFi7tFbXJFmLoaPpf+1pjzrbFaBZC4RaFoVMsWtnKe3eo7/7XfT6lPUThnY6XoEDJZ4WU19MkTlaCx8hSZnUbac9IrqOtHT1QLe65U6sn1PYsk93rc771USzihtGTQr9m302WGZSWAKn/4P6IlbFwpP3nlCUhoakd3Xm6ZE=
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
Subject: [PATCH v4 20/30] xen/arm: Export Dom0 vCPU-to-NUMA node mapping to Device Tree
Date: Mon, 21 Dec 2026 20:20:56 +0900
Message-ID: <20261221112107.338468-21-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P301CA0035.JPNP301.PROD.OUTLOOK.COM
 (2603:1096:405:2be::8) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 28d6a199-de0f-4d90-d1a2-08df5f54ab62
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|56012099006|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	G8luiA+f41D8D/jRuR44gCxkqyV9f3AhDDccmdGO0dH/GXkmYP0eL6JiOih863ibHpuTKU9LorUz888V+SjvuIdmqVt+eBp4X6+RlSeLmb9810sCOsTRU+mwc9pL2f5xiQ+VFMWlQXH28ohBm6NiRjaCwIlJE02m0qKXCxnhj4O28ri3vIGhNJvGrYfs+0r5mA5cord5eGXEoSIcPlqY/ecwB35Wk9mg8/6WCacJpr7fZBk6xy/20WQgBTfCFwO1ZrILNuomtUP/eUudF1V3KXyCrw9i1GA4ct0ZtzR3OhGq7yPhJ8iTLvqrfgS9omG2AwqArnnHPsZfqLgBsOGI7GwE+oNmWDX2pFqT/BfiA9EuW1jQhFOYqd7L0vLThIp4gj2MPM6H/O0dMZOZqRPREWctAM49YN0zYCYYtODGowE5K/Kg4Lf05cl8RS8lSl0GwMhhJOWtG6Z/omKOwlyOm3ljUjolOykDe/CHkddOO8JOAN9U+wFnKAkk1pyE8KofAGvKQFQU97ZriahIEWuXOgsuzeOE0p9Xo7x51NImySsdYy6Itgv6TITL+2t63PizdQevOuIQCY6J4nDK7IhQGSkQhoINwui6k6aFbIh4GFcR+TiqU0q1TDITB6lhRQ6xKk/IrIYOvtBQX8mXQ4IuXhEtkbmMx0IoGbGgpjXMgXs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(56012099006)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K1ye1rauk4J7xhSjxY8n6/dAY+jJVHros9JKFQ4iW+cvQekL0RwgatwpL4IS?=
 =?us-ascii?Q?tYrJnQJVFzoYzlE6/HrP8xZ3fUGxizQFxFFqjGN6k8EAxGmkE46mVI2CbtlT?=
 =?us-ascii?Q?T/XuGWEyxNgdWosLBRonmNZiNpP7JzJdbXl16F4tgyKTcQpg9TIX5O4CsWyY?=
 =?us-ascii?Q?9Gc91wPIJ8lZrpeySggzIxEWALpvCNajHnNcH2yt+0k0hIypWeNBsRvXG9Wt?=
 =?us-ascii?Q?5fW1fJFWUXuRSdurfJk6NECE9tnx45jq6JkcO69PmuRaQwVucw2bMJCtli1V?=
 =?us-ascii?Q?6r7YhpBxk1AWbGMgYI98hM8j8r/+xTdss6c1BmPiyZrPdftgf57r10tqgXzR?=
 =?us-ascii?Q?AwG2DE9kFQtSi0qdLnWJOnR5R2dQb84Y0boXUnA0bYGxuO2xnvJTy5ViKez/?=
 =?us-ascii?Q?6R2BL2RfC0vRcmly3dIFyNZlvxgBoj7l68Ntz1zd99hHLF4DI2ITnoNa0jME?=
 =?us-ascii?Q?xUzSr61tC43GLbhsQnONi/BpDYw8x14jBwHvt9UJ2VXqwkhuG0GwNL+8bJi0?=
 =?us-ascii?Q?+WdjJLh58HZoxjTtgJR9um6RXBAspxp8PLNmqgixGHKiJvj0gDjiTr1ZFCTC?=
 =?us-ascii?Q?opZlXAyV9HJF7GtFl26832pTmwoP/h6QVFzPvDdIxFlW9s133R6Wvthiwtnd?=
 =?us-ascii?Q?iuRN23DmpcMXBlwLsckv7fvBslfXt6GQ7qeC5mugqnjPAJd0ewbWlvh3TgGp?=
 =?us-ascii?Q?+yzceWex4mWAYgxHrYzRcsnlWZBK/k9rAIzBD4ptgzhTGjT+Ll4l4rj7zOL/?=
 =?us-ascii?Q?eGuElMSMFWNzmc6vhgBn5Y1wADgqIB82pbFCV7YR3wDpdPDW9M2tpf45y9Jn?=
 =?us-ascii?Q?g6+AdwSQGWirDKUnYTiw9gyBnfhQsa7hDqbP8Jk4SuA7JcGMzccK4q8YBkn5?=
 =?us-ascii?Q?Sc7FLansPJEXxt+xjnPeViSzve8wMeut+bGLVzuhjmwIfxaCrtOfyvdbMQni?=
 =?us-ascii?Q?1MJeiYtWus1c2pwceDVSKB9WkexmHiddsrdrDTjaMw5vrlLQVHCfUB+vdCi0?=
 =?us-ascii?Q?jgJnwhauL24vEAUPtJLBj1ZCFE8BY06VZcASYiQGfQd6oqR91ctXBjAyqYHi?=
 =?us-ascii?Q?W2xDrVvaVPj894eKul/yMX0gvhIMyjXwpmRKM+XtgRyakAY1hP4OSyXvz+cE?=
 =?us-ascii?Q?4EMFRVPe5SZZQ5tsDh9eruk8Kiv6R3Hh6qkMt+Ng4Xb3zoylkcEZJ6SFy5Wf?=
 =?us-ascii?Q?2NnTs90IAfjmaHuBNJ0cvhGxm50YGeHKqoRBXF9eBeK9yFfZyECIdBSWNL33?=
 =?us-ascii?Q?WlhRcWqO0EyrIo7pghBVFA8CWTwqNMLbb/N5urRPD/8xeXw2D+SI/D3J55Gh?=
 =?us-ascii?Q?NjpD6rsbXY7QKLhscu8b3XiaC6msnWmPBJSWHZWl8SAqVwOdDiGXMmtytEh+?=
 =?us-ascii?Q?QmE0ttUAlg5OYWr6PZ7heVoiWwWFY0+PyKhhfdHDr1iJdtOoiiBBqa9L3OC5?=
 =?us-ascii?Q?Sg0S4+rMnm3mWXsXFLkDWcaL6wHZW5BADZ5Ypn5BwF3xexoZl5NFA/Caxaab?=
 =?us-ascii?Q?LTCGa5mHp2gyeP0Ns+IzzHEUKhUXH4TULSIBuVe9x6Y8ytrWiZGVcVgpl9jd?=
 =?us-ascii?Q?0+S5cSngS0cIDCHiuPAeqTRTgoRgTZqEXpPMNNDUo8gYV9VdDPpQvriCr6rA?=
 =?us-ascii?Q?tLUBqeN7sghl5cIoLpzn6C7EvLc1i5wLSz4oV3Mo7rIeCkZ77Bio9YqvuNbH?=
 =?us-ascii?Q?RiRUnKUj939ee2dRwJUextB9LsopLnB0Oot4/BNKGRopZRguujZJmdrLhHIn?=
 =?us-ascii?Q?MNtKKbyz/VkGle8IDI/bhp9r0Jr7TSfRpIyWgq1xBQ1gwmzkpXqVZgh8q3oc?=
X-MS-Exchange-AntiSpam-MessageData-1: 6YP/NQHk95HuUA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 28d6a199-de0f-4d90-d1a2-08df5f54ab62
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:16.7974
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CxDoSQflILLkhduLjJj7ABaa45cwhp5DPycEYjycC080Zk065YQDKQgWw3u1QhO1Oxtnijz9/RARohASSxaDGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-720697/1797852138-327956C6-35211D22/0/0
X-purgate-type: clean
X-purgate-size: 945
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Export the mapping between Domain-0 vCPUs and their assigned NUMA nodes
into the Device Tree generated for Domain-0.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/domain_build.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index ccc0792126..cb3ae52a14 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -1433,6 +1433,15 @@ int __init make_cpus_node(const struct domain *d, struct kernel_info *kinfo)
                 return res;
         }
 
+        if ( IS_ENABLED(CONFIG_NUMA) )
+        {
+            nodeid_t target_node = map_vcpu_to_node(d, cpu);
+
+            res = fdt_property_u32(fdt, "numa-node-id", target_node);
+            if ( res )
+                return res;
+        }
+
         res = fdt_end_node(fdt);
         if ( res )
             return res;
-- 
2.43.0


