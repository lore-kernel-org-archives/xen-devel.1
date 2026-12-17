Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A82C606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iTIP2sIU
Received: from list by lists.xenproject.org with outflank-mailman.1538238.1717532 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaV-0007ZM-SR; Thu, 17 Dec 2026 19:56:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538238.1717532; Thu, 17 Dec 2026 19:56:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaV-0007Z8-Le; Thu, 17 Dec 2026 19:56:27 +0000
Received: by outflank-mailman (input) for mailman id 1538238;
 Thu, 17 Dec 2026 19:56:25 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaT-0007JQ-Nf
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaT-001wrA-4Q
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:25 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e4c-8faa-0a2a0a5109dd-0a2a45088758-38
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:24 +0100
Received: from [52.101.56.52]
 (helo=BN1PR04CU002.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e67-f659-0a2a45080019-3465383420d9-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:24 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:20 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:20 +0000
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
 b=MY6XVnHx5oL03gti7QDyin77IzxVil6zHFNWbCMwH461di+sOLoPPiOvBOOyp1SU9XmIj82W3yqym217/HVWlVnfKmUcxd89YAMArcncsdBbPT5r4eEH8Vb3e+qkrG1hO0LVADV0AEANWCj/qWQTApDuaQfWSA8f4R1mDPDQS1QC81Ii5UBYg7u4VWJXSN+utKHG3+ke2ZyqB+u0gntVrSwSNWYAopJGqa3UaKLI8GPoNnefJB/5k0dJ2cpdSeC3oKUgaQvsUu1XEurpFbpfOTJyQNZS7iT2Njr0fdEINH+m/WpidyvZFsPc8BZhBemxEdVNRFhRjR5bqqCihI3yDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VxQosO/1ZqhIbGa5JjIQbHP6ZKK1DnABgUOlQFN7JYw=;
 b=OhQyV7Y8iU1SemjibPnPJGFzDvI/98PbGDkzhrUKKvfu52O+ZxRQ6Qs8uuR2Kq1BCdnHY0By7uO60M0fYnka+eW2u9JIhyONQoqO4buEhBbwm/vYylAziSfaylcGOBNwjw58HO88VKF1ISzEtEJWL0zHz11b3+Oc8FV/z89kuZCVyZnCdE1wlr+PTngZ0c5OTbn7v9PITmjIfNseyt4vecrI1FBtHvmAmWilywhFOZAp2VyqpKaf1CMJasdzC+G28qYxj32r8aaYTXMBByCjGm39rB+kUCPTC26AUY563Yf/0ituWBcBRA21/mQDirzWxP2K8DOSs0mZasdoCf2Slw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VxQosO/1ZqhIbGa5JjIQbHP6ZKK1DnABgUOlQFN7JYw=;
 b=iTIP2sIUwzcm97yh20uGZb7jW2NHWozDkGq41txiMyYUWrbKpsBmDnlhz93k3SxPBgCCFJEj6V0B6vTsBRZogGzZPY4bF5CtJGmZF7whhjg1MZ2jYkCGusIGsTXJSm3K2vOUuDdxeXXcH2ry/ewBQevJubRl4+v+7SYkG32g22I=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 32/39] x86/p2m-pt: don't flush TLBs after entry recalc
