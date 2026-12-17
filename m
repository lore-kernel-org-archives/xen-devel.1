Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBFD606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 19:55:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=UmgExhqA
Received: from list by lists.xenproject.org with outflank-mailman.1538071.1717244 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHYz-0002xS-AR; Thu, 17 Dec 2026 19:54:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1538071.1717244; Thu, 17 Dec 2026 19:54:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeHYz-0002xL-6w; Thu, 17 Dec 2026 19:54:53 +0000
Received: by outflank-mailman (input) for mailman id 1538071;
 Thu, 17 Dec 2026 19:54:51 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeHYx-0002wl-Iv
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 19:54:51 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeHYw-00CNfJ-Ry
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 20:54:50 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243df4-bab6-0a2a0a5309dd-0a2a45088790-20
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:50 +0100
Received: from [52.101.52.21]
 (helo=BL2PR02CU003.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b243e09-f659-0a2a45080019-346534153cf1-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 20:54:50 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by LV0PR12MB307006.namprd12.prod.outlook.com
 (2603:10b6:408:3b8::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 19:54:47 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 19:54:47 +0000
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
 b=DfxwvT8bz1ZLV/OVTY115h4OMCWpXdGA7Z3IKJA6Uug/kkxOhbIqJTPLmVK6IAACirUNPqOH+drpqMwsyC1J2eOPB5szneTyff2wYRShq3M/KnXuOWTEnggMsd1DC4MRypr45HtbM1V93dlXaDi/KGIYDMTaHBMCkBl6yl+yZECmBK7LQVrR2BSkQMS45UARXPhJx0BJVxjpI/mQ+yE+fbOLski2RAWIzDo4YsAT1F240/QZhJLfIB7SoCeGwrywCiglum8GOxyoczYH6WgksVVNd/9SqQtaqOtf5+FrXFOO9QTM3f4gVwh3KbSeqBC8yn5Q5GD0Uc+5M2zLIzshWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IOziPqn06AFMN3Cyyd033E/XwQvWV6pJPfZPmqa4J/U=;
 b=RnE2ijafVXnlaJ4dtxQyu1RVcx1sjghc0KTA4nJ3jcBx5tvOZ75CJriyTatYS6P2shU/niQrFsdUNqEkm6Uhg20P9Oxg+ceCnpXrmxUSUBu5Ztirp56UIGryZUGw9adTf4v7n050qx57LJkkl65YUmqUaWba+cePfzTvOpN+rXfNCtzo+7dM4Q13+4xJZeCVDPZfq7rZrLEm+VPL+vP7lE4m05JExcC9fRnRnsu/1l30TX7Kh6cUPBklF/jPvP9aO+Td8jQgKmIyCMCBFJhiS5RXVnY6oe2bo8bpd++7ykVeS4QKyZxZX5A/0szcOhD6pkTczxttJFYepz+TVkHeLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=IOziPqn06AFMN3Cyyd033E/XwQvWV6pJPfZPmqa4J/U=;
 b=UmgExhqACIqFv9E8h1xwJQWlDWvP7uFJ3BfXOPzCeoR1MSWjPNr3huFLvjNedzVcC7zJqoPX4su4/yr/6ozZE5UeGHmA576BydqUFFC6tpxB+/kHf5NGhEJktcjfrdhNMjqsw7ENDHshnWyYb0lUvnpEvpeaJZntA7mlWe10LqQ=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Teddy Astie <teddy.astie@vates.tech>,
	Tim Deegan <tim@xen.org>,
	Jason Andryuk <jason.andryuk@amd.com>,
	Tamas K Lengyel <tamas@tklengyel.com>
Subject: [PATCH 00/39] x86/p2m: unify p2m implementations
Date: Thu, 17 Dec 2026 20:50:22 +0100
Message-ID: <20261217195101.15369-1-roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MR1P264CA0064.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:501:3e::29) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|LV0PR12MB307006:EE_
X-MS-Office365-Filtering-Correlation-Id: 16da6845-44db-4831-26fd-08df5c779a6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|261021121427099003|11063799006|261026140227099003|261022075727099003|261021123027099003|261026121527099003|6133799003|261009223027099003|261022105027099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6gn+FYvn7e2k4pfSEd/4hY777WUyWlyQuBYQ/p/9kg/7jklxoy3b6hdN+I22p684Rt/XE/n8vi4xZBA2628/JISMnG0UU+Ocf27km6GSknj/BMGtglMEJVG3JCki1wuvVvJiMGQfKcriy35TbC9Ih5qdnQvhBvtwDweCT/dfBkLr3DvTSmjZK+IgecmZsaqGY+JaHCCaMIa1tG39w5KABuYr0FHrtoS6RzZ1kUxHyiDNTDMpShNCvrVVzInKndKVE6NeMy6fK4DI4GO/29eMx3HkVZlcTG5/IGsHOqSL01DW5tjY35Qfxom6gOX3pJmQhMJ7boAmwhsrR3G98PvV8SsvZANDevlN8oTOqFNAK27sVc2zgvGWo8iGzCqUENJ/t8JdS30EvfPdmrU7umfm9SGgjMsdFwUauMOV639wob8NOl2mwWXUzHFMZ+wQ/vdT6gZp9WBQf25nbymjjhSvoWOOaU3q1n/xu7QO6BQ5im13cZsOnwymrS7u3iH7kwyWbhsAvaLB+ZT5RBkwA00lJQt4/0txaWqG8geQvGUP8O3YmI0+F8pD2i/e750lRGJvhhyx+b+/NiZl5ajaqLjxaGmwbNOJ1OFeyYzstktD1JI0PwUy1Z4dk0F5fG46foM3euI6ubxMx1sCx37KU8wEp4C8X3stE0AdUlFmsW+u8R4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021121427099003)(11063799006)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(6133799003)(261009223027099003)(261022105027099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?z1+vNsDGCqdx6/VgMwdADYxleVVP/Wj9yutRwq5Vq2Lug4AQIUu+Y35ygYCC?=
 =?us-ascii?Q?YM33MS1WOvyjF4RARNqEoOeVukjEDhx4YnIMxNRU48ryku22WF2a+KF0XDjR?=
 =?us-ascii?Q?Pvg9WTWXQWCQCsK2PkegGebLlt+3A/Io38ES7Mi7+gKtMW+2SYY3PaW0rjUd?=
 =?us-ascii?Q?2pxLBOQ9L27QgmOCvjWTT6WFObfiWa5YJR0oKtVFiAWwUbkkb7bjqW/jX5Q0?=
 =?us-ascii?Q?0V1uePCclwyTCvIT978k21570jhczSh2GuUH5xtvymp7g2Om1sMNZ+zR7vFy?=
 =?us-ascii?Q?+C81eGtt3fupNEJ4c2D3JAm21ShFAxJWB+2WvfmvcLFVbVIp7KjVMR8Y1HOX?=
 =?us-ascii?Q?9lSP62rjFHm9Qn7f8SFjtY0O54MhtoF4BrgTxj0hXNP7I23SQpQ2Xi9vNwFi?=
 =?us-ascii?Q?ZRNX15GInW5Tg/0Xpf8rKXpN4bu93kTNfo+XjqtMAK2xaejfody1mm1b689v?=
 =?us-ascii?Q?swisY81X/Rf5VUcd1trXb9aUwWrVLPWbbbNtSW9BG/5kE9vgTcaKZw62Z88B?=
 =?us-ascii?Q?Fqn69Eu361qM+i0a0emdfAwY6rPMRUamYBO4JoeQdL/l6l+g+rQ20s4hkgiF?=
 =?us-ascii?Q?8UmRIYxg2QtDjLUJVIjTtPYK6mFQifkHWfjPxYkVhhfUjdpjwl86PuR15rCj?=
 =?us-ascii?Q?+xdhtK88Sbjj1f3Wb5zMLxJ9OgbcIfOi1uJUzHfasClxF3KFGz+nIroE/EDa?=
 =?us-ascii?Q?2Yii12OH/Umx7kk4qWSI8zYCiH3vyG27kKj0d63Zo6J2QDqLy34osH1v7iha?=
 =?us-ascii?Q?FoTw+ElSRX8WjXW4X7bi1k3ZkfNQaTwuVrWLbVqSHA+JfQkOMxZLK6TduZkZ?=
 =?us-ascii?Q?YY/BsiSLdfsMzAy7BiH+g1TnmhiHB+MrFe4vWQ9yqzuOtwPbuSfImfAHFG+k?=
 =?us-ascii?Q?8gF8H1fLLShH0EeQQgeFLD/xrNd8k/1OwxoQ6kLh21so5iAbWqrH/cUuPJGN?=
 =?us-ascii?Q?+jHHen71A/NjN+DmUzCZ7+DOsH7AkH06BYd5k2vl7XCqaAv8a8gel+rLXYa/?=
 =?us-ascii?Q?/SwK2vRtII5U8T5DLdbhA3pgY9w89cdN6CmUfpsvbDicgUAUSrEk2R2IThaR?=
 =?us-ascii?Q?vQ9DMs5tDxeimbpMxvJRH7AHzKk4Fm4xsihYWSpD0CVYmKbwIoatL0tv8xvh?=
 =?us-ascii?Q?fBGk3FXt8Om/AO5ZohXGIQGFRjNUjGFmEr2wyPXeaRvfC4saEzHANa9f4gi2?=
 =?us-ascii?Q?8qRH25CFpngqufBf3yJYab89o6ntrKS+pk56PRMgko0JygNFThBl9ogPvk/A?=
 =?us-ascii?Q?nTxHjK/Ui0rXTbCkhPhSSWN3VQ6tckrkdrP0pAQJFw5y4qUhwJEd3L+C+zxq?=
 =?us-ascii?Q?g/X92IoHVb0fwR9ppbk0T+z5vOibLVV1PDK5RnpZwFXvEY2o70zGMVMzawja?=
 =?us-ascii?Q?HstEOCiHZrLvV02an5XEIYqCSba0l2csxiKNxXKY0eJDKtHmO8XqmGk5a2PJ?=
 =?us-ascii?Q?hd1/PrPWz2tJDBdXfyGc7zhlWNLLftTEe3XaX6U9H9CxIqboKuHYTCWxWGnt?=
 =?us-ascii?Q?Hj+PbsRRXPqvfJnGzYSgtp26Ez6TYDnk8hYpXBgHCgCgOGaygdl1sOPY0O3l?=
 =?us-ascii?Q?fOuxKVLgPh53cU7DxP5FbTX6nEcjtu2iAqNOG7YpoyyvI0pBMYms8RX1Vc5v?=
 =?us-ascii?Q?wWUQe+AwYbfP/kZ7+8tdMV8DWPASHP74N2hCY7E0kyX/7xfsmyk2rFKM82f3?=
 =?us-ascii?Q?iFU8czVf1ksFBnJUOaevFaSAeGw4vORzrHmW+gWFcK9RMzCp?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16da6845-44db-4831-26fd-08df5c779a6e
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 19:54:47.2799
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PUOtBWNn9J5Aw6MbY6y7+SIlVKsP3DJU1N5BLDDvqMBtUwB9J0mKAOc9H6zxcc9qUxywsclYqBUdDCa4lDklVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB307006
X-purgate-ID: tlsNG-c1860d/1797537290-CED4087B-93207F6E/0/0
X-purgate-type: clean
X-purgate-size: 5537
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Xen currently has two and a half p2m implementations: EPT and NPT and
shadow, the last two using the same p2m format and sharing part of the
logic.  This is cumbersome and hard to maintain, plus increases Xen code
base with functionally duplicated code.

The aim of this series is to provide a unified p2m implementation, where
each different flavor (NPT, EPT, shadow) only provides PTE value masks
for the different fields, plus some hooks for hardware specific
functionality: TLB flushing and hardware assisted log-dirty setup
mostly.

The series is split in 3 differentiated parts:

 - Patches 1-12 are all fixes to the existing code, and come ahead of
   the series so they can be backported.
 - Patches 13-18 unify the behavior between the two formats, so that the
   unification is as much as possible a non-functional change.
 - Patches 14-38 introduce the common logic and switch the existing
   implementations to use it.
 - Patch 39 finally removes six p2m_domain function hooks and switches
   callers to use the unified functions directly.

I've been going over this for some time, and I get the feeling there's
possibly even further improvements that could be done, yet I need to
cut a line at some point.  The presented work is complete enough to
warrant consideration.

The end result is a -650 line cleanup, which is not bad on it's own.  As
said, I think there's room for some further refinements.  Also I'm
debating whether some of the comments are actually useful.

The code has been tested locally and on the Gitlab CI, no regressions
found.

Thanks, Roger.

Roger Pau Monne (39):
  x86/p2m-pt: only update the IOMMU for the host p2m
  x86/p2m-ept: split a superpage that isn't present instead of replacing
    it
  x86/p2m-pt: report the frame and type of an entry that isn't present
  x86/p2m-ept: treat an empty entry as having no type in the IOMMU check
  x86/p2m-pt: report no access for a gfn without a mapping
  x86/p2m-ept: don't add to the frame of a superpage that has none
  x86/p2m-ept: look a superpage without permissions up as a mapping
  x86/p2m-ept: dump a superpage without permissions
  x86/p2m-pt: fix the audit of a 1G superpage
  x86/p2m-pt: account for a write whatever the paging mode
  x86/p2m-pod: defer the nested p2m flush when marking entries
  x86/p2m-pt: tolerate a spurious fault after a re-calculation
  x86/p2m-ept: use the spurious re-calculation flag of struct hvm_vcpu
  x86/p2m-pt: report an audit mismatch instead of calling BUG()
  x86/p2m-pt: flush the nested p2ms whatever the paging mode
  x86/p2m-ept: don't set access field in a table entry
  x86/p2m-ept: only flush the nested p2ms when a write makes them stale
  x86/p2m-ept: only write back the entries of the host p2m for the IOMMU
  x86/p2m: introduce common lookup logic
  x86/p2m-ept: switch to the shared lookup
  x86/p2m-ept: walk the EPT with the shared index when dumping it
  x86/p2m: audit the p2m from the shared page-table code
  x86/p2m-pt: derive the flags of the entries of a split superpage
  x86/p2m-pt: write the entries of a split superpage directly
  x86/p2m: flush the TLBs for a nested NPT p2m as for the host p2m
  x86/p2m-ept: set the invalidation mask when the TLBs are flushed
  x86/p2m: request a TLB flush through one helper
  x86/p2m-pt: give NPT and shadow paging an init function each
  x86/p2m: introduce common type-change marking logic
  x86/p2m-ept: switch to the shared type-change marking
  x86/p2m: don't expect -ENOENT from a re-calculation
  x86/p2m-pt: don't flush TLBs after entry recalc
  x86/p2m: introduce common re-calculation logic
  x86/p2m-ept: switch to the shared re-calculation
  x86/p2m: handle a re-calculation fault in the shared code
  x86/p2m-pt: refuse a request that isn't aligned to its order
  x86/p2m: introduce common set_entry logic
  x86/p2m-ept: switch to the shared set_entry
  x86/p2m: call the shared page-table operations directly

 xen/arch/x86/Kconfig                    |    3 +
 xen/arch/x86/hvm/hvm.c                  |    3 +-
 xen/arch/x86/hvm/svm/svm.c              |    2 +-
 xen/arch/x86/hvm/vmx/vmx.c              |    2 +-
 xen/arch/x86/include/asm/hvm/vcpu.h     |    3 +
 xen/arch/x86/include/asm/hvm/vmx/vmcs.h |    3 -
 xen/arch/x86/include/asm/hvm/vmx/vmx.h  |    1 -
 xen/arch/x86/include/asm/p2m.h          |  171 ++-
 xen/arch/x86/include/asm/shadow.h       |    6 +
 xen/arch/x86/mm/Makefile                |    4 +-
 xen/arch/x86/mm/altp2m.c                |   19 +-
 xen/arch/x86/mm/hap/hap.c               |   32 -
 xen/arch/x86/mm/hap/nested_hap.c        |   12 -
 xen/arch/x86/mm/mem_access.c            |   27 +-
 xen/arch/x86/mm/mem_paging.c            |   10 +-
 xen/arch/x86/mm/mem_sharing.c           |   27 +-
 xen/arch/x86/mm/mm-locks.h              |    2 +-
 xen/arch/x86/mm/nested.c                |    2 -
 xen/arch/x86/mm/p2m-basic.c             |    6 +-
 xen/arch/x86/mm/p2m-ept.c               | 1156 ++-------------------
 xen/arch/x86/mm/p2m-pod.c               |   22 +-
 xen/arch/x86/mm/p2m-pt.c                | 1178 +--------------------
 xen/arch/x86/mm/p2m-tables.c            | 1255 +++++++++++++++++++++++
 xen/arch/x86/mm/p2m.c                   |  100 +-
 xen/arch/x86/mm/p2m.h                   |   87 ++
 xen/arch/x86/mm/shadow/hvm.c            |   23 +-
 26 files changed, 1752 insertions(+), 2404 deletions(-)
 create mode 100644 xen/arch/x86/mm/p2m-tables.c

-- 
2.56.1


