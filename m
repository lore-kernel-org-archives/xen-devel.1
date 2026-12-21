Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31E2606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=OGbgcrpe
Received: from list by lists.xenproject.org with outflank-mailman.1543874.1719263 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSz-0003Hb-OZ; Mon, 21 Dec 2026 11:22:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543874.1719263; Mon, 21 Dec 2026 11:22:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSz-0003Fs-BR; Mon, 21 Dec 2026 11:22:09 +0000
Received: by outflank-mailman (input) for mailman id 1543874;
 Mon, 21 Dec 2026 11:22:07 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSx-0002lH-4C
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:07 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSw-00580r-GS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:06 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bcd-bab6-0a2a0a5309dd-0a2a450ad232-46
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:06 +0100
Received: from [52.101.229.119]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bda-f2d2-0a2a450a0019-3465e577f1e1-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:06 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:02 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:02 +0000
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
 b=aqUJaKE1PeeZ1G43u4Q8zIfwfPFxzKr3IYo5TNxVcR3kV+qFLl0WvNUZbz2vnaZyDkt/qKpIYVUgezs6J/kNSGZFJrf+TYYaYc5W6gQxNjXR1NeLGgd8il+2hdHCqsSiMWK9ui0a7oZt5Oi8IPpe4cxGAiwlRaECJb1wiTke7u5oAc5d3kpXn4gIhHQSzqRDpf+OWSGM5Bd0QQroRTv9xEQ26QMf0QTKc0pjqFWEoG+GjnuAfqmBCV/RWFLPQddkMOyOUd4ss9iNZIsfGhwxdHJQzikN3c4MoJc5JtYQ1+CAzgVHshK6H49WQK+mmr+8Fehk2c0BuVF3wngmJG/meA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2VAhSIah40u1HllsupvdtJJrxd6IvLeozM49ppxEGKE=;
 b=NAL0eiW1WR2RaIcdTMutek+h+A5J9cw7j+4+OvTdHChYo8ZAWRNOrc709lbizPQ8buAKajFR8xbbdEQZNPCBYozJe9ncyn4RCu5TGfwY+uAjmrobGyb+cxxpQbmOcX/OjtkjFO2GSzLRGjQKPj33KXW5L0kDNhrHDpcF7Vd0dQRJYaEhkZdTeB/SyNatIRbLLoZh3CDWWig0WklnVAZ25+55HeW4yx3PX21Lj65hRA6kE+x/o868AyygeiwpdxSNAINGHjJDZ6OToSEWMTEClRGVnSjj1C0+7C24aPJoa3HR2T9mvU1ItnTiP4ihS8w0Oeifqd5QGh/PqQLNmzx12Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2VAhSIah40u1HllsupvdtJJrxd6IvLeozM49ppxEGKE=;
 b=OGbgcrpeN8iylc4jc3+Qd3BAXlfHkIS0ZPSOv1Y6SkPMEdPZn331g/kJ75gejvm+XH1CHtkSGWxlwhPvf+uFU8qUZQxj6fYgxZHpjoUIPxfqFroDa9EwnZzX3JSLA5reh8dAktkutY220Bv6PrA0gCCl/Ykp/68lyhiRcztzLDQ=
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
Subject: [PATCH v4 16/30] xen/arm: acpi: Support PXM values in dom0_nodes parameter
Date: Mon, 21 Dec 2026 20:20:52 +0900
Message-ID: <20261221112107.338468-17-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0061.jpnprd01.prod.outlook.com
 (2603:1096:405:370::16) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 0aa41ee3-c9bd-40d2-24ae-08df5f54a2d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021135927099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	uk8YG7y0ipL/v9xXM32DJlxzIPySWHIw84Z/vugfwUA/ADsAD6H9wghdGNj2pHY/A44r283hKXo8FLdMIQAPJ2oSZmUEyn2WPDtFzHSF8mXmqWmebVtDujetzZskQWC57Jfr97DfuhpeOXWALSyUnIL4DBsvMUD96KDZJRaPlAn2l1YrjhViy8u1IEDViF9/aKTHTv2gDA6EvHskPDiX170dnMVgkIq7YWvLIpqtHSQJ/L5hhjfzutPXAss+IFpC+z46UE5LGVoc+BhMSiYKlRxVa8WEeVnE25G+V0MGg1oa7YOw82qepHsjn0h7Zd6CGpwpX9sd8FcvQFXdF9gcz/C7QHEjA/48J+/E+Xio67rV1IWoFQFowX+/dYfNBnogN+uf78AlsjkZWECjqAke9/rYSixiQazlkHl/ZnzHYu/6ekkZ49ELTzmpZL3Lp9ZboZc92HoccKPYYMLqTpUYJ0XHP8Oy/qpula/9kBrrJdQ3PfRobotOlmnfV2iHSWKQUP7YXQ8g097c0xsITrHLEkUR0T2WNFzNb0Yaz8fXsESWGUM04rtTqkZAqjNpQ6onOMUM8O8ZjTpLdz+KVKgBVDpSNrhK0f2x9TyuSADauU3nEq5uwuqo1UxPNIKzrXAaoeTMLGAW6yVC461VqnTV1+6KBuECnpnOJjy0IAemNfY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021135927099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZFNLrEn7kUaJJCjQooPxi6gYllT/EILv3RugdTa79Y1ErrSlO0Qh063jxXkO?=
 =?us-ascii?Q?oGBOCYRrLcDiB8gWHDh7uwXnU0+nXD8lac5gq7fav/BXOYYilvRGdFn8xcFi?=
 =?us-ascii?Q?YEG7YmjcuNdIi1Q/e8AMq25fr4MwAP+T1yZNGf+gRMYeU/zAADQbe4zYKVOe?=
 =?us-ascii?Q?y9RC+cT+xkdbehpmVjvcfrgx9RG1Yn1+aNQbtZOcuY/0V/3yiHl6cfUk2NCj?=
 =?us-ascii?Q?kf4mqMwMCeYr137Nsc+VF7mO1QSBvgbLwPui54sMMyyOpu4cVj9wZLWH3hPm?=
 =?us-ascii?Q?rhFSwAK9KaU4apE8r4PBM7jLje3uHjJCzHJP4E10oAIUg2Wqy1z4BheDebhH?=
 =?us-ascii?Q?wqNmaI+LZG2U7ysmGHUzU+UEgVvYvHEjWyDg0tTNIBRtKuEgPoqKKzzGu3ge?=
 =?us-ascii?Q?FHfwXbeiIi5faTJ90hGPD9YNq1GkYF1XP0yuqnLXufarAHyLOwmc5/jjuaqX?=
 =?us-ascii?Q?EYQS/lsado876VGMDXxtvic2m7P+n/qXRPbjrmnzLJyl9LCtEGdi9uFeCaVG?=
 =?us-ascii?Q?smNx4uDftkmTQo3QOeaxREoAWk2ewgGBsjemSsYNuQd/v/RLQ3yjNH9R3mRw?=
 =?us-ascii?Q?WuZzi1ajwhC2ZtDdUwpbrhviYDfqjPLD0aN9fQBXecBiMERJzjZUGlHn5pQd?=
 =?us-ascii?Q?VdVlVglSGu8RI0nEXQqsmxsDWwyxb9498QCdWq5q3ZVWREc9smnNU21uU8GE?=
 =?us-ascii?Q?W0t3PUlrhzsDZ6ZdrfGr77QS4kNQuaPTWw0lJrNuQOy88D+i2Kv5Oy8BdSAI?=
 =?us-ascii?Q?B98NGdNaVakuf9Sp7pBCN+0QtEUNOXhS5uWK4g8W/450HQ2AeDuwmpU0K4pk?=
 =?us-ascii?Q?j3UXj3/fNotpJzJ+Zj5CPzyIm5GS35gebmT8bChvjXej2d/Vu5ZlWfGxmZtQ?=
 =?us-ascii?Q?ZvxZD/NKMHPKJvhDRW0vJdx6B3q7418kfphvMC1wjVhI5m88+ztN6zYTv/Tl?=
 =?us-ascii?Q?3zPaPCjWAzhORrwiaveQE89jhimY1fhUN5YAjw7L2C5FQK2z+A8XU3BMAvp3?=
 =?us-ascii?Q?znPIyXEYQF4X5MCTNd/Dmj8OaONqYtr6B5n2Cnjdf8vJKRlfZRRcCndkBp6H?=
 =?us-ascii?Q?eG8lHsJEkPvBshGh/Edkt2odMwqEwW5hneGOlBk6HhsU2JwcOQHpLErXFPIv?=
 =?us-ascii?Q?EcPjp8bFmNnZkcxCVn5BjkwqJlT3MpS8n5wb+x/umSQ5q57MWDUXGXT4nNL3?=
 =?us-ascii?Q?QP31Qf08SXSuwHIqTMkbw7355+ITRbx2CormOslhV1quPWt9k5udRWwZNytf?=
 =?us-ascii?Q?hcAz0RUr1AvhdO2DiPnSRnE3mnJd8nC0+eMvBTkPt1/dmuSRtYLOWL7xbz4i?=
 =?us-ascii?Q?QjZHboiUb+3aOiMPl7o5br8axahOz0/7PmRFLHic3pjlvnItuVQvM1F9zzMJ?=
 =?us-ascii?Q?2tEZjykpsdsrA1JTZAvSWIMeCeZwDajOBsTG/c67CY/pSSt9NZ2LZ6qjKsVc?=
 =?us-ascii?Q?kCkdaS1q69iDJ19KDF0DtJ3qNApZaDN5oMkViDcTkXUe+T/GzIUlircBNr4b?=
 =?us-ascii?Q?i0OFYpRnzvrqs1GR9yshMnaf+mhhTbFrM02MFgDsMa5wbdRZV/urQBtwXQb3?=
 =?us-ascii?Q?SKT9SxBPd56EvBP34L7corkOmvzjX56mniZyjlYNC2G9REVIUgIluL0DvS4o?=
 =?us-ascii?Q?/xXCcB7wf+YnnR7q9AcbFd7VF9RSNI5KdGcW+EVg4ehX2Sor0u56sBlqRN5o?=
 =?us-ascii?Q?Oqvwcd1FNz7sEpXCHghTLxpi/Rvw4bytR6tEDgc00lo7YxxZWlvSZpINaaz8?=
 =?us-ascii?Q?5oHin12a/aJialNsNfeZ9Mr5DAyNvFX2ap71I0t7gIk9m3bmosQ6672ssE/a?=
