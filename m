Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D89D606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:58:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Sx9+n9p8
Received: from list by lists.xenproject.org with outflank-mailman.1520393.1708199 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNnZ-00034B-Pf; Wed, 09 Dec 2026 19:57:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1520393.1708199; Wed, 09 Dec 2026 19:57:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbNnZ-000344-Mv; Wed, 09 Dec 2026 19:57:57 +0000
Received: by outflank-mailman (input) for mailman id 1520393;
 Wed, 09 Dec 2026 19:57:56 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Jason.Andryuk@amd.com>) id 1xbNnY-00033y-5d
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 19:57:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbNnX-003OQg-Af
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 20:57:55 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b19b281-bab6-0a2a0a5309dd-0a2a45069860-10
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 20:57:54 +0100
Received: from [52.101.201.19]
 (helo=PH7PR06CU001.outbound.protection.outlook.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Jason.Andryuk@amd.com>)
 id 6b19b2c1-195a-0a2a45060019-3465c9134c1a-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 20:57:54 +0100
Received: from BL8PEPF000000B1.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:20f:fc04::6f4) by IA0PR12MB8645.namprd12.prod.outlook.com
 (2603:10b6:208:48f::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:57:46 +0000
Received: from BN6PEPF00000074.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::aa9) by BL8PEPF000000B1.outlook.office365.com
 (2603:10b6:20f:fc04::6f4) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Wed, 9
 Dec 2026 19:57:46 +0000
Received: from satlexmb07.amd.com (165.204.84.17) by
 BN6PEPF00000074.mail.protection.outlook.com (10.167.248.201) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Wed, 9 Dec 2026 19:57:45 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:45 -0600
Received: from satlexmb07.amd.com (10.181.42.216) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 9 Dec
 2026 13:57:45 -0600
Received: from amd-BIRMANPLUS.mshome.net (10.180.168.240) by
 satlexmb07.amd.com (10.181.42.216) with Microsoft SMTP Server id 15.2.2562.57
 via Frontend Transport; Wed, 9 Dec 2026 13:57:44 -0600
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
 b=j7gLefiecHk2Wo4+vOrertxiqqa1vcm61wnI4vL6hr3eFRwxSES1SK7Bq2pCjFbAIhEJ9ec4Dy6Ha3nRB7p7hYcAvjJuLfKtZR3Tu6I6r2229YYIxteUP5OB/hHHgbfe5LpTex6S0Cxi+9EsU193nqxOqHOWuXM1aNMiWU53RDdNkfcvwmy6RvLcJnoMxgwoPL0K1f1z6+iIRSXie2A8XQhpOwNz6SWR/Ud3jKecohd2PsuVpPQX9U+NSnwglg86RvxL7EL6z0RJbq9xbW8kJlzqqxJSPN7/5cYkBKCSZx37I0AGcQoaIOMOQMtfxCjPG2ub/+Yo4iD10HSAu3X4MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=q7sjZ3i0D3WTusCj97WHKRh+BPMswUc0CtXtShOc0bc=;
 b=D89fwURfMqwZEJMJLkQfeMVnJWsuxVS2raMZgYtowg+ojCSlHw0JinL6CPYrP8/oSASu1i8wHsmAEJBJe2z956gwMCl8YmpMJzAaNSN18ueYW7JD+M/kx0ZBbexFLHRZhJYoO6QUhNe27hp4UrpBXtI/kfxwOz+JxtNTmsIwnOH2c/Uz+1aT2pFD8lYElHf/BAy0G79G5L8F34q9JIdyMOjEBV42Zru3spEnaObD18KMCRv2+iQjW5QfYcU+XdnMMISvPtHZHB3cFkLU/Z6G6ojXRxZ2LOb1vqlSh53dzIvMSr2lBJsB1D8Ymx+j/Rpw49R1fH3e3kJ3WsHKeH58tA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=lists.xenproject.org smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=q7sjZ3i0D3WTusCj97WHKRh+BPMswUc0CtXtShOc0bc=;
 b=Sx9+n9p8mOIDVWi67G51yQAgZBfEDw/MwYa7scPpLgnEXAfL2PivzE4eRJ7cwuQVAs9rIkp7J4Rxmdyu0EIbwNH7CUbIRUkRvJ/9s17iwUbTuHaCFsplkOg4GKIrwJNBozwdVFndyCVDGc+90yGZOHr2KUDyxcm4NzUnnj1EmRc=
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
From: Jason Andryuk <jason.andryuk@amd.com>
To: <xen-devel@lists.xenproject.org>
CC: Jason Andryuk <jason.andryuk@amd.com>, Jan Beulich <jbeulich@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>, Teddy Astie
	<teddy.astie@vates.tech>
