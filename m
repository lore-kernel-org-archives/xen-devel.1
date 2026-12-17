Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36964606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=23cHTi06
Received: from list by lists.xenproject.org with outflank-mailman.1538072.1717252 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ1-0003Am-L5; Thu, 17 Dec 2026 19:54:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538072.1717252; Thu, 17 Dec 2026 19:54:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZ1-0003Ae-HQ; Thu, 17 Dec 2026 19:54:55 +0000
Received: by outflank-mailman (input) for mailman id 1538072;
 Thu, 17 Dec 2026 19:54:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZ0-00030O-16
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:54:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHYz-00A4Pf-2n
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:54:53 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243dfe-2eae-0a2a0a5409dd-0a2a4504d9a6-16
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:52 +0100
Received: from [52.101.53.6]
 (helo=BL0PR03CU003.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e0b-b57f-0a2a45040019-3465350606cc-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:52 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:54:50 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:54:50 +0000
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
 b=asQWLF4IvARtN+k2JOxWHG6/tjfNlJDHzP6gWxMCslvSu43Rmtl4kOCuyST9/NhMWzSRdWlkrKFcKZPyLL+SL9T9RIoSkxQJXyB9s5lBFUZB3NWWCzAHvMtq3z8QPmeEm5Brrqic0Mc+aJ6yz0kmRBf+q0QimONdWfK5eTECmUfzX14IgimhpqreL/BcRCMbpaWcYwRR2nUWpBdWAOSZCLbgRASfIOFX9Db/50T+Hd4XjsB1DbjxFZu4jEGYg19IWGloMHLGMJdXjMgb1xCJEv9C9ofkiOQnHF9u+WxiTt0Ta1I8FSTKlwEM2yQ2WxUXn1L2FmnGP+8508nhIdh4wA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=V0jQp7a+3PMHJ4FlMKrf9Rgf7/jvV1Qfy5pxTDhLXVI=;
 b=k0juLVurxo6o88OJ8Kk9mMXksOz+P/IpqYlf9JZqCEIbn8u21Ll0zCxqv1sk4ZVKr9yvC4HrTNoAgNP83olHXPIGzOMnhyW0ocv4sSsGGXlZxPXN3Ne/kiK1/pxUknwLQc93Bu1vRXjjbE79TAXzewvzMEEEs8f2fxNBarUw/lQ3I7iAEnsr6S+bGyv/9w4u+PRsK7ViJYESrmz9ZtyaQr23Eyl3Poxyh+aIiVT6XdCKxOnvsWRi+jZZUepMfZ8SU6mPmoDEMvFnR0P7BjrdilBqIVZUR9bHfYA11KLCqHwmkqqBKXjnzKHaj0Nj/QAPDQi8jehqL8huI6+NuYh9tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=V0jQp7a+3PMHJ4FlMKrf9Rgf7/jvV1Qfy5pxTDhLXVI=;
 b=23cHTi06aAnikeG6P4Vo9DprzVD/GmxEimxfAPYFSwmwS9WhEw8nTRguPa8I3ZMEloQ6YJ/yxtW85sbE6O4TgrWTXvpAB5sOmr1qlJInN6RgpPfqfv8grlTTg4i0bN+NlvGQFFSstj0neFdIjprlEhirusnsNjcW9u6qBhCcHYw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 01/39] x86/p2m-pt: only update the IOMMU for the host p2m
