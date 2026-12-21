Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 769E4606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=i9keCDl8
Received: from list by lists.xenproject.org with outflank-mailman.1543854.1719177 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSn-0000TK-NF; Mon, 21 Dec 2026 11:21:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543854.1719177; Mon, 21 Dec 2026 11:21:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSn-0000S8-9R; Mon, 21 Dec 2026 11:21:57 +0000
Received: by outflank-mailman (input) for mailman id 1543854;
 Mon, 21 Dec 2026 11:21:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSl-0000Jc-KS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSl-0057qz-0D
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:55 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-24
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:54 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-5
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:54 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:49 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:49 +0000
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
 b=Qkzww6VR4GnlrBtzfhpjaGPkt2ZnkXBT0Ro127G/oSp7kLc6O+YX8P9bcB3PFqBwChcpAFICjW/DOxkDX/rtM/SP3rOvuf4GQeadvtkRCZX381CwOokZww2MdbnGJhAaBZ7Kf2Bfcg2/QIUUTywLoLRQ+8DLDhro3jYlDT4rcpwn53pSh/XKYvzTZDV4dGB37CV3ER3O1kH18Wg/nfwOl8WcUdQLyLp1RYlsk5P1c2w3LCY1BC0RACGjpj9M0NQaEZfgJOPa9NdawWMCa06u3xcI3ToVlgFBDFfN2NDi2BJiMoTqEb4WynRa00jC8S5T15/s12URUYwR30OMypFXZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fZdakmNaBF9hp9cdPGwK/ROUOhplKwkDUAbBDTHUFuo=;
 b=DC3fWmNEhtqUy7eNGZO+6ws8vRr95171DBWuow/fF4kdym3uGy9lpab22+4hKcjMRA5PpgL9TfpF/OxqO+u5ZICOPscrFYX8uYTzfK1MbmDmIfKRS6MclJ9Y2wHLKFxxQ7yAfja4Sj8zbzKfedtt4vs+XMKc/ggHNqsQym1n2vABlYPkPAW4Hjkr5RX+e40lcvQUwayJYSrFn+k2CLfQjif78mZwlnZglCotR9y/PIn3/e+8Grb55DXo5Vddnqk+OWaRjezM3w6rvfAUO8/87yLW4uREPnrC+Av+aPV0Zs4rifKO9j+pTAlH7KvC9czDrcuxTmW6vbgNhw4sS4t/dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=fZdakmNaBF9hp9cdPGwK/ROUOhplKwkDUAbBDTHUFuo=;
 b=i9keCDl81QQ8d7ZOlamAe4ZzWWhK6XNAEP3mgbjN/S9zpmQwHFKia0lU+NgMxh+eTwqAklL0KfRbgeCqWbaxXpokXTKPl/TV6Coz70yV5B8hJbm0IKdximCOO//9W5g4GPKXOOt7G+MgO+CLeaK0GyCsW9vVsIlh5G8dNDXcBj8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Hirokazu Takahashi <taka@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: michal.orzel@amd.com,
	jbeulich@suse.com,
	Hirokazu Takahashi <taka@valinux.co.jp>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>
