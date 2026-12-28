Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BB63606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 00:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=QvDqAeZ3
Received: from list by lists.xenproject.org with outflank-mailman.1551486.1723187 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhyoz-00069d-5Z; Mon, 28 Dec 2026 00:42:41 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551486.1723187; Mon, 28 Dec 2026 00:42:41 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhyoz-00069W-2h; Mon, 28 Dec 2026 00:42:41 +0000
Received: by outflank-mailman (input) for mailman id 1551486;
 Mon, 28 Dec 2026 00:42:40 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xhyoy-00069Q-9c
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 00:42:40 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhyox-006lEr-7V
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 01:42:39 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b31b047-e002-0a2a0a5209dd-0a2a4507e8b2-40
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 01:42:38 +0100
Received: from [52.101.228.131]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b31b07b-b4ea-0a2a45070019-3465e483e4e8-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 01:42:37 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by TY7P286MB5385.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:1f0::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 00:42:32 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 00:42:32 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=valinux.co.jp header.i="@valinux.co.jp" header.h="From:Date:Subject:Message-Id:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mygc6ai+WxAKD94SOpiZqfENsJm7RRTyLUcnQawm4cSHgoieVcrPrfDzC+WtGwvZcsMFT8hMPjpjU5mEn8GdzaUE74SmD3p0X/QJebQJ6tv/7NET5axuyWYpUla/clHd/8q7Q/SCkY8DkL013r9vX6LAUja0J6aZtF7ipqH4jslnhR/PFnItSZ729BDH/QD0WCAYU21sdJjBx3SBk4rkpgaHmwH/GC/zSodAqKXK/8aVtUXnHny6tCgwO1ICLXDtECklK+qbuwQlqTJB4YQZ1UfabUFJF311Da9rMeqqqyBeRTZSELIvIPUAOXNq9WMyfMcfU+l4oCYeyMUN4ap9bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PmvXTr2MZnQtnpfnKGCY9ZohuMqaKF9cKG4Pn65PZqc=;
 b=yYsZ7+Ye17oW2gX46OqumfGhDiUk3yBF/+AqRehzMqUxpFCfl/GegGo5DxCmA/b96vu5sKT3TTuywxTKN5/QJ/hlgb7kmu1iNxkZVqlFbdO11q3wjv1uF0S2IhUYTYEknzywffc5XUB+8V8aLDd1Fbq/kB7cI+vNUiLldltGCDDHBxEF4hc96OevrSvrpKMdqXLO7XDz+iNeMmqoZSEQKGvnJ/Hqq933E7N9xPrKQaYZtPQGszvD9B5oUIila6IKnB3l7kzq5+AzZwAMDQWuOvIR66hDHds44MQAU/hADjfNznhI4H7XtR/EwsJuV8wY1cETaO6E8qXpTzbBQe7eEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PmvXTr2MZnQtnpfnKGCY9ZohuMqaKF9cKG4Pn65PZqc=;
 b=QvDqAeZ3zkY8ypEGSefOmUx/Wss6tCe0lipRvjApQaCCw7SKRx3bwv8Z4BzsKlHif5/bosV2HyMuMbibkBe2BCkQa7Wiwubx7Bm7cT6MglcmhUnUrq2l1h6HitCZVy24m9q1tANA6vIb+GpTlxf09rToeR+vwyu9PAx9FnS53KM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: roger.pau@amd.com,
	ross.lagerwall@citrix.com
