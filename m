Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22012606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qEf9FFIY
Received: from list by lists.xenproject.org with outflank-mailman.1538202.1717494 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaL-0005hv-Lf; Thu, 17 Dec 2026 19:56:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538202.1717494; Thu, 17 Dec 2026 19:56:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHaL-0005hZ-HT; Thu, 17 Dec 2026 19:56:17 +0000
Received: by outflank-mailman (input) for mailman id 1538202;
 Thu, 17 Dec 2026 19:56:16 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHaJ-0005Pc-Ry
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:56:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHaJ-00AR6u-8Q
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:56:15 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e3d-2eae-0a2a0a5409dd-0a2a4501e4ae-38
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:14 +0100
Received: from [52.101.43.45]
 (helo=SJ2PR03CU001.outbound.protection.outlook.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e5c-5bcc-0a2a45010019-34652b2d219b-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:56:14 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV1PR12MB049288.namprd12.prod.outlook.com
 (2603:10b6:408:511::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 19:56:11 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:56:11 +0000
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
 b=vwQiRDP/741b7SE2NBDxmXLt4ko/pDwlhsGnXnvvnv1VVbCiJRJIoZo1h6tQj4rkkhv7BRc2EGsnY7/zMS2G8uH3Yhqw+oGPzpBcFbVgijpG2TPMCTfeVsA9Thi24gPPRoOJo5S3XmMNtO08CMhSQbufCJ64TkAmIssFoew8faFlkGj8qnM5WODGuEJKTbL9Vh2vw8cj07bQ0jI0ECdn0qSv9dlXCC/aFkcBCAQxfSG5CqWpqt6gixeS2S3yQqXFDyP8o8fmpixy0raTjqboxfx7MOu6uC4z7mqTt+FkbuhV2qPXqEABv4LS5dTuWqhSyA9Rv+eOS26D9pBVa1zQDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jr00GVoYN0wumNnPIeow2qeu742fj4TZRRctjdUWAE0=;
 b=i2GPq3rD3auksIeZE/oaJ4XKK0Bkqk81x/ppnkl1YhFMt7fm/lt2KRYjWl5lswIqZDQ410o9JYX9dpXV2WPfWnI4luy9IKROTgEEeKGEAPeOK0Pkk+50Aob8WyZX/ASvK90oKF0hfz65h/poj6S7Stvqd17Q3O5E/jHxi4bI7fTdYp4O2J20ocVThDNs/GePno17q0od7TLhFHknLV3U4ayyPZmTfNRmI4U65dEplBf92ANUVgIv+uIi2M1o7F5hQmHarn23xgLNctZ+Iwh+w759yO2ql99ETHgnnXtBhDioiPvTkZvh6pHdiog3bFP/aP6gwSInr1KmgQl3UqtBVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Jr00GVoYN0wumNnPIeow2qeu742fj4TZRRctjdUWAE0=;
 b=qEf9FFIYX1DpYkbLchVCcQHMyfIUWRhnVKEvEckq0BvH9PA8V8ZydfvDvfTSKHahAo+eTzTmP35U8d0b3Z3gcWpBB9BOVs4BqAbHT+JG/4YxkZuIl21A92BHjh6EsBqt/zM920O7zyXFZhrU/manmunCbWII9J+I77P1f0Gf9zw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Tim Deegan <tim@xen.org>
Subject: [PATCH 28/39] x86/p2m-pt: give NPT and shadow paging an init function each
Date: Thu, 17 Dec 2026 20:50:50 +0100
Message-ID: <20261217195101.15369-29-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0002.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:2c::17) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV1PR12MB049288:EE_
X-MS-Office365-Filtering-Correlation-Id: e54508bf-84c8-4943-daf4-08df5c77cc8a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261102130727099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	dyUJA3oTk/nP74SQsPawqG3GHdXIG4qmhs0xN3XTIznc0hd3/+8viKstCiLh/5XKUZZ/nJ2mxMqO8zoo25G+RJBlwu3Vh4fqecInK4iSInhyOpwNw6iLjEZnD1AtFG2SOL+14/g81P1WegdFW5+Nu6qvTZBEqrSq2YnOkh8Iy/Q47BL0Eg9Vt64skUxQK20iA8VPVFFlknTG2hYrCIeqo0bZKIhlKZYhuXX4Ev3050PtOEDjP0BdsU9vdOAunWKAgNtd5PlXod/CrXRCL6K9zOvw5wQ6aolQlXZ04IAmbycfDMW+MLBGZRAegByCaXNAnNfZbXePmh00Pok5gMsOnXM6PU4vSLHTuIdgk/I0VWHNPaZl1QgY0T/ezLO6bEI/VTx7nK2DIoA93TSdU4gg4rgZFyBJR2MSjYobLbW3YBtwil/gF6BpSnReRUiTDA1fGkTi6f/7b/1jp94NYcPdKLzQUsTPcio4PvpeFWrTK4ftYL8fPFgSsmnXMefLotTtOwkhRu+SdjUR7bYPTvs38SZgScz/YTJkIlYDRqeGJSPFopxTiVFqxlwmmapalpWFjIuUeh9jL19JiAUblSH0S/O/mbEmR8JgQSlTUUkpLZX+5f1YhCjrwRRPEL7sC78NZ2DIekIBY2OM+ajjTaVzn6yD5Ja6UlixozRsCakHl3c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261102130727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?J7qX7rj0Fb2kAtvVGEaznQ84SrEctZi0vxwNQ8yuzP4rw2SwsG0j55tKnaaW?=
 =?us-ascii?Q?wxueXcIRZYXfNJlHh6kA0MMdmEsjqXQz6FvCFP+d7hlPhpGsGRQGwwOc0Wxa?=
 =?us-ascii?Q?spRw/Vh2Ibg12LVOgdnpnJhbz6pxZQyO9FrSxvPRS/beq+g6mOxdteD5PDa2?=
 =?us-ascii?Q?AyI+t1NND5AHjHO3zAIG0Gk//xhjGSafJ3LbJxCV5VvFeyk9iN7OdhDH4MlY?=
 =?us-ascii?Q?kyBbKnngMqGKoftibXRXHntyBEV3qixJ5OHvmB3zAIIpxyk3UKFX7rMGR6QB?=
 =?us-ascii?Q?VFKMT4YS9/RlLmIguXAGbnrgjESv5EYiB+5NxAlU2GwJH2WMfIySxxJug5Pj?=
 =?us-ascii?Q?qTII9uhW27dUnCw/xbYCtQkVuKUUyPgWt8xRQ8PSUq/V93W1fmbDEkjObOGX?=
 =?us-ascii?Q?v+BeJKB7E7PAz77ySKcJHwWiFDntRAQTbRttwqerqO7a3pKQa+DENROA1S3E?=
 =?us-ascii?Q?bZo834dab5CVxM1jqIRT6gUD464QGQ1MqFQHjl4IWVVJR3xVEShDVvVnqaPM?=
 =?us-ascii?Q?lLywJOnsO3bKtRy9G2mjiGeBdCVVsm4XUAWjKyMRkSEa2cq2bpZnKP4eCkUE?=
 =?us-ascii?Q?hPPbOJLpEGJkVGSO1h9/xvA0juTbVoo+oBX1rtu6KWcMCZPEju/ayPrq/bfD?=
 =?us-ascii?Q?BETZ4bUehRJQfuO+7/6Mqn4Y41zRPSw1F6oiCBlP+CnOX1aMR2KmQ68ELavO?=
 =?us-ascii?Q?vdFdLiXIKq/xw85yW4AWqplkniN/E5Iz1Y9uaO0YRS53ahFyYkSlojdf6njp?=
 =?us-ascii?Q?CbFlsbpcchW/48EQarbpKU8omL4rZ12xELYm8wnX5//Tja9qtyT7BpX3Gy0p?=
 =?us-ascii?Q?1OkhxUIEQvj8yTEllMm5lLJLyFoFkonR15lOGcEL6JQBSWw/Pkz5F/8u0VlK?=
 =?us-ascii?Q?FbsOOhBXLvSe836UAoq3Dv5BUosnAFIS3lb3YCD6OW6APM/OFvpMc2eK8gcj?=
 =?us-ascii?Q?nnPGJfIkabGglVaPEx4ZyHJseATfTSAskVctanrN0qKZ9w02kGCSqeizcHjx?=
 =?us-ascii?Q?6XvCQoezm7gubF0FpiZwkWL/OTsPsko/gIcmVIxWBcNupG0FtbUxZYD8R9wy?=
 =?us-ascii?Q?76WHLywtGCKP1SxF4YpktJljmAWZuZHKynDI5pfT+6oqorgR4QIaIZBaZocv?=
 =?us-ascii?Q?XuZokYgvN7LnKOv5naIWGhsiNgNzpmCn9Lz3ZKcr44oxepfesMlXB5kvQnjS?=
 =?us-ascii?Q?mdsD3A95FuiX5HhpPZWNnt5UJfw1xZGqRYEJUSBr0IglpAS0cT4ZrGkS826X?=
 =?us-ascii?Q?HHLCyRZp75HdPBAiCWTnKpSABGOk5KSazmnokVom7aaypG3astgZLKsXm5fm?=
 =?us-ascii?Q?jqW6lTAFHrB6sLjZmNz94k4aEVfrosBzkX2mRYZx6mzm+k7vFVIlsmGDV6e6?=
 =?us-ascii?Q?GHIYZ8/JCa45C3uKdvk9WWVsykNOwMimPpvEC880dwHpWMuPkMpmGE3YwADE?=
 =?us-ascii?Q?L1ozxkjBWPbUiFm49JzFf5zw46LV2yfIUMnZi/3FRnnFiFyxPC9TTyNI7ltz?=
 =?us-ascii?Q?tnTrN46n7OGoezpzbaJmbXzc38U2H95Eg0VloP52Y7aKlRkYP/yHsocZ/fhp?=
 =?us-ascii?Q?jgybQkbVri7rzDR3tz1OXGsfWYwBtE5foedjEQRgrLokE2aE4IeIcumCP7pH?=
 =?us-ascii?Q?e8cgUgNThMrsSOVbS13SVVwVKMNi5eUd2ZSHEwCdMLfgCJqOvzemKfa8uQDg?=
 =?us-ascii?Q?ODq+dEcUQnlQDWqWxUaOtiKTNeFYw1UrZJCDm1Csrpc9cm88?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e54508bf-84c8-4943-daf4-08df5c77cc8a
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:56:11.3255
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HIDzX1RBGcWv5WnyQj/nQXYsIAahQgXytqDnh7HOX14PV6U2Q+SbnN0JuPUFe9Vo/H9YMgxvHVpYvLBYW/gmEg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR12MB049288
X-purgate-ID: tlsNG-d62444/1797537374-CBD495FD-E9A070F6/0/0
X-purgate-type: clean
X-purgate-size: 16103
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m-pt.c serves the host and nested p2ms of HAP on NPT, and the p2m of
shadow paging.  It tells them apart at run time, by the
write_p2m_entry_pre/post hooks the paging code installs.

Give NPT and shadow paging an init function each.  Shadow paging sets a
write hook in struct p2m_domain in place of those, which calls the two
shadow functions, now exported by asm/shadow.h.  write_p2m_entry()
stores the entry itself for a p2m without the hook, as the NPT ones are.
The shared page-table code is going to do the same for any format.

The TLB flush for a present entry that was replaced moves from the HAP
code to write_p2m_entry(), which requests it with
p2m_tlb_flush_request().  A shadow p2m has none.  The file is built when
either user is (CONFIG_P2M_PT).

Only SVM handles a re-calculation fault through
p2m_pt_handle_deferred_changes(): build it only with CONFIG_AMD_SVM,
and drop shadow paging from its comment about altp2m.

The shadow hook that drops the shadows of the old entry is no longer
skipped for INVALID_GFN.  No caller passes it since the entries of a
split superpage are written directly.  The shadow write hook doesn't
test for a nested p2m, which only HAP has.

Functional changes:

 - The TLB flush is requested outside the paging lock, still under the
   p2m lock, and also when the domain has no vcpu yet, paging isn't
   enabled yet, or vcpu 0 has no paging mode yet.
 - An NPT entry is written without the paging lock.  The lock dates
   from when the write, the bookkeeping and the TLB flush were one HAP
   hook, and only the write was left under it.  The p2m lock serializes
   the writers, and no code reads the p2m of a HAP domain with the
   paging lock held.  EPT, which shares the HAP code, doesn't take it
   either.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/Kconfig              |  3 +
 xen/arch/x86/include/asm/p2m.h    | 24 +++-----
 xen/arch/x86/include/asm/shadow.h |  6 ++
 xen/arch/x86/mm/Makefile          |  3 +-
 xen/arch/x86/mm/hap/hap.c         | 21 -------
 xen/arch/x86/mm/p2m-basic.c       |  6 +-
 xen/arch/x86/mm/p2m-pt.c          | 93 ++++++++++++++++++++++---------
 xen/arch/x86/mm/p2m.h             | 18 ++++++
 xen/arch/x86/mm/shadow/hvm.c      | 15 +----
 9 files changed, 111 insertions(+), 78 deletions(-)

diff --git a/xen/arch/x86/Kconfig b/xen/arch/x86/Kconfig
index dbef5cebc7e0..71ea8f881b73 100644
--- a/xen/arch/x86/Kconfig
+++ b/xen/arch/x86/Kconfig
@@ -165,6 +165,9 @@ config SHADOW_PAGING
 	  NOTE: This feature is now deprecated. It is in particular no longer
 	        security supported.
 
+config P2M_PT
+	def_bool AMD_SVM || (HVM && SHADOW_PAGING)
+
 config PAGING
 	def_bool HVM || SHADOW_PAGING
 
diff --git a/xen/arch/x86/include/asm/p2m.h b/xen/arch/x86/include/asm/p2m.h
index 44136c598edb..3260c9f74d93 100644
--- a/xen/arch/x86/include/asm/p2m.h
+++ b/xen/arch/x86/include/asm/p2m.h
@@ -274,6 +274,13 @@ struct p2m_domain {
     /* Types need re-calculation if the masked bits match the value. */
     p2m_pte_t type_recalc_mask, type_recalc_val;
 
+    /*
+     * Write a p2m entry.  The caller does the bookkeeping and the cache
+     * write-back for the IOMMU.  NULL if the entry only needs to be stored.
+     */
+    void (*write)(struct p2m_domain *p2m, unsigned long gfn, p2m_pte_t *p,
+                  p2m_pte_t new, unsigned int level);
+
     int                (*set_entry)(struct p2m_domain *p2m,
                                     gfn_t gfn,
                                     mfn_t mfn, unsigned int page_order,
@@ -300,13 +307,6 @@ struct p2m_domain {
                                                   unsigned long first_gfn,
                                                   unsigned long last_gfn);
     void               (*memory_type_changed)(struct p2m_domain *p2m);
-    void               (*write_p2m_entry_pre)(struct domain *d,
-                                              unsigned long gfn,
-                                              l1_pgentry_t old,
-                                              l1_pgentry_t new,
-                                              unsigned int level);
-    void               (*write_p2m_entry_post)(struct p2m_domain *p2m,
-                                               unsigned int oflags);
 
     /*
      * P2M updates may require TLBs to be flushed (invalidated).
@@ -837,13 +837,6 @@ int __must_check p2m_set_entry(struct p2m_domain *p2m, gfn_t gfn, mfn_t mfn,
                                unsigned int page_order, p2m_type_t p2mt,
                                p2m_access_t p2ma);
 
-#if defined(CONFIG_HVM)
-/* Set up function pointers for PT implementation: only for use by p2m code */
-extern void p2m_pt_init(struct p2m_domain *p2m);
-#else
-static inline void p2m_pt_init(struct p2m_domain *p2m) {}
-#endif
-
 void *map_domain_gfn(struct p2m_domain *p2m, gfn_t gfn, mfn_t *mfn,
                      p2m_query_t q, uint32_t *pfec);
 
@@ -927,9 +920,6 @@ void p2m_flush_nestedp2m(struct domain *d);
 /* Flushes the np2m specified by np2m_base (if it exists) */
 void np2m_flush_base(struct vcpu *v, unsigned long np2m_base);
 
-void hap_p2m_init(struct p2m_domain *p2m);
-void shadow_p2m_init(struct p2m_domain *p2m);
-
 #ifdef CONFIG_ALTP2M
 
 /*
diff --git a/xen/arch/x86/include/asm/shadow.h b/xen/arch/x86/include/asm/shadow.h
index 60589c3cacee..168f16ab79c5 100644
--- a/xen/arch/x86/include/asm/shadow.h
+++ b/xen/arch/x86/include/asm/shadow.h
@@ -131,6 +131,12 @@ static inline int shadow_domctl(struct domain *d,
 
 #endif /* CONFIG_SHADOW_PAGING */
 
+/* Called around the write of a p2m entry of a shadow domain. */
+void sh_unshadow_for_p2m_change(struct domain *d, unsigned long gfn,
+                                l1_pgentry_t old, l1_pgentry_t new,
+                                unsigned int level);
+void sh_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags);
+
 /*
  * Mitigations for L1TF / CVE-2018-3620 for PV guests.
  *
diff --git a/xen/arch/x86/mm/Makefile b/xen/arch/x86/mm/Makefile
index 55bd985081f3..a8ee5e0f6143 100644
--- a/xen/arch/x86/mm/Makefile
+++ b/xen/arch/x86/mm/Makefile
@@ -11,7 +11,8 @@ obj-$(CONFIG_HVM) += nested.o
 obj-$(CONFIG_HVM) += p2m.o
 obj-y += p2m-basic.o
 obj-$(CONFIG_INTEL_VMX) += p2m-ept.o
-obj-$(CONFIG_HVM) += p2m-pod.o p2m-pt.o
+obj-$(CONFIG_HVM) += p2m-pod.o
+obj-$(CONFIG_P2M_PT) += p2m-pt.o
 obj-$(CONFIG_HVM) += p2m-tables.o
 obj-y += paging.o
 obj-y += physmap.o
diff --git a/xen/arch/x86/mm/hap/hap.c b/xen/arch/x86/mm/hap/hap.c
index d37c174f05b0..4dbcb6122881 100644
--- a/xen/arch/x86/mm/hap/hap.c
+++ b/xen/arch/x86/mm/hap/hap.c
@@ -811,27 +811,6 @@ static void cf_check hap_update_paging_modes(struct vcpu *v)
     put_gfn(d, cr3_gfn);
 }
 
-static void cf_check
-hap_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
-{
-    if ( oflags & _PAGE_PRESENT )
-        p2m_tlb_flush_request(p2m);
-}
-
-static void cf_check
-hap_p2m_tlb_flush(struct p2m_domain *p2m)
-{
-    const struct domain *d = p2m->domain;
-
-    guest_flush_tlb_mask(d, d->dirty_cpumask);
-}
-
-void hap_p2m_init(struct p2m_domain *p2m)
-{
-    p2m->write_p2m_entry_post = hap_write_p2m_entry_post;
-    p2m->tlb_flush = hap_p2m_tlb_flush;
-}
-
 static unsigned long cf_check hap_gva_to_gfn_real_mode(
     struct vcpu *v, struct p2m_domain *p2m, unsigned long gva, uint32_t *pfec)
 {
diff --git a/xen/arch/x86/mm/p2m-basic.c b/xen/arch/x86/mm/p2m-basic.c
index e126fda26760..960b690e40ea 100644
--- a/xen/arch/x86/mm/p2m-basic.c
+++ b/xen/arch/x86/mm/p2m-basic.c
@@ -40,10 +40,12 @@ static int p2m_initialise(struct domain *d, struct p2m_domain *p2m)
     p2m_pod_init(p2m);
     p2m_nestedp2m_init(p2m);
 
-    if ( hap_enabled(d) && using_vmx() )
+    if ( !hap_enabled(d) )
+        p2m_shadow_init(p2m);
+    else if ( using_vmx() )
         ret = ept_p2m_init(p2m);
     else
-        p2m_pt_init(p2m);
+        p2m_npt_init(p2m);
 
     return ret;
 }
diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index e91029b29c32..a5a77e219133 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -19,10 +19,12 @@
 #include <public/vm_event.h>
 #include <asm/altp2m.h>
 #include <asm/domain.h>
+#include <asm/flushtlb.h>
 #include <asm/page.h>
 #include <asm/paging.h>
 #include <asm/p2m.h>
 #include <asm/mem_sharing.h>
+#include <asm/shadow.h>
 #include <asm/hvm/nestedhvm.h>
 
 #include "mm-locks.h"
@@ -111,7 +113,6 @@ static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
                            unsigned int level)
 {
     struct domain *d = p2m->domain;
-    const struct vcpu *v = current;
     unsigned int oflags = l1e_get_flags(*p);
     mfn_t omfn = l1e_get_mfn(*p);
     int rc = p2m_entry_modify(p2m, p2m_flags_to_type(l1e_get_flags(new)),
@@ -121,26 +122,14 @@ static int write_p2m_entry(struct p2m_domain *p2m, unsigned long gfn,
     if ( rc )
         return rc;
 
-    if ( v->domain != d )
-        v = d->vcpu ? d->vcpu[0] : NULL;
-    if ( likely(v && paging_mode_enabled(d) && paging_get_hostmode(v)) ||
-         p2m_is_nestedp2m(p2m) )
-    {
-        paging_lock(d);
-
-        if ( p2m->write_p2m_entry_pre && gfn != gfn_x(INVALID_GFN) )
-            p2m->write_p2m_entry_pre(d, gfn, *p, new, level);
-
-        safe_write_pte(p, new);
-
-        if ( p2m->write_p2m_entry_post )
-            p2m->write_p2m_entry_post(p2m, oflags);
-
-        paging_unlock(d);
-    }
+    if ( p2m->write )
+        p2m->write(p2m, gfn, (p2m_pte_t *)p, l1e_get_intpte(new), level);
     else
         safe_write_pte(p, new);
 
+    if ( oflags & _PAGE_PRESENT )
+        p2m_tlb_flush_request(p2m);
+
     if ( nestedhvm_enabled(d) && !p2m_is_nestedp2m(p2m) &&
          (oflags & _PAGE_PRESENT) &&
          !p2m_get_hostp2m(d)->defer_nested_flush &&
@@ -523,6 +512,7 @@ static int cf_check do_recalc(struct p2m_domain *p2m, unsigned long gfn)
     return err ?: recalc_done;
 }
 
+#ifdef CONFIG_AMD_SVM
 int p2m_pt_handle_deferred_changes(uint64_t gpa)
 {
     struct vcpu *curr = current;
@@ -532,7 +522,7 @@ int p2m_pt_handle_deferred_changes(uint64_t gpa)
 
 #ifdef CONFIG_ALTP2M
     /*
-     * Should altp2m ever be enabled for NPT / shadow use, this code
+     * Should altp2m ever be enabled for NPT use, this code
      * should be updated to make use of the active altp2m, like
      * ept_handle_misconfig().
      */
@@ -548,6 +538,7 @@ int p2m_pt_handle_deferred_changes(uint64_t gpa)
     /* Another vcpu may have done the re-calculation. */
     return (spurious && !rc) ? 1 : rc;
 }
+#endif /* CONFIG_AMD_SVM */
 
 /* Reconstruct a fake p2m_access_t from stored PTE flags. */
 static p2m_access_t p2m_flags_to_access(unsigned int flags)
@@ -559,6 +550,43 @@ static p2m_access_t p2m_flags_to_access(unsigned int flags)
     return flags & _PAGE_RW ? p2m_access_rw : p2m_access_r;
 }
 
