Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 018D8606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vphNawhO
Received: from list by lists.xenproject.org with outflank-mailman.1538092.1717324 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZN-0005bm-VP; Thu, 17 Dec 2026 19:55:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538092.1717324; Thu, 17 Dec 2026 19:55:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZN-0005az-QR; Thu, 17 Dec 2026 19:55:17 +0000
Received: by outflank-mailman (input) for mailman id 1538092;
 Thu, 17 Dec 2026 19:55:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZM-0005Pn-KN
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZM-001wlc-11
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:16 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243dd4-e002-0a2a0a5209dd-0a2a4503d3bc-44
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:15 +0100
Received: from [40.93.194.45]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e22-fae8-0a2a45030019-285dc22de992-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:15 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:12 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:12 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=amd.com header.i="@amd.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uy/xTnLW7qwpq9Fve4I72nXje4upqlkupfnSVdSsTL4qbbj+KV/QimZzCSi6Vt87ZW403Z3t/KrS+3nJrep8D04UOxYZlvh2/uztNxzZMUJWUo9lKb8LgT36RBsTczRMQGELLMXJxMuh91I1/MNFfTBy5WfeCRrGCPjd7h0QKupioCWrfslvIJr88Zo/38R8lDklue5aj6yOi26armIAAhfY7eabRB4GW+OyLhSmjlHd2QpbZG+8vFY8W5sj1nslN9JydJr1bwnbvBKVaRYUFJEDOIA8rrNqNXVx2mpq3dDHiG+O/gWNa8BGVCmWbHremQcYMNcZJNk/QGZ9O/AIoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mj3xgXv8kyveyH7oRjaOMxkq905KLBUpNINWqNCFzUQ=;
 b=Tu++evvmmernbVr5UUa5FQEYhtHId/ah5yQcg+hgf/uYHRacG10cK7qXuMX5fAcAbQC1g/MFMhQ27lKfSmDZNkLnkXdZuNReu5mfsFA/GlCMoml6zSKqAjEMTJ/3TsNpfhc2WJ62ixU/TY1JW5ShQNc+fIVjADieb5UBduV75TckaC9iEM/9F5ib5vMoDfz+IlkpbxhNEDLFEJL00p2es5hHA+EaSgc9yhU7q4D2V7Vu0Oi1lcr/jNmqPJmDVuA+pL9izWG/bT3KvoNbvrjLxnPezRC1BU53L6KhtnjZvM2hr+thqfrve96j/xGvW2lbkBYB7rQtvDYZCIhKCg4Hiw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Mj3xgXv8kyveyH7oRjaOMxkq905KLBUpNINWqNCFzUQ=;
 b=vphNawhODat7nQq0Lhoc/mucHsWvNLNt1nDDHZYtM8pGX+ZJUm0GiCKaIR3EeoQPPtqnBLiv0KJHQLBMiZok33BWjD1am+KMMbdIO7RYP9G/UEfhCOZeOpEn7KZDVWnOmyCA+VcKDvsrAkl1GTTXU1yP4E6XIFBH9IbdAdqKwCM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 09/39] x86/p2m-pt: fix the audit of a 1G superpage
