Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B703606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 07:39:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=kx6hCoHK
Received: from list by lists.xenproject.org with outflank-mailman.1507387.1700408 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyt-0001ui-7h; Mon, 30 Nov 2026 07:39:23 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507387.1700408; Mon, 30 Nov 2026 07:39:23 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXvyt-0001uX-3r; Mon, 30 Nov 2026 07:39:23 +0000
Received: by outflank-mailman (input) for mailman id 1507387;
 Mon, 30 Nov 2026 07:39:22 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xXvys-0001tW-08
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 07:39:22 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXvyr-003Chr-CT
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 08:39:21 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d2824-8faa-0a2a0a5109dd-0a2a4507dcb8-22
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:21 +0100
Received: from [52.101.48.28]
 (helo=MW6PR02CU001.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0d2827-b4ea-0a2a45070019-3465301ce07a-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 08:39:21 +0100
Received: from DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
 by LV1PR03MB989657.namprd03.prod.outlook.com (2603:10b6:408:3f4::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 07:39:17 +0000
Received: from DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81]) by DSWPR03MB989140.namprd03.prod.outlook.com
 ([fe80::ffb:8708:b9c5:4f81%5]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 07:39:17 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tHhBja7m5fXkkhQw2tKoMUgGBekKF8IFRZkcKrUc/w+T7q/QKCixbkgWdNXn3hb2vQyEuO0ENOpaxrDk9sFXpTX8Tqgq9v8APF0yOWkOwKPEdSX7wKr2RMF0x4w0a/M6vU9zJYnLXtryLnK5tPQgt/5ZM+AJPnKikACPQ8cmjLrvXpiMM072NZUx55M7ZHG4cPBiMh1XvAyPIUO5DxMuvKdn8erqlaOUUJ6zubXisPmqt2FCUfoBgp01hfKlM45g1exzghh85ufk9IeUgy60Va7j9TF5eWiXIYawZCZmV7TROXtLKGyIivY4TLeaNGZGlMs/SRswcUelG8xQkqg3/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=p3FUkhYGrb54XnnGKlQ+1tupLTU5tm2ayi7QIjjpBMU=;
 b=v4KMzGBQ+2D3FvjC6maUG5NL1XNfObX7d0688IpH0ojwt6mYn+jEev4JB3docHdn7KgI7d/pfNFi8NpjkBYd3BO5ppKmuzTsx+i7b3jSv8ibpXWWmCOhNJv/jEQcTGlB/6uO1IdNIFdSoMkIQLFxU2uGVoQOILilcs6b5V+n6sM+ZWW+7p1wafO1+wT+sRGcCnqggrmBNHbPBLgA8amu1yEENNEUOXZaj4hZ8oXRQsADzegLrsqkL9ezKEDVmV0HHVfLq12vf1J+jHEVHXs/3SG1FS0xumEUbQYr1UeeSzgj/vCI/df8gX4Cqd7stvj3fIQCqgHy1ImbJ9GoolL5vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=p3FUkhYGrb54XnnGKlQ+1tupLTU5tm2ayi7QIjjpBMU=;
 b=kx6hCoHKLotzos+4AuDGb0rPuviXWNcQxRZuFhJP37G1HIUuV9N/hR7sr0W87ffhYTMEVcGkUBoAangSXgSeIp+90bB3+xbuztxOL7CYY/0CLfkUIwOlShZjOfNYuZ4SHYTeos3gbV/f68uS7f0O/Y1XwSoFUpisWyL8JJAW1KY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: xen-devel@lists.xenproject.org
Cc: jbeulich@suse.com,
	andrew.cooper3@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: [PATCH v1 2/2] x86/cpuid: Hide RDRAND and RDSEED from nested VMX guests
Date: Mon, 30 Nov 2026 15:38:50 +0800
Message-Id: <20261130073850.22478-3-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130073850.22478-1-chunjie.zhu@citrix.com>
References: <20261130073850.22478-1-chunjie.zhu@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SG2P153CA0003.APCP153.PROD.OUTLOOK.COM (2603:1096::13) To
 DSWPR03MB989140.namprd03.prod.outlook.com (2603:10b6:8:362::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSWPR03MB989140:EE_|LV1PR03MB989657:EE_
X-MS-Office365-Filtering-Correlation-Id: 68445483-95bd-4bdb-bf46-08df4eb50a11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	x77Xxn6BrqTorAuXIkbThLDj6FpkCaN6yzmBeCcqyFV+dtW4mVqEaVMiyLq3OTRFS7udFaqDzALF6j45cg05/EHkr8D0kSPyPCIZGBRD5L5Re9z6yfE7uZvFkmtiYF9vAZLYp9F2Ti8D8e2NH26Eep1k5J0kJIem1olFH/x8iczE3Y9HgAvx4adew0gh4hU2goDj/TheisuC1UYBzt9insGJsu+oDuaPheBgApm0ussn4WJZ3n5mjScFh/C9zJwp0rqlCg3xtaAy+9EwAdircxDJ7yXs5nEwsNgMcGOweElodPzrgAjO0Cm2N9/H5iJy3n+JhU2fcpvAEMCaJBredCaYczUzCpHEUW+A2kM5WWF0aiVuNwVnNdW7liJ3DR8f19AI3oBmhDL3kBF+OgGHjQM9Dc8KIeUZKY2/MlF78prFCVJvJ6in5cS/y4BxztA9xtZGpxDnbbwVKnNnSHmv/c4Mis9qTGxd8z7sRgTXuKbR6VuVvyCNsPs30qqmXgXuFKPNGbNI6my6xQYhnohHIEfM8qxn7xO0rcOv6qGlVaklfgHggMNhViZUeiNyuy2vVX7p2HelMHB2VdUJ/W3gG2cqgMN6SysTs8FRUNaEwZNhHef3SQeee27FkTQC7upxSIa684+vWFKr9wXe2gwnJofiAWxX7IENJG+4QC5Cg1E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSWPR03MB989140.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?QHNBT0dQ6vOzSh71gbJdB9ET6IogP18YcwEo/EurBcF2y7KbLPjyCq9oWrWR?=
 =?us-ascii?Q?r2Y9F5DSyehXleVTzDvRiOJIkx/HGD4M59G+6TbuXZVYA+9PZXjY7SQAAzf4?=
 =?us-ascii?Q?vKaAD1uHPGRP50PI91z6lr6m9KEPs2hmWN1orZZaAKmdBpUiKiUhh1xdXxzH?=
 =?us-ascii?Q?w2EJiOfEt6umg5CyD87qXyFQTIxU/N06g6W//zJsTXdbMKONEdjeArnEgNEo?=
 =?us-ascii?Q?qK6HvFP72iW7hbsPDWskgRt5Y7QCN3MNmOvLIdeL6iVBeDiWTV6hrA70IyLi?=
 =?us-ascii?Q?Znlc4Um9lCp9xFdkqVplXI1MVJxexsJ2di0M0vZWF1b8N6oOoXyXsqytWa8s?=
 =?us-ascii?Q?oibM0a9/6ny6jRb0DKpjEtOzrCNM3gREj3FCf9XVkT0dBIjD0NrS8swWn25E?=
 =?us-ascii?Q?zZpDD/q3D7F4gZHPh5Uog2XPs0bN9qTxZWvQXu/wrYhVZbwvMmzA0LA+QYDB?=
 =?us-ascii?Q?JV2Z5IrjQxGNPtQJIzIKfOtrEnpLBTq3DnPiliawbjeTSCVaac7W4OKrE5U1?=
 =?us-ascii?Q?U9Zq3l8hFftOoJg12GjOZVdR82P/H++UT73gecGUUWHGqZO8tWdFME9cMU7N?=
 =?us-ascii?Q?8STWbCBHvL1dst4gHtM5oyZip4G9G2HBG1m1f/lnqhyn/rd//dSvPrFF43qH?=
 =?us-ascii?Q?nJcDFkiS8WkpjUhZgd8xuxTjakvnIi1YlP+RqRyag6+849uS46wL/GobUTbJ?=
 =?us-ascii?Q?+NXj1V8F+w6duMd/V3b3831UeyflB5BNKmk3uivNwLRdbh0mFd/W6uA0Znr7?=
 =?us-ascii?Q?tW0TthiAy1gDwHv1udn7YlIfWgXcte56ZVV7OX+omQ2s9SbXbJFDoN6shveY?=
 =?us-ascii?Q?YvtyDqUUPQ1T7qfXsf0Zjrh4YBtc1l0Uq5Nd/4arvcrk2gh1IKCac85W+Djb?=
 =?us-ascii?Q?AnP76Vl6tH7uKAc1QJc92FnNLOHoJ9zkRRe7Js3vqEMr3ounjxdy2bFCBChu?=
 =?us-ascii?Q?alNOVAEgdRCRVzLHvUapkmpEgVLNbX28fOBdU6bbQU1caILDUfxVfMa3qLNE?=
 =?us-ascii?Q?G90Fql+Xemybro/Hivoi9B0aVvE5prTxWtMTw0cp5hVKTaf1B3RNwMN0rq5e?=
 =?us-ascii?Q?sc/JUf0mQxlLoHxqeuHYYMmuYIVZLKAZQ3Z//jdbHGrWAFO3E1p9LgOFxkPM?=
 =?us-ascii?Q?AzU5g5k2TT3vwPctqD3KWUC+pksvzIEciL7CuGNy4e1s1M8nwXxgPg8wtqwC?=
 =?us-ascii?Q?6dqpJ2tfCdqQl3JxKKoPcxMelJAAy/TD0h+EW1FCBqpv7oFZKeNANnodZui1?=
 =?us-ascii?Q?xHpTJC+ut9h+5I48gmqe1qroqhujuKoeivDExTU3eFbbpedbcjmAKjxFzzeu?=
 =?us-ascii?Q?s3kUpQqQdme5DHBKYSs+bG5FHgD89oLe/ctUuqrc/tHv60pGqxY3zqqAuhrr?=
 =?us-ascii?Q?gFnXgHkW6XrvZKh4QxdYUja3NpTxDLFQpf4x8r/46HuMFltKVwlKphMI149p?=
 =?us-ascii?Q?AUa9FZZAeTw8ObFr9WUpnR7cIBwPoKGxSLRr45uLInC9sStD2yYTmVZYXU2O?=
 =?us-ascii?Q?BVmHDpKNthxP7cFUb9Y7SU3GUW6axxo/LJ27gncLofgFhJmUsD8qq5NNWeDi?=
 =?us-ascii?Q?3VFOryjqSkV0tVMAMBlrPPDPjJIiT1s9KbUWQe5tq0+U1KLYXk1M8Yqop6mU?=
 =?us-ascii?Q?hQenROqHJ+R2UnmJkQ1+6i/4p62weKbs9seor594ogmjtTL8HIAiFU2pGw9o?=
 =?us-ascii?Q?FSTnErcSMCo/b/gKB76D9th7Y2cAp384om+kUozk0A8nJHKqpsw56snMCzas?=
 =?us-ascii?Q?2yTm9n9zSQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 68445483-95bd-4bdb-bf46-08df4eb50a11
X-MS-Exchange-CrossTenant-AuthSource: DSWPR03MB989140.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 07:39:17.7587
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IG+i0mOFjNszib4YNc65JrQfIJt2Li7ZIJ/+bro9Lrpa9NKHXd6KBo8sfLFDceofoqqzmjs1ZMm3TuoMqnGPFA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR03MB989657
X-purgate-ID: tlsNG-ef75cf/1796024361-A6CDFAE4-34375D7E/0/0
X-purgate-type: clean
X-purgate-size: 1936
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

Hyper-V (hvix64) requires the "RDRAND exiting" secondary VM-execution
control to be available whenever CPUID reports RDRAND (and likewise
"RDSEED exiting" for RDSEED).  Nested VMX does not offer either control to
L1, so a Hyper-V L1 sees an inconsistent view and fails early during boot.

Clear CPUID.1[ECX].RDRAND and CPUID.7[0].EBX.RDSEED for HVM guests which
have nested virt enabled and are exposed VMX.

Signed-off-by: Chunjie Zhu <chunjie.zhu@citrix.com>
---
 xen/arch/x86/cpuid.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/xen/arch/x86/cpuid.c b/xen/arch/x86/cpuid.c
index 0e79ce67dd3f..d89fde27c454 100644
--- a/xen/arch/x86/cpuid.c
+++ b/xen/arch/x86/cpuid.c
@@ -281,6 +281,14 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
         if ( is_hvm_domain(d) )
             res->b |= (v->vcpu_id * 2) << 24;
 
+        /*
+         * Hyper-V (hvix64) requires the "RDRAND exiting" secondary VM-execution
+         * control whenever CPUID reports RDRAND.  Nested VMX does not offer
+         * it, so hide RDRAND (and RDSEED, below) from nested VMX guests.
+         */
+        if ( is_hvm_domain(d) && nestedhvm_enabled(d) && p->basic.vmx )
+            res->c &= ~cpufeat_mask(X86_FEATURE_RDRAND);
+
         /* TODO: Rework vPMU control in terms of toolstack choices. */
         if ( vpmu_available(v) &&
              vpmu_is_set(vcpu_vpmu(v), VPMU_CPU_HAS_DS) )
@@ -432,6 +440,9 @@ void guest_cpuid(const struct vcpu *v, uint32_t leaf,
                   ? v->arch.pv.ctrlreg[4]
                   : v->arch.hvm.guest_cr[4]) & X86_CR4_PKE )
                 res->c |= cpufeat_mask(X86_FEATURE_OSPKE);
+
+            if ( is_hvm_domain(d) && nestedhvm_enabled(d) && p->basic.vmx )
+                res->b &= ~cpufeat_mask(X86_FEATURE_RDSEED);
             break;
         }
         break;
-- 
2.34.1


