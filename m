Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E43DE606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XjL19/dl
Received: from list by lists.xenproject.org with outflank-mailman.1538184.1717468 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaB-0004AU-90; Thu, 17 Dec 2026 19:56:07 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538184.1717468; Thu, 17 Dec 2026 19:56:07 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaB-0004A5-2g; Thu, 17 Dec 2026 19:56:07 +0000
Received: by outflank-mailman (input) for mailman id 1538184;
 Thu, 17 Dec 2026 19:56:06 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaA-00040S-3j
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHa9-00A4iD-GQ
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:05 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e2f-2eae-0a2a0a5409dd-0a2a4505c0c0-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:05 +0100
Received: from [40.93.196.8]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e53-4cb1-0a2a45050019-285dc40823a1-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:05 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:02 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:01 +0000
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
 b=UrwB2avvp8Hqhe9qNyC8ICNP8a9KBjmMWuEl7oX2MhaYrkPsvBtIfvapQSP7aRinSspJOjzqf1Yv1XQltTCtsZC+cg7JoGPDrfIRyXH2EzhkuK+HpWQmm34VQaOZnL1MTZaCMLs2MUL2FzRXh2rwszn36AGzbdQbb3gKDx7ELth78q+ZgVsDgot0/Zcr7bfm/MlqhyeQLhtLHeUwMtL7PY7Jbf+5/m/+TETY11z86tpP2VeOgIA55FoJ/u0EbM9vvhEjW+jTwv5yoDcXhZ+ol7c7m9CiUniZ3H/lEWONXy39DBVLjELD3JfnbQLvk/4DCCflBUozHF/8E1s+BueL9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JBEChlzUupDZaE9NOXwLh8PbBOtxmZBbE/am68UnVSs=;
 b=OohmEd9Mh0zjzwk1nLCRMSNxaPPBouynHPPwPksFHiH2jQu2+xwLsa71K8DDlCslaegUSypjYmCu3zl9u2NS2mJTpHx0d3NYWckjrhq1nYDlQR/5nFUdtBjfN5bB7L/XXB1ucLJvGZQSspRXmUU76r70e6UGu0Mxcj47bEzPm/oSYWTtqL4sBzEJtvRlqZaD5JI6OXXO4CmWh4Yq9F1pJsL5TZ6m+qg5aze1muMHi3OZf/Lhgek46eQc+lnwPdr7aZFp/giJbjb0O0Jr0LTQiTxLx4RibMGSSawWxuxASOjQ6lvha0LzV97hZl8OFT3GtHJIp44cza3aohmmI/4jtQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JBEChlzUupDZaE9NOXwLh8PbBOtxmZBbE/am68UnVSs=;
 b=XjL19/dlzRiGyAR6ykFEQtWBHIbdx99ZXmRwl1WWzmtylRpI6VJgZB2vBjuWLuERv5K7sEDMc0jQROLcWON7GQjwucCoMtJGvY/7gyshE7KwoWMG2I5oC5zZwC9P6aBowXIT5AJpwJWdiJE6nuhI2GWaTgpCM3EwyIrqP3EPic4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 25/39] x86/p2m: flush the TLBs for a nested NPT p2m as for the host p2m
