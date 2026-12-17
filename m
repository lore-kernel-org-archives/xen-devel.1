Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE2B606A323
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kMs4KdJR
Received: from list by lists.xenproject.org with outflank-mailman.1538129.1717369 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZe-00080t-MI; Thu, 17 Dec 2026 19:55:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538129.1717369; Thu, 17 Dec 2026 19:55:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHZe-00080U-H0; Thu, 17 Dec 2026 19:55:34 +0000
Received: by outflank-mailman (input) for mailman id 1538129;
 Thu, 17 Dec 2026 19:55:33 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHZc-0007qJ-Vl
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:55:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHZc-008Yrs-CU
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:55:32 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e31-bab6-0a2a0a5309dd-0a2a4507b736-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:32 +0100
Received: from [40.93.194.43]
 (helo=SN4PR0501CU005.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e32-b4ea-0a2a45070019-285dc22b23bf-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:55:31 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV9PR12MB9831.namprd12.prod.outlook.com
 (2603:10b6:408:2e7::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 19:55:29 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:55:29 +0000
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
 b=A7Sg6mYNZcSPno4FbMwNKh9ygpAw4WHvBx5A1582ZmeII68YbDupWYeC5ERZ8czEWkoE0y+B9BWd0bbHQfOZ+aGonNpGejRo1YGbCyIQFexpDGH3pcLuO4PyKnEvDbEPgK3wOkIW2G5Nz/lSw0VN8csWpEAtK/uLnXb1kKMqqQYOEjVLA9bH2qph44DmeB+mPMfl96//e3gNNK+DV3ezcp3RrookMlN14mCB+wEBvzQMxnQOzQfDLeklLvlnwWkU9Jt1yUz0OTxbjjIjhnIXsa5g+ANgHBjjoe2Lckm+c43w1IWgt55EUwj3i3pxvPryu5Zi+NlugRFDk+bvFR6hTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hEYGX2vczrZF+IOOrgXn6hOd/6duQBffDGaAGxBkG4o=;
 b=GehY5yd8e0fVjMplPB/fi31fYa5XdPSgXtuoyHJvHkj/SuBQr4VzoeDJHWnBVg0slk4mFevsjtxnYFQAKKqU0HnWwu8Q7UmHDwR8nO7CUqe/snPdv8/B5/+FDY/jd2Mmo5c+Qk72t1ABiQNE1ubQYg9vWOGUrt+UJJFexfkLthMz/TJK6T3nxG93WAsTFcRfUIOIxuotCWMqpcPAbyZSbYIJajj7Y4XfCKjPXYDsaYiKh2Bt8pqEYQzAXnoK4Y/UPpAvQ6XODQifP9B3X+M0sVgo+Q4HlPLtU3jXFJtZ69TorD8xgFnZ5A9Fl1m9sgIWg92ruXagE8EdVgnvkm1+Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hEYGX2vczrZF+IOOrgXn6hOd/6duQBffDGaAGxBkG4o=;
 b=kMs4KdJR2O5a9qF0OUCp4BeRrX4lFMUoMjNd3O11esAjsUguI3dLJhCopvKIQwQ6o/0OwwboVnCClFhOh0EWr3NPFsxiMhsNogDjVB2dvoY6yX6SABXzxr9Jv7KTKIsKmAWKBcXBgPFDZh7eAiyDotyazZlp7pFKe3axHJuOIEw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>
Subject: [PATCH 14/39] x86/p2m-pt: report an audit mismatch instead of calling BUG()
Date: Thu, 17 Dec 2026 20:50:36 +0100
Message-ID: <20261217195101.15369-15-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217195101.15369-1-roger.pau@amd.com>
References: <20261217195101.15369-1-roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0071.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3f::20) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV9PR12MB9831:EE_
X-MS-Office365-Filtering-Correlation-Id: 395fa5b2-e6b8-499e-70e5-08df5c77b363
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|56012099006|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ppFtB55sxqj4LZuf+u7QtXmGX7bGEcngzjPiquHWCAxZPqxOjys2sZiLb0+h61IJtGdwKIHMmOn8wx3tcjHB3Ho6N8xp30sK90KU/+HU1V5N6NezQcA/FYiAOhkbQzY4gEWYwSsU7saMDYizUm46BRQbXSlyCFrIxF4M9weHuns5vNooONjXRvRm9P7Qcy5X57cDb2z7Wbxx/ceFQLHmqOJvCgixr3oG9Zf1mBCQgMhXdqiRKxcKsprQEdvFcRliRDKT5MY6NawQ1riMIvwp5MuZ/J8X8v/r0tc3X8c6sPQ2TfP8ulu1gnhOsJwfW1glXX439nBdMb9/eht7sb4/xZXloeaEJWpzQ8PfmC76gW89Hxw8XKPL6HgNcoLscAREYJPor9YT/eCHeJ3C7IjaKi82nTIj/HZPnbJ9Q6gcB1Kw/sSYtY/njjmnpoBNpVSDN141jiVmVRNTczxaxepqgFxIMuwlm3cz3gIEklXcpdkGdm7LHM6n7KNusfiaW2eoSqNN/5TT4rDdRmWbnHcwQ4sQT1T7knva7r+IFLehl8Lr5QN8DZVdw+Nzgt8X3jmMBo/lM6fXn9NKcxv3y720aOy2iHoNBRO3GWn4n8xS/pAICuZe86VOAyiiQ/OjIQV3pNGM8hJRElPS9vgzRWlF9xGKuoQCBQzzCM2Fof1F1k4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?emDDpMNdmWHNxlnMxwp3Tr/XyxEfyRhPAfUmD/YAaf2ddg4DwHZU97EWDT9w?=
 =?us-ascii?Q?lYLfvZfTahpRjAxteTaeTp9muhcqWWgd8jwv+CWlow4ghfgBAkl+fTiFqUiq?=
 =?us-ascii?Q?kv223TtUIIkqqk7t9NkSFOqT7a7EL9PwdU2uw8DBj/O593QVQGJlVKSPXpdT?=
 =?us-ascii?Q?4aWq8fc6ST4OqpFNy9Z4eSgPEfDYigJAGUv53/iQgh3iufqJAAEhryS86XGt?=
 =?us-ascii?Q?WELLZj/MdsePr6+Sjxx5dupXCSAQl15BUHhIS8i8ARxSlCHLlGhgNPa7b+6A?=
 =?us-ascii?Q?W/okXiTQYFkQRsCincrceTnxomrDHjmUAVVa49no0nyKyRIOxdTTjvZYL0Cv?=
 =?us-ascii?Q?g1SMn+M9wbzigkw4Yy0xpilFjfBRfsgqANddivNHGS9aVNr5jB74w5MjlJNV?=
 =?us-ascii?Q?oYCkCNCMAYRBhp6IadqF+6KhW8zCr2ubJ/LfAdRtwVSvrNJALumdartA3Ndy?=
 =?us-ascii?Q?Db+ZzfplQxyeZPQPs1heDQTc3jTlSxYPneReKE5sZHA6bMTtFtwhJ9jzbeUr?=
 =?us-ascii?Q?SvQiSvz1kJHsSPTcYo9Xs9LdEH2s8hpSTFkx4nfKTaY/yI45Vnkb3r9eY1w/?=
 =?us-ascii?Q?fcLDVmexSHQDXJeRGlGvTs169kxpkVJZV5+bCmsePzrNnVszqVgRKPxfFxwd?=
 =?us-ascii?Q?BXBNMK2FhcQp4g1BikLlXcaZC8CgJom6maczyC/Nm4ZnWtbbhjOq0kMUY976?=
 =?us-ascii?Q?EfehDSQMODqRR/l7KlIWTD81Cvapm345SIYdmssx1FnyndRff4z0HnXUKn87?=
 =?us-ascii?Q?ZHERAJ09akBk9tc5PEwKyitOADJlC7pj6VGjp2aZusBd3WRxBCnMLOHS0nUq?=
 =?us-ascii?Q?0YKus925rKFuUtoANDEWtW/q6WjcXisJn7WLczUrmFvMd2bxEMjO2obZ+/6k?=
 =?us-ascii?Q?x21D66l2PkGZJw7fU5Fh5/E5JDcDxrHZUxaajliUXTYicu+0VJ5Ee5mUc4oj?=
 =?us-ascii?Q?LjJGVSwUdmYmm2rIfyndNJF8Om2IWGf2PRWBfYfiqSiFCDauo1GICX/qNm6b?=
 =?us-ascii?Q?rOQcYHRvXPAv4esnWyTor1UMTPpR4AYF4mv5D0iy3eZx587FU3+7dUpaGW++?=
 =?us-ascii?Q?H0ZMo7m8j6spY2qheF4wxf5bTx8kNUq6zeyzzqi7Ny+aibJGExrgRV1JFPTl?=
 =?us-ascii?Q?pKmO0AlymR/VogFTea2bnMsJ9Qw4SsoyAP1umA6RLq3ZKDccftPNVnkOIVe4?=
 =?us-ascii?Q?EZRgnF1OoeUKqQ02sa1PEa6t5YwyH04hE81x7eWbAwc7G/SkJp5qwVLVOGyp?=
 =?us-ascii?Q?oivgjonbbggEiLz31ULsrRAB9I8207Q6n779hl6Y8TYVYdaGX6rIt66Jrm45?=
 =?us-ascii?Q?TRupeV57dX3ubaQtPFTcdN8BW7iYNJjoUScH1Hd/KmUa23iQfuqPMvLEetAj?=
 =?us-ascii?Q?Ns+1wGtuPRN9sNyABQv9hPLYI5CiUwIEpxvVhwaHFy3NNTQNcxJ8E43Y/IeH?=
 =?us-ascii?Q?JtQSjdGjqgEkb+WScLr0jtNTH5W6+5ewGX4OFzLtlsGiN5D7P++rS88lPfHO?=
 =?us-ascii?Q?XILIbTbod17lF2QqPF7LTeM1VhF24Wyy/0ry+5AXwcOlVhzfgkIBp8IMH6f0?=
 =?us-ascii?Q?RZJ1ty2Imkgk5jvW8UO1c5xA1Ls3xA/bPS7+MjzqQEK1CiBZlf0+hAZipSMU?=
 =?us-ascii?Q?eBRJAYZQPV0KE2ZVa8cHJLqOhCaMq8gr2L9zzFTWlhj4Z+ukplh3xT7B+Xmt?=
 =?us-ascii?Q?DEJkuSCC8/FihNP5nfWKvvB540cgWopat8k0tdO9Scv0IQkw?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 395fa5b2-e6b8-499e-70e5-08df5c77b363
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:55:29.2032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Gx+53z/1RiY4vlNCJY4AYtOtk5ib8Nje/zCHrWfE5qagLt2nKTiMT8pNMOo1iWzaf4J4QTJ+L5UMTBIPiqH+nw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV9PR12MB9831
X-purgate-ID: tlsNG-ef75cf/1797537332-A6EDEAE4-FA0E5C68/0/0
X-purgate-type: clean
X-purgate-size: 2269
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

p2m_pt_audit_p2m() calls BUG() on the first frame whose M2P entry
doesn't match, and when the populate-on-demand count is off.  Its
caller counts the bad entries, warns, and hands the counts to the
toolstack: the audit is a debug facility, run from a domctl.

Count a mismatch, and a wrong populate-on-demand count, and go on.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
 xen/arch/x86/mm/p2m-pt.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/xen/arch/x86/mm/p2m-pt.c b/xen/arch/x86/mm/p2m-pt.c
index d2a7d7fd771d..ca5e9e714b65 100644
--- a/xen/arch/x86/mm/p2m-pt.c
+++ b/xen/arch/x86/mm/p2m-pt.c
@@ -1087,7 +1087,6 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
                             P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
                                        " -> gfn %#lx\n", gfn+i2, mfn+i2,
                                        m2pfn);
-                            BUG();
                         }
                     }
                     gfn += 1 << (L3_PAGETABLE_SHIFT - PAGE_SHIFT);
@@ -1121,7 +1120,6 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
                                 P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
                                            " -> gfn %#lx\n", gfn+i1, mfn+i1,
                                            m2pfn);
-                                BUG();
                             }
                         }
                         gfn += 1 << (L2_PAGETABLE_SHIFT - PAGE_SHIFT);
@@ -1154,7 +1152,6 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
                                    " -> gfn %#lx\n", gfn, mfn, m2pfn);
                             P2M_PRINTK("mismatch: gfn %#lx -> mfn %#lx"
                                        " -> gfn %#lx\n", gfn, mfn, m2pfn);
-                            BUG();
                         }
                     }
                     unmap_domain_page(l1e);
@@ -1173,7 +1170,7 @@ static long cf_check p2m_pt_audit_p2m(struct p2m_domain *p2m)
                __func__,
                p2m->pod.entry_count,
                entry_count);
-        BUG();
+        pmbad++;
     }
 
     return pmbad;
-- 
2.56.1


