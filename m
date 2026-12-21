Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF46D606A332
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 11:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=VVRq5IvW
Received: from list by lists.xenproject.org with outflank-mailman.1543851.1719165 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSm-0000Mx-Su; Mon, 21 Dec 2026 11:21:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543851.1719165; Mon, 21 Dec 2026 11:21:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfbSm-0000Mm-Mj; Mon, 21 Dec 2026 11:21:56 +0000
Received: by outflank-mailman (input) for mailman id 1543851;
 Mon, 21 Dec 2026 11:21:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <taka@valinux.co.jp>) id 1xfbSk-00006K-HI
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 11:21:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfbSj-0057qz-U3
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 12:21:53 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bc9-bab6-0a2a0a5309dd-0a2a4509e2e0-20
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:53 +0100
Received: from [52.101.229.120]
 (helo=TY3P286CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <taka@valinux.co.jp>)
 id 6b290bce-be1a-0a2a45090019-3465e578ce35-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 12:21:53 +0100
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:458::18)
 by OS9P286MB7953.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:474::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 11:21:48 +0000
Received: from OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6]) by OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 ([fe80::c8c9:25cd:8d13:96d6%4]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 11:21:48 +0000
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
 b=JxEYDXfprX10VONgAY1rb424+CuVQRLd0XUprCLsOmkRg66ncnOeNitpjKFVlL6hhqinw4zaSzcPHOMyLXh9raloqBN2B0NYxQwiH2ve87N+ZsHOJHnaPO3JKRrBTiIXDU7qZ35AQtmLdGXY/K3IBOeW6nNd1SgpxW5m3Y72O7H501LXV1m4tqU55BA/V2LOy2CVxTrHIC3bO0UVVkermVRzPqbgIxEyNaV+TN5JeshXa/GXWAxwG6bol86vWqoZhruDZngU/bDzs7fdcnX0bneEpXnAXMukXPYs0sG2bN5mPccQLULvOGEaEjAzfHuAt91SLTkBXAgFyBAWCtrjIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PqGnPzvetqGQ4G6tVSr2q6b3IMuOGoiiVooEleXT1GM=;
 b=V1hhJihrWkbDzt0+oJToEECEGRAZDxbG2tzWcgn/+3q0iP7QFhbu8AQkpVBEE4l70bMV3xgYROywcoVL5NdnvGSD0yFRkXrg3VDEMbTD6+VwsOyzQW1tAO7fsw+TBQZ1FfLQ3C/UAeQPj32AxM5CrRchv38yj0o9cuKy/Id3CZDakpWMWBgVdEGB6S4/mzoCcTNObKBa0dGamNz8xR6IDeTe2Z9XsVG7W7D5bONmGy7mMP8SXISBn/TsIpqFCDnomexM/r8/9i2obl16TjO7/zxvzpxn2vOWWI3uk2/CepC94mGCK4Y7BRREqenbPCvjGaGWRCqRShi1GQSbnmv25g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PqGnPzvetqGQ4G6tVSr2q6b3IMuOGoiiVooEleXT1GM=;
 b=VVRq5IvW/YzhBgco0R62f/DX/edQzauDP0thqiAFRKp9k4ghFo2mgkNQ0SCVRC2cJoT3vxx5DI5w6iqV4HfoFOh3Ep1RFfo2uyxWmqSyVlJWuhdyXnvwKgYcrdjMfZ8GlfzwBYCsLxVSWVbaBcKhqV0fdurSYsfv2DiG9N83rHk=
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
Subject: [PATCH v4 04/30] xen/xvmalloc: Extend xvmalloc_array() to support 3D arrays
Date: Mon, 21 Dec 2026 20:20:40 +0900
Message-ID: <20261221112107.338468-5-taka@valinux.co.jp>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221112107.338468-1-taka@valinux.co.jp>
References: <20261221112107.338468-1-taka@valinux.co.jp>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TY4P286CA0122.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:37c::7) To OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:458::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OS9P286MB7222:EE_|OS9P286MB7953:EE_
X-MS-Office365-Filtering-Correlation-Id: 7354ac49-5adb-4f5c-aec4-08df5f549556
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|376014|23010399003|10070799003|10067099003|261009223027099003|22082099003|18002099003|261021121427099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	zGWx9RyxJOCH+rHbT8e8+CU1FEb0Va2ve9DVMJm72ZIWSisk2xo/Eww4uiwfPVYIoQXYpeJzkSK3HYG1lLp2mA9vRuSz3lYJ5fgK3xrnxJ95POgchw1goVeG9WBichtksvshKdf1IXhSrm4GlnGku2/rL8EJU0ZbmA7LCAM6jgT4B4lhuHq9WkZ2+vYeUb5uSZzIdNLwvSosLb1M9DJ2nVRitvA/PYVRMlO/CULd2/87u1cpubdksWw1ChLpNBJdV76l/NlqDhAxyvMZdXtEWyaFFz1yQGlmDqKxwfzuyUuB8ezyUsYSrMQtCb8rMtgC0sl/pryAR3vKGU50XvOFGg3n7pkok0g7T2Xz7sNeDan4sDyyhOJPEppbMf/Dm3P7j7cP3VGvx0Ckt8k11HPovejSUEOPJdWlymCjvzDqJXmmVDOnoak9Qovn/30NosqWEvScrKuLpdeDlbmqGsWbA+l3Zy4B8bjLN0EaWW+pg8KujslWnT25gjbQorJfWl2tOL+Mba3bHAKnQvaBI93QN5T9dxcHwuI2bG5GPF/GPVy2wKTbpotKuFWFuV5Ol/m5+6ZTqoOIHrdH7o41b03XXNljnLP0ctpjDRkXph0pfjKLKlmwbSMPUgY1SjWFIhLDwsGmI0+VI/YvmZsZqTM78eG7Lmc6SpB2TrwzYfBgHbs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10070799003)(10067099003)(261009223027099003)(22082099003)(18002099003)(261021121427099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ovz4X42ihOtJC7Ya3cKh7cLhSOWwJEV5tdcr+oIZoi9qHRwWn9dObI68EIRP?=
 =?us-ascii?Q?NGL6GLb1hMpZa7qnD3ESgL2YJ0qpk/Da4Ikf6/mf3VjTzqS8C3SF6ONojz03?=
 =?us-ascii?Q?TuZB2cwl3q3BMS2JxShmILSLJSU2DektiSaMz7IPO1ENxsS0LB40O6BXDBpJ?=
 =?us-ascii?Q?Uluz1eVWIE4ZzJErTxkv+mF+C3GmYBb0xOmhF7bDrtfkMr87j4RhG2HeId3K?=
 =?us-ascii?Q?9GEYfpG4doA6NbcZ7U1addOcxldrRnJmEqfs8GxSgaxAGRnl2fUhbyD/LkHN?=
 =?us-ascii?Q?+ppLDR5ykEtD3BTDb0g50rUC9HSzZt1i9OVN6qbjNKfdFiUgdoSzxupREPnV?=
 =?us-ascii?Q?amG7ZWg89NLPDLDhDKpp1AlMuPAn717KXQp2HgQdoiNsbCaqwFGAwPiKon/W?=
 =?us-ascii?Q?aHxQTYsSoxoFW6r4qKUl8ByrUOIE5stbZfYdI++d5gI1ZaHbd3pIOwy6MRIY?=
 =?us-ascii?Q?if2qD/MjctzAGLtIFgzhHchuxHLdoFPLmvqpXZ82HDMS7nqrHdWxiwxoW78I?=
 =?us-ascii?Q?fQ3iCTOelGp9EU0vMz3rHntK9CYjPT5c/Slj6sVN4TTjDb9RDB7fd9G1Vzi9?=
 =?us-ascii?Q?mb4St7mfBG4QCvDfDTaE9/Y2yInO+Rxm7xjPFHwJcGZxxwQR7a9P/UDojxb5?=
 =?us-ascii?Q?c5F7hm0bkcPSF5n0rCiFEYEfah5kCfnz8ojBuNLaVCQjeSSYhK+h7vFFrbfU?=
 =?us-ascii?Q?IrQY81YUF0+Ukyx/Ug2sf+5Ti8a0fKakYrVWcLHvHS9WZZ9y5+REx0xKVEaA?=
 =?us-ascii?Q?tj4JHGCcKDJ14ivWVWOu+/fv5kae42LuIJxLaNqI4K+EYS9IuYkJ74RmngL0?=
 =?us-ascii?Q?y6lN4vLGV7CVCY1SS4lEYrzY8zHbVEO8zOiNO6EL8fGxhiPxDf0iJ+MMVqfi?=
 =?us-ascii?Q?1g5qHWWhdejcWl0KTzNimGDvMyvJ2C5GWf7tKGoQm0hPko3rLDXY1zCHmv6C?=
 =?us-ascii?Q?qufwfT0FsWLaRTXyBoehTbW5+K/hvvC+G64H3SF8cBid+MP8uzpVUTw6JZ9x?=
 =?us-ascii?Q?Puch5OKjyt+74thbACJh04DVVkY4OWcMQK9MfdoTNm1cv6IrWvhfQBBFEt9P?=
 =?us-ascii?Q?5Ou0J0n6pcY5XaMnGaH/nwzK6IrGkmGjwXelxZAUHCLWESLO8covlUX8WNrw?=
 =?us-ascii?Q?382qGb2BQoiDbhMxP7+xstCEoYD91oKtWKpob/eQZpGLcP2yR3+YEr5qgniF?=
 =?us-ascii?Q?ZSDrXWHJebmaHlA5iGSNCF4IJd+5zQl8hWQenwzzIXSNkNZ+aCcvH89hv7lg?=
 =?us-ascii?Q?NtrmPN5gOpoL6PAt19WTnYWKCaBGaGO7R46CXoo92sQc4aWCDaNZ8Kbzwpds?=
 =?us-ascii?Q?jPeycOXou8UDThh2xrp11UwFGjVLkJhMg1PvIEPz96cGxXrw2Zot8hYQ05KW?=
 =?us-ascii?Q?e0pOWffxTUR8qN2SV+hhJLXUA1cIUqWOoS7ilrOtPo08uwvZGEwbQ0JsRppk?=
 =?us-ascii?Q?+e2c3Pp3RCVcxm//qtNSGQcAxvfWe/lPbPuAJ2Bib6ZEo+Rr4ljS3yrfDJ1T?=
 =?us-ascii?Q?TGuPenLW41x8Y3JLDq60l1xfztd9PyUK5c2Gu0y+UIvizrhZpFg+vB/cVPHV?=
 =?us-ascii?Q?uISkWVzkUqHhjtkr+MBFlHXT2/55F+kOSOrlJ2ipfNVG7KyshHTgFDBQ59rV?=
 =?us-ascii?Q?KbxLCtZ8WX7fDbV32yl1Bng8/3Mf/NJR8kq8dOjMOfG0FXk8oCXqgvVwF6iM?=
 =?us-ascii?Q?DJ2HDh3YAkHgufcmqbA/E5iI52DOThD8BcKnKp6MHiaiRBH2WNKSDKmLkOp5?=
 =?us-ascii?Q?8UceBZR7HSCl4xLVaPibTJ7C5hm8g6snGtcShIEII7J0en/il7e+kt2XhTPm?=
X-MS-Exchange-AntiSpam-MessageData-1: w+5fZ6vbMlKkCA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 7354ac49-5adb-4f5c-aec4-08df5f549556
X-MS-Exchange-CrossTenant-AuthSource: OS9P286MB7222.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 11:21:39.8752
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: c/oJoopst9rwddghraIidBPK58CqG2q4Zq3KKi5JscnfZ4/UBgoFOeAmXHWtRoSwO820z9svUpM08RamhZmS0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OS9P286MB7953
X-purgate-ID: tlsNG-bad1c0/1797852113-BE2C4034-909523D1/0/0
X-purgate-type: clean
X-purgate-size: 1154
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Extend xvmalloc_array() and xvzalloc_array() to allow memory allocation
for 3-dimensional arrays.

Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
---
Changes in v4:
- Extend `xvmalloc_array()` to allocate 3D arrays, and use it to
  allocate 8-bit-per-element memory for the NUMA distance-map table.

 xen/include/xen/xvmalloc.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/xen/include/xen/xvmalloc.h b/xen/include/xen/xvmalloc.h
index 83c9d4dea2..cf1f4a6473 100644
--- a/xen/include/xen/xvmalloc.h
+++ b/xen/include/xen/xvmalloc.h
@@ -27,6 +27,11 @@
     unsigned long res_;                                         \
     __builtin_umull_overflow(n1, n2, &res_) ? ULONG_MAX : res_; \
 })
+#define DIM_MUL3(n1, n2, n3) ({                                         \
+    unsigned long res1_, res2_;                                         \
+    (__builtin_umull_overflow(n1, n2, &res1_) ||                        \
+     __builtin_umull_overflow(res1_, n3, &res2_)) ? ULONG_MAX : res2_;  \
+})
 #define DIM_MUL_(n, nums...) DIM_MUL##n(nums)
 #define DIM_MUL(n, nums...) DIM_MUL_(n, ## nums)
 
-- 
2.43.0