+#ifdef CONFIG_SHADOW_PAGING
+/*
+ * The shadows of the old entry are dropped first, and the shadow tables are
+ * blown afterwards if they have fast MMIO entries.
+ */
+static void cf_check shadow_write(struct p2m_domain *p2m,
+                                  unsigned long gfn, p2m_pte_t *p,
+                                  p2m_pte_t new, unsigned int level)
+{
+    struct domain *d = p2m->domain;
+    const struct vcpu *v = current;
+    l1_pgentry_t *pl1e = (l1_pgentry_t *)p;
+    l1_pgentry_t nl1e = l1e_from_intpte(new);
+
+    if ( v->domain != d )
+        v = d->vcpu ? d->vcpu[0] : NULL;
+    if ( likely(v && paging_mode_enabled(d) && paging_get_hostmode(v)) )
+    {
+        unsigned int oflags;
+
+        paging_lock(d);
+
+        sh_unshadow_for_p2m_change(d, gfn, *pl1e, nl1e, level);
+
+        oflags = l1e_get_flags(*pl1e);
+
+        safe_write_pte(pl1e, nl1e);
+
+        sh_write_p2m_entry_post(p2m, oflags);
+
+        paging_unlock(d);
+    }
+    else
+        safe_write_pte(pl1e, nl1e);
+}
+#endif
+
 /* Checks only applicable to entries with order > PAGE_ORDER_4K */
 static void check_entry(mfn_t mfn, p2m_type_t new, p2m_type_t old,
                         unsigned int order)