Subject: [PATCH] x86/irq: Return -EEXIST from map_domain_pirq()
Date: Wed, 9 Dec 2026 14:57:37 -0500
Message-ID: <20261209195737.25362-1-jason.andryuk@amd.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN6PEPF00000074:EE_|IA0PR12MB8645:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d4659a5-a99e-4281-c27a-08df562eb18a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|11063799006|261009223027099003|18002099003|261028144727099003|56012099006|10067099003|261026121527099003|261022105027099003|261026140227099003|261102123227099003|261021121427099003|261022075727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	4hOSsOxqKtK3vPgCLmmxAdBEVciX3JJ3q6UgAqsrCit/O6lZ2qH9/6dGeYkDOzL+SmXwvC2oCClDWS6EjqP5jmr3maA4sX0WQXOjwmmpf7ksqnnrklcXhjtowZDakV10HD3zNe+hfwh97pS6eWVTE2Bac3LVx6/t3bPo7I225DNhqYoF77wrHhYpyIWNtOVhKeKCslRZIJCOPOOE/OEVbPXcQFfJB2MZxSoPzGCut0Nvps0Oas9ugmIiFFC4VFHBVRvs/uH0KAZn6BN0q+UGAF+yrJEyPyFQ8YQte+Qwj8sfETvJdbYZVJgObxKSKCwEmygq7WDnaMAEOpkIgsCk87Fi5qri5wxsSGbTdOmcVXnXV13XGnU/nRZUDQwWu42SZg2SkfxwUdvnRJupDM8nC6maQ8qx8dp5umAtHlhScA+4nPtWVZKJ4uOFv9j63ZHCifMquab2/kwJEI7PoRH7cwy7tqJQJ6u9bRPCcz5z9gRNaiGV4fTm2NqoLifIb+ucKsbvo8YT12UxX1ErDhqHqkGmNtToeAGRZdyZ1sHZLxIlSQqod1oUMgWkbMC/aLsNIMvNa7D4WsSf+QyAroTF/3fFxb9mMpugRGUF2fbhFqjA2EKz12oLq3kBR5ymnPX9ydO5Po7hjpMG+m/b6N/NiEkbMSnYj5/4wXM2nyixLNcYMv7RTrRFCXxtX/jDrx8Cq7UsR84/Yz8bJjzLF+NEUw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(11063799006)(261009223027099003)(18002099003)(261028144727099003)(56012099006)(10067099003)(261026121527099003)(261022105027099003)(261026140227099003)(261102123227099003)(261021121427099003)(261022075727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	A4Mc+4ZnpILRtmXA2krwP3QAezlC/iT3MwMkCkbJRM/Y2h3VpBAWDzlWmrty3tgbFRqUV4fy5lHZt3DSKC/8In2adOyrgXlaw9mOMTpSyiMQpdkIP4XoCBuUDoO6CaNTvF0Bzwi4H9iZFkq4eSKUL6VI9HceFedHAvmVnc5j3WFGpI8RK+h9Iw46ZBcPS8Q//pn3RpPsD2hTa+ScPOHa4Ggl4WdKnngcgloZwEQqhP7PF4SRGnOkGGkQ96n0TnEsfywrj6ALCGsElnrNjurnWM47XGnlbIQGquqRadnzUWJGWJNLDH0W7Bor3M2++n7kt9rxNTpfz2U1l/0LGgbLqdDEH1kLcfftyMIPt+qFGqTZ7qRW31JGDLPFg8K/0GbEAxQH93AaZJwCS72DsVrp/GUGzDzGk1pBQ2NOHp5m3mbcBCthkN/NxJ7MP6+SiZJR
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:57:45.6611
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d4659a5-a99e-4281-c27a-08df562eb18a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN6PEPF00000074.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8645
X-purgate-ID: tlsNG-16d1c6/1796846274-F667277B-60D3F22A/0/0
X-purgate-type: clean
X-purgate-size: 2405
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit bfc341a65cfb ("x86: Make the hypercall PHYSDEVOP_alloc_irq_vector
hypercall dummy.") modified map_domain_pirq() to return 0 when an irq or
pirq is already mapped, when it previously returned -EINVAL.  This
occurred when moving map_domain_pirq()'s call from
PHYSDEVOP_alloc_irq_vector into PHYSDEVOP_apic_write.

However, this means other callers cannot detect when a pirq or irq is
already mapped.  Since success is returned but the pirq is not
connected, it will never fire.

Modify map_domain_pirq() to return -EEXIST.  -EINVAL is already returned
elsewhere in map_domain_pirq(), so -EEXIST allows identifying this case.
With that, squash -EEXIST in ioapic_guest_write() so the behavior does not
change.

This patch originated from testing allocate_and_map_gsi_pirq() with a
domU and Hyperlaunch.  The false "success" meant a GSI wasn't wired
properly.  Returning -EEXIST correctly propagates the failure.

In allocate_and_map_msi_pirq(), an -EEXIST now results in calling
destroy_irq() instead of leaking the irq allocated earlier in the
function.

Signed-off-by: Jason Andryuk <jason.andryuk@amd.com>
---
v2:
Shorter code in ioapic_guest_write()
Mention allocate_and_map_{g,m}si_pirq() in commit message
---
 xen/arch/x86/io_apic.c | 2 +-
 xen/arch/x86/irq.c     | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/xen/arch/x86/io_apic.c b/xen/arch/x86/io_apic.c
index 01cf8fc735..b51108e2ee 100644
--- a/xen/arch/x86/io_apic.c
+++ b/xen/arch/x86/io_apic.c
@@ -2277,7 +2277,7 @@ int ioapic_guest_write(unsigned long physbase, unsigned int reg, u32 val)
         ret = map_domain_pirq(hardware_domain, pirq, irq,
                               MAP_PIRQ_TYPE_GSI, NULL);
         write_unlock(&hardware_domain->event_lock);
-        if ( ret < 0 )
+        if ( ret < 0 && ret != -EEXIST )
             return ret;
     }
 
diff --git a/xen/arch/x86/irq.c b/xen/arch/x86/irq.c
index 26db24aac6..5493b54896 100644
--- a/xen/arch/x86/irq.c
+++ b/xen/arch/x86/irq.c
@@ -2211,7 +2211,7 @@ int map_domain_pirq(
         dprintk(XENLOG_G_WARNING,
                 "dom%d: pirq %d or irq %d already mapped (%d,%d)\n",
                 d->domain_id, pirq, irq, old_pirq, old_irq);
-        return 0;
+        return -EEXIST;
     }
 
     ret = xsm_irq_mapping(XSM_HOOK, d, irq, msi ? &msi->sbdf : NULL, true);
-- 
2.34.1