X-MS-Exchange-AntiSpam-MessageData-1: XamozS/0P/h5Hg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aa41ee3-c9bd-40d2-24ae-08df5f54a2d2
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:02.4346
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jJ7Xsn3OiSN9PLhKmYMNzTFhIpjQP4TI3s/Zc7LBZCN36Y+meiwUDWClyC+sfL0mFi7Mr+JaMCyicCApYodXog==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-4011c0/1797852126-4B2D8CFC-1A91BD0F/0/0
X-purgate-type: clean
X-purgate-size: 1609
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When booting with Device Tree, the 'dom0_nodes' boot parameter
specifies logical NUMA node IDs, whereas when booting with ACPI,
it specifies ACPI Proximity Domain (PXM) values instead, matching
the x86 behavior.

During Dom0 creation on ACPI systems, convert the PXM values
into Xen's internal NUMA node IDs. This allows the rest of
the Dom0 construction logic to work identically to the Device
Tree path.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Support passing NUMA information to Xen when booting via ACPI as well.

 xen/arch/arm/domain_build.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index fcda65b8f3..5ea77632c4 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -2135,6 +2135,22 @@ void __init create_dom0(void)
     if ( llc_coloring_enabled && (rc = dom0_set_llc_colors(dom0)) )
         panic("Error initializing LLC coloring for %pd (rc = %d)\n", dom0, rc);
 
+#ifdef CONFIG_ACPI_NUMA
+    if ( !acpi_disabled )
+    {
+        nodemask_t dom0_pxms = dom0_nodes;
+        unsigned int pxm;
+
+        nodes_clear(dom0_nodes);
+        for_each_node_mask(pxm, dom0_pxms)
+        {
+            node = pxm_to_node(pxm);
+            if ( node != NUMA_NO_NODE )
+                node_set(node, dom0_nodes);
+        }
+    }
+#endif /* CONFIG_ACPI_NUMA */
+
     nodes_and(dom0_nodes, dom0_nodes, node_online_map);
     if ( nodes_empty(dom0_nodes) )
         dom0_nodes = node_online_map;
-- 
2.43.0