Date: Thu, 17 Dec 2026 20:50:47 +0100
Message-ID: <20261217195101.15369-26-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CPBP307CA0024.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::10) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 25ca6eaa-53a9-4e4a-8fcc-08df5c77c6df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ilB0b6kPD7TjCw7mFafXB6q6p2+osWtEyXJdfQVF9nfn5qqZXgetvzug+S+DS/gcBGpQ+I0gSMo96zVJ4KrxqAL0XP168byLUrYmFUSawJQkJH3UrSsmjtHra9ERraYVMg39kOtNmVOtc+0MexW8lxVjNRZOh1wXETbBj1xj+l5NhPVA6rdUHy/hfrNDpumD4tOSUH3Sw2QUcAT8pZ7BH0XRvkrnTVMJp2BZSBjScYQX65B9eInoOBmI829B9mmIIbDn279ry2s4VUo7Qsewtt2z16CO8dXPgmktIR57ToIgEN11hwizIGUL6kphOQgXBevnIRLLZj01eaSr6oy8Ah4ICIfWvn7LnhhA740nHonQ95jkVpIpzxanfUT1Quwg/WZzPWRuOOkc/VDnsfjJJOjucZ4CBNERLTBUeld7SJPful+F7ivwIOF2FX0CCNRK2EKpv4d9igeIjOfPgY2D+xwfMwFEFeIOGltneDWwphf3qj3plIeqDZ8m4JtTi1d8u8kW60om/aPGt7fALS8rp7opgcP1TdotR/FsRB8RkFKkGX5gMExp6t3LMZEqERjGn3J5C2yu2HLb7RNaXh4feNaRAB8L2GOKDkHIw9mPKMGUcFR2/DzugogH3sB5k4jeIM5R3susFcxwYXcC3xWuBWdnkQktxTX+Wd1C3qy8cwQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?BXqj/rjRGBGKcxhB65MfT/+3lGupnOXnUNmU2FYOi6uY00eaFTKDt67e7DpG?=
 =?us-ascii?Q?Qt5fcGMx/dCTJ2sUH0l/vAsXnhdiYBrFefE/D51uEfl2ryGaw99eDgFDNW6F?=
 =?us-ascii?Q?/3p6ozsfbUysF0sO8DRIAExDHJOQnIDa6cQ1/8SszxY3j9Yu1WYxF09o8bJn?=
 =?us-ascii?Q?/SCSgqwnIYNS4IHm/AcOyRIERMwy1d35V+3v5CE3f9DpT73jgekS5brLdTZH?=
 =?us-ascii?Q?NQzkl4Qy4vvv/00dM5D5W4OqYYolEbzHEPHzT4uYaGeoEFh2gCCTYPdiBf35?=
 =?us-ascii?Q?h0kb6rx8IN8236Vo296eYWIIr1YHZMUvo7dcJ0dA+yTwatPhoPasmNSUlCMN?=
 =?us-ascii?Q?F46mP1eGV+07C0P1vavhKCso56rjeNrA1lRQ1cRPPlspL3PxI9xesoI1gKbY?=
 =?us-ascii?Q?CZBC8jGdfM8EKPc/5bwR7KiGOoHgGi6ZWGpQxW7zZpNc0irWi1DpBSrRFoy9?=
 =?us-ascii?Q?c0L0W7S5ObF5M1sh1H0h/vRHJ6L4RDQjrH1SJSks1hoNeHjVKU0o5eYGvO38?=
 =?us-ascii?Q?QRl8ELR0SJbgLSBBNXaK27x+mtW5xMlFPZN1zRqBBva9bbhG647JUTeyVTVU?=
 =?us-ascii?Q?aU2DFEthKOML2HXSGNr9A3+l5fCNUK2oCTqzMt7/FPo5kcgegxtan0VlSwKS?=
 =?us-ascii?Q?ZYZwgHS7w7wETT7cxT49IDhkCsFC3Mik08vQw7XL3rBGI1dZ6/Ko3jE7ikF/?=
 =?us-ascii?Q?B6FmFpmOaYo752pJcdfw8fG2sCJ8Lwa+Fe/VaogHcT5Yfd5abg43CdL/HHik?=
 =?us-ascii?Q?Rv7ZW6HdtuYA/sfD8uYPiPk2CjicMIKNaWoCLSCNLd4xokR5gH9OIm3otUv3?=
 =?us-ascii?Q?1DImwzrRmqQ+BH6D65NjUUJFl03/CIVppQWrGazqlMPw9H8MLJ2BEQb33GaY?=
 =?us-ascii?Q?fRXXlfZPYJoegc5LKkpUBbIqQqOVRs2hyI2JPZ1F4X0eUVesRYCiebE+i5SD?=
 =?us-ascii?Q?+FV2ZHNWshlABuo4TIO3UAieV05zA5FAgofzrgm6kjv38UE3feAQy8Ce2oGn?=
 =?us-ascii?Q?cAlRAFtqn/iejpcqhQ/HAaTztMvlGhF/vJOiyx2KWGVw+/mFJQmektW8tQH/?=
 =?us-ascii?Q?AoIEpLPmTLVvo+Ct3/5DyCf2Df0VZmVEEgA1+Rrb83rsK6SN3DEqWQcQXNk9?=
 =?us-ascii?Q?o2O7ZYu7V+8Gs8Svliuxe0V0NvFobR+ISBdK0GV3EzFAMGK1KLYlv119T37F?=
 =?us-ascii?Q?gDFRsbzMQNf+0ZWZz3XpIvC1cb/7JQhPEqMLULECmDbbnqBSCrTGl6YpswM2?=
 =?us-ascii?Q?VK4b5ssQnRpmLSoY8uMke7qcJosfnhxiYYt6Ff1x01Bxv/Ig+uInFq89Z1xI?=
 =?us-ascii?Q?5pUfnlBARNmpEoaljz9vDOEhP/T0jCbZBHaU/njtNO6UI8FDpRfqsKQtEOcY?=
 =?us-ascii?Q?1mlYU8Ywu+nBqUU2VZhGQDFtMTnYK34ff8zBKImkMGVtqJzbjd8bFa8UnHmh?=
 =?us-ascii?Q?APwCpWHochWz7e5ZH5X3Of+Hz59Ow4HO2yQsZutnTwIIQEK5lIUlBzvOEvTQ?=
 =?us-ascii?Q?tN+sEVSa1zz8xyyC/U466vcCE27CmGyF6lGPUX524+8Ru3KA65GkMVT2oPDD?=
 =?us-ascii?Q?BS7cZuI3TgqxanyzjIvZZsKioa3cF/e3tlPwUYnnIq5p/bAcLKMPF0r+2uZs?=
 =?us-ascii?Q?weAvEZIQuLMjsQMiEVD2SExj4BIlMGnzc8XyEAcv/28GJikEQSFw48uM0cgs?=
 =?us-ascii?Q?GQPp3Oyew15Xs2Nji1ZHesmX4syMHPDbn1jmoJrcCJB/pg4n?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 25ca6eaa-53a9-4e4a-8fcc-08df5c77c6df
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:01.8979
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sv/oSYPnymhRvCWlCcoF/qYWU7KVu28oyWMg4M3f1Ak4QEgGcI02xkfNO5D2bHXcVt4A9XLH8rWREeX2WUri5A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-c201ff/1797537365-F5AAF2A1-BB12BCC5/0/0
X-purgate-type: clean
X-purgate-size: 2649
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A write to the host p2m of a domain using NPT requests a TLB flush of
the CPUs the domain runs on, deferred to the unlock of the p2m.  A write
to a nested p2m flushes at once instead, once per entry, and only the
CPUs using that nested p2m.  With EPT a nested p2m is flushed like the
host one.