Subject: [PATCH v4 07/30] xen/common: Allow building ARM32 Xen with CONFIG_NUMA
Date: Mon, 21 Dec 2026 20:20:43 +0900
Message-ID: <20261221112107.338468-8-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYWP286CA0025.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:262::13) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: a4cddd5c-c6d9-401d-9b7a-08df5f549896
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|6133799003|10067099003|261009223027099003|22082099003|18002099003|261022075727099003|261021135927099003|261021123027099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	ZRuB9HS/qqsqMG9UX+Rw26i/37B8PEPlnQZibCfNfRCqG8L3xMOUFTcjne6FarJ5TvazH2gVYvIQ8itwIx533JyJ75d1C3dW8boIqt1EHKI9ErZTDJw9iNzf5vIVe3FxCchTDTDKg4tcvjWoyHtIcyYdqHHzXAk+7O5iIjOuLUeU0pfw0BwGoA05JGiB/+Wlvyb1HNEGBw6hsqwMR7Vw67S+xL+Efx2xBoK1c68dStQ0wlmMkfy44uDk9ugyjzFzAxOwwt+9/HDXCuOMrk9ar0KbRBx7PvXzbEx8SBlDTxgbI1a/18riXEJEmNfumR0ga2WxZdQVoLayB0b30h2GB7303R/QokYE3wMkz3H5eUCc/P6UeWb9oNng8XFGGLNV3zSvGmvzCcwwted9f3z+ChDoUvWQY3IAW4pjgkyeWqW8cOR4+9lxzFggB47w5RdUhZfThrwLKP/xOUgjBsMEG2ztzmHemGQryZxHM+hWv40pxSVE6ZjnN8EJ8Ep1n4ybhun5ksppyzvz6TOEnp5OYZvUQocV5Dopl/PbCVDdrkqPXz11zk7c5hMmPX4cQL4Y9EK5KNR3g6LpGAq5Nr8/SvImC1Nn3pJ8XNjoVDxn0pHBtX0L6eNkuf/THRzOHFFZDIlGdA5QKdin4qi0Yt2DLxDb9sQL+sNPwSEknqIuwXg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(6133799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261022075727099003)(261021135927099003)(261021123027099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4sh2AhHDryS9QLN0bYtAPmW1Y74B9+6GLfaoMDjb+64HTEySYpKFhlkB8Uyp?=
 =?us-ascii?Q?esiZLkysSGaWvQTst9l7zg4QQ4+5VWgU4CGbxjXPh2sY/xKdsznorQqoTDzO?=
 =?us-ascii?Q?kI5+2ihNQe9NmQ5gRmJI5BVZAKkAe4sfBzBLC16/y4vkQ7btyNKAXFKBVNbB?=
 =?us-ascii?Q?FQZa8JwZ7X0tHIYgA/W0zUB5BM0zbbMjHZ0On5OgLlO74zqvoA844tfSDxwY?=
 =?us-ascii?Q?F6Pgm3UJeHEWvEnF7NA2xxgmX5tWF7kQC1M02DR5vjvxGF/ZS2ZPn41QZqcX?=
 =?us-ascii?Q?0HgA656zOvx/p7/xZbqYirKiil8Nf3dsObM/LTSuY/4fcAVs5/24VefkU0+C?=
 =?us-ascii?Q?Pj58sMD5QVUINKruXk+8diDjADdwxyDFUkLgLp4gDTd985AfEUSg8yjWkFdj?=
 =?us-ascii?Q?Ds2jbwcXXw1aHXXPoZmgajJJV8IxokAucXCD5BmUZ613IShfzWrKtLe2uUi6?=
 =?us-ascii?Q?snAbKC9dM1uEFaCfu2LWv6MsjtKGslEaTESNqbWYIJGSDXEh6dd8RNIjL2Kr?=
 =?us-ascii?Q?/3bDzI6Q3OT3gfb7loUcTOflxBTpcqGPKqHeYYchUGwuUtfErAFER3yFMz8K?=
 =?us-ascii?Q?C3a6KHOTwszXn+jaCKVXt+1CYXdv6rUb4+QxRk+3w394quuIrS5wsKzY8N6J?=
 =?us-ascii?Q?JFs3nymQbTzzrkaJko6XJnnu5dwtEXFXC4rlPxrvWhaDtXthnwfpVcdxCxUt?=
 =?us-ascii?Q?4ZNgBnoZss1zg0kSDYTwF4bAlIed1aNZGCwINX8DQ3OprQdlCr7Lf2uJuyE/?=
 =?us-ascii?Q?LHyODQRzj6WgeUAYH5SmeAVqvTZjfdCFVCRorljX13NN4ludhPVfu3cUJ+Xc?=
 =?us-ascii?Q?FdxAc/kw9wbGF8qEfUU+3zQNT+Dr2sxsfQzo0vhnEuP8yzXUu34VIHsCvX2y?=
 =?us-ascii?Q?glmKwtfeJ+lmP8+iBmoOXCK000fQAVZ6uGEZLiqZQz1RECRSAAx7g5eMbILd?=
 =?us-ascii?Q?RTApHH5O4ORN2fO2UHg45HULrJqRHavUypf9QaZ9vuHcLxaTv6MQgeoywIlO?=
 =?us-ascii?Q?5AcsF7dWPkjIj+zvL7mKOBRtN92aal5qHHsxGE/5DD4pxLFYuNBcBuH7uVks?=
 =?us-ascii?Q?ILw+t57aFAzTzOTcT/XYLm6iwZkUBCwbqY/hBeLy6GjY+9ELRFt+VWwFKko0?=
 =?us-ascii?Q?gUnSYo/vb9x2ftXcDKhcp+txxA/8vqgjCxzpLyuEZQPg9yeYQkY5DAeoKUSb?=
 =?us-ascii?Q?sznh4zgJQSTf6ZtNK/RvlL1KW66puv59M3FOKvN0ez5qXyJxiq3XgavHRfpi?=
 =?us-ascii?Q?35iBDrtocH4pzGJ9szTK0YH3xwVn3KAvhjRbID1N+yFs5cr37fo5vk7FqnD/?=
 =?us-ascii?Q?qxfQjDP5Jw6wh5WQcMhloG1zoZqnGWyKx3qhIpcfhsminP8eQLC7WDTex3V7?=
 =?us-ascii?Q?fPfpFot1171t75Kr3JNKxjazTOvhFc+q6SAPG8ixPJpNL6DdoXrjPv1xdtNH?=
 =?us-ascii?Q?JDTU3JQG0TE3JisVBKhaSBNyLLGW+++HuwKXxay6KdVMQRVwXoYR9J4qtWes?=
 =?us-ascii?Q?7DiolikfdThlh7XWqKttd74ql8jIsoqIcKFEKkmabF8puwy08CYRU88Ekt8D?=
 =?us-ascii?Q?DImCxJHzciHQMA+NxLLT5c8RtdHB9VIPAtNRe7mPb52qUzrNiTVPMnzuflc5?=
 =?us-ascii?Q?8KJQ9zpD+B0ZpD+5mhFhClen98ei5nPPQ1nWsgnJl8VWMP1q/hB1XPtcUPUN?=
 =?us-ascii?Q?Rw65OXmHFHNdmlG4jGHQ2zTjwATK/EWwwj2obdmN6xrK3NumCJ6xz36AytdM?=
 =?us-ascii?Q?2CPj0AJNJgrjHXuycO7rNdkcsZs9ThJVAFti0EO8S8evi6hoqnyQjdSxhufJ?=
X-MS-Exchange-AntiSpam-MessageData-1: m5ipyrxc0nQnVA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: a4cddd5c-c6d9-401d-9b7a-08df5f549896
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:45.2712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3w4CL2+PH4InnfOq9zIOlnE3QZEkmTkuWddZ1/W2V0ecM10s0UV0dUpaBCukQ6IxoXEdoyCEY8GyYZMh2kudrg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852114-FC610034-43871698/0/0
X-purgate-type: clean
X-purgate-size: 866
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Allow ARM32 Xen to be built with NUMA configurations.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
Acked-by: Jan Beulich <jbeulich@suse.com>
---
 xen/common/numa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/xen/common/numa.c b/xen/common/numa.c
index 79eb340694..8e58fcbc4f 100644
--- a/xen/common/numa.c
+++ b/xen/common/numa.c
@@ -440,7 +440,7 @@ static int __init allocate_cachealigned_memnodemap(void)
     if ( !memnodemap )
         panic("Unable to map the NUMA node map. Retry with numa=off");
     size <<= PAGE_SHIFT;
-    printk(KERN_DEBUG "NUMA: Allocated memnodemap from %lx - %lx\n",
+    printk(KERN_DEBUG "NUMA: Allocated memnodemap from %"PRIpaddr" - %"PRIpaddr"\n",
            mfn_to_maddr(mfn), mfn_to_maddr(mfn) + size);
     memnodemapsize = size / sizeof(*memnodemap);
 
-- 
2.43.0