@@ -871,7 +899,7 @@ static int cf_check p2m_pt_change_entry_type_range(
 }
 
 /* Set up the p2m function pointers for pagetable format */
-void p2m_pt_init(struct p2m_domain *p2m)
+static void p2m_pt_init(struct p2m_domain *p2m)
 {
     p2m->root_level = 4;
     p2m->present_mask = _PAGE_PRESENT;
@@ -889,12 +917,27 @@ void p2m_pt_init(struct p2m_domain *p2m)
     p2m->recalc = do_recalc;
     p2m->change_entry_type_global = p2m_pt_change_entry_type_global;
     p2m->change_entry_type_range = p2m_pt_change_entry_type_range;
+}
+
+#ifdef CONFIG_AMD_SVM
+static void cf_check npt_tlb_flush(struct p2m_domain *p2m)
+{
+    const struct domain *d = p2m->domain;
 
-    /* Still too early to use paging_mode_hap(). */
-    if ( hap_enabled(p2m->domain) )
-        hap_p2m_init(p2m);
-    else if ( IS_ENABLED(CONFIG_SHADOW_PAGING) )
-        shadow_p2m_init(p2m);
+    guest_flush_tlb_mask(d, d->dirty_cpumask);
 }
 
+void p2m_npt_init(struct p2m_domain *p2m)
+{
+    p2m_pt_init(p2m);
+    p2m->tlb_flush = npt_tlb_flush;
+}
+#endif
 
