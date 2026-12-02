Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2634C606A322
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 18:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=row3jk7E
Received: from list by lists.xenproject.org with outflank-mailman.1510914.1703461 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1f-0001l0-31; Wed, 02 Dec 2026 18:25:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1510914.1703461; Wed, 02 Dec 2026 18:25:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYp1e-0001kt-Tv; Wed, 02 Dec 2026 18:25:54 +0000
Received: by outflank-mailman (input) for mailman id 1510914;
 Wed, 02 Dec 2026 18:25:53 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <kevin.lampis@citrix.com>) id 1xYp1d-0001k4-E7
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 18:25:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYp1c-000zui-A4
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 19:25:52 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b106288-e002-0a2a0a5209dd-0a2a4508bedc-34
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:52 +0100
Received: from [40.93.201.40]
 (helo=CY3PR05CU001.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <kevin.lampis@citrix.com>)
 id 6b1062ae-f659-0a2a45080019-285dc92865ca-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 19:25:51 +0100
Received: from BY1PR03MB7996.namprd03.prod.outlook.com (2603:10b6:a03:5b2::8)
 by IA3PR03MB7547.namprd03.prod.outlook.com (2603:10b6:208:507::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Wed, 2 Dec
 2026 18:25:49 +0000
Received: from BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07]) by BY1PR03MB7996.namprd03.prod.outlook.com
 ([fe80::5068:e1b5:b478:8d07%3]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 18:25:49 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OR1SzzRTCv8eGh3V4gwpH3WYsfsgm+SlbYMw6UgHtlQMU2uuahZJzKwkGz9gaLUyn9/WDkx9CdxxRm+rfRDstnGgsuhqyhcFD+YY+DbUFQ1IB3OlcdUz5c9/fD9PpsRxFawoMOgurnUiLkW2L5oImRsKX7VUuW0vPVrqPkY2yO/6dF81GoRy6IS0z5BoizOkhzcRlD1616SeeHn+GpGGTigIvDCIs+VRo/fHp1BOFF/y3apuYd6JG2zygc2b3C4uDMbWJPh2yNnTdiD6SrFger7fDSzYJGuefwawFIRY0q+vTkGWO+N16nbNRdIM7ZC/OaQopPRHiO5tsgaswFRLrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uq2E0tTvI2ElABJg41BrYQNCHICfnHHXN4YMsqLhEQY=;
 b=y7Hksf+/YOi1vsI30JuQvZKhbQVQGw+InpUABCl3VdK2tOLCQfuuo5YBvrLzeBkCDNd0Mm/ND1r6cazVsVAZBe0kvmdR1T6TTAlXgS2sOXT9ypy98wDBMKMRH02257/jm+jD2UdtGC+Jrqs6Zzaqp5/4BI7jOlCob1xfr1YoVU1tlc/I5Tc1eWCoQ55CrGH1jGzkibqFjHXAcD2kFHXba9FCruul9SQwor1DqfZsjksH+ENfn2HsUoT+uUP/759VB+Yb4pWJ9mbadvUlTS7GtDJvsCI0iHW22cgJIDV33XZJmcHoYC8Im1py+Sko7UDLZULRYZR9bwuD90Qv+KOOYQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uq2E0tTvI2ElABJg41BrYQNCHICfnHHXN4YMsqLhEQY=;
 b=row3jk7E4dARydN/mzPQxXugxbVRG7jXYwnXKAuyDNSk+SqzxlHgznxLGqXr1okMtowCSutOi2kEPWOCMYNCtlHpWQusx+IrWdhQaHEal3Htz8bqRSHo4SPddqJtdyEtQHGyMRHSil8AF5xrXARdZRkDmiTkdeV+1gfM5rFrMrk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Kevin Lampis <kevin.lampis@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Kevin Lampis <kevin.lampis@citrix.com>
Subject: [PATCH v7 1/4] x86: extend mod_l*_entry() to optionally return the old PTE value
Date: Wed,  2 Dec 2026 18:25:33 +0000
Message-ID: <20261202182536.2452477-2-kevin.lampis@citrix.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261202182536.2452477-1-kevin.lampis@citrix.com>
References: <20261202182536.2452477-1-kevin.lampis@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LO4P123CA0542.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:319::7) To BY1PR03MB7996.namprd03.prod.outlook.com
 (2603:10b6:a03:5b2::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PR03MB7996:EE_|IA3PR03MB7547:EE_
X-MS-Office365-Filtering-Correlation-Id: 61942cea-18bf-4901-c2af-08df50a1afce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|22082099003|261009223027099003|18002099003|6133799003|3023799007|56012099006|10067099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	iqndUVUtiWSWyAEJauzgqTjqrDXwWgOSXGYyuCEC9+HDPeL1VFwq8L72KhoD1KUcwCn4SeOcV1PepZVo6eWvLAaeeGzDDOEX6M9jHnlUwGyev8VasQZQXvKpD0Rtu/RrXCwQB4QD1odUD3XMmag4BhZreVrNIkK7FperTN2Jn6XaNxRWZsJjTw7oFDyv2dR3tsBitxMWvYbPBFu4bQJ3KOCdLIo3AoaGv53i5UDG/Rn/BhLRVbeZ/No5vxHAakm9t/zEpKOgtqMvAquw5JSfL9AWBgWmbWYDi2gAOddzzgOkKAbCuUSCfKbbCSisEuY4vKHkn6FJnGDLHa8sWrgYJAMjJNmlMTdB7k+OmfR9MW5CZntOIOezimYtENTZhjZxbu9L5tEPwbS4QFDlbjHM5k6b7mMmMrZZUGwZck52S1SJw/9Da5nnjWKJRGc4XnHblaPiDzfAGrMBfa/0PCwaFUjlMuvdxmK2uuHdg8rHALpL5BCL/QQudKjv560QOO856YrSMxpGGpsEErbZR8GkH9R6L47qCi3Ocf1VYjjOUrhO/AH6QeWkiNSDEXfF4PyolJKziJinxYRdx4S3E/I+1tsm9C5htpmESyqy9+XeSG0SNTpuct37cV2q9P8SOWxGqHp+TMbbbqwq0ZlNc3GII75DRkyTBu4wWDylBtY7CNw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BY1PR03MB7996.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(22082099003)(261009223027099003)(18002099003)(6133799003)(3023799007)(56012099006)(10067099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261022105027099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8VAuW4BUmIwpfccCaVoZno2bgdsOsEy8gYlx0ual11DI2sFl29MS0sCXlfmQ?=
 =?us-ascii?Q?+vJpOQIbSNTD5nau2Dj+0lUx1siEn2aGo7mNsJYUIre98oHZf7T8OxoILWyZ?=
 =?us-ascii?Q?Ooz/6VYPMhJvz0s2zLeRAM7O0oZ0xmtFPmI3oxats4D3JcUwZRTVKkTuiw6t?=
 =?us-ascii?Q?ncwHdczUsfRIechu6xrPTRY04f4JuhSLkPKfxwGjkftrrdItYr161MK3M+ws?=
 =?us-ascii?Q?lO27SpFCtaz0dxsz5U671+HrbTldUvhPHlSmw/ylC9Xh/EVCLwSn863vBpbX?=
 =?us-ascii?Q?2VCavLSb8OdBaIexOgYlBG+WXznX8aU+Zku9BEd10uudPLKu3465u0jtMsxy?=
 =?us-ascii?Q?7sIp1e/d2U5jb1QlE9P3zWP3beT1/XTbg+CUwOga2mnzeREpIVPgaQuwi/hs?=
 =?us-ascii?Q?mSqeWvpqckqRMyfBY1Yz1DzAw4Emp99ZykS/mvwZ7Yxl5a1kSzLUX4GRN1li?=
 =?us-ascii?Q?ngdR3mEDrZA4ugTP1jPLiN+Ntl+5vb3VKoIMQcOUqOaNcuZVMutbruXfZTj9?=
 =?us-ascii?Q?GYhnJJUPu0pDO8lG48Pbh0Dp4qMIFiyaiDX/I4vKOh2qxEpKQ2rKo7LeX5Mq?=
 =?us-ascii?Q?3/CdPzLINzmBh7y5LYlEovzOp5FkoBn9DgdeY+iTug7sJrYozvBHWrvHCQxv?=
 =?us-ascii?Q?1xEbH5+UDTooqGs/cvXv1sKlySJlWzDK+Q6c2e6M8GUgzjB08VxJ7BG9I7SQ?=
 =?us-ascii?Q?dF5wiZOJYjdjKadrYi16Dd2lvnHbIudjZMK3XlRwmSxdicpW9sJwYe2lt+4V?=
 =?us-ascii?Q?Pfc8upNF8o1sKCQc4ggYxkKH8IxcbCc75Inba2qWpugaWipL26fWFP3hefPm?=
 =?us-ascii?Q?H6yxX2k9PT3P5BJvExOfcdLKEqkmhGz4rCrtzd3b21xiC0w3sr9nMqqvKg08?=
 =?us-ascii?Q?JY4SJ0t0k7qXNLN6LmWMcNH49Un5gGhih9vFHZydERf73mgKaX/trpl0N+ZV?=
 =?us-ascii?Q?YYA5fYyfWsB17sFIrWeopOvb80GC2V/M9WWHm/cInGsWDjN3ENpGViZ05inO?=
 =?us-ascii?Q?/rfoI/YIEJvNwsgKHRdKoQ7vR4shjoZmiLSjjyfvRsdNNDbUzrY9Xejb2EX0?=
 =?us-ascii?Q?apCdq16Xyp7jUeyaRowPWLe3OfsxVP6/j+H/Jd9cHz8/ZepYTEtR0t/rEkFA?=
 =?us-ascii?Q?aIN9RS6rHyRiv8KmBW6ZsEQ1yluJX7fIEnYxBKaZ75gMRswOUF8tYHxkuw/l?=
 =?us-ascii?Q?6g9rbk2D30PfiUb+h5yd/246WubcBbWGSFGvAntO7AD66dmbEACfIzzQKxil?=
 =?us-ascii?Q?u9l+HDDX9WCri7jg+pZm0QEtFpGQLVG0DURwfqJ8XSEgkyK+YNMYSNPSWsGS?=
 =?us-ascii?Q?VqC5jLbTrJS/2jGbPHj8Uc0mMnpqmmqORwA8TEivmiTznRLiFgrazmWHxPpy?=
 =?us-ascii?Q?RYrRa5R+BakvWB7b+uKLfmIl63D9F3drfCOJNG3VhN3onH7luSUfHRUZQvtc?=
 =?us-ascii?Q?a7n3oZzIJkaofG9fkk2eIIajHqxEh6vhssjvsqy6B54BKui5zmq2408mFGpM?=
 =?us-ascii?Q?yIv0ONi+U9s9H/5w4J+IFbQ1ZI32tKuA8fj5IHb+Oww+l/CC1hUTCaKuMoyv?=
 =?us-ascii?Q?3MAc+eNIvx0totnYgkp2+JwdRtuDXo1I1GngHypTKAjFlldStt0DTMBHadJl?=
 =?us-ascii?Q?MpwkKaaPIOFNWTIhBSE+A0NFtCa8SA4LPk+Sf1VfVF9l19HoRS+YDRbwUbux?=
 =?us-ascii?Q?5buJm01Lw4VQIEnEdYT0eFiVM1krZ3Lh2orZu3OuCHivYjf6CmdxTS7KVPJm?=
 =?us-ascii?Q?E50Nq3toZQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61942cea-18bf-4901-c2af-08df50a1afce
X-MS-Exchange-CrossTenant-AuthSource: BY1PR03MB7996.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 18:25:48.1082
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5RW54hrrARQEV+7kfoyVL5q9LhaEZQ/sRqNF6o0U3kgyKaTwJ2d6BwLX8Etxm0XbREWJz7VpP5sOdgdCR+mNGQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR03MB7547
X-purgate-ID: tlsNG-c1860d/1796235952-CD14E87B-5ED541DA/0/0
X-purgate-type: clean
X-purgate-size: 11166
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Calling mod_l*_entry() with a valid ol*e_out pointer will do atomic
CMPXCHG to set the new pte value and return the old pte value through
the ol*e_out pointer. If the ol*e_out pointer is NULL then old behavior
is preserved.

Signed-off-by: Kevin Lampis <kevin.lampis@citrix.com>
Signed-off-by: Jan Beulich <jbeulich@suse.com>
---
Changes in v7:
- UPDATE_ENTRY0 remove semicolon and wrap in parenthesis

Changes in v6:
- Write of the output value moved into UPDATE_ENTRY().
- Use count_args() to keep call semantics the same for non-SWAP users
- The temporary `out_` variable is not strictly necessary for upstream
  but we have something in our patchqueue that falls foul of
  -Werror=address without it.

Changes in v5:
- Refactoring the mod_l*_entry() functions was split out
  into a patch before this one

Changes in v4:
- Refactor how UPDATE_ENTRY is used
- Update commit message to specify CMPXCHG instead of xchg

Changes in v3:
- Add swap to mod_l{2,3,4}_entry()

Changes in v2:
- UPDATE_ENTRY now returns the old pte value instead of using an out
  pointer
---
 xen/arch/x86/mm.c    | 45 ++++++++++++++++++++++++++------------------
 xen/arch/x86/pv/mm.h | 28 ++++++++++++++++++++++-----
 2 files changed, 50 insertions(+), 23 deletions(-)

diff --git a/xen/arch/x86/mm.c b/xen/arch/x86/mm.c
index dee06828b3bc..7ee71e5cc61d 100644
--- a/xen/arch/x86/mm.c
+++ b/xen/arch/x86/mm.c
@@ -2197,7 +2197,8 @@ static void l3t_unlock(struct page_info *page)
 /* Update the L1 entry at pl1e to new value nl1e. */
 static int mod_l1_entry(l1_pgentry_t *pl1e, l1_pgentry_t nl1e,
                         mfn_t gl1mfn, unsigned int update_flags,
-                        struct vcpu *pt_vcpu, struct domain *pg_dom)
+                        struct vcpu *pt_vcpu, struct domain *pg_dom,
+                        l1_pgentry_t *ol1e_out)
 {
     l1_pgentry_t ol1e = l1e_read(pl1e);
     struct domain *pt_dom = pt_vcpu->domain;
@@ -2258,7 +2259,8 @@ static int mod_l1_entry(l1_pgentry_t *pl1e, l1_pgentry_t nl1e,
         /* Fast path for sufficiently-similar mappings. */
         if ( !l1e_has_changed(ol1e, nl1e, ~FASTPATH_FLAG_WHITELIST) )
         {
-            UPDATE_ENTRY(l1, pl1e, ol1e, nl1e, gl1mfn, pt_vcpu, update_flags);
+            UPDATE_ENTRY(l1, pl1e, ol1e, nl1e, gl1mfn, pt_vcpu, update_flags,
+                         ol1e_out);
             if ( page )
                 put_page(page);
             return 0;
@@ -2284,7 +2286,7 @@ static int mod_l1_entry(l1_pgentry_t *pl1e, l1_pgentry_t nl1e,
     else if ( pv_l1tf_check_l1e(pt_dom, nl1e) )
         return -ERESTART;
 
-    UPDATE_ENTRY(l1, pl1e, ol1e, nl1e, gl1mfn, pt_vcpu, update_flags);
+    UPDATE_ENTRY(l1, pl1e, ol1e, nl1e, gl1mfn, pt_vcpu, update_flags, ol1e_out);
 
     put_page_from_l1e(ol1e, pt_dom);
     return 0;
@@ -2296,7 +2298,8 @@ static int mod_l2_entry(l2_pgentry_t *pl2e,
                         l2_pgentry_t nl2e,
                         mfn_t mfn,
                         unsigned int update_flags,
-                        struct vcpu *vcpu)
+                        struct vcpu *vcpu,
+                        l2_pgentry_t *ol2e_out)
 {
     l2_pgentry_t ol2e;
     struct domain *d = vcpu->domain;
@@ -2328,7 +2331,8 @@ static int mod_l2_entry(l2_pgentry_t *pl2e,
         /* Fast path for sufficiently-similar mappings. */
         if ( !l2e_has_changed(ol2e, nl2e, ~FASTPATH_PDE_FLAG_WHITELIST) )
         {
-            UPDATE_ENTRY(l2, pl2e, ol2e, nl2e, mfn, vcpu, update_flags);
+            UPDATE_ENTRY(l2, pl2e, ol2e, nl2e, mfn, vcpu, update_flags,
+                         ol2e_out);
             return 0;
         }
 
@@ -2340,7 +2344,7 @@ static int mod_l2_entry(l2_pgentry_t *pl2e,
     else if ( pv_l1tf_check_l2e(d, nl2e) )
         return -ERESTART;
 
-    UPDATE_ENTRY(l2, pl2e, ol2e, nl2e, mfn, vcpu, update_flags);
+    UPDATE_ENTRY(l2, pl2e, ol2e, nl2e, mfn, vcpu, update_flags, ol2e_out);
 
     put_page_from_l2e(ol2e, mfn, PTF_defer);
 
@@ -2352,7 +2356,8 @@ static int mod_l3_entry(l3_pgentry_t *pl3e,
                         l3_pgentry_t nl3e,
                         mfn_t mfn,
                         unsigned int update_flags,
-                        struct vcpu *vcpu)
+                        struct vcpu *vcpu,
+                        l3_pgentry_t *ol3e_out)
 {
     l3_pgentry_t ol3e;
     struct domain *d = vcpu->domain;
@@ -2382,7 +2387,8 @@ static int mod_l3_entry(l3_pgentry_t *pl3e,
         /* Fast path for sufficiently-similar mappings. */
         if ( !l3e_has_changed(ol3e, nl3e, ~FASTPATH_PDE_FLAG_WHITELIST) )
         {
-            UPDATE_ENTRY(l3, pl3e, ol3e, nl3e, mfn, vcpu, update_flags);
+            UPDATE_ENTRY(l3, pl3e, ol3e, nl3e, mfn, vcpu, update_flags,
+                         ol3e_out);
             return 0;
         }
 
@@ -2394,7 +2400,7 @@ static int mod_l3_entry(l3_pgentry_t *pl3e,
     else if ( pv_l1tf_check_l3e(d, nl3e) )
         return -ERESTART;
 
-    UPDATE_ENTRY(l3, pl3e, ol3e, nl3e, mfn, vcpu, update_flags);
+    UPDATE_ENTRY(l3, pl3e, ol3e, nl3e, mfn, vcpu, update_flags, ol3e_out);
 
     put_page_from_l3e(ol3e, mfn, PTF_defer);
     return 0;
@@ -2405,7 +2411,8 @@ static int mod_l4_entry(l4_pgentry_t *pl4e,
                         l4_pgentry_t nl4e,
                         mfn_t mfn,
                         unsigned int update_flags,
-                        struct vcpu *vcpu)
+                        struct vcpu *vcpu,
+                        l4_pgentry_t *ol4e_out)
 {
     struct domain *d = vcpu->domain;
     l4_pgentry_t ol4e;
@@ -2435,7 +2442,8 @@ static int mod_l4_entry(l4_pgentry_t *pl4e,
         /* Fast path for sufficiently-similar mappings. */
         if ( !l4e_has_changed(ol4e, nl4e, ~FASTPATH_PDE_FLAG_WHITELIST) )
         {
-            UPDATE_ENTRY(l4, pl4e, ol4e, nl4e, mfn, vcpu, update_flags);
+            UPDATE_ENTRY(l4, pl4e, ol4e, nl4e, mfn, vcpu, update_flags,
+                         ol4e_out);
             return 0;
         }
 
@@ -2447,7 +2455,7 @@ static int mod_l4_entry(l4_pgentry_t *pl4e,
     else if ( pv_l1tf_check_l4e(d, nl4e) )
         return -ERESTART;
 
-    UPDATE_ENTRY(l4, pl4e, ol4e, nl4e, mfn, vcpu, update_flags);
+    UPDATE_ENTRY(l4, pl4e, ol4e, nl4e, mfn, vcpu, update_flags, ol4e_out);
 
     put_page_from_l4e(ol4e, mfn, PTF_defer);
     return 0;
@@ -3325,7 +3333,7 @@ int new_guest_cr3(mfn_t mfn)
                           l4e_from_mfn(mfn,
                                        (_PAGE_PRESENT | _PAGE_RW |
                                         _PAGE_USER | _PAGE_ACCESSED)),
-                          gt_mfn, 0, curr);
+                          gt_mfn, 0, curr, NULL);
         unmap_domain_page(pl4e);
         switch ( rc )
         {
@@ -4163,14 +4171,14 @@ long do_mmu_update(
                 {
                 case PGT_l1_page_table:
                     rc = mod_l1_entry(va, l1e_from_intpte(req.val), mfn,
-                                      update_flags, v, pg_owner);
+                                      update_flags, v, pg_owner, NULL);
                     break;
 
                 case PGT_l2_page_table:
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
                     rc = mod_l2_entry(va, l2e_from_intpte(req.val), mfn,
-                                      update_flags, v);
+                                      update_flags, v, NULL);
                     if ( !rc )
                         flush_linear_pt = true;
                     break;
@@ -4179,7 +4187,7 @@ long do_mmu_update(
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
                     rc = mod_l3_entry(va, l3e_from_intpte(req.val), mfn,
-                                      update_flags, v);
+                                      update_flags, v, NULL);
                     if ( !rc )
                         flush_linear_pt = true;
                     break;
@@ -4188,7 +4196,7 @@ long do_mmu_update(
                     if ( unlikely(pg_owner != pt_owner) )
                         break;
                     rc = mod_l4_entry(va, l4e_from_intpte(req.val), mfn,
-                                      update_flags, v);
+                                      update_flags, v, NULL);
                     if ( !rc )
                         flush_linear_pt = true;
                     if ( !rc && pt_owner->arch.pv.xpti )
@@ -4528,7 +4536,8 @@ static int __do_update_va_mapping(
         goto out;
     }
 
-    rc = mod_l1_entry(pl1e, val, gl1mfn, MMU_NORMAL_PT_UPDATE, v, pg_owner);
+    rc = mod_l1_entry(pl1e, val, gl1mfn, MMU_NORMAL_PT_UPDATE, v, pg_owner,
+                      NULL);
 
     page_unlock(gl1pg);
     put_page(gl1pg);
diff --git a/xen/arch/x86/pv/mm.h b/xen/arch/x86/pv/mm.h
index 8ee776509c8b..00d3228778f8 100644
--- a/xen/arch/x86/pv/mm.h
+++ b/xen/arch/x86/pv/mm.h
@@ -2,6 +2,7 @@
 #define __PV_MM_H__
 
 #include <asm/shadow.h>
+#include <xen/macros.h>
 
 l1_pgentry_t *map_guest_l1e(unsigned long linear, mfn_t *gl1mfn);
 
@@ -105,14 +106,31 @@ static inline intpte_t update_intpte(intpte_t *p, intpte_t old, intpte_t new,
     return old;
 }
 
+#define UPDATE_ENTRY0(_t ,_p ,_o ,_n ,_m ,_v , fl)                  \
+    ((void)update_intpte(&_t ## e_get_intpte(*(_p)),                \
+                                  _t ## e_get_intpte(_o),           \
+                                  _t ## e_get_intpte(_n),           \
+                                  _m, _v, fl))
+
+#define UPDATE_ENTRY1(_t ,_p ,_o ,_n ,_m ,_v , fl, out) do {        \
+    intpte_t old_ = update_intpte(&_t ## e_get_intpte(*(_p)),       \
+                                  _t ## e_get_intpte(_o),           \
+                                  _t ## e_get_intpte(_n),           \
+                                  _m, _v, fl);                      \
+    typeof(out) out_ = (out);                                       \
+    if ( out_ )                                                     \
+        *out_ = _t ## e_from_intpte(old_);                          \
+} while ( false )
+
+#define UPDATE_ENTRY__(nr)  UPDATE_ENTRY ## nr
+#define UPDATE_ENTRY_(nr)  UPDATE_ENTRY__(nr)
+
 /*
  * Macro that wraps the appropriate type-changes around update_intpte().
- * Arguments are: type, ptr, old, new, mfn, vcpu
+ * Arguments are: type, ptr, old, new, mfn, vcpu, flags, [out]
  */
-#define UPDATE_ENTRY(_t ,_p ,_o ,_n ,_m ,_v , fl)                   \
-    update_intpte(&_t ## e_get_intpte(*(_p)),                       \
-                  _t ## e_get_intpte(_o), _t ## e_get_intpte(_n),   \
-                  _m, _v, fl)
+#define UPDATE_ENTRY(_t ,_p ,_o ,_n ,_m ,_v, fl, out...) \
+    UPDATE_ENTRY_(count_args(out))(_t ,_p ,_o ,_n ,_m ,_v , fl, ## out)
 
 static always_inline l1_pgentry_t adjust_guest_l1e(l1_pgentry_t l1e,
                                                    const struct domain *d)
-- 
2.52.0


