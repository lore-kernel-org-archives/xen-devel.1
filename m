Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8C2606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 00:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=Gl2YfSdO
Received: from list by lists.xenproject.org with outflank-mailman.1551481.1723179 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhym0-0004iL-PH; Mon, 28 Dec 2026 00:39:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551481.1723179; Mon, 28 Dec 2026 00:39:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xhym0-0004iE-MH; Mon, 28 Dec 2026 00:39:36 +0000
Received: by outflank-mailman (input) for mailman id 1551481;
 Mon, 28 Dec 2026 00:39:34 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <takakura@valinux.co.jp>) id 1xhylx-0004i7-Kc
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 00:39:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xhylv-005Y1I-Vx
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 01:39:31 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b31af31-02d0-0a2a0a5309dd-0a2a45098ac0-44
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 01:39:30 +0100
Received: from [52.101.125.91]
 (helo=TYVP286CU001.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <takakura@valinux.co.jp>)
 id 6b31afbf-be1a-0a2a45090019-34657d5bf150-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 01:39:29 +0100
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19) by OSOP286MB7866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:478::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 00:39:25 +0000
Received: from TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82]) by TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 ([fe80::5f8d:a6bf:3b84:5a82%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 00:39:25 +0000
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
 b=KDAPz7gr36KPHcS52yQ7DfDZ+fopMfEf0GneLVbHKm3f1redXFk2CejhpYGyE9MHEldMHcH5vwYVwMU0Xy5XarGzqAVT+hs3ILpkuboR5c9YZiPZjPy5k8m1lg3o0b2q2IQqXbwzEXixv3yclTl2GVm5ZcyulPK6ii0QEwjaW+GTXphmw2TQp4JLtkDBueWR1HoHIebAhYfyIBAkRzRJ1KkHror+D9CJ+GXYAjkwCQoRracKZVKHcQ3RvHP10MMC6Ylz3w6yEhMurnry530Ad54xNeBOlGz08+VYg8mcGL+RWkpqAHuEJ6+jlOsXK4NG/VegeB5/qL1+dgeqrzNrwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FhCyWAUsnEplF9QYv2S5bOo5Qw2MnxNnqOM56mYu32k=;
 b=x9CNcFH17SMdQwalm/TCga3igwtbHww6eMQmSsmEQxpTLhKShnzjm1ydKoXphDYCwM89gZamb99ZeuEApA/NLIOIwVnjxrGyuOQgraf8qA1EJZFAKFk5k1pXF/9GHtSp3dS2xPe01rYTrDSCKVPP2xjbFKwCpy87MlKtEu1zZEzv3VhV6x52MzQ94/Cx2qGoUq722z2C4mUAAtEDC7BL3jl55e7YnWKX3BeXBdwDF9+Gi3EG5djY96p59IOX7CsdQG1yOk4NDJuMIJBknLL4IvJF8yyUXmzn/5zJSm0ZRR8/O/7gfFvAKj7CFpSurJFpDXJycFmWTrR7rt1YQXsBPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FhCyWAUsnEplF9QYv2S5bOo5Qw2MnxNnqOM56mYu32k=;
 b=Gl2YfSdOUtVb6Xk01N9XZcwM3gYrDBlK2NYvQqek/evvZgu49mZiL7c9PqZUNPP6O7QLSpbNNGZfk63Py4Hk9Hz/7q0bJkgcoW9HXrYoJFWxmS3CkxTKmssjqmMXWDxz5OOkEcDPHx/cG/5sel2MqR+ijDHRIAzgD5xd/9i95H0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryo Takakura <takakura@valinux.co.jp>
To: xen-devel@lists.xenproject.org
Cc: roger.pau@amd.com,
	ross.lagerwall@citrix.com,
	Ryo Takakura <takakura@valinux.co.jp>
Subject: [PATCH] xen/livepatch: Reject duplicate old_addr within a payload
Date: Mon, 28 Dec 2026 09:39:09 +0900
Message-Id: <20261228003909.16873-1-takakura@valinux.co.jp>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: OSTPR01CA0068.jpnprd01.prod.outlook.com
 (2603:1096:604:21a::13) To TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:403:511::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TY5P286MB319683:EE_|OSOP286MB7866:EE_
X-MS-Office365-Filtering-Correlation-Id: 3545f5e7-d4c7-4f5a-f944-08df647b05c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|261223233116899003|376014|1800799024|56012099006|3023799007|18002099003|261102123227099003|261028144727099003|261009223027099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	FiKAjVK61u1J9nUHFtY6dK2hO0N3qCOqRolOUUezNHSBkbJL0wgAwr3n0al8EoLRoVokIAZt8jjJhZ5ErMHHy5Q8XxK88kVdu7BsPEX/vL1Tor8gTa7XIskvESY3eFBtgu09lyGlJYOw+Eoi9m84Y0DUC8SlSj11ojxEzDMzqPgFIkQNJMZDD8Etsw52Fp7JQH7ZJ8UZF8ODJW1tQoPlJSWny3LF9BeuPsqz8q8D2vulV5odgNaKtY+7wGJh6Akj4bMinsLp5Guk7Kl7EQh2aQABS49Lf5faYyWaBOK5T0hnVXBCVhZAFyZn8ib+qDIXs+qEGn42oaaiMvzpC4FmohQQfzSoL2mL9AgCE5Sm3u1jhPsKKK057fzTsyFlGSVjWpLN/ntFtkHT+D9OYDcb5IEIMdwnFUiBnw4Z1waFjYxbLIYZLREblne24enHsZbD2YvOOKMhnSg5lVfr/yd4QOxe9u+FJ4i2xkPpMx2JipmGagXpNHJA36gK5LkKAep3aJl+jSMuBgB80gA+Z1g+ab/7rgSKcB/iaqVSzu0g5JQcf11DIA3FoeUI0m5GkFY/MWvqdM6k1vWJXU/QL78KhbF5lMdXPBUv+QtdsXS6GY3pxOD9ky3IHhSzo0/oWFjAvdKiJAE7Uv3GdLmiwQq2Q9H8ZHnMZWy3BDswDSh6ksY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(261223233116899003)(376014)(1800799024)(56012099006)(3023799007)(18002099003)(261102123227099003)(261028144727099003)(261009223027099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?A1nXnWGUK2Rn8K/ChcbKo4jL/EeOdXCcVU3MkQamODRWMuh+MJhbu8xmEK7b?=
 =?us-ascii?Q?FjrOWwO8K7erLame5PhSNcdWsFz/iPFylB1weKhzSuqS4uF2JoYM5F9eo9bx?=
 =?us-ascii?Q?VX7C9qqZ+Eg61383GZk66B3gw3OLUrauEYdeFP5ztXQhHcyEMQwswXtNeeXl?=
 =?us-ascii?Q?+x7oMtihfNEHcA+h/bqeXMarBpAwnEgbEbsH3aGvxXJ+JjdsfcilugpFwpQy?=
 =?us-ascii?Q?G6Y6z1kqKW049GBKmPDaPugheofg+XD9uBW7e8qkA3LOWv/zb2gFU2UQabN7?=
 =?us-ascii?Q?dilANpxecebGP72n6p+nntbcLoT/m0+OnOXa2Ln4yNhWwXj+pG0bCIrU8hAo?=
 =?us-ascii?Q?kRlV26u5WGYApbxpZr/BPWK9wmHyYoNNCsqhTc8jWmuDpXyWTzMFutgINAqz?=
 =?us-ascii?Q?EXJ67VxUdr8ZD+PEY53ny+k4ByBQXWlcemunc8a9ZTeBDVjExF4W5o7zSTqx?=
 =?us-ascii?Q?KWl/ghBrJGaeYhW8dQm9REIExRAg+tHHKH9HVnvtoKcsbXjoCjhhbd+jEeSs?=
 =?us-ascii?Q?wBN/ZQmiAZHTg0V4V2ecs8GtIrarTNjOpiw7jRtcgGSFguc3G+/EjNKQfo39?=
 =?us-ascii?Q?dA/2JtdICDf9vcDuniz/oCmbwB1ys6lUok7pUQzfLSeGLgN+MFVx6U2jxEZy?=
 =?us-ascii?Q?KSXE1/7bCxYcgMCSCdvNuy3qUbcTppWgqigN8MKFZVOJGwkHmCvIPiFuMDvD?=
 =?us-ascii?Q?mQRBSTMAxt0uJFoGqY8+0kU1HNABEoPzmJA53ONWlR0zW6x9Ti5v4jluWmPi?=
 =?us-ascii?Q?foCdtBijcHa0ET8ETANv7gd/7oXIjY0UZAjlpa2lekbzKBf4liesjUwdD39H?=
 =?us-ascii?Q?Sv3tr2vfVppnV5aC8sTNV7xQPrt3USN4BQ1JPloqxCaeOBbROBjqTQ53K9w1?=
 =?us-ascii?Q?hmJA64yn6I9a9fo97kdzNksLnm8WsW4ntKWXq6jqSGZGtrg5yXgrt+0aUAlg?=
 =?us-ascii?Q?9aLey2Hg8JZJbZU5k5S1M0RQ4jsJQFLqjtH9Wfd7uvDWFn0q/YHT4GQFyHkG?=
 =?us-ascii?Q?RA8DCbroDJGT3g70ab/109AeEInyRbNtol+/iq+EEKVdXGnZ93R5vXjRGkxV?=
 =?us-ascii?Q?+3RlQ3QeHwby73JbT2maTckYZ0TvezgMC7JF+gPMDDvSZfP5aTSeZxtAqNMB?=
 =?us-ascii?Q?liKJ0d/SFDd9kzASaO5pB+aIkmD+byTJMeF1koZXPBvRbb5E/4j+HP4mJY1A?=
 =?us-ascii?Q?aTZF+FmobsyLcaG8HKftfLYpe/4ug/YsPXp7vaPoMMkwoKO1DHSm/jRFTTLw?=
 =?us-ascii?Q?EMKRHYYg5L8pTU6wD/ciuiPMlj3RZyc5MVvuxMXg4ByBUwoikYLYr8A6RqIA?=
 =?us-ascii?Q?9c2H1Pca4qJGRWmMZ5MghW3DRJK02CIadlMdpfCjNQ9Qi2FAE8r5gWCkLO+V?=
 =?us-ascii?Q?Qnon2KF2znc4Xge6bpqCDfV7tbL1ZKDyL+1TkS1vderutyw2ARB0Abt842VB?=
 =?us-ascii?Q?2PKd2jI3UXQrz0j3RCzSuek2nRAFmanwrDXN8zW+1faHROyOucSGVRwuq/6M?=
 =?us-ascii?Q?jmdh+flASC2xoHk5aeN13FHMMZSU9qmUhcBB6WEOpiWAiZvXXNK9Hl/I1LK+?=
 =?us-ascii?Q?rjjDkTVC6aqcsl1lGuefBnFCwn4JTygP/Kgvm73ixPQRzj5HoWkiqjEYQroH?=
 =?us-ascii?Q?WcrB05XkFJy0GwHQNuSgzMhtlT8OsSR4c6mCuu/fhnKo2ZGnbT9yjuqjCBxd?=
 =?us-ascii?Q?HtOhE1uUJzB2X2WnVrQLvKRltOxVINWpVWOy/4xoLlBIP6HHo26it2rdLNM0?=
 =?us-ascii?Q?6eErbHeg9g=3D=3D?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 3545f5e7-d4c7-4f5a-f944-08df647b05c0
X-MS-Exchange-CrossTenant-AuthSource: TY5P286MB319683.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 00:39:25.0729
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e37ZKSo2v4qwKoXXzRACSOwxChN/yCFtZN5YW1jtsWOVbIbKFoPDEmmTcEUhWtem6aRmxKhMwxVENQIL/YV6IA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOP286MB7866
X-purgate-ID: tlsNG-bad1c0/1798418370-FC610034-B7831D67/0/0
X-purgate-type: clean
X-purgate-size: 1961
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a payload contains multiple livepatch_funcs with old_addr
pointing to the same function, the pointed function will be
livepatched with # of those livepatch_funcs. And since the
instructions at old_addr are saved when livepatching, subsequent
livepatches will be saving the jump instruction installed by
the previous livepatch.

If we try to revert these nestingly installed patches, the old_addr
will be left with the jump instruction to the function which was
installed right before the #th livepatch_func. And if user tries to
unload this payload, it will make the jump instruction pointing to
an unmapped area.

Make sure livepatch rejects loading a payload that contains
livepatch_funcs pointing to the same old_addr.

Signed-off-by: Ryo Takakura <takakura@valinux.co.jp>
---
 xen/common/livepatch.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/xen/common/livepatch.c b/xen/common/livepatch.c
index 38d0cf8635..b1b22624e4 100644
--- a/xen/common/livepatch.c
+++ b/xen/common/livepatch.c
@@ -685,7 +685,7 @@ static int prepare_payload(struct payload *payload,
 {
     const struct livepatch_elf_sec *sec;
     const struct payload *data;
-    unsigned int i;
+    unsigned int i, j;
     struct livepatch_func *funcs;
     struct livepatch_func *f;
     struct virtual_region *region;
@@ -728,6 +728,16 @@ static int prepare_payload(struct payload *payload,
             if ( rc )
                 return rc;
 
+            for ( j = 0; j < i; j++ )
+            {
+                if ( f->old_addr == funcs[j].old_addr )
+                {
+                    printk(XENLOG_ERR LIVEPATCH "%s: The payload contains duplicating address\n",
+                           elf->name);
+                    return -EINVAL;
+                }
+            }
+
             rc = arch_livepatch_verify_func(f);
             if ( rc )
                 return rc;
-- 
2.34.1