+#ifdef CONFIG_SHADOW_PAGING
+void p2m_shadow_init(struct p2m_domain *p2m)
+{
+    p2m_pt_init(p2m);
+    p2m->write = shadow_write;
+}
+#endif
diff --git a/xen/arch/x86/mm/p2m.h b/xen/arch/x86/mm/p2m.h
index 105f1cd01dd9..73440f9abdd6 100644
--- a/xen/arch/x86/mm/p2m.h
+++ b/xen/arch/x86/mm/p2m.h
@@ -33,6 +33,24 @@ int ept_p2m_init(struct p2m_domain *p2m);
 void ept_p2m_uninit(struct p2m_domain *p2m);
 void p2m_init_altp2m_ept(struct domain *d, unsigned int i);
 
+/* The formats of NPT and shadow paging. */
+#ifdef CONFIG_AMD_SVM
+void p2m_npt_init(struct p2m_domain *p2m);
+#else
+static inline void p2m_npt_init(struct p2m_domain *p2m)
+{
+    ASSERT_UNREACHABLE();
+}
+#endif
+#if defined(CONFIG_HVM) && defined(CONFIG_SHADOW_PAGING)
+void p2m_shadow_init(struct p2m_domain *p2m);
+#else
+static inline void p2m_shadow_init(struct p2m_domain *p2m)
+{
+    ASSERT_UNREACHABLE();
+}
+#endif
+
 #ifdef CONFIG_HVM
 /*
  * The NPT and EPT page-table formats differ in the layout of their entries,
diff --git a/xen/arch/x86/mm/shadow/hvm.c b/xen/arch/x86/mm/shadow/hvm.c
index 0e1a7d80636c..1a470dc9abc5 100644
--- a/xen/arch/x86/mm/shadow/hvm.c
+++ b/xen/arch/x86/mm/shadow/hvm.c
@@ -846,7 +846,7 @@ sh_remove_all_shadows_and_parents(struct domain *d, mfn_t gmfn)
      * It means extra emulated writes and slows down removal of mappings. */
 }
 