Stop installing a hook of their own on the nested p2ms, so that they
use the same one as the host p2m.  The flush is then deferred to the
unlock, and done once, on the CPUs the domain runs on.  Those include
the CPUs using the nested p2m.

The nested p2ms of a domain using shadow paging now get the shadow
hooks.  Nothing writes to them.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/include/asm/p2m.h   |  3 ---
 xen/arch/x86/mm/hap/nested_hap.c | 11 -----------
 xen/arch/x86/mm/nested.c         |  2 --
 3 files changed, 16 deletions(-)

diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index c7b8f247ae24..0bc9d684fdd2 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -922,9 +922,6 @@ void np2m_flush_base(struct vcpu *v, unsigned long np2m_base);
 void hap_p2m_init(struct p2m_domain *p2m);
 void shadow_p2m_init(struct p2m_domain *p2m);
 
-void cf_check nestedp2m_write_p2m_entry_post(
-    struct p2m_domain *p2m, unsigned int oflags);
-
 #ifdef CONFIG_ALTP2M
 
 /*
diff --git a/xen/arch/x86/mm/hap/nested_hap.c b/xen/arch/x86/mm/hap/nested_hap.c
index 255fba7e1cac..88ac69d5d3fe 100644
--- a/xen/arch/x86/mm/hap/nested_hap.c
+++ b/xen/arch/x86/mm/hap/nested_hap.c
@@ -54,17 +54,6 @@
  */
 
 
-/********************************************/
-/*        NESTED VIRT P2M FUNCTIONS         */
-/********************************************/
-
-void cf_check
-nestedp2m_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
-{
-    if ( oflags & _PAGE_PRESENT )
-        guest_flush_tlb_mask(p2m->domain, p2m->dirty_cpumask);
-}
-
 /********************************************/
 /*          NESTED VIRT FUNCTIONS           */
 /********************************************/
diff --git a/xen/arch/x86/mm/nested.c b/xen/arch/x86/mm/nested.c
index 03741ffae441..ce677fee35e6 100644
--- a/xen/arch/x86/mm/nested.c
+++ b/xen/arch/x86/mm/nested.c
@@ -37,8 +37,6 @@ int p2m_init_nestedp2m(struct domain *d)
             return -ENOMEM;
         }
         p2m->p2m_class = p2m_nested;
-        p2m->write_p2m_entry_pre = NULL;
-        p2m->write_p2m_entry_post = nestedp2m_write_p2m_entry_post;
         list_add(&p2m->np2m_list, &p2m_get_hostp2m(d)->np2m_list);
     }
 
-- 
2.56.1


