Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F52606A33E
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=rM6d5uuC
Received: from list by lists.xenproject.org with outflank-mailman.1543929.1719337 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTK-0007Zg-58; Mon, 21 Dec 2026 11:22:30 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543929.1719337; Mon, 21 Dec 2026 11:22:29 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTJ-0007Y0-Jw; Mon, 21 Dec 2026 11:22:29 +0000
Received: by outflank-mailman (input) for mailman id 1543929;
 Mon, 21 Dec 2026 11:22:27 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTH-0006xs-Fw
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:27 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTG-00Gcwt-SM
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:26 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290be7-8faa-0a2a0a5109dd-0a2a4503d11c-22
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:26 +0100
Received: from [52.101.229.130]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf0-fae8-0a2a45030019-3465e58211e2-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:26 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:23 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:22 +0000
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
 b=flxpnKepK/pO29GzRfgCt5VTWIIIjFZ2O64eqJHDbBVXEnXpxSbXXeb9ghW7RopG9u7F70Y2LH9QDLjJQEZat8MBIH5Jf4URhCJLV7i6RVigyMgHttUI6S0GwaAyElHliFpcnk0FZo8gFpTH5If55gzh27QZZWtjgAYAiv980Qdr0oZ1hoMcczl60PtUsl9p3MPoPh6Pb0/mmV/42V0SS5N949ZwzdO3eMq5T07UA3i3C26+HS4rXLzGz+AM9tFuz4KSD2SUmumPVIwIJg/hIyovF3yFk3926NjC/in8UblRyO65lS2TSCxXzw0spSn+S6e2XPBoyCeISJNKZn/inA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s5zJivevTO5s1r0kGl4Q4Q508YMioUW8ReBCIp1eB5Q=;
 b=qbeujGt37ka37b2GCOLhpIH1UWp77qP+lkmpYbDB4kYDwKT6/RVQdem9stbh0MUUBDibw6Zm0x3ISjYajfi16qd/1TRWF55hrCW3NyU/Kp6HqIoAiafMGh8blsUTKXSEBq0fL4KK5A0I5DpgRKuq2aZEED1PuRAepC8Ma/luV8coZJYqCPP9TpiqeMF6vUxJNTMhh3Fzvab4KfvlMdgdCHoAhXXdTjBIAw2t1/nObJ75p0JJGXu6WJudBQ1JDgcUS81HUla0JRiHi1tAilNP4rXCyl2UBxgCa9719LcQP+Fsk2CdhbOBgnAuVSX4qdatVG7aLqbbVVWn68mOy7mNow==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=s5zJivevTO5s1r0kGl4Q4Q508YMioUW8ReBCIp1eB5Q=;
 b=rM6d5uuCazQf6tjb782MO4iM0RbiRbNznJ4U1aFIfCRgf3MSSRNEh4MBsinHceyTKUNoZwjkrl3YlGcxPJQ/srBg9b4YL/RLhFAQDQRMvKOvGn79EJdVQGW+4zJjsrgfbdR3K8Zoqv7SKkk2werL0bvMZNNKUrHQo7bAxrQo0yA=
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
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>
Subject: [PATCH v4 23/30] xen/arm: Use dedicated function for Static SHM Device Tree creation
Date: Mon, 21 Dec 2026 20:20:59 +0900
Message-ID: <20261221112107.338468-24-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0353.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:7c::10) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f8a61e0-f2fd-4c26-3f1d-08df5f54af06
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|10070799003|1800799024|10067099003|261028144727099003|261021121427099003|261022105027099003|261009223027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	XE9fINgyoJTZ13ngd9VpPD0TZrj+hQBtR6hfPJ2KvGxLG1rAJ5ZS28LmH3mYztzaDLYcSKuu0thpFp4o+sAjyAWm+gRYaYEcux2eIbEnEhml1KgmchNLWBiVy2jn6XIc51bwv6bMCRLUpS1/bfQz7Sk6U4c3X3107LwZMLiVdN6qF7YeWKg2nSWzUuYQTsiGUm+9OxUd5z5KWe1pLNBwqy53mj6jmIVdP+MnmY1E92+gasu8k61oVhf/8erVomNkqsp6iDRbWGxK2x7k1lefllTPbcNv//f4fiqN5PmZAAPbvwMzhhlS3DdfSg/0n3OmY5d3xt1enVjyaNiCZ7J7HWA05rWSKJW3QPgouSbRw26UNKH6NZkVBIPa4W9T3Yo9C2zf95yUTNyh9XW7ox7IrVB2LKGUXKhow+r2nTfAqyazAqi0VSGHvPSpqsDtZALqqOKFhSNc1vrWJ1xZ5La41fpPeQUF2BnqFOw+P59xfZIz2ARd+AJk7Zjb9elNpjOzC1NxT4sjiKFVM7/DQsVOGG7MuVgzkXoQpdpq7IdFlyq5p+87lzWCw7l++1OuwxKDcp/38T3D0fkVwz9+CipRnvVPVr7uFfpDzNPZPaTVlR47f9qKaSyHGwyH6jV3TodQJUcj/NAsjZI2hXFbKWYC/stLaOJADvgs0pJvE/7oLy8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(261028144727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?kDOgxQqo/67IV1sfPI9ULXwUOC/+7McVwHSm58uHDXKDyTzL1vWtUChnKX4V?=
 =?us-ascii?Q?MiY0D+kt+LYWTD3VJms0nqRdh+5JagVcYa2FxHuqVm80wBaKv9kOYE60Pr41?=
 =?us-ascii?Q?0byw0GuPv6Ege2aAfVyJ/VAooD917XEYWvBZvr62rzthVZUfhpRbvWi5aL9Y?=
 =?us-ascii?Q?V1T0tS9zDO7MaVMVtnWvPyC1EXsiBspUtGYvIA/sGggYWgStj8aqvPXfMqeI?=
 =?us-ascii?Q?qBApaWsy0Me8id8PCxhyVygr/wwLBqwdxRQn4yqaIBkVUFn41n++g94DF1id?=
 =?us-ascii?Q?s23286+szN8PTegSkV9elyizVs5lNo8FwsNCxxVLRrYPuRruq7GxP3r4/9Sb?=
 =?us-ascii?Q?5fV8KMTuQxSdhJE5umWFybuSznIC4u8jqQqyRygtLvWKL1vWCXPcZd13AjmA?=
 =?us-ascii?Q?MFSo+85ifrJEPEZeS8aM8py6PmnEppsYtydOLo0GdSOajhfoPMpfnD2blDg8?=
 =?us-ascii?Q?a0stqFEzYJ5iMdts5eyM8cfvQy9BD9egaoj7KzHZYl3s1isFRTceG206sprs?=
 =?us-ascii?Q?/oCmteuAg0l2bXCOKXaZAm25SZ20F6ZhiaCbRKmFdUsbXMMCzPPGWthAHhh1?=
 =?us-ascii?Q?34tlydMvZ5+rGc/P61F8VZ6nyu/Gu9btW9O52Ij8zBgK4PB33l0DThMbVaWK?=
 =?us-ascii?Q?BHtnhHHIQ6cM3m5qAMA/pqQJvSrWSe2gk1dLE9MjgVicJXDjm3BdyGn52EbR?=
 =?us-ascii?Q?M3JrQ6j61e87Ws+NzBQahQDQiqBgyN4LXcPXxbsjddX/Tiha4lgZL0+K+m92?=
 =?us-ascii?Q?EqSaW8glVPVYYCBmOReo5A34d3zUhmlZEkxnDFImokqEjDb8LCZ/RG5tN13r?=
 =?us-ascii?Q?dF8uyAh09KUrjS8BVg1nEfVsiwTMC8/xyIRL4AshkxuHBwmW92EpCl3Ek2T9?=
 =?us-ascii?Q?MkadqcjDbSDb0fjOeZ3iUY4pk+4PVbV9C0X/vY2iJehJGzLdLxlvIjJoYG+o?=
 =?us-ascii?Q?mTEhkro1XOBuBJSp89AjKtYJ9eOSmoXrzNaF1zKjff3Rc7r3ztVhdb34oy4k?=
 =?us-ascii?Q?/k5qdZLBz3AbF0PrNZgWLf3I1nInX7uDO7QXz32MMxQ4zb3hPeqTc5nmLHA4?=
 =?us-ascii?Q?PKlU2v00C7XHUrdf95S/R75MfSYtbVxPKPMCpIkjl/marXPWbZSIHtUvjL5Q?=
 =?us-ascii?Q?ksIUf0EOvJ3StXyd/9ByXW6ge7waLJF3krLQVixLKjXM+htG2UiuTIfDALhk?=
 =?us-ascii?Q?tPfm8ODgj9yYqIs2SJwZ3gS8ANvb5qLxFQ4oZAENV1MQMdIJSyN2hsHOAFOP?=
 =?us-ascii?Q?ffoRpHYgRuvJ+BlzdQkYqRAH7HOgVIuG4W9mdrp4+W83NSyJqTSCxORiYi72?=
 =?us-ascii?Q?xSm96t4JC8l3PgWbIWHqe6hpgTMxz2mb22DTI/TRTzrRP4UCUM6f+ppuhr9P?=
 =?us-ascii?Q?V/MDDeRo45iuX6unaHq6GlmQYvQsBdxpehTnXMSDtDpqgSlqY2Qcm+PLHPM6?=
 =?us-ascii?Q?CMMK4KRaK3OoHYh4z1Fz0E1nYInIVZpquxP2J7Hzrca2IEZTnkC9lvc1HsAj?=
 =?us-ascii?Q?9Gk3OrWUgFL4l1kuaGwi8BnCQ6lpwt3020uvt3gTWQMhsC98CzVBUJE0ncRx?=
 =?us-ascii?Q?aweg/zigOSvlC6Fcq0lbXqfFqSu6LfvVQsllnW4IOsMACIk3fI3HgKEsLrXE?=
 =?us-ascii?Q?Iq+7XjY60AkDWT6NLML0+qnNgZCLi0mFqzOIpbv0+JwKB4g5/19oC95GHdZr?=
 =?us-ascii?Q?KPQl3y9ENDP5T8DgIkRYQ31nf1BtKN3S8jJQslxbkAWWj4n9IxBpQnWkTIww?=
 =?us-ascii?Q?7DhvmIA8fJTKM/taTfwjT/+flF46KUKixnx2g+DEVGhPBCt+b8AO2vhr1BCx?=
