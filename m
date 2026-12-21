Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B371606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Hfu3adxl
Received: from list by lists.xenproject.org with outflank-mailman.1543959.1719372 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTU-0001A0-Dl; Mon, 21 Dec 2026 11:22:40 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543959.1719372; Mon, 21 Dec 2026 11:22:40 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbTU-00018t-17; Mon, 21 Dec 2026 11:22:40 +0000
Received: by outflank-mailman (input) for mailman id 1543959;
 Mon, 21 Dec 2026 11:22:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbTS-0000iy-0w
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:22:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbTR-002hV7-Cm
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:22:37 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf2-2eae-0a2a0a5409dd-0a2a4507d4f8-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:37 +0100
Received: from [52.101.228.85]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bf9-b4ea-0a2a45070019-3465e45590f3-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:22:37 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by TYCP286MB1828.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:101::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:22:33 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:22:33 +0000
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
 b=s0as8y0XUwrQrn9hdbp1vN0VZGpFx+LEYPd8aeRqOsyKPsSk/3hTDf531G84kdUv2UaeBvk8b2d+CygYDKRlQOOohRfeY4Y+3ByCcanl7hK0+BQrY4ozeWFhMyWy5cIDcBGnEq/HpXTULalPOczFUF2LUkcxkepqVX/Rpixluqnc1Oldw0bLGMq2G/ncoYGLhUF9AdLLsbyIQjwHU+DCQnoJ4j9h8/QHSUdsNLb/2c5OOYT+dkqwJK7HIJk4crmsPyBdHRr5DKaAaH//74qz2nFbIXWR5Kh0a7MRCI/hwulimLx901OjXKongY0/gP7YIGX7LDLC1OQ1yIVc9grD7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Re0tlMjgfR79H1eEoAuagxJ9XGpo5SPQY7mYv3qjRA=;
 b=xXJPFCyHLfk+uK7XYP25hC3EoVEMvyhB7fwHzDxewG8jh/QHY6Nyhas7s0wtbwaP3ANz/3jTYQYtZIeUhJdDw4MZgeLZakuwlXKnfu0uCKKIKFDKrpQZchDDb9fX2I1SgGoF2EnRMgKfFUXk8oCV0TnvdvYdPSiGbJCaQu6mzP7IvZsbd23lO8qKgQdBLYaTKBGGOr9rym59iyg7lVhkYnkMcyHc+VGlP/PtYy1ZLPirVcF03m8PoRpi236gRv/DKXV1LZP21PI0BsPgRIodNwa+fawX18GSHeVFXOUN+rniIucVI+WsPTzCsc7Y51/jvPzpR3iVyPoKYxvJHm0NRg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Re0tlMjgfR79H1eEoAuagxJ9XGpo5SPQY7mYv3qjRA=;
 b=Hfu3adxlWVGjwnjyUCsOpbbMxZgVj6PPjciuQu63veFsBqWy3zfyTnGPwJ8j4Ow9XvQXvieoe9vRNBCEAvadjDaU1NAvef539SiQBqi09As69SBr23XSHpbSwe9njpRtw01jcHucnzIREKC7Fs1IrRHHHMeVoOqBvb6B3qCuA64=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 27/30] tools/libs/guest: Allocate vNUMA memory from associated pNUMA nodes
