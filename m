Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21196606A336
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 07:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=KcZOaWsI
Received: from list by lists.xenproject.org with outflank-mailman.1509430.1702054 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYep1-0006r0-Ns; Wed, 02 Dec 2026 07:32:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509430.1702054; Wed, 02 Dec 2026 07:32:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYep1-0006qt-Ks; Wed, 02 Dec 2026 07:32:11 +0000
Received: by outflank-mailman (input) for mailman id 1509430;
 Wed, 02 Dec 2026 07:32:10 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xYep0-0006q8-DP
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 07:32:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYeoz-00BYq8-E1
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 08:32:09 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc972-e002-0a2a0a5209dd-0a2a450498d8-20
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:09 +0100
Received: from [40.107.74.109]
 (helo=OS0P286CU010.outbound.protection.outlook.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b0fc976-b57f-0a2a45040019-286b4a6d7751-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 08:32:08 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS3P286MB2389.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:150::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 07:32:02 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 07:32:02 +0000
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
 b=qRiw/a/5S+bWSOaOL0zc6q4oB5hD/io3hAcwO1TGebQh8/Ow3zd+VlKAsQ2ZgvG0MRqVuFniSJjQj/TpQyfK/ELZqBG34XWvcrWzOMx1RxxQzwkc4fMBZu0s1ILbdMyUnTKA2mVtTbS7yoODdcg7z6yxBY7RDyzu6Hwv33SNFJqmzKp3HMnHFZ/snVu6Ieux/YRBArITYD+R1Rtt+AJbbYKYMLIw3bCGuKVsgpeV2dsxpXP8XHRsqn/a7RWsWd6V89iTz/w3UrCHQCHNeNuOd6DprwuKBfNCqwmb9ezuOZckRLobGaMeZ4VNyq6UzALb5/UfVdp+yy4r983FR/RbWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7LWzTAxsOQR2x3g2i+fCanRB7+J4kQyU7UFZAB5bPac=;
 b=vJIifNoqslLNKq891k63Ok1iAIQJBoX3Ygl8z5xP2NaDWqoMnRfXa5kVrAdtXZImFmmuxuAcydEQYSUzFoWb58WgXhygIHOJU85ZPIaOQbPSbsLVqVkag/uB2jE6hp/YskN1cak5ax8ZhgFPM0+Wc8AjXzaBoNx1Vdxidgv6TA0rktiv3VG4a6ZTwepkCPdt8VwK6IurhtLtjQ3J/spusuTepnKAoJkDVV+sUCmQ0C/JBZTYXnF7g/BUr0hg3rhWs9sN6cEs9lfRIDMLDYKU+BkLNS+0KsxTvonc5pImQ2KiJ9tgT971OcGoLwUTnPTAXbkks5oAk8z/VB6SLifWfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7LWzTAxsOQR2x3g2i+fCanRB7+J4kQyU7UFZAB5bPac=;
 b=KcZOaWsI6IVUPgd8W6eTG6aqZ/l1PvM0ADltHTxJkBmNBfEDw29L9BWki08SsA/CdHpnP77TqgxYePtXz60f9p09wbtXOL5OrwreDEm7ssaAr7SdTtVMMKX8j72dmtLps+RXLLesGMcr/uH+zpGqsaRAG5l09qw0zMAmWdVvWeE=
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
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger@xenproject.org>
Subject: [PATCH v14 1/4] xen/device-tree: Add Device Tree based CPU topology support
Date: Wed,  2 Dec 2026 16:31:32 +0900
Message-ID: <20261202073135.160416-2-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202073135.160416-1-taka@valinux.co.jp>
References: <20261202073135.160416-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4PR01CA0075.jpnprd01.prod.outlook.com
 (2603:1096:405:36c::17) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS3P286MB2389:EE_
X-MS-Office365-Filtering-Correlation-Id: 617831aa-2eee-485a-8c6a-08df50465b97
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|10070799003|366016|1800799024|376014|7416014|6133799003|261009223027099003|18002099003|22082099003|260925022911599003|261022075727099003|260925021311599003|260925021911599003|56012099006|261028144727099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	XQ184HUbLWeDhTWWBdEY3PDwKH3abkaLSqdaT5Y/DwFrWW/ZgSWKpzmABlRTLE8dme6Tu68tOf5e1q+2ygqJ4b5SN5F4/R9InGNUtYyAJBRmFXuYALw+IhkzvpdAFL8HXDIsn6QAXhBDw+4a5UQca+n3K9ZuIvLDf602EXSjKPVsJAK6v31BLK3F/1f903hctQeUKVkWbDYr21hBVlgSjXCEhh/dcjieJWCc2SwgriNzl+OifdU/Y+RVfpgqEYzZPGP62Rmw1CaI2pWpsykZoAoLuFn4ap3XDiCH7MK5oW78CBo4MEmYsA45mT2QM6tYu91bN+vZJom8nzdyWZ9ZCPNVNbillFsqr7fs5e5PHOLAI8NrsUjpbkjRZjsKqkG7zT8HPvwWJsYQzvPy8el0rA6CUB4XyutOEb/MGLFwaqknrhXsjZjzir+68Mk5ZSmY0nCTzl87oYfyRI8NK6DGZSElgfehLSIxfJ7LPR/2iyXYHNZurcOBwR2Kjd/8SQFElWehXY8SOS5094+rU0EtU80kaTblSYjHCYP7s8H0J9XljBh7d1uipSv71mXSPbW6qJefZdqa0yXlE7aAOGeNq9GZogNrwSyydcFvV0jcGkLZVq1gis7X7jqbmsebwf6upVFx1K5skW5JKs8PxpSNLwxNYqrha2LLATJ5EXnzyws=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(10070799003)(366016)(1800799024)(376014)(7416014)(6133799003)(261009223027099003)(18002099003)(22082099003)(260925022911599003)(261022075727099003)(260925021311599003)(260925021911599003)(56012099006)(261028144727099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?8boS5yH1hfAlQOWGmAszs3PVXPS2KD8ynZ0lOTSH+cP6eLWfp9zYxkQrWgf2?=
 =?us-ascii?Q?XcLBNMb/51gJVzk4ygZNvH1uTYPATcWeispfnb4Mu7yTurr8GRflcCNCO+ek?=
 =?us-ascii?Q?5sSWxebK2c2PpjpLk4HcJFGgL4kwGzTunoyhsVmYP3BNoWSACa6kVolvevjp?=
 =?us-ascii?Q?Jvlo+1wMy/rl2y8Apxm+fRlkc4tvZas55918EY5ewLRqwaX/wpSSzprNgaUj?=
 =?us-ascii?Q?D79w0R0giZLtQB6OQADzPgVXgMpG6qXIeNI6JH+nvENDiimE6h1F//siQr9p?=
 =?us-ascii?Q?EbWW41ZChA7NZAjVYgz3QTtCYJgA6aQdp1EtDHi3Sa4qGdiWNqJEkDikh0CJ?=
 =?us-ascii?Q?BqDKzlNGf7nGcRAl5RkuN1J/qQ8o1HfhqsXTbq3t95/f6n/7gNnl6mXWdK0/?=
 =?us-ascii?Q?4ufcRuDCBTV1CDlgk+Ulpp1zgxiwEuwXpDqsncqPY9sEsWfEJbgVLNnp7lXf?=
 =?us-ascii?Q?bGU/tEgpr8iRFXxF3DYnJltkVpKqkgv0MkuGAo2Md4aEwt98Fcuw98ilvWED?=
 =?us-ascii?Q?JqiUBbJc7xzqOpb8Ek9WLzllH1d6KC9JFTaN5ySrpRS0KUicGj2qeojQqECa?=
 =?us-ascii?Q?wiTt7eJWZ/CSMSRwTdfgY9bWfASz7JpNb1iIUpRq6l2ntVqutQxsU75Wkq7E?=
 =?us-ascii?Q?Aw8sfX7PKzvtmWww1xwfTBzq1zx8+/zg+aDatmWo91zpABR9mPiYOn1hsRJk?=
 =?us-ascii?Q?eo6/RapqxKuxeTmc0NZ98vLS34rOG7iop3N0wCMLUcYLnpt8p0Qhgzy2+ngp?=
 =?us-ascii?Q?udISgPyJ1AmusWRpcZ7TQT6Rb67a9zzN5I0yNapniYgAYyhEjABoRUU8cqPE?=
 =?us-ascii?Q?BLEn5lVALbcTXBc2KqZAobJ0hOB8CdQkgaoVVvuso+uOwFL794FyqjXwLRH5?=
 =?us-ascii?Q?MSnWzkFzyC+evJ4SBQBUZUU/1JstPTyEqo19DIKzLYc1LYgj6ujckYQuBwu1?=
 =?us-ascii?Q?hl9Fv1qIJJ/szigVaNfGORSfKgk8u8RJRLte9To5jCVIXoRGOQlnlY8LfdkT?=
 =?us-ascii?Q?oBdrUTn3mI/btfRRlkginmhhLvsgj1w65xwu8UDSqA6AqUpZg6gtU0flailU?=
 =?us-ascii?Q?cADLcm5vvcN9eM6UIvW3NuYX9SKT4gblQOo/DuglPsuS588lwvIhSABkV8NH?=
 =?us-ascii?Q?daEkx9bYLshljM7bEBwdLaNGwKbYeHrwlEcjww61/ZnpUbQRcWhS9MssjeFV?=
 =?us-ascii?Q?chZAl5pZbwSUBhWqszrKr/40P/fws9N5D4fzXAa9leBDhEVtAO7RjZqk6s22?=
 =?us-ascii?Q?kDMiH4/7/3fVmbg7RSGypUqKmIS0/6M/7WTpnyUIVnizH9oijf+TkQYGBT6m?=
 =?us-ascii?Q?o5EWqh5pFFoDHiytZhujIhI98ctnP2KqZPuvYoKS68w2S9+OwCq08vMZZhjE?=
 =?us-ascii?Q?L+lN1WSUNiOI5nzm7CZnf9xlleDNYiqtHvnmXPwweZu1ijIEZLfjIsTdqF0l?=
 =?us-ascii?Q?FW2JskM3OQzONkBelDjDLe9vuubroU8ah0SYOaP4oPUlQ3k7Tmcxhyn51HYu?=
 =?us-ascii?Q?NoajbIjtvsTfqJTsKlpKsGegfIOE/89OXCOFm/SQT6Xf8E3Pzp74OIUVcBLd?=
 =?us-ascii?Q?y1SCOfbXAZdHojjrJkAAk0i9GtS/VTBtlnLClcq7QVRZHXOOffDsYfzdajdZ?=
 =?us-ascii?Q?EBEA7eHEUTlkwWUT0+2BHmjM0yg86YSqhGUIBmuLXExP3Szf3pdMtdumEoSK?=
 =?us-ascii?Q?A32GSP07c9nuxitYWV6u3RKYZGG2UZDEsrLXO2UXMebEDfyJy+gRO3Y7eC9c?=
 =?us-ascii?Q?59FuEw7WbZNKnOly2FTIc92wDlgsqRYBrwnKvsg8aSfwAsJd+alxz0wAKn2T?=
X-MS-Exchange-AntiSpam-MessageData-1: FaGhtTkZcdJkdA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 617831aa-2eee-485a-8c6a-08df50465b97
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 07:32:02.5300
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xhhe8XKamijzwlKaQ0nDZmWLLZKbWpQIMwc1DoDRWLS2IuPUEhwskt5WvNhJP4RcTLTKCCoqkGd44NNxojUoGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS3P286MB2389
X-purgate-ID: tlsNG-ebf023/1796196729-52ECEB50-E5DC2239/0/0
X-purgate-type: clean
X-purgate-size: 25805
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, Xen on Arm lacks support for parsing CPU topology information
from the Device Tree, treating all CPUs as flat siblings within a single
socket. On modern multi-core, multi-cluster, or SMT Arm systems, this
prevents the scheduler from making topology-aware placement decisions.

Introduce a generic CPU topology framework along with Device Tree parsing
support, which is derived from the Linux kernel's arch_topology
implementation.

- Allocate per-CPU topology structures in common code via
  init_cpu_topology().
- Map logical Xen CPUs to their corresponding DT CPU nodes during
  dt_smp_init_cpus().
- Parse the '/cpus/cpu-map' hierarchy (socket, cluster, core, and thread
  nodes) in dt_init_cpu_topology() to populate each CPU's topology
  information and build the respective sibling masks.
- If 'cpu-map' is absent or incomplete, abort topology initialization
  and clean up the allocated structures.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v14:
- Verify that topology information is present for all possible CPUs after
  parsing the Device Tree CPU topology.
- Remove the redundant NULL check from free_topology_table().
- Include only the necessary headers.
- Adjust code to follow the Xen coding style.


 xen/arch/arm/Kconfig                  |   1 +
 xen/arch/arm/setup.c                  |   3 +
 xen/arch/arm/smpboot.c                |  10 +
 xen/common/Kconfig                    |  22 ++
 xen/common/Makefile                   |   1 +
 xen/common/cpu-topology.c             |  78 +++++
 xen/common/cpu.c                      |   5 +
 xen/common/device-tree/Makefile       |   1 +
 xen/common/device-tree/cpu-topology.c | 446 ++++++++++++++++++++++++++
 xen/drivers/acpi/Makefile             |   1 +
 xen/drivers/acpi/cpu-topology.c       |  43 +++
 xen/include/xen/acpi.h                |  13 +
 xen/include/xen/cpu-topology.h        |  34 ++
 xen/include/xen/dt-cpu-topology.h     |  35 ++
 14 files changed, 693 insertions(+)
 create mode 100644 xen/common/cpu-topology.c
 create mode 100644 xen/common/device-tree/cpu-topology.c
 create mode 100644 xen/drivers/acpi/cpu-topology.c
 create mode 100644 xen/include/xen/cpu-topology.h
 create mode 100644 xen/include/xen/dt-cpu-topology.h

diff --git a/xen/arch/arm/Kconfig b/xen/arch/arm/Kconfig
index b9c5c40678..3d0f689220 100644
--- a/xen/arch/arm/Kconfig
+++ b/xen/arch/arm/Kconfig
@@ -19,6 +19,7 @@ config ARM
 	select HAS_ALTERNATIVE if HAS_VMAP
 	select HAS_DEVICE_TREE_DISCOVERY
 	select HAS_DOM0LESS
+	select HAS_GENERIC_CPU_TOPOLOGY
 	select HAS_GRANT_CACHE_FLUSH if GRANT_TABLE
 	select HAS_SHARED_INFO
 	select HAS_STACK_PROTECTOR
diff --git a/xen/arch/arm/setup.c b/xen/arch/arm/setup.c
index 2cd1c021b5..c1aa06bd31 100644
--- a/xen/arch/arm/setup.c
+++ b/xen/arch/arm/setup.c
@@ -10,6 +10,7 @@
 
 #include <xen/bootinfo.h>
 #include <xen/compile.h>
+#include <xen/cpu-topology.h>
 #include <xen/device_tree.h>
 #include <xen/dom0less-build.h>
 #include <xen/domain_page.h>
@@ -375,6 +376,8 @@ void asmlinkage __init noreturn start_xen(unsigned long fdt_paddr)
     nr_cpu_ids = smp_get_max_cpus();
     printk(XENLOG_INFO "SMP: Allowing %u CPUs\n", nr_cpu_ids);
 
+    init_cpu_topology();
+
     /*
      * Some errata relies on SMCCC version which is detected by psci_init()
      * (called from smp_init_cpus()).
diff --git a/xen/arch/arm/smpboot.c b/xen/arch/arm/smpboot.c
index 2fc6c36ca1..97e227cd92 100644
--- a/xen/arch/arm/smpboot.c
+++ b/xen/arch/arm/smpboot.c
@@ -9,10 +9,12 @@
 
 #include <xen/acpi.h>
 #include <xen/cpu.h>
+#include <xen/cpu-topology.h>
 #include <xen/cpumask.h>
 #include <xen/delay.h>
 #include <xen/device_tree.h>
 #include <xen/domain_page.h>
+#include <xen/dt-cpu-topology.h>
 #include <xen/errno.h>
 #include <xen/init.h>
 #include <xen/mm.h>
@@ -268,6 +270,14 @@ static void __init dt_smp_init_cpus(void)
         }
         else
             tmp_map[i] = hwid;
+
+        /*
+         * Because the boot CPU (i == 0) is already running, treat it as valid
+         * even if arch_cpu_init() fails (e.g. due to a missing enable-method).
+         */
+        if ( (rc >= 0) || (i == 0) )
+            /* Pass the info to dt_init_cpu_topology() */
+            map_cpu_to_dt_node(i, cpu);
     }
 
     if ( !bootcpu_valid )
diff --git a/xen/common/Kconfig b/xen/common/Kconfig
index a619f2cef1..637ea0d486 100644
--- a/xen/common/Kconfig
+++ b/xen/common/Kconfig
@@ -143,6 +143,9 @@ config HAS_EX_TABLE
 config HAS_FAST_MULTIPLY
 	bool
 
+config HAS_GENERIC_CPU_TOPOLOGY
+	bool
+
 config HAS_IOPORTS
 	bool
 
@@ -197,6 +200,25 @@ config VM_EVENT
 config NEEDS_LIBELF
 	bool
 
+config GENERIC_CPU_TOPOLOGY
+	bool
+
+config DT_CPU_TOPOLOGY
+	bool "Device tree based CPU topology support"
+	depends on HAS_GENERIC_CPU_TOPOLOGY && DEVICE_TREE_PARSE
+	select GENERIC_CPU_TOPOLOGY
+	help
+	  Retrieve CPU topology information from the device tree to optimize
+	  vCPU scheduling.
+
+config ACPI_CPU_TOPOLOGY
+	bool "ACPI based CPU topology support"
+	depends on HAS_GENERIC_CPU_TOPOLOGY && ACPI
+	select GENERIC_CPU_TOPOLOGY
+	help
+	  Retrieve CPU topology information from the ACPI PPTT to optimize
+	  vCPU scheduling.
+
 config NUMA
 	bool
 
diff --git a/xen/common/Makefile b/xen/common/Makefile
index cbabaf1e2b..25a9feef10 100644
--- a/xen/common/Makefile
+++ b/xen/common/Makefile
@@ -6,6 +6,7 @@ obj-$(CONFIG_GENERIC_BUG_FRAME) += bug.o
 obj-$(CONFIG_HYPFS_CONFIG) += config_data.o
 obj-$(CONFIG_CORE_PARKING) += core_parking.o
 obj-y += cpu.o
+obj-$(CONFIG_GENERIC_CPU_TOPOLOGY) += cpu-topology.init.o
 obj-$(CONFIG_DEBUG_TRACE) += debugtrace.o
 obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += device.o
 obj-$(filter-out $(CONFIG_X86),$(CONFIG_ACPI)) += device.o
diff --git a/xen/common/cpu-topology.c b/xen/common/cpu-topology.c
new file mode 100644
index 0000000000..30f6db8146
--- /dev/null
+++ b/xen/common/cpu-topology.c
@@ -0,0 +1,78 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/acpi.h>
+#include <xen/cpu-topology.h>
+#include <xen/cpumask.h>
+#include <xen/dt-cpu-topology.h>
+#include <xen/init.h>
+#include <xen/xvmalloc.h>
+
+static void __init free_topology_table(void)
+{
+    unsigned int cpu;
+
+    for ( cpu = 0; cpu < nr_cpu_ids; cpu++ )
+    {
+        free_cpumask_var(cpu_topology[cpu].thread_sibling);
+        free_cpumask_var(cpu_topology[cpu].core_sibling);
+        free_cpumask_var(cpu_topology[cpu].cluster_sibling);
+    }
+
+    XVFREE(cpu_topology);
+}
+
+void __init init_cpu_topology(void)
+{
+    unsigned int cpu;
+    int ret;
+
+    if ( num_possible_cpus() == 1 )
+        return;
+
+    cpu_topology = xvzalloc_array(struct cpu_topology, nr_cpu_ids);
+
+    if ( cpu_topology )
+    {
+        for ( cpu = 0; cpu < nr_cpu_ids; cpu++ )
+        {
+            if ( !zalloc_cpumask_var(&cpu_topology[cpu].thread_sibling) ||
+                 !zalloc_cpumask_var(&cpu_topology[cpu].core_sibling) ||
+                 !zalloc_cpumask_var(&cpu_topology[cpu].cluster_sibling) )
+            {
+                free_topology_table();
+                break;
+            }
+        }
+    }
+
+    if ( !cpu_topology )
+    {
+        printk(XENLOG_WARNING "CPU topology table allocation failed\n");
+        return;
+    }
+
+    if ( acpi_disabled )
+        ret = dt_init_cpu_topology();
+    else
+        ret = acpi_init_cpu_topology();
+
+    /* Free the CPU topology table if initialization fails. */
+    if ( ret != 0 )
+    {
+        free_topology_table();
+
+        if ( (ret != -ENOENT) && (ret != -EOPNOTSUPP) )
+            printk(XENLOG_WARNING
+                   "Failed to initialize cpu topology (error %d)\n", ret);
+    }
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/common/cpu.c b/xen/common/cpu.c
index f09af0444b..9591ada60a 100644
--- a/xen/common/cpu.c
+++ b/xen/common/cpu.c
@@ -1,5 +1,6 @@
 #include <xen/cpumask.h>
 #include <xen/cpu.h>
+#include <xen/cpu-topology.h>
 #include <xen/event.h>
 #include <xen/init.h>
 #include <xen/sched.h>
@@ -46,6 +47,10 @@ const unsigned long cpu_bit_bitmap[BITS_PER_LONG+1][BITS_TO_LONGS(NR_CPUS)] = {
 #undef MASK_DECLARE_2
 #undef MASK_DECLARE_1
 
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+struct cpu_topology *__ro_after_init cpu_topology;
+#endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
+
 static DEFINE_RWLOCK(cpu_add_remove_lock);
 
 bool get_cpu_maps(void)
diff --git a/xen/common/device-tree/Makefile b/xen/common/device-tree/Makefile
index 730d202349..b15b3382d2 100644
--- a/xen/common/device-tree/Makefile
+++ b/xen/common/device-tree/Makefile
@@ -1,6 +1,7 @@
 obj-y += bootfdt.init.o
 obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += bootinfo-fdt.init.o
 obj-$(CONFIG_HAS_DEVICE_TREE_DISCOVERY) += bootinfo.init.o
+obj-$(CONFIG_DT_CPU_TOPOLOGY) += cpu-topology.init.o
 obj-y += device-tree.o
 obj-$(CONFIG_DOMAIN_BUILD_HELPERS) += domain-build.init.o
 obj-$(filter $(CONFIG_DOM0LESS_BOOT),$(CONFIG_HAS_DEVICE_TREE_DISCOVERY)) += dom0less-build.init.o
diff --git a/xen/common/device-tree/cpu-topology.c b/xen/common/device-tree/cpu-topology.c
new file mode 100644
index 0000000000..556c1b9816
--- /dev/null
+++ b/xen/common/device-tree/cpu-topology.c
@@ -0,0 +1,446 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Derived from Linux kernel 7.0's $drivers/base/arch_topology.c
+ * Parse cpu topology information.
+ */
+
+#include <xen/cpu-topology.h>
+#include <xen/cpumask.h>
+#include <xen/device_tree.h>
+#include <xen/dt-cpu-topology.h>
+#include <xen/errno.h>
+#include <xen/init.h>
+
+#define INVALID_TOPO_ID (~0U)
+
+struct cpu_map {
+    unsigned int thread_id;
+    unsigned int core_id;
+    unsigned int cluster_id;
+    unsigned int socket_id;
+};
+
+static struct cpu_map __initdata cpu_map[NR_CPUS] = {
+    [0 ... NR_CPUS - 1] = {
+        .thread_id = INVALID_TOPO_ID,
+        .core_id = INVALID_TOPO_ID,
+        .cluster_id = INVALID_TOPO_ID,
+        .socket_id = INVALID_TOPO_ID,
+    },
+};
+static struct dt_device_node *__initdata dt_cpu_table[NR_CPUS];
+
+static void __init setup_siblings_masks(unsigned int target_cpu)
+{
+    struct cpu_topology *target_topo = &cpu_topology[target_cpu];
+    const struct cpu_map *target_map = &cpu_map[target_cpu];
+    unsigned int cpu;
+
+    /* Update cluster, core and thread sibling masks */
+    for_each_possible_cpu(cpu)
+    {
+        struct cpu_topology *cpu_topo = &cpu_topology[cpu];
+        const struct cpu_map *map = &cpu_map[cpu];
+
+        if ( target_cpu > cpu )
+            continue;
+
+        if ( target_map->socket_id != map->socket_id )
+            continue;
+
+        cpumask_set_cpu(target_cpu, cpu_topo->core_sibling);
+        cpumask_set_cpu(cpu, target_topo->core_sibling);
+
+        if ( target_map->cluster_id != map->cluster_id )
+            continue;
+
+        cpumask_set_cpu(target_cpu, cpu_topo->cluster_sibling);
+        cpumask_set_cpu(cpu, target_topo->cluster_sibling);
+
+        if ( target_map->core_id != map->core_id )
+            continue;
+
+        cpumask_set_cpu(target_cpu, cpu_topo->thread_sibling);
+        cpumask_set_cpu(cpu, target_topo->thread_sibling);
+    }
+}
+
+static const struct dt_device_node *__init dt_find_child_node_by_name(
+    const struct dt_device_node *dt,
+    const char *name)
+{
+    const struct dt_device_node *np;
+
+    dt_for_each_child_node(dt, np)
+        if ( np->name && dt_node_name_is_equal(np, name) )
+            return np;
+
+    return NULL;
+}
+
+void __init map_cpu_to_dt_node(unsigned int cpu,
+                               struct dt_device_node *cpu_node)
+{
+    if ( cpu < ARRAY_SIZE(dt_cpu_table) )
+        dt_cpu_table[cpu] = cpu_node;
+    else
+        printk(XENLOG_WARNING
+               "cpu %u exceeds the max cpus %zu\n",
+               cpu, ARRAY_SIZE(dt_cpu_table));
+}
+
+static unsigned int __init cpu_node_to_id(
+    const struct dt_device_node *cpu_node)
+{
+    unsigned int cpu;
+
+    for_each_possible_cpu(cpu)
+        if ( cpu_node == dt_cpu_table[cpu] )
+            return cpu;
+
+    return INVALID_TOPO_ID;
+}
+
+/*
+ * This function returns the Xen cpu number of the DT node.
+ */
+static int __init get_cpu_for_node(
+    const struct dt_device_node *dt_node, unsigned int *cpu)
+{
+    const struct dt_device_node *cpu_node =
+        dt_parse_phandle(dt_node, "cpu", 0);
+
+    if ( !cpu_node || !dt_device_type_is_equal(cpu_node, "cpu") )
+    {
+        *cpu = INVALID_TOPO_ID;
+        return -EINVAL;
+    }
+
+    *cpu = cpu_node_to_id(cpu_node);
+
+    return 0;
+}
+
+static bool __init is_cpu_map_empty(unsigned int cpu)
+{
+    return (cpu_map[cpu].socket_id == INVALID_TOPO_ID) &&
+           (cpu_map[cpu].cluster_id == INVALID_TOPO_ID) &&
+           (cpu_map[cpu].core_id == INVALID_TOPO_ID) &&
+           (cpu_map[cpu].thread_id == INVALID_TOPO_ID);
+}
+
+static int __init parse_core(const struct dt_device_node *core,
+                             unsigned int socket_id,
+                             unsigned int cluster_id,
+                             unsigned int core_id)
+{
+    bool leaf = true;
+    unsigned int thread_id;
+    unsigned int cpu;
+    int ret;
+
+    for ( thread_id = 0; ; thread_id++ )
+    {
+        const struct dt_device_node *thread;
+        char name[20];
+
+        snprintf(name, sizeof(name), "thread%u", thread_id);
+        thread = dt_find_child_node_by_name(core, name);
+
+        if ( !thread )
+            break;
+
+        leaf = false;
+        ret = get_cpu_for_node(thread, &cpu);
+        if ( ret )
+        {
+            printk(XENLOG_ERR
+                   "%s: No CPU found for thread\n", dt_node_full_name(thread));
+            return ret;
+        }
+
+        if ( cpu == INVALID_TOPO_ID )
+        {
+            /*
+             * Ignore this CPU node definition as the corresponding physical
+             * CPU is unavailable.
+             */
+            printk(XENLOG_INFO
+                   "%s: CPU for thread is unavailable\n",
+                   dt_node_full_name(thread));
+            continue;
+        }
+
+        if ( !is_cpu_map_empty(cpu) )
+        {
+            printk(XENLOG_ERR
+                   "Duplicate CPU definition for CPU%u\n", cpu);
+            return -EINVAL;
+        }
+
+        cpu_map[cpu].socket_id = socket_id;
+        cpu_map[cpu].cluster_id = cluster_id;
+        cpu_map[cpu].core_id = core_id;
+        cpu_map[cpu].thread_id = thread_id;
+    }
+
+    ret = get_cpu_for_node(core, &cpu);
+
+    if ( cpu != INVALID_TOPO_ID )
+    {
+        if ( !leaf )
+        {
+            printk(XENLOG_ERR "%s: Core has both threads and CPU\n",
+                   dt_node_full_name(core));
+            return -EINVAL;
+        }
+
+        if ( !is_cpu_map_empty(cpu) )
+        {
+            printk(XENLOG_ERR "Duplicate CPU definition for CPU%u\n", cpu);
+            return -EINVAL;
+        }
+
+        cpu_map[cpu].socket_id = socket_id;
+        cpu_map[cpu].cluster_id = cluster_id;
+        cpu_map[cpu].core_id = core_id;
+        cpu_map[cpu].thread_id = 0;
+    }
+    else if ( leaf )
+    {
+        if ( ret )
+        {
+            printk(XENLOG_ERR
+                   "%s: No CPU found for leaf core\n",
+                   dt_node_full_name(core));
+            return ret;
+        }
+
+        /*
+         * Ignore this CPU node definition as the corresponding physical
+         * CPU is unavailable.
+         */
+        printk(XENLOG_INFO
+               "%s: CPU for leaf core is unavailable\n",
+               dt_node_full_name(core));
+    }
+
+    return 0;
+}
+
+static int __init parse_cluster(const struct dt_device_node *cluster,
+                                unsigned int socket_id,
+                                unsigned int cluster_id)
+{
+    bool has_cores = false;
+    int ret = 0;
+
+    if ( dt_find_child_node_by_name(cluster, "cluster0") )
+    {
+        printk(XENLOG_ERR
+               "Topology for clusters of clusters not yet supported\n");
+        return -EINVAL;
+    }
+
+    for ( unsigned int core_id = 0; ; core_id++ )
+    {
+        const struct dt_device_node *core;
+        char name[20];
+
+        snprintf(name, sizeof(name), "core%u", core_id);
+        core = dt_find_child_node_by_name(cluster, name);
+
+        if ( !core )
+            break;
+
+        has_cores = true;
+
+        ret = parse_core(core, socket_id, cluster_id, core_id);
+        if ( ret != 0 )
+            return ret;
+    }
+
+    if ( !has_cores )
+        printk(XENLOG_WARNING "%s: empty cluster\n",
+               dt_node_full_name(cluster));
+
+    return ret;
+}
+
+static int __init parse_socket(const struct dt_device_node *socket,
+                               unsigned int socket_id)
+{
+    bool has_cluster = false;
+    int ret = 0;
+
+    for ( unsigned int cluster_id = 0; ; cluster_id++ )
+    {
+        const struct dt_device_node *cluster;
+        char name[20];
+
+        snprintf(name, sizeof(name), "cluster%u", cluster_id);
+        cluster = dt_find_child_node_by_name(socket, name);
+
+        if ( !cluster )
+            break;
+
+        has_cluster = true;
+        ret = parse_cluster(cluster, socket_id, cluster_id);
+        if ( ret != 0 )
+            return ret;
+    }
+
+    /*
+     * If no cluster node is defined, assume the socket has
+     * a single cluster.
+     */
+    if ( !has_cluster )
+        ret = parse_cluster(socket, socket_id, 0);
+
+    return ret;
+}
+
+static int __init parse_package(const struct dt_device_node *package)
+{
+    bool has_socket = false;
+    int ret = 0;
+
+    for ( unsigned int socket_id = 0; ; socket_id++ )
+    {
+        const struct dt_device_node *socket;
+        char name[20];
+
+        snprintf(name, sizeof(name), "socket%u", socket_id);
+        socket = dt_find_child_node_by_name(package, name);
+
+        if ( !socket )
+            break;
+
+        has_socket = true;
+        ret = parse_socket(socket, socket_id);
+        if ( ret != 0 )
+            return ret;
+    }
+
+    /*
+     * If no socket node is defined, assume all clusters reside under
+     * a single socket.
+     */
+    if ( !has_socket )
+        ret = parse_socket(package, 0);
+
+    return ret;
+}
+
+static int __init parse_dt_topology(void)
+{
+    const struct dt_device_node *cpus;
+    const struct dt_device_node *map;
+
+    cpus = dt_find_node_by_path("/cpus");
+    if ( !cpus )
+        return -ENOENT;
+
+    map = dt_find_child_node_by_name(cpus, "cpu-map");
+    if ( !map )
+        return -ENOENT;
+
+    return parse_package(map);
+}
+
+<<<<<<< HEAD
+=======
+static void __init setup_cpu_topology_ids(void)
+{
+    unsigned int cpu;
+    unsigned int next_core_id = 0;
+    unsigned int next_cluster_id = 0;
+    unsigned int next_socket_id = 0;
+
+    for_each_possible_cpu(cpu)
+    {
+        unsigned int first_cpu;
+        struct cpu_topology *topo = &cpu_topology[cpu];
+
+        first_cpu = cpumask_first(topo->thread_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_core_id = next_core_id;
+            next_core_id++;
+        }
+        else
+            topo->phys_core_id = cpu_topology[first_cpu].phys_core_id;
+
+        first_cpu = cpumask_first(topo->cluster_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_cluster_id = next_cluster_id;
+            next_cluster_id++;
+        }
+        else
+            topo->phys_cluster_id = cpu_topology[first_cpu].phys_cluster_id;
+
+        first_cpu = cpumask_first(topo->core_sibling);
+        ASSERT(first_cpu < nr_cpu_ids);
+
+        if ( first_cpu == cpu )
+        {
+            topo->phys_socket_id = next_socket_id;
+            next_socket_id++;
+        }
+        else
+            topo->phys_socket_id = cpu_topology[first_cpu].phys_socket_id;
+
+        topo->num_siblings = cpumask_weight(topo->thread_sibling);
+    }
+}
+
+static int __init verify_cpu_maps(void)
+{
+    unsigned int cpu;
+
+    for_each_possible_cpu(cpu)
+        if ( is_cpu_map_empty(cpu) )
+        {
+            printk(XENLOG_WARNING
+                   "CPU%u is missing from DT cpu-map topology\n", cpu);
+            return -EINVAL;
+        }
+
+    return 0;
+}
+
+int __init dt_init_cpu_topology(void)
+{
+    unsigned int cpu;
+    int ret;
+
+    ASSERT(cpu_topology);
+
+    ret = parse_dt_topology();
+    if ( ret != 0 )
+        return ret;
+
+    ret = verify_cpu_maps();
+    if ( ret != 0 )
+        return ret;
+
+    for_each_possible_cpu(cpu)
+        setup_siblings_masks(cpu);
+
+    return 0;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/drivers/acpi/Makefile b/xen/drivers/acpi/Makefile
index 477408afbe..8337f4cc8b 100644
--- a/xen/drivers/acpi/Makefile
+++ b/xen/drivers/acpi/Makefile
@@ -7,6 +7,7 @@ obj-$(CONFIG_ACPI_NUMA) += numa.o
 obj-y += osl.o
 obj-$(CONFIG_PM_STATS) += pmstat.o
 obj-$(CONFIG_PM_OP) += pm-op.o
+obj-$(CONFIG_ACPI_CPU_TOPOLOGY) += cpu-topology.init.o
 
 obj-$(CONFIG_X86) += hwregs.o
 obj-$(CONFIG_X86) += reboot.o
diff --git a/xen/drivers/acpi/cpu-topology.c b/xen/drivers/acpi/cpu-topology.c
new file mode 100644
index 0000000000..f9836447b2
--- /dev/null
+++ b/xen/drivers/acpi/cpu-topology.c
@@ -0,0 +1,43 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#include <xen/acpi.h>
+#include <xen/cpu-topology.h>
+#include <xen/cpumask.h>
+#include <xen/init.h>
+
+/*
+ * TODO: Populate the topology information by scanning the ACPI
+ *       PPTT (Processor Properties Topology Table).
+ */
+int __init acpi_init_cpu_topology(void)
+{
+    unsigned int cpu;
+
+    ASSERT(cpu_topology);
+
+    /*
+     * Generate temporary cpu topology information for now.
+     * It assumes that the cpu doesn't have SMT and all CPUs
+     * belong to the same socket.
+     */
+    for_each_possible_cpu(cpu)
+    {
+        struct cpu_topology *topo = &cpu_topology[cpu];
+
+        cpumask_set_cpu(cpu, topo->thread_sibling);
+        cpumask_copy(topo->core_sibling, &cpu_possible_map);
+        cpumask_copy(topo->cluster_sibling, &cpu_possible_map);
+    }
+
+    return 0;
+}
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * tab-width: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/include/xen/acpi.h b/xen/include/xen/acpi.h
index 2fdf38cf74..cbb02e0f35 100644
--- a/xen/include/xen/acpi.h
+++ b/xen/include/xen/acpi.h
@@ -135,6 +135,19 @@ static inline int acpi_boot_table_init(void)
 
 #endif 	/*!CONFIG_ACPI*/
 
+#ifdef CONFIG_ACPI_CPU_TOPOLOGY
+
+int acpi_init_cpu_topology(void);
+
+#else /* CONFIG_ACPI_CPU_TOPOLOGY */
+
+static inline int acpi_init_cpu_topology(void)
+{
+    return -EOPNOTSUPP;
+}
+
+#endif /* CONFIG_ACPI_CPU_TOPOLOGY */
+
 int get_cpu_id(u32 acpi_id);
 
 unsigned int acpi_register_gsi (u32 gsi, int edge_level, int active_high_low);
diff --git a/xen/include/xen/cpu-topology.h b/xen/include/xen/cpu-topology.h
new file mode 100644
index 0000000000..27b9bd443e
--- /dev/null
+++ b/xen/include/xen/cpu-topology.h
@@ -0,0 +1,34 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef XEN_CPU_TOPOLOGY_H
+#define XEN_CPU_TOPOLOGY_H
+
+#ifdef CONFIG_GENERIC_CPU_TOPOLOGY
+
+#include <xen/cpumask.h>
+
+struct cpu_topology {
+    cpumask_var_t thread_sibling;
+    cpumask_var_t core_sibling;
+    cpumask_var_t cluster_sibling;
+};
+
+extern struct cpu_topology *cpu_topology;
+void init_cpu_topology(void);
+
+#else /* CONFIG_GENERIC_CPU_TOPOLOGY */
+
+static inline void init_cpu_topology(void) {}
+
+#endif /* CONFIG_GENERIC_CPU_TOPOLOGY */
+
+#endif /* XEN_CPU_TOPOLOGY_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
diff --git a/xen/include/xen/dt-cpu-topology.h b/xen/include/xen/dt-cpu-topology.h
new file mode 100644
index 0000000000..43f7b31bf6
--- /dev/null
+++ b/xen/include/xen/dt-cpu-topology.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef XEN_DT_CPU_TOPOLOGY_H
+#define XEN_DT_CPU_TOPOLOGY_H
+
+struct dt_device_node;
+
+#ifdef CONFIG_DT_CPU_TOPOLOGY
+
+void map_cpu_to_dt_node(unsigned int cpu, struct dt_device_node *cpu_node);
+int dt_init_cpu_topology(void);
+
+#else /* CONFIG_DT_CPU_TOPOLOGY */
+
+#include <xen/errno.h>
+
+static inline void map_cpu_to_dt_node(unsigned int cpu,
+                                      struct dt_device_node *cpu_node) {}
+static inline int dt_init_cpu_topology(void)
+{
+    return -EOPNOTSUPP;
+}
+
+#endif /* CONFIG_DT_CPU_TOPOLOGY */
+
+#endif /* XEN_DT_CPU_TOPOLOGY_H */
+
+/*
+ * Local variables:
+ * mode: C
+ * c-file-style: "BSD"
+ * c-basic-offset: 4
+ * indent-tabs-mode: nil
+ * End:
+ */
-- 
2.43.0