Date: Thu, 17 Dec 2026 20:50:31 +0100
Message-ID: <20261217195101.15369-10-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0020.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:2f::7) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: d5d902d0-ca08-45ac-05e0-08df5c77a9ae
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	jyJQFiE9R3eQCdwV0OqVjR66MD240teapOC5YIPmb6kuBbjx8zPeBEMMjtqViNC1Aktg3qTgZPf6jU7ZPpOXexQkfOJO/n3yRF9VgllJT3TXbNZwG2xEhK3MHft5qhdZGki8TqBWJ48Z2FayPhMXDJsPMMQKnpRgn1um0wtDXahB8ksnWmJlLHq8v2RbrGWNimltOy38EhNwKvcMvfsoVcBVtUGmGeqTEI8JgEO1zieUyxJ+J8ZrmRn/agUQIHkg8MrauoVyYwgzMlqYKs3uRLYsEEmcznLvhY2YxsXEz+jsM7XbfA7Rx/MgTZkFUEh7VozAiuy+Tp1GkWz6geNL522AIC2iuc2LDHgTHuWxhnylsr2DkoXvYyhnPHqq/s+FiuTVVZjewd7QL5kouINmVTS+TSr5lyKHr1tlMs65/bhpRz+0E5c6VYSZgH4p3iS88kaQ2DO1MvDJjIQuKU2h2SkeqFWb9yCyx1VoSLXE2xFk+dkrWuSFmx945o6jtLVR0L0iVq6cMu7d6JMNs14gG/m8fXZ8zy6es/t/t2MzBT8Mx26hAlo8fHipzhIMuAgf9hIgsoKCsSDCstkBLCH/uIRv8cv6blQ0ms4O9oHvUiFDCVsdQe1R7emLHdrUqxyCokDPdj5yRdo4A/AMjC07jcW6N312PJ7Jq0Jgp/e6afM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CwHk3CCK04znaeZV5rrQcSQiVcEvRaHJYteOjrvZj/fA/NIWvV46ouuBtGmH?=
 =?us-ascii?Q?FgASN8bobDwcnJ0e1M/h8s0z9Tagz4lpcpoEaKNi6CTsVL8vgz2TWC8CnMrL?=
 =?us-ascii?Q?roDwlz7/9gBuKVMU4gDRkl1eF+jEm+sa+60tV1a0kj4wqcOds1qHmnMi2tDJ?=
 =?us-ascii?Q?I1G7d9EeNfX++/UTGCmJXxjRhVL1RKNXgyVuvQK5Fd1N+K66++31zckm9KOr?=
 =?us-ascii?Q?eKRi8h9Z+7PLIIG2ZL0OWxiexk65boSkwP/9DOS5xjopho6MvZqldK4268Ar?=
 =?us-ascii?Q?hBxDXNO/1kQ3rUYnooiVa9Lwqo8hmsp9m6nbKE//MOKYzyUkQySldYxOCWVx?=
 =?us-ascii?Q?1SIVEOBp/oHhT4uftXbpkDbfhW+bm2GCuAyzXRsnTzujttdT0e4yXT9Aawm6?=
 =?us-ascii?Q?LhjIsbfI0wE/eV72tjegYY24pIZwbkroLo5Sc9dvTMUgAdFwEQ5LUXOVhYvj?=
 =?us-ascii?Q?9w92vr2UrXE6C9BCIMCYYcgm1OtJmcznbYx6sGaOamoUu1L2/XhAtuT/4Rwv?=
 =?us-ascii?Q?dvB3ILI3OpuCTWPOYnkqbpw36496dyj+ZYX8IQDtAi2AvmyiRP/cfEz4hH6s?=
 =?us-ascii?Q?03StyTi5pMO3xBP/wgTFzSCes8U6URhT1CKdpE8oWpmlycaH+JMraIy2YBSP?=
 =?us-ascii?Q?ukYVrZbTBbi6FTkbvUmyz2qdLl0z6XNGM2X0BHWMDTTPYRHvAi2+YYsGhWD5?=
 =?us-ascii?Q?scECzLJ0+yMClJRCYcDIkCdaV2ntiaC4AMZK3AiCduSvNqJk3UKnl46Nei/Z?=
 =?us-ascii?Q?lDyOIgvO1vy8eYX9sdVzA2oW3kulOOn9Ypv0IVBF07k5ugsHKVUfQRk8mUK4?=
 =?us-ascii?Q?a42BXirwJlu0FiRwO8ojEVcXk7qQbJnXKmbqtb+p7W+4JzfjU5uSv9V9rUgF?=
 =?us-ascii?Q?JbEIX+6VJn2G/m15o2mr+RHxgNOr/ZNqUbARnD9fSZkNcWkEmugdIg8h+A7t?=
 =?us-ascii?Q?OQXkVbhil5Mi7Mg0i8XXQ0JB/jUWXjg2IEp1xhRWGgNsfBi7LQtbUs5XaYfn?=
 =?us-ascii?Q?x9V1LLkzxIKBMoPNmaLiVsN26GuZkPM3oZxEGxB4ZM1tpxvQPaM9d7U9z3gm?=
 =?us-ascii?Q?AIOlraCbuCjPuTWKJ4x5bDisxBYvzucpG7hpp9MQkpHpBVOnwsEAB69t2djT?=
 =?us-ascii?Q?vDSI2fJl41KcQ9lSs7g2xHgjlxG9RoWNbRvAH6AbXefoLG/Hn1OH3dKctOSB?=
 =?us-ascii?Q?KmVkGrgNutIHYF+ZUM7FR7JBlmw/s/JlGO4cn76Rz2vZgpra9LB1CdBxeMdB?=
 =?us-ascii?Q?49IahxGR+QyjBINiyiPlbFEvXyY1lmthDKVYXYCKOqR+NcTczoq3/5KBziF0?=
 =?us-ascii?Q?J9WHmDuNlqqmE3CtoRO1IaprPp379uECF8ore13VVBDY3yN2KyFYeTwa7vL6?=
 =?us-ascii?Q?zk+wcbYUv7F6LhX4b5/h6mf/nQczJuoWceWbjY7SSpRoQ2Pxf+oVs58jec32?=
 =?us-ascii?Q?Q54/W97SJ+ZBzeLIuUIPKImXdF2HEXVxk6kCXvl/SHLrs+4RV43Y+x3TssHk?=
 =?us-ascii?Q?AF+AAAGJCT2E1ib/obEmVBC8ytCaE98xhaUoy6e6y5QboqSAHHY/2CVtUCQt?=
 =?us-ascii?Q?xmZOUjTDqL8GGyMSpdrK6rjMDys51lNlxdxUhfOxLhgCjeKylrcKApOQw4m/?=
 =?us-ascii?Q?Ms2+uziWMqbB8onK86qfkw8tufku/oBPwnaBgcI2yAaqVQAVZkpy3tHb9xJ/?=
 =?us-ascii?Q?cY0Ehb3BSVIF8Ehi9s11JTO31xa3VXVMPMTKZ9u0enMDxFNX?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d5d902d0-ca08-45ac-05e0-08df5c77a9ae
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:12.8018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0bvdN6jzlp+5RSZhhdTNFWrMjAwQU8347Rh3aprov5bO3oA7P/u2jBnve/+ORDjTdw397j4Vf3jh88w1Jcm1ag==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-33051d/1797537315-764FC4E9-8DCDF153/0/0
X-purgate-type: clean
X-purgate-size: 1236
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The check of a 1G superpage in p2m_pt_audit_p2m() advances the gfn by
1G, and goes to the next entry, inside the loop over its frames instead
of after it.  The second frame is thus compared with a gfn that is 1G
off, and the audit calls BUG() on a p2m that is consistent.

Move the advance and the continue out of the loop.

Fixes: 270ed5c14abe ("1GB Page Table Support for HVM Guest 2/3")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index e3b733541293..f96732f52729 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -1083,9 +1083,9 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
                                        m2pfn);
                             BUG();
                         }
-                        gfn += 1 << (L3_PAGETABLE_SHIFT - PAGE_SHIFT);
-                        continue;
                     }
+                    gfn += 1 << (L3_PAGETABLE_SHIFT - PAGE_SHIFT);
+                    continue;
                 }
 
                 l2e = map_l2t_from_l3e(l3e[i3]);
-- 
2.56.1