Date: Mon, 21 Dec 2026 20:21:03 +0900
Message-ID: <20261221112107.338468-28-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY6P286CA0033.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:3b7::17) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|TYCP286MB1828:EE_
X-MS-Office365-Filtering-Correlation-Id: f95876a0-3e9c-4dd4-b98e-08df5f54b563
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|10070799003|1800799024|10067099003|6133799003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261022115727099003|261009223027099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	GwovYOoN6sk/wO0RSH649G4/su6sbpzvMQFEwzOnArhuFKq/c6Rxr6zzZuFPnKjVttNr+BKmOHJiRFivHNuVbvOz6plnuNZ1Jxaw3kWnN4mbXtsfL7dzQ1HpPk6nEzepUsp6fwHeVVsWvc9x80tEPc0l5Up4vYpbpINWRTy6ItaaIZc9AkfKy+Vntcdt7DnN4Ndh7lWa3AprSfhZ18L2E9/yqpvaj5qt1iYEfU8wfPJbVQM+AMrnDblKWkfCs0hROxyhfYqCNXHPEf6BsCFYId1GihqBAujTH3TwSitFVhzyQ/GoDAm+kWioE04yMCq7s5d0DDkHbayncpwVEDbqWRBG3qWjyy1qVnTba2a1p+ZdB5ckAof4MuiJyKRVXtZMfyWhvtZXNeHyxKQMKGDD4Kh7TR698ojuusefG7zjw/umVSv9nQEZAaVq8tb61kEX8saSwcyXpxNl4sRX3+tkS1yzAQpLzfSSTiJLIx1FKnWtXo/rbNMZCXF6UXX/PDdWgfhX4/lyR8V7aieLUqP6Z7iWV9HW7N1MT4vfbw/S6ABmPhPovpFmJ80Vj8dBdcJC0xq0s8KSg/QRI7ypmHu+mRwUXcw4TL/lvWdbutsqwLnjV+LjjCcBZDvXNMR45duwS3zDqgUuP39bh9jiTtMmhm9OENh3NAoYhYwJNxTdJDw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(10070799003)(1800799024)(10067099003)(6133799003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261022115727099003)(261009223027099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(18002099003)(22082099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?tHzHgaKFk+SV1T4ZPyIYzpWoL/U02xNragcmjaY5rB4NTt301SjYXV2JFjSP?=
 =?us-ascii?Q?yb6Fjq4KBDjA8yGpuwS/KJTyQ7Ni3HvO+D60AkHtOXYgykGVXtYhYGQmNSc6?=
 =?us-ascii?Q?/0qLyXJsSa0C9/e1z97EKpr1gs4rBr2EjHfkO6w3Fd/VNOFRcThmIDxlJ+4o?=
 =?us-ascii?Q?2Rd5HxYZ7lf1O+JSnf80O9wqzqUyivULAaDFb3/62jmK05NV93ac5QAXR4HU?=
 =?us-ascii?Q?HoeKyl+yv7psNMhyznvlyTWc727zkXBOd04XUMOQt/97hdJOnZLTeOaXaZ0u?=
 =?us-ascii?Q?kMRUMc+q2jrxU1agw1/S/kgTKr3Ie47CJn+2dB4X/U7lSF4NsBIH6bWZzJLW?=
 =?us-ascii?Q?jVF2VezjZ4BxF8v0IKadnm1jIX5ZhG0p/9xpxMBE/hquAEgubW+BGSIhQJBS?=
 =?us-ascii?Q?BqYVpcboqEF/Y4WxsqUyXuJ3saySJQAYb1bAkdsEoa6DKX4XqcTL19nkBlS2?=
 =?us-ascii?Q?DbmH/7x4GGN5LD+5iQqaGtmFIraT6PFNr1Fzc5hlpgkjjVl167lLiKgWwz2k?=
 =?us-ascii?Q?QRztelX8fBY58n9v6qwEzPjGZJ3yIGoWYXJZoBkWwQVUL9cf7x8YvZatCt0/?=
 =?us-ascii?Q?D7/ThCXJI66/rm/fboYho2x6MyRqM0gmo9MvCSTUaJGDKhvqMqrvabqpFkph?=
 =?us-ascii?Q?p7LuZRq7mu1rwJN1tvPY6y7viI2kcBOpzlviRVYgT0sa0F0n8h39FjGaLLlD?=
 =?us-ascii?Q?twEr3cea3XKFN8u0l5oMobt8eWJ/TttGwH2h0D4JeHZ5jWAMyGDCztShW72l?=
 =?us-ascii?Q?0e/nR5bf+7vlHC+aU0ZFNe9zoj661ZeHELgH/4jC6PA+VjhgV/5IPqgktEb6?=
 =?us-ascii?Q?wzRFDR1CjlM4Csi24iPKzLyUUd0B3v3S1SfEkx5InkeOHmaLn4tYdlSbxRLT?=
 =?us-ascii?Q?rauDd9eIdHxEkKQbeQDOn2/XNt0VN2vI5OJVYu/uRehOpCLMno7lN8OVWYch?=
 =?us-ascii?Q?lClei9Y3uYgHHigEDkXYVBAxuOXMvcsqCKmRIzH2aZbDo+moaIo0Y81Oi+iZ?=
 =?us-ascii?Q?M0jsAO/sNSULswkm+LOla+L+uU2eJGLNJbX79UO5GSZRhCowvjgY8X1lc5lB?=
 =?us-ascii?Q?MKIQ7GtADIBAzl3ZgWougzw71slQjavCf+8NNEgVl0aTUI/VuZpgomwCNvAc?=
 =?us-ascii?Q?jvIoyd4qdv7G9vu4WNqXJRMDaH8K6efo0urvyg9FaUJ1hmOclYjBaHjf9N+U?=
 =?us-ascii?Q?bjcBWsnSlK4WN2ZU2iQS/BH8mamG43T5IX8bsXQhtmKLYQUsPeWyyxODmoMb?=
 =?us-ascii?Q?dqueXqJZtKOYR4ZhzVZxpiXMtZI59VKJJEA/Ve2Lja3Y5WwTAMpWv3P2/M+A?=
 =?us-ascii?Q?OUAY2qM61wClJDzQofEB+CN4ymsjBA+n1FIIiFlgXUgxc5/HOc6s2gq5NPvj?=
 =?us-ascii?Q?bApj3VV7Yg7kIOs4+7vvQ39bFlSt+A4Ya6DNnGfGGpHHYvQNu/DLJq0gPFx6?=
 =?us-ascii?Q?nurswafkccFIGWWd4RRQpiK3Jkl5+WyIYwwZB/Nq/uyUyxg9TGd5vvqZ/u8f?=
 =?us-ascii?Q?O9gQ2dm/pIvZ9AJuR1X19sYUMEiQzzAM3CryvrGwnwsV6Tx5Ui2PO1TyR9NA?=
 =?us-ascii?Q?tUheRleNFy2c+05/EAgo7f+LYvvWedxDDsfBT0n5/irqAWKcmD6+jEDphjNN?=
 =?us-ascii?Q?QpAPI78cPXJ0UrpIub8grY7ais4EkQz37m651keNm5/S3kYaK6OeDFimguol?=
 =?us-ascii?Q?Wk1DgYRQZlCJH/ltpZkCPHt3zbvBHWLRSk5rACUeR8QGAqhNZgt88PQJNLgK?=
 =?us-ascii?Q?+nMRzBtES9xx+0Pi2iIoEHLv1SK6+Sdj8FqUldqEhThA/esyqw6NUHhwzHXG?=
X-MS-Exchange-AntiSpam-MessageData-1: VI/7K++AyK540A==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: f95876a0-3e9c-4dd4-b98e-08df5f54b563
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:22:33.5905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4jMJapFQ9kpzIAyOyRdc/N4X5pMrFynSwftgFsvo0Nx3Vwk6T5A4d43aCNiYumpa/ImkT/bdWOvSAGt51S8qZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYCP286MB1828
X-purgate-ID: tlsNG-ef75cf/1797852157-A76D2AE4-741803AF/0/0
X-purgate-type: clean
X-purgate-size: 5708
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allocate memory for domU vNUMA nodes from the physical NUMA
nodes specified in the domU configuration file.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
 tools/libs/guest/xg_dom_arm.c | 58 +++++++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 13 deletions(-)

diff --git a/tools/libs/guest/xg_dom_arm.c b/tools/libs/guest/xg_dom_arm.c
index cb0af9f35a..fd75b133f5 100644
--- a/tools/libs/guest/xg_dom_arm.c
+++ b/tools/libs/guest/xg_dom_arm.c
@@ -236,7 +236,7 @@ static int set_mode(xc_interface *xch, uint32_t domid, const char *guest_type)
  */
 static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
                              xen_pfn_t base_pfn, xen_pfn_t *nr_pfns,
-                             xen_pfn_t *extents)
+                             xen_pfn_t *extents, unsigned int memflags)
 {
     /* The mask for this level */
     const uint64_t mask = ((uint64_t)1<<(pfn_shift))-1;
@@ -274,7 +274,7 @@ static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
         extents[i] = base_pfn + (i<<pfn_shift);
 
     nr = xc_domain_populate_physmap(dom->xch, dom->guest_domid, count,
-                                    pfn_shift, 0, extents);
+                                    pfn_shift, memflags, extents);
     if ( nr <= 0 ) return nr;
     DOMPRINTF("%s: populated %#x/%#x entries with shift %d",
               __FUNCTION__, nr, count, pfn_shift);