Date: Thu, 17 Dec 2026 20:50:23 +0100
Message-ID: <20261217195101.15369-2-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0156.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:54::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 01b915a1-63aa-44ef-1068-08df5c779c17
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|5023799004|11063799006|261026140227099003|261021123027099003|261026121527099003|261009223027099003|261022105027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	g7x89Y39ctpowyS8w2RE3il0qA3KarQjvfvBZ5Znxt07S42/iT2qnrrTs9CcsyqAFLjZVNH5XfUBiyxbypNHTgLq+1siy3w2NsRj8ns5o9SebjydJahgNlAE7JVgjbqTbx+CWeZHTgZOZwq5emiUikyfKTA7F6s8A4GSMAH9Z2wMcGE+M/8QGQCm7w9rJmY/5pgj6UEq+AdbAIRImeUJ0+5yBkFQQMml93g/yiTA21IKhY8cnAblzPQ5NlY61GOqrO21jPbqCELsfefOYlZrcqiOK/w0O0vdQUH2CUlw+ziVV/NYBpFDWtZMg/SzKRh7b7uWu/qghT0yrDLXu/sZERUn9wBqifW6C3/oGyMZlhUbYSs5xnsV84NYkvV1v0uL1yUMcuCdroCxfvlug6usKGiQMU6kZ5uPqVTxawS+0DK8VhF184wqnEb6pxsTxxDahOUwtTQM2IXNZg6nbJ3zyWqWeB5njmIiNRKBJY+kn7FjgqKW6oTmDw9HMtt0J7mHYdfyjWJ0747BUfvcdKJO8f7gMAUBntYBBOkmM1SfAKFUhIis7wDTiRJClLrOsCd35uJOwWLEuPCiGm1LnYFEsxpSe9lCIX4Sio1qHkct66MtLqau4ynBVYD7gGpF/81Qh2/WaWjv/AinsyQGILDNUAPOnp15+4QtbfrX+sWUXis=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(5023799004)(11063799006)(261026140227099003)(261021123027099003)(261026121527099003)(261009223027099003)(261022105027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?qG/LEDtR3I/ua9JgfeGrCp8BVyQpdIVWKXa0qkLLW+aBW9rfPSQNpDzkNv9l?=
 =?us-ascii?Q?BA6a0GL329HPRG7BKe05i6dqEusSrkdSm+YAuDaqan7LrybAe3ZqWSS2r1TM?=
 =?us-ascii?Q?GK/aS+mNwJpOLNOII6FIPjm6mS1EPWod3RFofkCnvyJswD6gLdOeWiAZA8fa?=
 =?us-ascii?Q?7BfUVsRqIB8AZw/ZlsgN6m2CzX+LwJARn+RoC/QEC4BAr13joTYpeIDaoted?=
 =?us-ascii?Q?kyMYO/x1D1gJYYpVwQvglFz7hWjeB4tgPioIzfQnZU66XiEusexPGdrDDOvD?=
 =?us-ascii?Q?UtmjAIuy064xWwWuqS6G7PgzPrBhXTEG2jQoEmPil3GOEaNXQM1gtv3eKXuI?=
 =?us-ascii?Q?Hq+PWW7hZK+WaUC9ljegKjp3jCBAi1YHNdRKDq9FR8KAJCIe5+poyJ0ICSUL?=
 =?us-ascii?Q?jlEaT4e8sJ7A/kofy+ArkLVcTeOxGnwsoAhRKVwEn/vi2wI1PClXseS6DrK7?=
 =?us-ascii?Q?Kb6m+OoOlFYYDMidYvOvQNZXId8RC0mAqfIIuow8dHT3hzBfOV9lOaFbAiyS?=
 =?us-ascii?Q?U2zOC2f5QQbBmSS78ufuwkOygRcHhhA8FCMJESJF393JCJ6Dk0jfe8nhzHcs?=
 =?us-ascii?Q?g1v1jPeYKacYuU3J2a7Hv1sXRn8UP9TdiEWbvPOwvFcl57V4VzFBAiyAtRYt?=
 =?us-ascii?Q?OjoZgxMaxzLueNsGRgDdffddhBfQjvoEfx2LUtqRUmR2998qRdBcOP/wj96D?=
 =?us-ascii?Q?6vWaKHy880BcW32S0dqm132IQR87gno4Yw//Zw8bnIPN0KsFcFkUnO95Pprg?=
 =?us-ascii?Q?Z6AQfdJRGOVoPSTHnHN+9jUoMRTZ8LLLqlzWTlwUaR3bwcgLMzJQf8kswmh4?=
 =?us-ascii?Q?7qquINjuhZ7oDMI91SsqrBgN4QNZESvRuai4/yw9Dpl8e6m8yzhOH4uF8GpZ?=
 =?us-ascii?Q?Xufcbjp9VovhXxKGiMqOenWwzB4EtbMy3k4CQm+QPajbwaURgiDfo5kMjFcg?=
 =?us-ascii?Q?UeDCBJyMEcVjzvmzkyZdG8F5uerF6rxTIS+MOm1uZUdWa4WooUhTRsxHFo+v?=
 =?us-ascii?Q?1D9BxAI+y7Pk7D2PABriXNSDwqboxmHOZecg+nhQJnLo2ZzfS736P6ZgyLCe?=
 =?us-ascii?Q?h866b8DSz6Z9n1rWP8BI+6M/NlziK6J+v0BGsNAn3/Po+IQaCrv1GLsOcUKh?=
 =?us-ascii?Q?0T2vGOtDP129p6y4mXWMrPz4KMTpoPwRyuIeFcHPvRlZk/BpDPDHPEtcYro6?=
 =?us-ascii?Q?TvvL/8ojauz9z+oNgU0wz3dxGXVUj2vEQn3u4nWi8W6dRMVuCRrB+jO5gtFl?=
 =?us-ascii?Q?rp7IHTQbZWciUImzLVw6XFo3vojL8DN4XDxdW0EEXbzYfWTi22uwB2CMqk8r?=
 =?us-ascii?Q?lfxLda/QGkhDP47ekuS/shnG/I5TT6hp7X6SN89QCP+SXpqPDuhNqHqHmmpw?=
 =?us-ascii?Q?+zECw0Ug/A2PeBfDZmYYAzkKNZTJqsSjBmt/Pn0iaEFujZrYf8cXgtN3p5wG?=
 =?us-ascii?Q?qTtsAWPpB2W/zYacCI8ZC5pxgrnurT2Ujh1tbVXzOpSUkdj+Kcn7jE58/6Bb?=
 =?us-ascii?Q?XMiU75RNjw2r/qGH0rad99OUwWOZypq55OGPOvnEF+3gHaoaXBtpNcbPtDVF?=
 =?us-ascii?Q?jrj7ksS3afesLwxhQP1WtfhrrHkbKghw4/3ozvRNUQE0BJxlVWagq1zBVW0S?=
 =?us-ascii?Q?YD79Bj0pdg2+egYt5xDgt0e0mVLrx7sdnBQW5Y5aCF2lbAzxjYZbNaHVRpVg?=
 =?us-ascii?Q?+NQ97UXr+KBGiJjwVazwll13im0VRG2FVeQsGL+xxFMmcsp+?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 01b915a1-63aa-44ef-1068-08df5c779c17
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:54:50.1220
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EY/YK582ya/IJLnRtXqOsUBOSiWK1+Dm/C1EOFFSID7qOAhgOLgEINw8ohUok8NM2RnL8P8guQuEX9Jo/X8gsg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-ebf023/1797537292-C32CCB50-497F1B21/0/0
X-purgate-type: clean
X-purgate-size: 1435
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Devices are assigned to a domain, not to an L2 guest running inside it.
The IOMMU translates their DMA by the gfns of the domain, so its page
tables have to reflect the host p2m and nothing else.

p2m-pt.c updates the IOMMU page tables for any p2m it sets a mapping in,
the nested p2ms included.  A nested page fault of an SVM guest thus maps
a frame at an L2 gfn there, over what the domain has at that address.

EPT only updates the IOMMU for the host p2m.  Do the same here.

Fixes: dd6de3ab9985 ("Implement Nested-on-Nested.")
Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index fc1b1c5467fd..a83660c38379 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -747,7 +747,8 @@ p2m_pt_set_entry(struct p2m_domain *p2m, gfn_t gfn_, mfn_t mfn,
          && (gfn + (1UL << page_order) - 1 > p2m->max_mapped_pfn) )
         p2m->max_mapped_pfn = gfn + (1UL << page_order) - 1;
 
-    if ( need_iommu_pt_sync(p2m->domain) &&
+    /* The IOMMU only reflects the host p2m. */
+    if ( p2m_is_hostp2m(p2m) && need_iommu_pt_sync(p2m->domain) &&
          (iommu_old_flags != iommu_pte_flags || old_mfn != mfn_x(mfn)) )
         rc = iommu_pte_flags
              ? iommu_legacy_map(d, _dfn(gfn), mfn, 1UL << page_order,
-- 
2.56.1