Subject: Re: [PATCH] xen/livepatch: Update data->rc on schedule_work() failure
Date: Mon, 28 Dec 2026 09:42:10 +0900
Message-Id: <20261228004210.17675-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OS3P286CA0051.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:200::13) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|TY7P286MB5385:EE_
X-MS-Office365-Filtering-Correlation-Id: ec58a9c5-14a6-44ea-519f-08df647b758c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|18002099003|261102123227099003|10067099003|261026140227099003|261022105027099003|261026121527099003|261022075727099003|261028144727099003|261021121427099003|261009223027099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	Nj0yWaps4pQucEfYuNhJ6LgyxamygiMwEVkMgDFU6tyrtt1pVq0qZvAJy+jaQBnQfl6JFxYtDbVhfQ/tDLUHvMX3ZvNvxDmAUatQb2XAEVTbNaWTe6wMz9fliaVIzbKv7/ygpxs+L4Lkuj/v6tMFDrKuf2nfKZNwo8CHi6uLYOIcBjzB2GMz88ZkOumkykiT7O83L7pdmc7kF5MQ6rTcAYVbWusyaBiQhqyA1jOmdshmdmP7du35BUHGHmS5A06YFaUtCQMtvnf7VO+qPXmFGtP4NwDt3XWhNs6nxAdLKPBXmTtFaue1BPGcila4JShfUeRjwriZz9eQGwVZ5GWsEojN0Skp02MArjhq4JfQwOyspdWl5VpzGKqn2zd1if000M/kSq1HviadAn8Y9PSDs381l38fSrcaeKKtwRMMwCoEdriuMqKpqvyhQGY047zgSvQEQ6J0QgEM3+U91Iow8ER7o0lmY5sfkk3fjDqGIkuiVXpOkIX08es59qRYZyzYk4CvWZXxvS0ofq+tADJd6QsxuuekKSWDxA8Z+tUsBAIuSeM2GJTJ7icIwBmwdia68aPkx4VK0UmcSyvIOHPFsrzyFvIezkVdc4B/W0RK0DaA4U3kQvN4GR7wlkni9iEjb83QNtSoLrMTNsrM6w4RPbohWEj8ihVeEUzVE6HnTsU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(18002099003)(261102123227099003)(10067099003)(261026140227099003)(261022105027099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021121427099003)(261009223027099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IvOc+KomG5pKwtWVkcfyKVHe2Lqn3kuYJrH1oFgkik1kMFajjRmdTlsZ0dxL?=
 =?us-ascii?Q?nMOCr6i0RpvLpsm1dhKsxk7YqggkC6hR1zL29l7IfcsikB7i7VLwYBq/u0j6?=
 =?us-ascii?Q?2auMmgS42dLkXcvu1Y1AtBw8DdxJzJ3EkA95CSEOqFm3qhHWi6qkb6+mRgAA?=
 =?us-ascii?Q?a9I1gau6+a2zRV4+MJYlJ9RGgtaWupJ/0st2pZsUq9f8igeOo6NgsyTDtlRg?=
 =?us-ascii?Q?FbQtsCdQ/W59QuPrD5tOaEuUrIuCRPvO7rhxE2LjysZBvsTVXXT8cDq6iC7V?=
 =?us-ascii?Q?bsCElyMD+pDiFo98b+p2zKKsTTJjLaL4AAYX0r+McQ+66KdkWNKL8Hj8VAsL?=
 =?us-ascii?Q?cpRFEmo4PAjcCzasFRw7PBWFqfwDs2O3H5ERKj3Xi8PpkoMiYoGcyb8Lj4IJ?=
 =?us-ascii?Q?zcAfNtyPoRRt6P03N+4p/QTZ1TuS5JklO1J5xfeE2y2cOxtZwj+y5n2ubiPJ?=
 =?us-ascii?Q?95oENJ/kFq12vZp6imJSTPjimoBJaxB5mb09I38gkyGdz8x2U3dKhX+8Melv?=
 =?us-ascii?Q?GlTHhMT6pi98PDm+mkVxd/jehIqigbFtYA93BYHj56XTi7vg1CKtLdwbLPTO?=
 =?us-ascii?Q?X9L0NnFft+zvWmCWJEiEYoZUE2he6pE7ilIsP4dYJlxZVhqGFjZ30GcReeu0?=
 =?us-ascii?Q?vjUqdlZUFxL3A6EPw8OtyZ2duz9GsthZ2V4tZDQvUw0tVFudbgRRsDXnj9zB?=
 =?us-ascii?Q?77cUoSm+36b4rShQMjvgpErQGHeGBJHLhMtvSMinVPzctAuhSHgNG3zk/Lwt?=
 =?us-ascii?Q?MefV0OxG4RKt863dxhfrGB+RjLkOdg+j790FVqGJ+NUSWKbPqpmFwpBZA55s?=
 =?us-ascii?Q?iVZkSIm4AWxHk2PMUUTzezndwcR9JspiAwZgsA4YxH4lC8ndiwvsI4EffznX?=
 =?us-ascii?Q?avMKlgWL+kGTn2ng+OGbmRTgKQl+RKxoHQRYxso+ZFJNcgl3IgU6VAX79DpL?=
 =?us-ascii?Q?SqG49XYhaTPcazmTlMzmFKBYStiV2Dz2x3Jv0BNLA6yoxHY2pY+EiRIGRi60?=
 =?us-ascii?Q?irYfECNkR1+CsOe7jmLfvc8QlLVQhgwsJEbc9XvXVpaHXxON/1kwghorIOgn?=
 =?us-ascii?Q?u8NPnJmTPPAcU7bhSnT8on8X8d6bmsQJZKLxmdbXxEX1QZl4wGBXNERdT1xC?=
 =?us-ascii?Q?gOY/E3MUoZj7saGEyu04EJxSfmWNjSfQeCpHBjGiKnuVrny1yNfIpEPYQnf5?=
 =?us-ascii?Q?zc29UNCouyInLC3sNNfCcGld42PMwTfcaZDPoUxfaW8SMyzAA4R2DjdJkNbZ?=
 =?us-ascii?Q?MfDY4f951W54YiDyLXvZ40hCJUkzQf/N7ht4DFgZSygjhMxfPwMOaTFxuT+z?=
 =?us-ascii?Q?6yWV1ODAnA5wThygBFupANX9SMLamYmDtBleZ1UoBenvYjxP/3hV5yumQk+D?=
 =?us-ascii?Q?IZgXQ5ynYvHgMPVt3fGAm1+Ie9RgBQVRupwCTH0lDVABh24+ZXvwI33ZEQ21?=
 =?us-ascii?Q?qmYKS3EWXl9fvWG+zQBX/n3hYVZl+t5ILoKKNwV8Uj+YOCi6M+k0QK9feAWZ?=
 =?us-ascii?Q?b+mjwl1EC2YwwcKVGoULEtLjjeL2klhLi69BhD2kNI31KeoSEXWbG/1auc+D?=
 =?us-ascii?Q?heaWs7a91EXvDQx2WS3Dr+RXBfhuXigmAXYCKxeNsvtezAIGNaveWaz2P7vB?=
 =?us-ascii?Q?D/j7c05hv9emeJpxK2SvUzXcBdO28SWBkwnSRFyfmZ8gXV94XoFh8J15Y3AW?=
 =?us-ascii?Q?8viYaJ/3FF3ded2oE303QYQq7qZZt+UkzP4kqvtahCscmMbRY4ApgniSqymE?=
 =?us-ascii?Q?cfCakS0zrg=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: ec58a9c5-14a6-44ea-519f-08df647b758c
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 00:42:32.6721
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p5urEZ0VkWWMk9HlKekavcfiZqvYXPyVgsx+BWjiRAt3AhY/s2CTC9NaNWYFb5PNTfOFT1SmxTd6hPcNUiLltg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7P286MB5385
X-purgate-ID: tlsNG-ef75cf/1798418558-376D2AE4-90610612/0/0
X-purgate-type: clean
X-purgate-size: 1949
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

Gentle ping on this patch. Any thoughts?

Thanks,
Ryo Takakura

On Sun,  6 Dec 2026 23:36:35 +0900, Ryo Takakura wrote:
>Livepatch sets data->rc to -EAGAIN right before scheduling
>livepatch to indicate users that the work is in progress.
>
>Currently, the status gets updated depending on the final result
>of the livepatch at livepatch_do_action(). However, it could fail
>before reaching livepatch_do_action(), namely when scheduling the
>payload at schedule_work().
>
>Without reporting the failure, user will be left with the incorrect
>status showing that the livepatch is still in progress even though
>it has actually failed. Update the data->rc in case if schedule_work()
>has a failure to report.
>
>Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
>---
> xen/common/livepatch.c | 6 ++++++
> 1 file changed, 6 insertions(+)
>
>diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
>index 38d0cf8635..3d0e3bcf09 100644
>--- a/xen/common/livepatch.c
>+++ b/xen/common/livepatch.c
>@@ -2090,6 +2090,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
> 
>             data->rc = -EAGAIN;
>             rc = schedule_work(data, action->cmd, action->timeout);
>+            if ( rc )
>+                data->rc = rc;
>         }
>         break;
> 
>@@ -2142,6 +2144,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
> 
>             data->rc = -EAGAIN;
>             rc = schedule_work(data, action->cmd, action->timeout);
>+            if ( rc )
>+                data->rc = rc;
>         }
>         break;
> 
>@@ -2177,6 +2181,8 @@ static int livepatch_action(struct xen_sysctl_livepatch_action *action)
> 
>             data->rc = -EAGAIN;
>             rc = schedule_work(data, action->cmd, action->timeout);
>+            if ( rc )
>+                data->rc = rc;
>         }
>         break;
> 
>-- 
>2.34.1