@@ -285,10 +285,12 @@ static int populate_one_size(struct xc_dom_image *dom, int pfn_shift,
 }
 
 static int populate_guest_memory(struct xc_dom_image *dom,
-                                 xen_pfn_t base_pfn, xen_pfn_t nr_pfns)
+                                 xen_pfn_t base_pfn, xen_pfn_t nr_pfns,
+                                 unsigned int nid)
 {
     int rc = 0;
     xen_pfn_t allocsz, pfn, *extents;
+    unsigned int memflags = 0;
 
     extents = calloc(1024*1024,sizeof(xen_pfn_t));
     if ( extents == NULL )
@@ -303,6 +305,14 @@ static int populate_guest_memory(struct xc_dom_image *dom,
               (uint64_t)(base_pfn + nr_pfns) << XC_PAGE_SHIFT,
               (uint64_t)nr_pfns >> (20-XC_PAGE_SHIFT));
 
+    if ( dom->nr_vmemranges > 0 )
+    {
+        memflags = XENMEMF_exact_node(dom->vnode_to_pnode[nid]);
+
+        DOMPRINTF("%s:     on pNODE%u for vNODE%u",
+                  __FUNCTION__, dom->vnode_to_pnode[nid], nid);
+    }
+
     for ( pfn = 0; pfn < nr_pfns; pfn += allocsz )
     {
         allocsz = min_t(int, 1024*1024, nr_pfns - pfn);
@@ -312,7 +322,7 @@ static int populate_guest_memory(struct xc_dom_image *dom,
         {
             allocsz = 1;
             rc = populate_one_size(dom, PFN_4K_SHIFT,
-                                   base_pfn + pfn, &allocsz, extents);
+                                   base_pfn + pfn, &allocsz, extents, memflags);
             if (rc < 0) break;
             if (rc > 0) continue;
             /* Failed to allocate a single page? */
@@ -321,22 +331,22 @@ static int populate_guest_memory(struct xc_dom_image *dom,
 #endif
 
         rc = populate_one_size(dom, PFN_512G_SHIFT,
-                               base_pfn + pfn, &allocsz, extents);
+                               base_pfn + pfn, &allocsz, extents, memflags);
         if ( rc < 0 ) break;
         if ( rc > 0 ) continue;
 
         rc = populate_one_size(dom, PFN_1G_SHIFT,
-                               base_pfn + pfn, &allocsz, extents);
+                               base_pfn + pfn, &allocsz, extents, memflags);
         if ( rc < 0 ) break;
         if ( rc > 0 ) continue;
 
         rc = populate_one_size(dom, PFN_2M_SHIFT,
-                               base_pfn + pfn, &allocsz, extents);
+                               base_pfn + pfn, &allocsz, extents, memflags);
         if ( rc < 0 ) break;
         if ( rc > 0 ) continue;
 
         rc = populate_one_size(dom, PFN_4K_SHIFT,
-                               base_pfn + pfn, &allocsz, extents);
+                               base_pfn + pfn, &allocsz, extents, memflags);
         if ( rc < 0 ) break;
         if ( rc == 0 )
         {
@@ -415,12 +425,34 @@ static int meminit(struct xc_dom_image *dom)
     assert(ramsize == 0); /* Too much RAM is rejected above */
 
     /* setup initial p2m and allocate guest memory */
-    for ( i = 0; i < GUEST_RAM_BANKS && dom->rambank_size[i]; i++ )
+    if ( dom->nr_vmemranges > 0 )
+    {
+        ramsize = (uint64_t)dom->total_pages << XC_PAGE_SHIFT;
+
+        for ( i = 0; i < dom->nr_vmemranges; i++ )
+            ramsize -= dom->vmemranges[i].end - dom->vmemranges[i].start;
+
+        assert(ramsize == 0);
+
+        for ( i = 0; i < dom->nr_vmemranges; i++ )
+        {
+            if ( (rc = populate_guest_memory(dom,
+                dom->vmemranges[i].start >> XC_PAGE_SHIFT,
+                (dom->vmemranges[i].end - dom->vmemranges[i].start)
+                    >> XC_PAGE_SHIFT,
+                dom->vmemranges[i].nid)) )
+                return rc;
+        }
+    }
+    else
     {
-        if ((rc = populate_guest_memory(dom,
-                                        bankbase[i] >> XC_PAGE_SHIFT,
-                                        dom->rambank_size[i])))
-            return rc;
+        for ( i = 0; i < GUEST_RAM_BANKS && dom->rambank_size[i]; i++ )
+        {
+            if ( (rc = populate_guest_memory(dom,
+                                             bankbase[i] >> XC_PAGE_SHIFT,
+                                             dom->rambank_size[i], 0)) )
+                return rc;
+        }
     }
 
     /*
-- 
2.43.0