Date: Thu, 17 Dec 2026 20:50:54 +0100
Message-ID: <20261217195101.15369-33-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0036.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:46::15) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: 73318af1-e900-4558-a398-08df5c77d23c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|5023799004|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026140227099003|261022075727099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	at86URh8YKXymehri7q87rh8ZiRI6emaFVpSP7FtZwBDfiI2+O17soYKMb8AZ2R7YCbSPZ19baqqp640QxzAxt5hju0kSCIfG+S1YP1uVEF5FK5Zn0KZ8++8ezkyJ5pDrlTYAVCgvxvCt/ZnaIBRmQtp30ZVj+gGRBaAO0Bql48FnvN4HvUXxEbI/5XQDnZkXLUociY294JVe2OxeD7FfwlW6KtXVyQT8px28r13IWh5e+w/5Mq63Kw4ddmrXQqVgb3qlcNvifr//QscNXcA/cad1EydNETHrbrNx/Om0KFBvdrWSO+aWe10xrh/u3Ie1iH22E1DbQWKRz6lDCXesyowsvT9apG4UQawBTjzzTn7qVzZX6AUVbHYpfafs9IPgCYogJVMSEoaomfsQdQhIqKE+zivdyNLK8d6avheEg6J1Q0SHMxVlFjTNkkyZGGJcSG2uMMzHLq3K3AtuVomgEWhP4x3dg5AAuQEu29J2IEeoEmaozMwedWx8rCptjhwUqJ/eD76s1hjaiUpM1fTnAnrmQOAqihLUgnF01zO9RV60GnOZjnBhFJKprBHdJpbhVPvFIUK4ZVd600WwjrzfRsgIVvMQM6VIvAm+A7ZuuDOf+QHn0wNh1ah2kBNHHuAzNuuOeBSNfOdxN8KT8P6awDgf2NdMtjafgkB8Caa3U0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261022075727099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?aqmn/MN345Dzn4KxOkuueYq7kWxMgwn235MG1UwFDAqz69cyzpc9dUDRuetD?=
 =?us-ascii?Q?bLGQCY2NXeX+RUdT9aOsOvcCdJdutmCfNMelmT6PPmd2q8BYa32KvPZuAUUT?=
 =?us-ascii?Q?qL6FGNj4UOyNs8z7XMDpkJ81j8avZFqrJdSESJh3+TP8W27LWrmnwwTpkA3B?=
 =?us-ascii?Q?pnsi62Coxx27Sd2LbRZ+8pogiAgHY+jfU87l/FHIo1BlN3cPqMpF+l+wh92w?=
 =?us-ascii?Q?RwtaIO72UC5pMEv4dwZsstRtY3JPJBwn17JgZL8i6GODAiH8nt22hXu98UiO?=
 =?us-ascii?Q?N3UuyYrLidhdjCDrghq4zyj2OZh/OSAwj3d7atdlQPmz6F7t35qWZDUz7zeZ?=
 =?us-ascii?Q?OKsPa4E9PdQy0XC3RkzHx/yokD8tZRqz9YsfwHqresM3baY+zAL4eX3kARSs?=
 =?us-ascii?Q?WjYrdE9s9mfhHIhS7Tizwg5kYOklPiuIt43MjXNKXui2ovoMaiIcr9WNXc/K?=
 =?us-ascii?Q?1RIoyY2qoQVkyKZeDzjEl2eQunp4aXc1gA4ad8yVSBb1PbjJIm4syVDi0P86?=
 =?us-ascii?Q?s2GtdPHKjrlOqr+v82gjwJDf9fTV0OBRJ9LzqRhpyZQvt97kAO5BwqtWlFFj?=
 =?us-ascii?Q?Z/K9nDADXMhWV4uOLTzSO986mP35rsi3kFTTd1x/6YzLaXRaA0WfQZmuQI5Z?=
 =?us-ascii?Q?+iXU5+apWUQtBtNkbEK4kQ6FBZKK+Np63T8ayXkRmqxmWCtN3deH4E2kBg3N?=
 =?us-ascii?Q?FhTw+nPRFuOZmZC6++AMcOSY97V63T8No8ek7rQ6+owEbNxz/rN4LQWhOM53?=
 =?us-ascii?Q?PIBnpPPG/scm3w91c7FMyDk3zqEaHSQfXfZo4ijVi33mQjXIOuvF1Obahvoi?=
 =?us-ascii?Q?4SR9A6M3kkbLlVmTSFw8mFK9GOTfrn5MFRrkEJGdlfUXLnboKRY+IxnsUr0u?=
 =?us-ascii?Q?LWQaySISCeDGosZ2NijHGl3eG4c1SB03Shc2fBPVwRArnQrG+Rytj5CjasPA?=
 =?us-ascii?Q?1amarhquJMz87c3Ti4pHH73rCAep0w1IPIBhO3olZWy12J8/GV5+z3X7p8dm?=
 =?us-ascii?Q?3pGxdTyRMu0hnF73EXWXinqkSTYQlf727iT+A/9qasngHlJQdZx0qOiUAajJ?=
 =?us-ascii?Q?g7un/hxjIXP1hJ2VFhN4O6CFf9c5XGQ0t7nuDFniZixDBpTObZbLtbBycF4h?=
 =?us-ascii?Q?IUqsEphFgGvj3mgNC8342Ot0bQ2doqTf4WwzXTKBWILBncYdoscNeWl2RTco?=
 =?us-ascii?Q?1p8jn5oFwIoXgaxzhLi/1OiB1c2aJnYSxPmHXZTdE4LGlDi5eiQCutkhJfeo?=
 =?us-ascii?Q?JI6MoxD/EGxnM6AnhJNtZ1DNtVwuZtXcqCJwBH8iEaFvqoFA9k1tYxM8nO5L?=
 =?us-ascii?Q?HHeD0lgAEMm5DDQOAHDcITgxFnac8wl+YLSfxeWnoHwZa7BIU64qeMH0QaVW?=
 =?us-ascii?Q?Kv6Cy+jJV9Wq4CtzxEgC6m78PBoyrPc2mePQau+7EUqgEIZJHRT9ltb6Aw3u?=
 =?us-ascii?Q?jRHjDDSsJa3+OucAq1rN+giepnn6SjvBN5Q3S6RspLvYg3YO5Uu+heUuERlm?=
 =?us-ascii?Q?s1ihwO3TN4vxIcjf22FlpKdwktCnqnMyuxmOUac+rCcm/IM00Uf7CZXEZ+fD?=
 =?us-ascii?Q?af0wP482M0emkrYSGwD3pJnyfw2uxLlLYBvZjgdwazRYYUfqEWUzll3Azm2x?=
 =?us-ascii?Q?AWH/aXI5qkCRzbyiYjUvJGZvZ4S2JDkQ1oJpEEPVmC2cvkCnSM4tOCZs5qVK?=
 =?us-ascii?Q?1LHPQO4+0v/MQsSPOQKdDzt/lQ6ZgK33QUXPXDH/0LSt/Ykk?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73318af1-e900-4558-a398-08df5c77d23c
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:20.9160
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V6PElCTvrdxMhgLKjG4WvaKGuGwo1c+XOVcFGTkwp0VhMXQcEFbTcMjR2Kp+iO+GyxeeIGJxScnnROWgQ2cRpA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-c1860d/1797537384-D554C87B-E0B2EDCC/0/0
X-purgate-type: clean
X-purgate-size: 2412
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

