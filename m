Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F8B606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 04:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=N2Adr6+C
Received: from list by lists.xenproject.org with outflank-mailman.1536059.1716500 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe2xT-0007Ax-Qq; Thu, 17 Dec 2026 04:19:11 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1536059.1716500; Thu, 17 Dec 2026 04:19:11 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe2xT-0007Aq-O0; Thu, 17 Dec 2026 04:19:11 +0000
Received: by outflank-mailman (input) for mailman id 1536059;
 Thu, 17 Dec 2026 04:19:10 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xe2xS-0007Ak-C7
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 04:19:10 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe2xR-00CJmG-HD
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 05:19:09 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b236228-8faa-0a2a0a5109dd-0a2a4502d452-44
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 05:19:09 +0100
Received: from [40.93.196.2]
 (helo=SA9PR02CU001.outbound.protection.outlook.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b2362bc-4900-0a2a45020019-285dc4025dab-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 05:19:09 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by PH7PR03MB7266.namprd03.prod.outlook.com
 (2603:10b6:510:24d::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 04:19:05 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0709.005; Thu, 17 Dec 2026
 04:19:05 +0000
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
 b=LUJj21pGfmf1qs0Om/oKf1IOCzWj7cxzFXMx53WwdXY8GP9jmoJUa4GwKX+Sg7B6VVpF5yLMy0b8whH8uC3PdaZfxJCkTLBaL95YPnWuj1SWxfbMtQyLVR7OF26i8H7Au8zvfO4LeXCkkuu3FXOaNEQRq78g1cauV8/UH9pPZVF4QTYtCfw+w/vuPYzfmNrYfBaMTIMoObKM60sP7KPeweDjjTThMyT+Ox4YuS8+5sa/16Zq1sqZcc32M2N3PIpydxk5IkLxOyqLHYe0aL1IN3wlpZwzx4ckYulK1LzmzpLTCFnGnNYym3t4nUuTMAs6nzdblUF1pVquhOtXOlDyKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WaVU7X45FaufstVDBrY1tv+S8iL6mCYNrlbocjhEe1k=;
 b=qJsmvlpHwLFBNZOgsNaJTg1XuWyUWyglFTnGEw0d7lezYE5mZtI5AlM3qF2VlIAsxBNjNaknNJrL9X0owSniWxzOl6vJMt5iKDyjlbyrcOg3DMIRbs8LvJr3iUCrzldaI8Bp0rXJ89u5JDwqjOs+IIFe2k1tDh3POy9SC1W6DJfeJ/F11B9fLFyZ5K4Z3RMmAgCxbx2uJXs1LeSXWybTzWQs2wEDdJ8VW8tEeHcbnWPCRbTreHxFdeKoiU74XarxDwr30N/ImCJxK5BYmHdfkuGIwfbiwVET/g2UcFtmTsgU7eqwoi/ZYU5v/IfR2KZbmtDkN3Kr8t1F980vTRvl3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WaVU7X45FaufstVDBrY1tv+S8iL6mCYNrlbocjhEe1k=;
 b=N2Adr6+CyT99PwXaw+AknkgOd6q4kp8ohdISRoUZbtRil3pcdspSPoWuc8cB5zpMKp+6rrun7Si1aX9kpUz2UhEEz3ENmaoqPlktmsl5at1R86WYO17prhjFlxOa9fAkSVNIM5Iox/MENxFg0dMmTWE7/wQihaCUoYZWkFpJ/FM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: pointerliu@126.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	jonathan.lemon@gmail.com,
	kuba@kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	paul@xen.org,
	wei.liu@kernel.org,
	xen-devel@lists.xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: Re: [PATCH net] xen-netback: set SKBFL_SHARED_FRAG in xenvif_skb_zerocopy_prepare()
Date: Thu, 17 Dec 2026 12:18:54 +0800
Message-Id: <20261217041854.40079-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211155652.4156412-1-pointerliu@126.com>
References: <20261211155652.4156412-1-pointerliu@126.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2P153CA0027.APCP153.PROD.OUTLOOK.COM
 (2603:1096:4:190::22) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|PH7PR03MB7266:EE_
X-MS-Office365-Filtering-Correlation-Id: e8ae3b4e-a84e-4c37-caab-08df5bf4e340
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|7416014|376014|366016|22082099003|18002099003|10067099003|56012099006|261026121527099003|261022105027099003|261026140227099003|261028144727099003|261022075727099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	ZTVqYwZATUe7R1VIwm6JfKIUZvjaSXEioZt/JrwpBWTL2OE8EjeI46H3WFV2FJg9kDGKdvQWEe4T3zQy+AYEmtYEWY85lZtLat2mAvBNORqQtZgcRnsMmCfsHvxYIjplwNN98QZNik+IgqONzgZaAN+fBnjXZQX5AHa7fvjDjY3WjRvjaNPymqUmWJcjExcwh0mhc80r1vHAhha3Rz6LI0gagy2her1p35eRVgVxvYf3qM9H9izbsxIsDeEEKBnclcqLq8alrPoctxGUWC2lJP7lZfUCq2oBHvkS6m771K3o05YRiwwexH5syEuTOENmQNCOyHD5OoUt+gd8F5e0REUQzl/onCsl9Q+epSLQihiKsGrExTLNBOimOj00hUlISmLa33WRkJoK1i+3PzjkqfWxJuh9CzrIealceqlPYOpA1n8uq0d4kJ86CC262b8EOj7EjFZk4YeefmY7pIgv5Ogak+ZgMqtgg/vHJDWIm59XCRZN9S1F2VrOBZVifYSXyaCqIWYAxYZV0J/QKrqHjDr4bUonwPylFECZ01u4XzZ84o8LV2UP4PlnvmsW4Wk/vjUbDYynX4qVjMM7XUR//6mglSlSzS/4tA0DTrvogdO16OE9subgjHWrHrxHSraArXazxnfvVnEkfx56AIAEou1FWxEfjOUreffjTt/ZBho=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(7416014)(376014)(366016)(22082099003)(18002099003)(10067099003)(56012099006)(261026121527099003)(261022105027099003)(261026140227099003)(261028144727099003)(261022075727099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?CZu+mdM2LkRWR1xZ1USmTNsQTo6xBWP2rHar19z732hMes0dSZx6qCntMjmZ?=
 =?us-ascii?Q?C3g1GjWfeWVvUUPJ4NDU+ePBepA5v8wzIgZgUEYtD74nlqf2OGFaDA8YUNNs?=
 =?us-ascii?Q?qrB9A4VMnMfndFP0ylblwPC4L8Thcj/IJM8j/Fed4LAvPTsANMpmmtHTaA4t?=
 =?us-ascii?Q?0EIN8azmkjkBDSOC65XTM0/ZWBs+JHCWgF45dIhWNg5925Nnh0IFY0lOto8Q?=
 =?us-ascii?Q?Jh3cqWGMKywoXZYh6K5daDCfaPASjPr9Fz+PQ4/pwKUn0mhAlsICjU4/SCVu?=
 =?us-ascii?Q?h1Jrle4DrOfo9HIZnZv0ugcxO7BU+nJ/72M2N/i/9R5AGWMKaKYY46g5NGsT?=
 =?us-ascii?Q?o7RBRe8iNtyqJJVvMfm6ojWF4xmwRru4lB7TpNE2AJuhf0z6+R4kIH+RZFq0?=
 =?us-ascii?Q?jKMCeCvy/kqD/bkSgfLEY3U5kOm2cHIftZ4ZH1qefNR0sbTcM4mS0oUoRT3H?=
 =?us-ascii?Q?8hLPHDiA+lLIQgxp+8fWQFDszfPvxJPSJ9Ryq+al96RO9QhAvhnfyt6/vFah?=
 =?us-ascii?Q?UW6cuVSqVY5vlu7G1yZtOQmExBvW4OQsqrMmZZ3+VwdypBrViSB2dTswRzIp?=
 =?us-ascii?Q?Xehq7zTaM97pqEdTXOSVpGk1Ch7UcnmIcm6rdnzxPGT8RDyxsH9xtHQJXag6?=
 =?us-ascii?Q?I7SgzgxkTdv/Pe0CZtq0eo2ml0dC0FKbbBHppWlPuajbi9uraiTVnlX68udG?=
 =?us-ascii?Q?cp0zZZ7Q1yUT/UmfjwVQh6cs4OASqGGI5S2tbiS7GZc14gFouUWdQTl/KUHb?=
 =?us-ascii?Q?r9dmzYD+LwLl8/oLEbSWaK+v8vYKoz7qCfoONItuON3w46OIAMlp13TB7QQi?=
 =?us-ascii?Q?47IkaQvK+XH4fksgogAkxA4txWCDqS2eD/OUh1ytHsZW7Fk9XXBuM+e8oRWG?=
 =?us-ascii?Q?+sQ0BSQcySpjP+zpFg/fGQqgHFptvn9Xok8ZAjzEXuf/lSsh5w34WGgKo00h?=
 =?us-ascii?Q?PvCVc+Mp3sEib/ph7US5BAQbigPf08LR031YZ1QR8jBhPIe0dc0ySmx1ytvl?=
 =?us-ascii?Q?NG5lc8BCr1DTZtVbMKchZFEFPDDC/SccpJSO5yTcTIwxMQcSvLzy4GM1MyJY?=
 =?us-ascii?Q?xD4LOnTT4VY4Nzha/ooFG7IeL1KLmGCHL7iu8YxPCmXFV/UoqpXqhZe9Pxkn?=
 =?us-ascii?Q?taZtMzaPRt81Fvm0GvlA+0ikfoGXsEXNXOXqT8x00d6G2v0QDOwR1ZsklpP8?=
 =?us-ascii?Q?vwHR1Oh3FzxlEMR7mF07Ln0zef1CfOjCy8/nsKYbc/gUEB2QNaIe8E+cTm7P?=
 =?us-ascii?Q?aXUG+JASzBqTsqZIbU3ywC2E4jMNTr2dYEIpk2YFF5/uzDlRpCAbMW2P/rTm?=
 =?us-ascii?Q?H96I1BlnLMgOf1qUt2IvxO2ZyEpth9rfMHS86qdx5Um6mKLn+/fPYFrItw60?=
 =?us-ascii?Q?lL/w4J9ZCa/FcPDgU+VM7u3lWsxNry99lyDHMc4oh6SmZIE4gRxyCCpcjYtA?=
 =?us-ascii?Q?bjIzu0UGplsLtZtL+Onx4IPpmcI9Vte/Z8p8jsqpDs37b8AxJntBN6es9ckA?=
 =?us-ascii?Q?0WvnPMjB8aNyK5jIVr2N/rJFOtIg5TJID5U3M+zRT+NDBcycGdOzYByyo1VT?=
 =?us-ascii?Q?y7eymVgcYI4xr+38V9uBH67s8N3E7sW0wmVgw4wMr2pGH/b++LJBrdkCVB0P?=
 =?us-ascii?Q?fTE7X2Wj0YQU2kqvabGl+yKsL3GSo2PlRnnRpxdGotffNFM3ud9Ckg4vDE42?=
 =?us-ascii?Q?D+gjpADDN1RtjPSeXyJEGarSLij0PgBXa6b/am8KAEqLaUMnKVPEFhuXJJeo?=
 =?us-ascii?Q?mfI0JYjayg=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e8ae3b4e-a84e-4c37-caab-08df5bf4e340
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 04:19:05.3933
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VSy15YxpgYAFqg9+AZdNqY0i39+FXRpWERRkBSUQBlLhl25IYHOlAm+4e0Mo5mnhPxE/nTLt4nMylZsSZZ9voA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR03MB7266
X-purgate-ID: tlsNG-720697/1797481149-325946C6-59BFFF41/0/0
X-purgate-type: clean
X-purgate-size: 974
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chunjie Zhu <chunjie.zhu@citrix.com>

On Fri, Dec 11, 2026 at 11:56:52PM +0800, Zizhen Liu wrote:
> Netback TX fragments are grant-mapped DomU pages that remain writable by
> the guest while in flight in Dom0. Because skb_has_shared_frag(skb)
> returns false, software checksum paths such as skb_checksum_help() and
> skb_crc32c_csum_help() skip linearizing the skb before computing the L4
> checksum over guest-mutable pages, allowing concurrent guest mutations
> to produce frames with mismatched checksums on egress.

Agreed. Netback maps the pages read-only, but the frontend still owns
them and can change them while they are in flight, which is the case
SKBFL_SHARED_FRAG describes. vhost-net sets SKBFL_ZEROCOPY_FRAG for the
same reason.

Only the guest's own frames end up with a bad checksum, and a guest can
send such frames anyway, so I'd see this as a correctness fix rather
than a security issue.

The code change looks correct to me.