X-MS-Exchange-AntiSpam-MessageData-1: bVYAK1vBgef9zg==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f8a61e0-f2fd-4c26-3f1d-08df5f54af06
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:22.9423
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B16nLQVUwXNmUSokt0Jhr1JKlWHuzv/te7VTJ60X8myUNFslBFyX1034M3Q9avXWZmpshj2PQJdcx93FqyXtQg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-33051d/1797852146-778C54E9-1A4338EE/0/0
X-purgate-type: clean
X-purgate-size: 3030
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use a dedicated function to create Static SHM Device Tree nodes instead
of reusing the generic memory node function.

Since the memory banks managing Static SHM repurpose the 'type' field
for a different purpose via a union, separating this creation logic
keeps the implementation clean and significantly improves maintainability.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 xen/arch/arm/domain_build.c           |  7 +++++++
 xen/common/device-tree/domain-build.c | 21 +++++++++++++++++++++
 xen/include/xen/fdt-domain-build.h    |  2 ++
 3 files changed, 30 insertions(+)

diff --git a/xen/arch/arm/domain_build.c b/xen/arch/arm/domain_build.c
index c3f766cd4c..1e15d0afb0 100644
--- a/xen/arch/arm/domain_build.c
+++ b/xen/arch/arm/domain_build.c
@@ -1909,6 +1909,13 @@ static int __init handle_node(struct domain *d, struct kernel_info *kinfo,
         if ( res )
             return res;
 
+#ifdef CONFIG_STATIC_SHM
+        res = make_raw_memory_node(kinfo, addrcells, sizecells,
+                                   kernel_info_get_shm_mem_const(kinfo));
+        if ( res )
+            return res;
+#endif /* CONFIG_STATIC_SHM */
+
         res = make_distance_map_node(d, kinfo->fdt);
         if ( res )
             return res;
diff --git a/xen/common/device-tree/domain-build.c b/xen/common/device-tree/domain-build.c
index b21a2ce62f..21e3cf8bf3 100644
--- a/xen/common/device-tree/domain-build.c
+++ b/xen/common/device-tree/domain-build.c
@@ -625,6 +625,27 @@ int __init make_memory_node(const struct kernel_info *kinfo, int addrcells,
     return res;
 }
 
+int __init make_raw_memory_node(const struct kernel_info *kinfo, int addrcells,
+                                int sizecells, const struct membanks *mem)
+{
+    int res = 0;
+
+    if ( mem->nr_banks == 0 )
+        return 0;
+
+    dt_dprintk("Create raw memory nodes\n");
+
+    for ( unsigned int i = 0; i < mem->nr_banks; i++ )
+    {
+        res = make_memory_sibling_node(kinfo, addrcells, sizecells,
+                                       &mem->bank[i]);
+        if ( res )
+            return res;
+    }
+
+    return res;
+}
+
 #ifdef CONFIG_NUMA
 int __init make_distance_map_node(const struct domain *d, void *fdt)
 {
diff --git a/xen/include/xen/fdt-domain-build.h b/xen/include/xen/fdt-domain-build.h
index 819c168cfb..8603c586d4 100644
--- a/xen/include/xen/fdt-domain-build.h
+++ b/xen/include/xen/fdt-domain-build.h
@@ -32,6 +32,8 @@ int make_hypervisor_node(struct domain *d, const struct kernel_info *kinfo,
                          int addrcells, int sizecells);
 int make_memory_node(const struct kernel_info *kinfo, int addrcells,
                      int sizecells, const struct membanks *mem);
+int make_raw_memory_node(const struct kernel_info *kinfo, int addrcells,
+                         int sizecells, const struct membanks *mem);
 int make_timer_node(const struct kernel_info *kinfo);
 
 #ifdef CONFIG_NUMA
-- 
2.43.0