-static void cf_check sh_unshadow_for_p2m_change(
+void sh_unshadow_for_p2m_change(
     struct domain *d, unsigned long gfn, l1_pgentry_t old, l1_pgentry_t new,
     unsigned int level)
 {
@@ -965,10 +965,9 @@ static void cf_check sh_unshadow_for_p2m_change(
         guest_flush_tlb_mask(d, d->dirty_cpumask);
 }
 
-#if (SHADOW_OPTIMIZATIONS & SHOPT_FAST_FAULT_PATH)
-static void cf_check
-sh_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
+void sh_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
 {
+#if (SHADOW_OPTIMIZATIONS & SHOPT_FAST_FAULT_PATH)
     struct domain *d = p2m->domain;
 
     /* If we're doing FAST_FAULT_PATH, then shadow mode may have
@@ -982,15 +981,7 @@ sh_write_p2m_entry_post(struct p2m_domain *p2m, unsigned int oflags)
         shadow_blow_tables(d);
         d->arch.paging.shadow.has_fast_mmio_entries = false;
     }
-}
-#else
-# define sh_write_p2m_entry_post NULL
 #endif
-
-void shadow_p2m_init(struct p2m_domain *p2m)
-{
-    p2m->write_p2m_entry_pre  = sh_unshadow_for_p2m_change;
-    p2m->write_p2m_entry_post = sh_write_p2m_entry_post;
 }
 
 /**************************************************************************/
-- 
2.56.1