write_p2m_entry() requests a TLB flush whenever the entry it replaces is
present.  That includes an entry marked for re-calculation, which has
its U flag clear: the writes that re-calculate an entry and clear its
mark.  EPT flushes nothing there.

Such a flush isn't needed.  Every guest access is a user access at the
nested level, so no access can use a marked entry: a cached copy of it
can only fault.  The processor then drops the cached copy and walks the
tables again.  The AMD64 Architecture Programmer's Manual, volume 2
(24593, rev. 3.46), has:

 - 15.25.5 "Nested Table Walk": "A table walk for the guest page itself
   is always treated as a user access at the nested page table level".
 - 5.5.3 "TLB Management": "If a table entry is updated to remove a page
   access constraint, such as removing supervisor, read-only, and/or
   no-execute restrictions, an invalidation is not required because the
   hardware will automatically detect the changes."
 - 5.5.3 again: "On current AMD64 processors, when any type of page
   fault exception is encountered by the MMU, any cached upper-level
   entries that lead to the faulting entry are flushed (along with the
   TLB entry, if already cached) and the table walk is repeated to
   confirm the page fault using the table entries in memory."

Xen doesn't enable the Guest Mode Execute Trap extension, which changes
how the U flag of a nested entry is interpreted (15.25.14).

Request no flush for a write over a marked entry.  The flush requested
when an entry gets marked stays.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index 498374bb42c9..ad07ff7b5b05 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -126,7 +126,11 @@ static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
     else
         safe_write_pte(p, new);
 
-    if ( oflags & _PAGE_PRESENT )
+    /*
+     * No flush for an entry marked for re-calculation: no access can use it,
+     * and the processor drops a cached copy when it faults on it.
+     */
+    if ( (oflags & _PAGE_PRESENT) && !_needs_recalc(oflags) )
         p2m_tlb_flush_request(p2m);
 
     if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
-- 
2.56.1


