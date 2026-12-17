Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D0A2606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=RxARV4Qx
Received: from list by lists.xenproject.org with outflank-mailman.1538295.1717586 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHas-0002ML-2q; Thu, 17 Dec 2026 19:56:50 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538295.1717586; Thu, 17 Dec 2026 19:56:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHar-0002Kh-Hw; Thu, 17 Dec 2026 19:56:49 +0000
Received: by outflank-mailman (input) for mailman id 1538295;
 Thu, 17 Dec 2026 19:56:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHap-0001rm-5o
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHao-00ARBJ-Io
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:46 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e6e-2eae-0a2a0a5409dd-0a2a4508baf8-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:46 +0100
Received: from [40.93.194.51]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e78-f659-0a2a45080019-285dc2331222-8
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:46 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV3PR12MB9233.namprd12.prod.outlook.com
 (2603:10b6:408:194::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 19:56:38 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:38 +0000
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
 b=q/e52XxINaEcFemf7krw7NqEpb/tfQ9tCniy73uraHYuRIr6ugSRy6Xo3LcjFwEcxmLwuIVCrypGjaOphE7Sx9TF4xx0s+rZsHHyR94/HF6G1TU2C6/x0UDVRKsDlS2ShpH34hgK62XylhWwOKeWPJARHq+AgVe0ltXIXShTyONJ18dzIaQx2yhryC2KaQFnN/TGciiCnonx6WROh4d0O6XjcYz4DHUNxmh2I30jFHSJ2HVsy5u2bEW/8EhL03NimWRfQvKBXCPp6MogqPADl5zr369+j/8LjNeUrKi2aB3xLDSRaUlEp+IXk0DbP30oZOW3FfwJgSmMg5tZCC0XXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W3vS248Gp+bzafk7ftC8neqPVmUEdaU2iKIDasEpqhY=;
 b=yptjpkWrwzw5NUpcND1Su5opo0mjDsFkWegeUcUTa7vWyClHspT/OySiL8zXrEbVqDIpAjsffzgrts0TR7Ico8gKTiUGmvRKkS7n0ub/+hEHe2IDHYc5nlXN01k+2+mZrDW/SmBfq4NMFJeeOu6NLBEHLXAyUdwH15T3kv9MFvMOKB+rfShWdHm9S4nd57orEfC4oSXpLDExj9BE5ACKopPpl0A8QW28zh076e+lVXkUAhlWo+pHkLbU8seMcLUIDUGu3NWgEd7aMqk4CJUwC1WnoAK9xIuwEttSODRJAjTMvPEAWMcmV5NQV7tV3XYdv/VsxUecIIODjgngMNKSrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W3vS248Gp+bzafk7ftC8neqPVmUEdaU2iKIDasEpqhY=;
 b=RxARV4QxgWvJC10IAJWTvrg3YCscyu7o6x48F/qOkZJuT+1uiA6UE4my3WPgR3Dp9jRgglYTKERpSdC3V/1HPrw9evYq6gwMcCwTMeM52y7gLCEmTjkRd17UCU1pKYdMlQP0Wg9PVVDRUvSU0hd3+i8vT91xFPZTHO1SzokfgoA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Tamas K Lengyel <tamas@tklengyel.com>,
	Tim Deegan <tim@xen.org>
Subject: [PATCH 39/39] x86/p2m: call the shared page-table operations directly
Date: Thu, 17 Dec 2026 20:51:01 +0100
Message-ID: <20261217195101.15369-40-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MAD0EPF00000907.ESPP292.PROD.OUTLOOK.COM
 (2603:10b6:140::331) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV3PR12MB9233:EE_
X-MS-Office365-Filtering-Correlation-Id: 773a0909-d1dd-4f43-7f58-08df5c77dc99
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261021123027099003|261102123227099003|261021121427099003|261009221227099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	x8Cl4xWk8GZ66gdBbhLdczRj0JhAAiK9zS3Is/aQCwBZRKF1GXPouiINXs08GUWlRS8LsUyyMs3BkYxNN+Uc+S+ON64X+nCRe+rlQl8SbBxVIFPykqw57oVjxRAn6uL7viIkJPMvJ7+PLEKFrLoRCWFTY+6Xv9lb0OqUsx2dZZY0ucOyrttJEP3ameI17Oh5Baz5NagqxA9gTnMxWXSSAVowsZDfRhtkJ/l/lCogC4ij9H3Y0TFmxvBewo5v6mojienpiw7dOJYmvTuKy1TKX2cS+yE6tgsoZK/qC6Qrbr4i9jJXYPTT+kc4G8tYXscsciH5hxQbqqcZ6wYu6suSo5a9h9mNTi6NmLSFn5Zbcn/1tt/LgJ0QnCt3g/ENkpQsKh0JrwP1evFNe38ARBGerBQ/xmfOm/CHQ39PgoLr1tTrcitJ89JIs6L08g791Poc46EoXdj9BX9ymzlbCc3A7cciAgAqeeB0jLVogSen8Q29alqCsNJQdJ7DM2VYCAtaZ2BUMICMTnXB8t7+zeX44Se2rOoWrLoh4qfpP5ADFEmUjK3DvtBzM9eUsiwJe7MURCw9EO6KWnsLmTU05iQ6yFobfiyryL72xzDen7EpwubVP3fTmSWv6QBuadjL7MVNZiqI/SPXaBjCBMJ4nI0iCIvKaGbIDkh6hUU/JsoTLNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009221227099003)(261009223027099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZLutWYJizwHUUemoksx5kQlvE9y/JkZd5RyF+66pMQuCxXbjbzKG52mgkgQo?=
 =?us-ascii?Q?UzFE6IB8pazGEyp0vyDuNDUkLlj9zxgWkHpEsF9UDVOqiFPo2EXD8hhHuGId?=
 =?us-ascii?Q?+qLEIg5L6X3kST4EhdrankH5Wgvl8yJWQY9dBpxSZ0G7cA+ej1OMli3ksDgR?=
 =?us-ascii?Q?JyGkjLtzKl1bwiNFRmMGXNyKClnI+AHW06Ug1tDcGLIoviH/OPUZ1ek7HAt3?=
 =?us-ascii?Q?qLhesxU/Yd2HhVJzMR/rliOHiIcafR6o1r2F5wVBghL9l/FYeGtXAMAGfFI9?=
 =?us-ascii?Q?mhgqm/m5n7ATsA51NgW80bm67wLlx9VN6RGihMf0wmj3iiMSEieSISk1Qjqf?=
 =?us-ascii?Q?r08xWZcRr+gAZ3DomiAZQBLqKcf7crrLfiucSxQF2pcbA316ZrUsPCmmllum?=
 =?us-ascii?Q?KUvKWjpxD2UwSEaaIudYOxWxxitE7STOxXoLlDNTf9IdeLPk2pV53JuXDbmQ?=
 =?us-ascii?Q?BQBSIwG+q7XXUO2NZCz4YD+JINeOPMeBuPGzcl4+o9wcK35qDbfAuC0DIiEG?=
 =?us-ascii?Q?EolC+1cfU4NYUrskFdIA/omXPRqxt/kG3XINJmQBWETuVDVmbiaJif9lUIA9?=
 =?us-ascii?Q?LL+/Fhqm0zEd1xdU3KoLcx4J9PFdZcAlB5W3y6jA6mE3Ng13d60ApJiNTFQx?=
 =?us-ascii?Q?CIIkw5wSgPFy7mOm7t/zNyP8tNavwLshse/M7ThIWC+OGkzcJ0fDQdYvWkiT?=
 =?us-ascii?Q?9TfmTtvGDN0fqRn4Bq0bFRLszNkwqVe4qgnWQZNrtuu4yANACnwM1xVThOHY?=
 =?us-ascii?Q?eYbTjgGPfCPVD0+YvuXArzl72iwQrIaSGhfVKIdrd/sw2ODYYTtG9VJUJcpU?=
 =?us-ascii?Q?wPsV/vvnj7lhAAYeboVAtMqnHAqNlvXrRqh3teekf9G/m+KidFY/nTcpFCRe?=
 =?us-ascii?Q?p+zwL5rJTSzUUi18zQ1H3r5nGro+h2bVqCgvXHvWkB9I9AIhClakIsNTg18B?=
 =?us-ascii?Q?i+72r0xASVJ+7jjhOWbWLscj9E8QaW8MtRBcMFhMMqS0Z8dBPMUudteqkJ1O?=
 =?us-ascii?Q?6G94gv6quKnog52RFUysGE/kMfSkhdxJTWU8X58L+cVJ51teVjEN3XBVm0Xx?=
 =?us-ascii?Q?LTMIREJ+U6cienlrb8Oul4Km9mDN7Nh8pRFAXohlBzBAgJzBqZF5t5hDoZ4X?=
 =?us-ascii?Q?V9GVGfvwesyd/NQRSZYXONc9l179jIs+0UhApG35PQIe7z98qjqps2B0UBZX?=
 =?us-ascii?Q?YvoYidEJazEsPgGreTjpIGT4zY3ZbtW243EcGZ1+676nT3jj3DH29+LxWqNm?=
 =?us-ascii?Q?yT++cHNeCOVThsmCp/wskKfVh/fcAnwZt86seBoYnOYwDqn6JNo+79ksXVuR?=
 =?us-ascii?Q?g61KNFuhz4lCJxrv0jyBa56q5FeOnoxL1fEx1ZPeAanthkCE+kHxlQHtrRL6?=
 =?us-ascii?Q?M9E1mHOM30VJB/OrC8KPgqwimM/BNo/6/aK2jJp+9oaGsuNgNWX1RFc2SCxS?=
 =?us-ascii?Q?muQP+B+IrFGoWKmxZ9lofnArf8PzLSSI9DDZSawjeAGIXhfYYUR3PMbL+T0J?=
 =?us-ascii?Q?y8XTxuSej5V2UKeam70RM1Jk30wW7i/63eeXPnYk/oVRXCfcIW7FI3lkQfQV?=
 =?us-ascii?Q?FOYHD+T8UmQ36aCReGIYF8/4h7YBC+BLE1dd8W6UtxyDJPoDUNXIn1M2hr33?=
 =?us-ascii?Q?CAbp+ge2apK/wF7dJCpEOlUNzLBUIsUWaxspM/dNIqUE31YGH2bBfyjFp5Ll?=
 =?us-ascii?Q?O447dBFOQl9aNa/gVPBtDfVnYF51idiS2tFxac33Wne3i/2n?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 773a0909-d1dd-4f43-7f58-08df5c77dc99
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:38.3433
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UxicQkAppF7UBYwZPI8VHyKk65JMRIy3mWtsvRwpvKjp/BBorAjUwJSXKiE6DLnE+f63PWbatiFny7Ij5Dhm5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9233
X-purgate-ID: tlsNG-c1860d/1797537406-CC37587B-75F5CE4D/0/0
X-purgate-type: clean
X-purgate-size: 38018
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The set_entry, get_entry, recalc, change_entry_type_global and
change_entry_type_range hooks of p2m_domain have a single implementation
now.  Each format sets them to a wrapper that only calls the shared
function.  The same goes for memory_type_changed, which only EPT sets.

Call the shared functions directly, and drop the six pointers and the
wrappers.  p2m_memory_type_changed() calls the shared function for a
format with a memory_type hook.  The unused type arguments of the two
type changes go with the wrappers.

No functional change intended.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/hvm/hvm.c           |  3 +-
 xen/arch/x86/include/asm/p2m.h   | 23 ----------
 xen/arch/x86/mm/altp2m.c         | 19 ++++----
 xen/arch/x86/mm/hap/nested_hap.c |  1 -
 xen/arch/x86/mm/mem_access.c     | 27 ++++++------
 xen/arch/x86/mm/mem_paging.c     | 10 ++---
 xen/arch/x86/mm/mem_sharing.c    | 27 ++++++------
 xen/arch/x86/mm/p2m-ept.c        | 57 ------------------------
 xen/arch/x86/mm/p2m-pod.c        | 19 ++++----
 xen/arch/x86/mm/p2m-pt.c         | 48 +-------------------
 xen/arch/x86/mm/p2m.c            | 76 ++++++++++++++------------------
 xen/arch/x86/mm/shadow/hvm.c     |  8 ++--
 12 files changed, 94 insertions(+), 224 deletions(-)

diff --git a/xen/arch/x86/hvm/hvm.c b/xen/arch/x86/hvm/hvm.c
index fb4b906ea761..1708d9259bf5 100644
--- a/xen/arch/x86/hvm/hvm.c
+++ b/xen/arch/x86/hvm/hvm.c
@@ -1953,7 +1953,8 @@ int hvm_hap_nested_page_fault(paddr_t gpa, unsigned long gla,
             {
                 bool sve;
 
-                p2m->get_entry(p2m, _gfn(gfn), &p2mt, &p2ma, 0, NULL, &sve);
+                p2m_tbl_get_entry(p2m, _gfn(gfn), &p2mt, &p2ma, 0, NULL,
+                                  &sve);
 
                 if ( !sve && altp2m_vcpu_emulate_ve(curr) )
                 {
diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index ef30c9385b43..5c178dfeef8a 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -334,32 +334,9 @@ struct p2m_domain {
     void (*write)(struct p2m_domain *p2m, unsigned long gfn, p2m_pte_t *p,
                   p2m_pte_t new, unsigned int level);
 
-    int                (*set_entry)(struct p2m_domain *p2m,
-                                    gfn_t gfn,
-                                    mfn_t mfn, unsigned int page_order,
-                                    p2m_type_t p2mt,
-                                    p2m_access_t p2ma,
-                                    int sve);
-    mfn_t              (*get_entry)(struct p2m_domain *p2m,
-                                    gfn_t gfn,
-                                    p2m_type_t *p2mt,
-                                    p2m_access_t *p2ma,
-                                    p2m_query_t q,
-                                    unsigned int *page_order,
-                                    bool *sve);
-    int                (*recalc)(struct p2m_domain *p2m,
-                                 unsigned long gfn);
     void               (*enable_hardware_log_dirty)(struct p2m_domain *p2m);
     void               (*disable_hardware_log_dirty)(struct p2m_domain *p2m);
     void               (*flush_hardware_cached_dirty)(struct p2m_domain *p2m);
-    void               (*change_entry_type_global)(struct p2m_domain *p2m,
-                                                   p2m_type_t ot,
-                                                   p2m_type_t nt);
-    int                (*change_entry_type_range)(struct p2m_domain *p2m,
-                                                  p2m_type_t ot, p2m_type_t nt,
-                                                  unsigned long first_gfn,
-                                                  unsigned long last_gfn);
-    void               (*memory_type_changed)(struct p2m_domain *p2m);
 
     /*
      * P2M updates may require TLBs to be flushed (invalidated).
diff --git a/xen/arch/x86/mm/altp2m.c b/xen/arch/x86/mm/altp2m.c
index 0bc9b9ad2f52..0af5d3e32981 100644
--- a/xen/arch/x86/mm/altp2m.c
+++ b/xen/arch/x86/mm/altp2m.c
@@ -171,7 +171,7 @@ int altp2m_get_effective_entry(struct p2m_domain *ap2m, gfn_t gfn, mfn_t *mfn,
                                p2m_type_t *t, p2m_access_t *a,
                                bool prepopulate)
 {
-    *mfn = ap2m->get_entry(ap2m, gfn, t, a, 0, NULL, NULL);
+    *mfn = p2m_tbl_get_entry(ap2m, gfn, t, a, 0, NULL, NULL);
 
     /* Check host p2m if no valid entry in alternate */
     if ( !mfn_valid(*mfn) && !p2m_is_hostp2m(ap2m) )
@@ -197,7 +197,8 @@ int altp2m_get_effective_entry(struct p2m_domain *ap2m, gfn_t gfn, mfn_t *mfn,
             /* Override the altp2m entry with its default access. */
             *a = ap2m->default_access;
 
-            rc = ap2m->set_entry(ap2m, gfn_aligned, mfn_aligned, page_order, *t, *a, 1);
+            rc = p2m_tbl_set_entry(ap2m, gfn_aligned, mfn_aligned, page_order,
+                                   *t, *a, 1);
             if ( rc )
                 return rc;
         }
@@ -538,7 +539,7 @@ int p2m_change_altp2m_gfn(struct domain *d, unsigned int idx,
 
     if ( gfn_eq(new_gfn, INVALID_GFN) )
     {
-        mfn = ap2m->get_entry(ap2m, old_gfn, &t, &a, 0, NULL, NULL);
+        mfn = p2m_tbl_get_entry(ap2m, old_gfn, &t, &a, 0, NULL, NULL);
         rc = mfn_valid(mfn)
              ? p2m_remove_entry(ap2m, old_gfn, mfn, PAGE_ORDER_4K)
              : 0;
@@ -555,8 +556,8 @@ int p2m_change_altp2m_gfn(struct domain *d, unsigned int idx,
     if ( rc )
         goto out;
 
-    if ( !ap2m->set_entry(ap2m, old_gfn, mfn, PAGE_ORDER_4K, t, a,
-                          (current->domain != d)) )
+    if ( !p2m_tbl_set_entry(ap2m, old_gfn, mfn, PAGE_ORDER_4K, t, a,
+                            (current->domain != d)) )
     {
         rc = 0;
 
@@ -701,9 +702,9 @@ int p2m_set_suppress_ve_multi(struct domain *d,
             sve->first_error = err; /* Save the first error code */
         }
 
-        if ( !err && (err = p2m->set_entry(p2m, _gfn(start), mfn,
-                                           PAGE_ORDER_4K, t, a,
-                                           sve->suppress_ve)) &&
+        if ( !err && (err = p2m_tbl_set_entry(p2m, _gfn(start), mfn,
+                                              PAGE_ORDER_4K, t, a,
+                                              sve->suppress_ve)) &&
              !sve->first_error )
         {
             sve->first_error_gfn = start; /* Save the gfn of the first error */
@@ -755,7 +756,7 @@ int p2m_get_suppress_ve(struct domain *d, gfn_t gfn, bool *suppress_ve,
     if ( ap2m )
         p2m_lock(ap2m);
 
-    mfn = p2m->get_entry(p2m, gfn, &t, &a, 0, NULL, suppress_ve);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &t, &a, 0, NULL, suppress_ve);
     if ( !mfn_valid(mfn) )
         rc = -ESRCH;
 
diff --git a/xen/arch/x86/mm/hap/nested_hap.c b/xen/arch/x86/mm/hap/nested_hap.c
index 88ac69d5d3fe..3ba3ade82ec7 100644
--- a/xen/arch/x86/mm/hap/nested_hap.c
+++ b/xen/arch/x86/mm/hap/nested_hap.c
@@ -67,7 +67,6 @@ nestedhap_fix_p2m(struct vcpu *v, struct p2m_domain *p2m,
     mfn_t mfn;
 
     ASSERT(p2m);
-    ASSERT(p2m->set_entry);
     ASSERT(p2m_locked_by_me(p2m));
 
     /*
diff --git a/xen/arch/x86/mm/mem_access.c b/xen/arch/x86/mm/mem_access.c
index e55e53f44c78..730536e96472 100644
--- a/xen/arch/x86/mm/mem_access.c
+++ b/xen/arch/x86/mm/mem_access.c
@@ -57,7 +57,7 @@ static int _p2m_get_mem_access(struct p2m_domain *p2m, gfn_t gfn,
     }
 
     gfn_lock(p2m, gfn, 0);
-    mfn = p2m->get_entry(p2m, gfn, &t, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &t, &a, 0, NULL, NULL);
     gfn_unlock(p2m, gfn, 0);
 
     if ( mfn_eq(mfn, INVALID_MFN) )
@@ -149,14 +149,15 @@ bool p2m_mem_access_check(paddr_t gpa, unsigned long gla,
         p2m = p2m_get_hostp2m(d);
 
     /* First, handle rx2rw conversion automatically.
-     * These calls to p2m->set_entry() must succeed: we have the gfn
-     * locked and just did a successful get_entry(). */
+     * These calls to p2m_tbl_set_entry() must succeed: we have the gfn
+     * locked and just did a successful lookup. */
     gfn_lock(p2m, gfn, 0);
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &p2ma, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &p2ma, 0, NULL, NULL);
 
     if ( npfec.write_access && p2ma == p2m_access_rx2rw )
     {
-        rc = p2m->set_entry(p2m, gfn, mfn, PAGE_ORDER_4K, p2mt, p2m_access_rw, -1);
+        rc = p2m_tbl_set_entry(p2m, gfn, mfn, PAGE_ORDER_4K, p2mt,
+                               p2m_access_rw, -1);
         ASSERT(rc == 0);
         gfn_unlock(p2m, gfn, 0);
         return true;
@@ -164,8 +165,8 @@ bool p2m_mem_access_check(paddr_t gpa, unsigned long gla,
     else if ( p2ma == p2m_access_n2rwx )
     {
         ASSERT(npfec.write_access || npfec.read_access || npfec.insn_fetch);
-        rc = p2m->set_entry(p2m, gfn, mfn, PAGE_ORDER_4K,
-                            p2mt, p2m_access_rwx, -1);
+        rc = p2m_tbl_set_entry(p2m, gfn, mfn, PAGE_ORDER_4K,
+                               p2mt, p2m_access_rwx, -1);
         ASSERT(rc == 0);
     }
     gfn_unlock(p2m, gfn, 0);
@@ -185,14 +186,14 @@ bool p2m_mem_access_check(paddr_t gpa, unsigned long gla,
         else
         {
             gfn_lock(p2m, gfn, 0);
-            mfn = p2m->get_entry(p2m, gfn, &p2mt, &p2ma, 0, NULL, NULL);
+            mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &p2ma, 0, NULL, NULL);
             if ( p2ma != p2m_access_n2rwx )
             {
                 /* A listener is not required, so clear the access
                  * restrictions.  This set must succeed: we have the
-                 * gfn locked and just did a successful get_entry(). */
-                rc = p2m->set_entry(p2m, gfn, mfn, PAGE_ORDER_4K,
-                                    p2mt, p2m_access_rwx, -1);
+                 * gfn locked and just did a successful lookup. */
+                rc = p2m_tbl_set_entry(p2m, gfn, mfn, PAGE_ORDER_4K,
+                                       p2mt, p2m_access_rwx, -1);
                 ASSERT(rc == 0);
             }
             gfn_unlock(p2m, gfn, 0);
@@ -269,7 +270,7 @@ static int p2m_set_altp2m_mem_access(struct domain *d, struct p2m_domain *hp2m,
      * Inherit the old suppress #VE bit value if it is already set, or set it
      * to 1 otherwise
      */
-    return ap2m->set_entry(ap2m, gfn, mfn, PAGE_ORDER_4K, t, a, -1);
+    return p2m_tbl_set_entry(ap2m, gfn, mfn, PAGE_ORDER_4K, t, a, -1);
 }
 
 static int set_mem_access(struct domain *d, struct p2m_domain *p2m,
@@ -292,7 +293,7 @@ static int set_mem_access(struct domain *d, struct p2m_domain *p2m,
         mfn_t mfn = p2m_get_gfn_type_access(p2m, gfn, &t, &_a,
                                             P2M_ALLOC, NULL, false);
 
-        rc = p2m->set_entry(p2m, gfn, mfn, PAGE_ORDER_4K, t, a, -1);
+        rc = p2m_tbl_set_entry(p2m, gfn, mfn, PAGE_ORDER_4K, t, a, -1);
     }
 
     return rc;
diff --git a/xen/arch/x86/mm/mem_paging.c b/xen/arch/x86/mm/mem_paging.c
index 33929b526ab9..ea651a3b39ca 100644
--- a/xen/arch/x86/mm/mem_paging.c
+++ b/xen/arch/x86/mm/mem_paging.c
@@ -107,7 +107,7 @@ void p2m_mem_paging_populate(struct domain *d, gfn_t gfn)
 
     /* Fix p2m mapping */
     gfn_lock(p2m, gfn, 0);
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
     /* Allow only nominated or evicted pages to enter page-in path */
     if ( p2mt == p2m_ram_paging_out || p2mt == p2m_ram_paged )
     {
@@ -171,7 +171,7 @@ void p2m_mem_paging_resume(struct domain *d, struct vm_event_st *rsp)
         gfn_t gfn = _gfn(rsp->u.mem_access.gfn);
 
         gfn_lock(p2m, gfn, 0);
-        mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+        mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
         /*
          * Allow only pages which were prepared properly, or pages which
          * were nominated but not evicted.
@@ -217,7 +217,7 @@ static int nominate(struct domain *d, gfn_t gfn)
 
     gfn_lock(p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
 
     /* Check if mfn is valid */
     if ( !mfn_valid(mfn) )
@@ -278,7 +278,7 @@ static int evict(struct domain *d, gfn_t gfn)
     gfn_lock(p2m, gfn, 0);
 
     /* Get mfn */
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
     if ( unlikely(!mfn_valid(mfn)) )
         goto out;
 
@@ -344,7 +344,7 @@ static int prepare(struct domain *d, gfn_t gfn,
 
     gfn_lock(p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
 
     ret = -ENOENT;
     /* Allow missing pages */
diff --git a/xen/arch/x86/mm/mem_sharing.c b/xen/arch/x86/mm/mem_sharing.c
index 5c7a0ff30e8b..79c64315777c 100644
--- a/xen/arch/x86/mm/mem_sharing.c
+++ b/xen/arch/x86/mm/mem_sharing.c
@@ -1418,7 +1418,7 @@ int relinquish_shared_pages(struct domain *d)
         if ( !atomic_read(&d->shr_pages) )
             break;
 
-        mfn = p2m->get_entry(p2m, _gfn(gfn), &t, &a, 0, NULL, NULL);
+        mfn = p2m_tbl_get_entry(p2m, _gfn(gfn), &t, &a, 0, NULL, NULL);
         if ( mfn_valid(mfn) && p2m_is_shared(t) )
         {
             /* Does not fail with ENOMEM given "destroy" is set to true */
@@ -1428,8 +1428,9 @@ int relinquish_shared_pages(struct domain *d)
              * unshare.  Must succeed: we just read the old entry and
              * we hold the p2m lock.
              */
-            set_rc = p2m->set_entry(p2m, _gfn(gfn), INVALID_MFN, PAGE_ORDER_4K,
-                                    p2m_invalid, p2m_access_rwx, -1);
+            set_rc = p2m_tbl_set_entry(p2m, _gfn(gfn), INVALID_MFN,
+                                       PAGE_ORDER_4K, p2m_invalid,
+                                       p2m_access_rwx, -1);
             ASSERT(!set_rc);
             count += 0x10;
         }
@@ -1606,8 +1607,8 @@ int mem_sharing_fork_page(struct domain *d, gfn_t gfn, bool unsharing)
 
     put_gfn(parent, gfn_l);
 
-    return p2m->set_entry(p2m, gfn, new_mfn, PAGE_ORDER_4K, p2m_ram_rw,
-                          p2m->default_access, -1);
+    return p2m_tbl_set_entry(p2m, gfn, new_mfn, PAGE_ORDER_4K, p2m_ram_rw,
+                             p2m->default_access, -1);
 }
 
 static int bring_up_vcpus(struct domain *cd, struct domain *d)
@@ -1812,8 +1813,8 @@ static int copy_special_pages(struct domain *cd, struct domain *d)
             new_mfn = page_to_mfn(page);
             set_gpfn_from_mfn(mfn_x(new_mfn), value);
 
-            rc = p2m->set_entry(p2m, _gfn(value), new_mfn, PAGE_ORDER_4K,
-                                p2m_ram_rw, p2m->default_access, -1);
+            rc = p2m_tbl_set_entry(p2m, _gfn(value), new_mfn, PAGE_ORDER_4K,
+                                   p2m_ram_rw, p2m->default_access, -1);
             if ( rc )
                 return rc;
         }
@@ -1833,8 +1834,8 @@ static int copy_special_pages(struct domain *cd, struct domain *d)
         if ( !gfn_eq(new_gfn, INVALID_GFN) )
         {
             /* if shared_info is mapped to a different gfn just remove it */
-            rc = p2m->set_entry(p2m, new_gfn, INVALID_MFN, PAGE_ORDER_4K,
-                                p2m_invalid, p2m->default_access, -1);
+            rc = p2m_tbl_set_entry(p2m, new_gfn, INVALID_MFN, PAGE_ORDER_4K,
+                                   p2m_invalid, p2m->default_access, -1);
             if ( rc )
                 return rc;
         }
@@ -1842,8 +1843,8 @@ static int copy_special_pages(struct domain *cd, struct domain *d)
         if ( !gfn_eq(old_gfn, INVALID_GFN) )
         {
             /* now map it to the same gfn as the parent */
-            rc = p2m->set_entry(p2m, old_gfn, new_mfn, PAGE_ORDER_4K,
-                                p2m_ram_rw, p2m->default_access, -1);
+            rc = p2m_tbl_set_entry(p2m, old_gfn, new_mfn, PAGE_ORDER_4K,
+                                   p2m_ram_rw, p2m->default_access, -1);
             if ( rc )
                 return rc;
 
@@ -1965,8 +1966,8 @@ int mem_sharing_fork_reset(struct domain *d, bool reset_state,
             continue;
 
         /* forked memory is 4k, not splitting large pages so this must work */
-        rc = p2m->set_entry(p2m, gfn, INVALID_MFN, PAGE_ORDER_4K,
-                            p2m_invalid, p2m_access_rwx, -1);
+        rc = p2m_tbl_set_entry(p2m, gfn, INVALID_MFN, PAGE_ORDER_4K,
+                               p2m_invalid, p2m_access_rwx, -1);
         ASSERT(!rc);
 
         put_page_alloc_ref(page);
diff --git a/xen/arch/x86/mm/p2m-ept.c b/xen/arch/x86/mm/p2m-ept.c
index 1f8ab281fc25..bee3c51341ad 100644
--- a/xen/arch/x86/mm/p2m-ept.c
+++ b/xen/arch/x86/mm/p2m-ept.c
@@ -205,39 +205,6 @@ int epte_get_entry_emt(struct domain *d, gfn_t gfn, mfn_t mfn,
     return X86_MT_UC;
 }
 
-/*
- * Resolve deliberately mis-configured (EMT field set to an invalid value)
- * entries in the page table hierarchy for the given GFN:
- * - calculate the correct value for the EMT field,
- * - if marked so, re-calculate the P2M type,
- * - propagate EMT and re-calculation flag down to the next page table level
- *   for entries not involved in the translation of the given GFN.
- * Returns:
- * - negative errno values in error,
- * - zero if no adjustment was done,
- * - a positive value if at least one adjustment was done.
- */
-static int cf_check resolve_misconfig(struct p2m_domain *p2m, unsigned long gfn)
-{
-    return p2m_tbl_recalc(p2m, gfn);
-}
-
-static int cf_check
-ept_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
-              unsigned int order, p2m_type_t p2mt, p2m_access_t p2ma,
-              int sve)
-{
-    return p2m_tbl_set_entry(p2m, gfn_, mfn, order, p2mt, p2ma, sve);
-}
-
-/* Read ept p2m entries */
-static mfn_t cf_check ept_get_entry(
-    struct p2m_domain *p2m, gfn_t gfn_, p2m_type_t *t, p2m_access_t *a,
-    p2m_query_t q, unsigned int *page_order, bool *sve)
-{
-    return p2m_tbl_get_entry(p2m, gfn_, t, a, q, page_order, sve);
-}
-
 void ept_walk_table(struct domain *d, unsigned long gfn)
 {
     struct p2m_domain *p2m = p2m_get_hostp2m(d);
@@ -288,24 +255,6 @@ out:
     return;
 }
 
-static void cf_check ept_change_entry_type_global(
-    struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt)
-{
-    p2m_tbl_change_entry_type_global(p2m);
-}
-
-static int cf_check ept_change_entry_type_range(
-    struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt,
-    unsigned long first_gfn, unsigned long last_gfn)
-{
-    return p2m_tbl_change_entry_type_range(p2m, first_gfn, last_gfn);
-}
-
-static void cf_check ept_memory_type_changed(struct p2m_domain *p2m)
-{
-    p2m_tbl_memory_type_changed(p2m);
-}
-
 static void ept_sync_domain_prepare(struct p2m_domain *p2m)
 {
     struct domain *d = p2m->domain;
@@ -538,12 +487,6 @@ int ept_p2m_init(struct p2m_domain *p2m)
     /* The hooks. */
     p2m->adjust_perms = ept_adjust_perms;
     p2m->memory_type = ept_memory_type;
-    p2m->set_entry = ept_set_entry;
-    p2m->get_entry = ept_get_entry;
-    p2m->recalc = resolve_misconfig;
-    p2m->change_entry_type_global = ept_change_entry_type_global;
-    p2m->change_entry_type_range = ept_change_entry_type_range;
-    p2m->memory_type_changed = ept_memory_type_changed;
     p2m->tlb_flush = ept_tlb_flush;
 
     /* Set the memory type used when accessing EPT paging structures. */
diff --git a/xen/arch/x86/mm/p2m-pod.c b/xen/arch/x86/mm/p2m-pod.c
index 0935ee8c4796..c722c2392617 100644
--- a/xen/arch/x86/mm/p2m-pod.c
+++ b/xen/arch/x86/mm/p2m-pod.c
@@ -536,8 +536,8 @@ decrease_reservation(struct domain *d, gfn_t gfn, unsigned int order)
         p2m_access_t a;
         p2m_type_t t;
         unsigned int cur_order;
-        mfn_t mfn = p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, &cur_order,
-                                   NULL);
+        mfn_t mfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0,
+                                      &cur_order, NULL);
 
         n = 1UL << min(order, cur_order);
         if ( p2m_is_pod(t) )
@@ -611,7 +611,8 @@ decrease_reservation(struct domain *d, gfn_t gfn, unsigned int order)
         p2m_access_t a;
         unsigned int cur_order;
 
-        mfn = p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, &cur_order, NULL);
+        mfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, &cur_order,
+                                NULL);
         if ( order < cur_order )
             cur_order = order;
         n = 1UL << cur_order;
@@ -755,8 +756,8 @@ p2m_pod_zero_check_superpage(struct p2m_domain *p2m, gfn_t gfn)
         unsigned long k;
         const struct page_info *page;
 
-        mfn = p2m->get_entry(p2m, gfn_add(gfn, i), &type, &a, 0,
-                             &cur_order, NULL);
+        mfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &type, &a, 0,
+                                &cur_order, NULL);
 
         /*
          * Conditions that must be met for superpage-superpage:
@@ -920,8 +921,8 @@ p2m_pod_zero_check(struct p2m_domain *p2m, const gfn_t *gfns, unsigned int count
     {
         p2m_access_t a;
 
-        mfns[i] = p2m->get_entry(p2m, gfns[i], types + i, &a,
-                                 0, NULL, NULL);
+        mfns[i] = p2m_tbl_get_entry(p2m, gfns[i], types + i, &a,
+                                    0, NULL, NULL);
 
         /*
          * If this is ram, and not a pagetable or a special page, and
@@ -1062,7 +1063,7 @@ p2m_pod_emergency_sweep(struct p2m_domain *p2m)
     for ( i = gfn_x(p2m->pod.reclaim_single); i > 0 ; i-- )
     {
         p2m_access_t a;
-        (void)p2m->get_entry(p2m, _gfn(i), &t, &a, 0, NULL, NULL);
+        (void)p2m_tbl_get_entry(p2m, _gfn(i), &t, &a, 0, NULL, NULL);
         if ( p2m_is_pageable(t) )
         {
             gfns[j] = _gfn(i);
@@ -1326,7 +1327,7 @@ mark_populate_on_demand(struct domain *d, unsigned long gfn_l,
         p2m_access_t a;
         unsigned int cur_order;
 
-        p2m->get_entry(p2m, gfn_add(gfn, i), &ot, &a, 0, &cur_order, NULL);
+        p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &ot, &a, 0, &cur_order, NULL);
         n = 1UL << min(order, cur_order);
         if ( p2m_is_pod(ot) )
         {
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index c9531b8116a8..8dfcf728d332 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -31,17 +31,6 @@
 #define P2M_BASE_FLAGS \
         (_PAGE_PRESENT | _PAGE_USER | _PAGE_DIRTY | _PAGE_ACCESSED)
 
-/*
- * Handle possibly necessary P2M type re-calculation (U flag clear for a
- * present entry) for the entries in the page table hierarchy for the given
- * GFN. Propagate the re-calculation flag down to the next page table level
- * for entries not involved in the translation of the given GFN.
- */
-static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
-{
-    return p2m_tbl_recalc(p2m, gfn);
-}
-
 #ifdef CONFIG_SHADOW_PAGING
 /*
  * The shadows of the old entry are dropped first, and the shadow tables are
@@ -79,37 +68,7 @@ static void cf_check shadow_write(struct p2m_domain *p2m,
 }
 #endif
 
-/* Returns: 0 for success, -errno for failure */
-static int cf_check
-p2m_pt_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
-                 unsigned int page_order, p2m_type_t p2mt, p2m_access_t p2ma,
-                 int sve)
-{
-    return p2m_tbl_set_entry(p2m, gfn_, mfn, page_order, p2mt, p2ma, sve);
-}
-
-static mfn_t cf_check
-p2m_pt_get_entry(struct p2m_domain *p2m, gfn_t gfn_,
-                 p2m_type_t *t, p2m_access_t *a, p2m_query_t q,
-                 unsigned int *page_order, bool *sve)
-{
-    return p2m_tbl_get_entry(p2m, gfn_, t, a, q, page_order, sve);
-}
-
-static void cf_check p2m_pt_change_entry_type_global(
-    struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt)
-{
-    p2m_tbl_change_entry_type_global(p2m);
-}
-
-static int cf_check p2m_pt_change_entry_type_range(
-    struct p2m_domain *p2m, p2m_type_t ot, p2m_type_t nt,
-    unsigned long first_gfn, unsigned long last_gfn)
-{
-    return p2m_tbl_change_entry_type_range(p2m, first_gfn, last_gfn);
-}
-
-/* Set up the p2m function pointers for pagetable format */
+/* The layout of an entry, which NPT and shadow paging share. */
 static void p2m_pt_init(struct p2m_domain *p2m)
 {
     p2m->root_level = 4;
@@ -132,11 +91,6 @@ static void p2m_pt_init(struct p2m_domain *p2m)
     p2m->mmio_mask = _PAGE_UCM;
     p2m->mmio_ro_mask = _PAGE_UC;
     p2m->sp_pat_mask = _PAGE_PSE_PAT;
-    p2m->set_entry = p2m_pt_set_entry;
-    p2m->get_entry = p2m_pt_get_entry;
-    p2m->recalc = do_recalc;
-    p2m->change_entry_type_global = p2m_pt_change_entry_type_global;
-    p2m->change_entry_type_range = p2m_pt_change_entry_type_range;
 }
 
 #ifdef CONFIG_AMD_SVM
diff --git a/xen/arch/x86/mm/p2m.c b/xen/arch/x86/mm/p2m.c
index 4bedc855b1ca..5aea5408a628 100644
--- a/xen/arch/x86/mm/p2m.c
+++ b/xen/arch/x86/mm/p2m.c
@@ -80,7 +80,7 @@ int p2m_is_logdirty_range(struct p2m_domain *p2m, unsigned long start,
 static void change_entry_type_global(struct p2m_domain *p2m,
                                      p2m_type_t ot, p2m_type_t nt)
 {
-    p2m->change_entry_type_global(p2m, ot, nt);
+    p2m_tbl_change_entry_type_global(p2m);
     /* Don't allow 'recalculate' operations to change the logdirty state. */
     if ( ot != nt )
         p2m->global_logdirty = (nt == p2m_ram_logdirty);
@@ -123,29 +123,20 @@ void p2m_change_entry_type_global(struct domain *d,
     p2m_unlock(hostp2m);
 }
 
-/* There's already a memory_type_changed() in asm/mtrr.h. */
-static void _memory_type_changed(struct p2m_domain *p2m)
-{
-    if ( p2m->memory_type_changed )
-        p2m->memory_type_changed(p2m);
-    else
-        ASSERT_UNREACHABLE();
-}
-
 bool p2m_memory_type_changed(struct domain *d)
 {
     struct p2m_domain *hostp2m = p2m_get_hostp2m(d);
 
     /*
-     * The p2m memory_type_changed hook will be the same for the host p2m or
-     * the altp2ms, do the check early and return if not set.
+     * Only a format deriving a memory type for its entries needs a
+     * re-calculation.  The host p2m and the altp2ms are of the same format.
      */
-    if ( !hostp2m->memory_type_changed )
+    if ( !hostp2m->memory_type )
         return false;
 
     p2m_lock(hostp2m);
 
-    _memory_type_changed(hostp2m);
+    p2m_tbl_memory_type_changed(hostp2m);
 
 #ifdef CONFIG_ALTP2M
     if ( unlikely(altp2m_active(d)) )
@@ -159,7 +150,7 @@ bool p2m_memory_type_changed(struct domain *d)
                 struct p2m_domain *altp2m = d->arch.altp2m_p2m[i];
 
                 p2m_lock(altp2m);
-                _memory_type_changed(altp2m);
+                p2m_tbl_memory_type_changed(altp2m);
                 p2m_unlock(altp2m);
             }
         }
@@ -317,12 +308,12 @@ mfn_t p2m_get_gfn_type_access(struct p2m_domain *p2m, gfn_t gfn,
     /* Grab the lock here, don't release until put_gfn */
     gfn_lock_if(locked, p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, t, a, q, page_order, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, t, a, q, page_order, NULL);
 
     /* Check if we need to fork the page */
     if ( (q & P2M_ALLOC) && p2m_is_hole(*t) &&
          !mem_sharing_fork_page(p2m->domain, gfn, q & P2M_UNSHARE) )
-        mfn = p2m->get_entry(p2m, gfn, t, a, q, page_order, NULL);
+        mfn = p2m_tbl_get_entry(p2m, gfn, t, a, q, page_order, NULL);
 
     /* Check if we need to unshare the page */
     if ( (q & P2M_UNSHARE) && p2m_is_shared(*t) )
@@ -334,7 +325,7 @@ mfn_t p2m_get_gfn_type_access(struct p2m_domain *p2m, gfn_t gfn,
          */
         if ( mem_sharing_unshare_page(p2m->domain, gfn_x(gfn)) < 0 )
             mem_sharing_notify_enomem(p2m->domain, gfn_x(gfn), false);
-        mfn = p2m->get_entry(p2m, gfn, t, a, q, page_order, NULL);
+        mfn = p2m_tbl_get_entry(p2m, gfn, t, a, q, page_order, NULL);
     }
 
     if ( unlikely(p2m_is_broken(*t)) )
@@ -451,7 +442,7 @@ int p2m_set_entry(struct p2m_domain *p2m, gfn_t gfn, mfn_t mfn,
                                 (!hap || hap_has_2mb))
                                ? PAGE_ORDER_2M : PAGE_ORDER_4K;
 
-        set_rc = p2m->set_entry(p2m, gfn, mfn, order, p2mt, p2ma, -1);
+        set_rc = p2m_tbl_set_entry(p2m, gfn, mfn, order, p2mt, p2ma, -1);
         if ( set_rc )
             rc = set_rc;
 
@@ -561,8 +552,8 @@ p2m_remove_entry(struct p2m_domain *p2m, gfn_t gfn, mfn_t mfn,
     for ( i = 0; i < (1UL << page_order); )
     {
         unsigned int cur_order;
-        mfn_t mfn_return = p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0,
-                                          &cur_order, NULL);
+        mfn_t mfn_return = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0,
+                                             &cur_order, NULL);
 
         if ( p2m_is_any_ram(t) || p2m_is_broken(t)
              ? !mfn_valid(mfn) || !mfn_eq(mfn_add(mfn, i), mfn_return)
@@ -577,7 +568,7 @@ p2m_remove_entry(struct p2m_domain *p2m, gfn_t gfn, mfn_t mfn,
     {
         for ( i = 0; i < (1UL << page_order); i++ )
         {
-            p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, NULL, NULL);
+            p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, NULL, NULL);
             if ( !p2m_is_special(t) && !p2m_is_shared(t) )
             {
                 set_gpfn_from_mfn(mfn_x(mfn) + i, INVALID_M2P_ENTRY);
@@ -601,7 +592,7 @@ p2m_remove_entry(struct p2m_domain *p2m, gfn_t gfn, mfn_t mfn,
      */
     for ( i = 0; i < (1UL << page_order); ++i )
     {
-        p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, NULL, NULL);
+        p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0, NULL, NULL);
         if ( !p2m_is_hole(t) && !p2m_is_special(t) && !p2m_is_shared(t) )
         {
             set_gpfn_from_mfn(mfn_x(mfn) + i, gfn_x(gfn) + i);
@@ -668,8 +659,8 @@ p2m_add_page(struct domain *d, gfn_t gfn, mfn_t mfn,
     /* First, remove m->p mappings for existing p->m mappings */
     for ( i = 0; i < (1UL << page_order); i++ )
     {
-        omfn = p2m->get_entry(p2m, gfn_add(gfn, i), &ot,
-                              &a, 0, NULL, NULL);
+        omfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &ot,
+                                 &a, 0, NULL, NULL);
         if ( p2m_is_shared(ot) )
         {
             /* Do an unshare to cleanly take care of all corner cases. */
@@ -693,8 +684,8 @@ p2m_add_page(struct domain *d, gfn_t gfn, mfn_t mfn,
                 mem_sharing_notify_enomem(d, gfn_x(gfn) + i, false);
                 return rc;
             }
-            omfn = p2m->get_entry(p2m, gfn_add(gfn, i),
-                                  &ot, &a, 0, NULL, NULL);
+            omfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i),
+                                     &ot, &a, 0, NULL, NULL);
             ASSERT(!p2m_is_shared(ot));
         }
         if ( p2m_is_special(ot) )
@@ -754,7 +745,7 @@ p2m_add_page(struct domain *d, gfn_t gfn, mfn_t mfn,
             P2M_DEBUG("aliased! mfn=%#lx, old gfn=%#lx, new gfn=%#lx\n",
                       mfn_x(mfn_add(mfn, i)), gfn_x(ogfn),
                       gfn_x(gfn_add(gfn, i)));
-            omfn = p2m->get_entry(p2m, ogfn, &ot, &a, 0, NULL, NULL);
+            omfn = p2m_tbl_get_entry(p2m, ogfn, &ot, &a, 0, NULL, NULL);
             if ( p2m_is_ram(ot) && !p2m_is_paged(ot) )
             {
                 ASSERT(mfn_valid(omfn));
@@ -790,7 +781,8 @@ p2m_add_page(struct domain *d, gfn_t gfn, mfn_t mfn,
          */
         for ( i = 0; i < (1UL << page_order); ++i )
         {
-            omfn = p2m->get_entry(p2m, gfn_add(gfn, i), &ot, &a, 0, NULL, NULL);
+            omfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &ot, &a, 0, NULL,
+                                     NULL);
             if ( p2m_is_pod(ot) )
             {
                 BUG_ON(!pod_count);
@@ -843,7 +835,7 @@ int p2m_change_type_one(struct domain *d, unsigned long gfn_l,
 
     gfn_lock(p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, &pt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &pt, &a, 0, NULL, NULL);
     rc = likely(pt == ot)
          ? p2m_set_entry(p2m, gfn, mfn, PAGE_ORDER_4K, nt,
                          p2m->default_access)
@@ -911,10 +903,10 @@ static void change_type_range(struct p2m_domain *p2m,
          */
         ASSERT(invalidate_end <= max_pfn);
         if ( !invalidate_start && invalidate_end == max_pfn)
-            p2m->change_entry_type_global(p2m, ot, nt);
+            p2m_tbl_change_entry_type_global(p2m);
         else
-            rc = p2m->change_entry_type_range(p2m, ot, nt,
-                                              invalidate_start, invalidate_end);
+            rc = p2m_tbl_change_entry_type_range(p2m, invalidate_start,
+                                                 invalidate_end);
         if ( rc )
         {
             printk(XENLOG_G_ERR "Error %d changing Dom%d GFNs [%lx,%lx] from %d to %d\n",
@@ -1000,13 +992,13 @@ static int finish_type_change(struct p2m_domain *p2m,
     last_gfn = min(last_gfn, p2m->max_mapped_pfn);
     while ( gfn <= last_gfn )
     {
-        rc = p2m->recalc(p2m, gfn);
+        rc = p2m_tbl_recalc(p2m, gfn);
         /* A positive value means entries changed: success. */
         if ( rc > 0 )
             rc = 0;
         else if ( rc < 0 )
         {
-            gdprintk(XENLOG_ERR, "p2m->recalc failed! Dom%d gfn=%lx\n",
+            gdprintk(XENLOG_ERR, "re-calculation failed! Dom%d gfn=%lx\n",
                      p2m->domain->domain_id, gfn);
             break;
         }
@@ -1084,7 +1076,7 @@ static int set_typed_p2m_entry(struct domain *d, unsigned long gfn_l,
     }
 
     gfn_lock(p2m, gfn, order);
-    omfn = p2m->get_entry(p2m, gfn, &ot, &a, 0, &cur_order, NULL);
+    omfn = p2m_tbl_get_entry(p2m, gfn, &ot, &a, 0, &cur_order, NULL);
     if ( cur_order < order )
     {
         gfn_unlock(p2m, gfn, order);
@@ -1130,8 +1122,8 @@ static int set_typed_p2m_entry(struct domain *d, unsigned long gfn_l,
             for ( i = 0; i < (1UL << order); ++i )
             {
                 p2m_type_t t;
-                mfn_t cmfn = p2m->get_entry(p2m, gfn_add(gfn, i), &t, &a, 0,
-                                            NULL, NULL);
+                mfn_t cmfn = p2m_tbl_get_entry(p2m, gfn_add(gfn, i), &t, &a, 0,
+                                               NULL, NULL);
 
                 if ( !mfn_eq(cmfn, mfn_add(mfn, i)) || t != gfn_p2mt ||
                      a != access )
@@ -1224,7 +1216,7 @@ static int clear_mmio_p2m_entry(struct domain *d, unsigned long gfn_l,
         return -EIO;
 
     gfn_lock(p2m, gfn, order);
-    actual_mfn = p2m->get_entry(p2m, gfn, &t, &a, 0, &cur_order, NULL);
+    actual_mfn = p2m_tbl_get_entry(p2m, gfn, &t, &a, 0, &cur_order, NULL);
     if ( cur_order < order )
     {
         rc = cur_order + 1;
@@ -1269,7 +1261,7 @@ int p2m_add_identity_entry(struct domain *d, unsigned long gfn_l,
 
     gfn_lock(p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
 
     if ( p2mt == p2m_invalid || p2mt == p2m_mmio_dm )
         ret = p2m_set_entry(p2m, gfn, _mfn(gfn_l), PAGE_ORDER_4K,
@@ -1309,7 +1301,7 @@ int p2m_remove_identity_entry(struct domain *d, unsigned long gfn_l)
 
     gfn_lock(p2m, gfn, 0);
 
-    mfn = p2m->get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
+    mfn = p2m_tbl_get_entry(p2m, gfn, &p2mt, &a, 0, NULL, NULL);
     if ( p2mt == p2m_mmio_direct && mfn_x(mfn) == gfn_l )
     {
         ret = p2m_set_entry(p2m, gfn, INVALID_MFN, PAGE_ORDER_4K,
@@ -1348,7 +1340,7 @@ int set_shared_p2m_entry(struct domain *d, unsigned long gfn_l, mfn_t mfn)
         return -EIO;
 
     gfn_lock(p2m, gfn, 0);
-    omfn = p2m->get_entry(p2m, gfn, &ot, &a, 0, NULL, NULL);
+    omfn = p2m_tbl_get_entry(p2m, gfn, &ot, &a, 0, NULL, NULL);
     /* At the moment we only allow p2m change if gfn has already been made
      * sharable first */
     ASSERT(p2m_is_shared(ot));
diff --git a/xen/arch/x86/mm/shadow/hvm.c b/xen/arch/x86/mm/shadow/hvm.c
index 1a470dc9abc5..eef0ba392f5e 100644
--- a/xen/arch/x86/mm/shadow/hvm.c
+++ b/xen/arch/x86/mm/shadow/hvm.c
@@ -873,10 +873,10 @@ void sh_unshadow_for_p2m_change(
     default:
         /*
          * The following assertion is to make sure we don't step on 1GB host
-         * page support of HVM guest. Plus we rely on ->set_entry() to never
-         * be called with orders above PAGE_ORDER_2M, not even to install
-         * non-present entries (which in principle ought to be fine even
-         * without respective large page support).
+         * page support of HVM guest. Plus we rely on p2m_tbl_set_entry() to
+         * never be called with orders above PAGE_ORDER_2M, not even to
+         * install non-present entries (which in principle ought to be fine
+         * even without respective large page support).
          */
         ASSERT(!(oflags & _PAGE_PSE));
         break;
-- 
2.56.1


