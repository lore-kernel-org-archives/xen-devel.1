Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6D6606A31A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 11:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=0YmKD9nS
Received: from list by lists.xenproject.org with outflank-mailman.1509995.1702609 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiMw-0001gS-L5; Wed, 02 Dec 2026 11:19:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509995.1702609; Wed, 02 Dec 2026 11:19:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYiMw-0001gK-HP; Wed, 02 Dec 2026 11:19:26 +0000
Received: by outflank-mailman (input) for mailman id 1509995;
 Wed, 02 Dec 2026 11:19:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xYiMv-0001fy-ST
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 11:19:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYiMv-00B0xF-8e
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 12:19:25 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0ffeba-8faa-0a2a0a5109dd-0a2a450b9eba-10
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:19:25 +0100
Received: from [40.107.200.14]
 (helo=CH5PR02CU005.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b0ffebb-b7e8-0a2a450b0019-286bc80ef3ad-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 12:19:24 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by CH2PR03MB5224.namprd03.prod.outlook.com
 (2603:10b6:610:93::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Wed, 2 Dec 2026
 11:19:21 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 11:19:21 +0000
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
 b=cThS3q6G1+ky3ZOMZPIro4zeYQJQN+83T5oSVQpX1bo1mvNEWq1MgkhZny748sCcep6e36ELSulCTQRJjaeN+gdmGAPIKTIGNM0LMvDC4UUYzvo8LiAlym+kNkLNSREpsf80XWS2Gj/yC6/g5r2U9/1qhgKrT2XrBJANOfm4WAuozdUAv3l+4ieCYIFjg9R6HLCSG9LuM0QB8H0bFenZvY+9nHswnoL8vn9Zu4iFEzHp6UB8DLm7lWyipacJ8qafa7Q9eTM6fX88lq5PX6ZYzGFwZQt3DoNRc/iQhFOlmELKdjJho/ijRIheGKcv5XkZBOpWdGMACh1PwCTnj4yC/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/uk4JqLMawALLFKhsZJduURjUPAU1eYofRwTCisr/TY=;
 b=PSEcIT1Hv2UjzxduarbhQJNMAmNYWr398DqdYrZTJ4ztROxdXaKcb/o2Iydw8Z2al1uIvZurSJ3Yrd3HfwouRcqvkHizKdzxQjFfbIaBdtX6uTJJmyZ05af9FkUpU1Zpe8HdiMOBP/JB3VFCXePOArlnHiW5IwBS4dldtwsrFd05mls44s9DSMlIqHh+LvY/GaRAQHH7ta4Yql4UzhED1u3pReA8/hWVk/WMfVjmfxZ877x6eVFczkKjKub/w/FF4Yn6ZJ89txbMcG5jylxah+7gmZfmspUkFiYhT4F/SxIhqdyscrB9bGOXHYfcsXjOjdXRX+qQRon1kWYDJKAyxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/uk4JqLMawALLFKhsZJduURjUPAU1eYofRwTCisr/TY=;
 b=0YmKD9nS3h/iva6PTSxVTIC+K1n+1eV8mRye5flb+Vmd7x4PkoKIZa3NjXNsRWC4zTF7m5CiS3+IETa7v8COczORprf/wwPG3h2thaqnqjLquysyEbgnUiLUQ4UXVYyjKlsa8vFQQoDq3cb5IzMZZItxj0+iMYu6Y3fyC4iv04U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: jbeulich@suse.com
Cc: andrew.cooper3@citrix.com,
	chunjie.zhu@citrix.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2] x86/nested-vmx: Only log L0-handled PIO in debug builds
Date: Wed,  2 Dec 2026 19:19:11 +0800
Message-Id: <20261202111911.188661-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <90f3f3f9-dd1c-425b-97d0-865263ff97b7@suse.com>
References: <90f3f3f9-dd1c-425b-97d0-865263ff97b7@suse.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0049.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::18) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|CH2PR03MB5224:EE_
X-MS-Office365-Filtering-Correlation-Id: edaaf994-c189-4cd7-03de-08df50661cf0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|22082099003|18002099003|261028144727099003|10067099003|56012099006|261102123227099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	qD/I+UF6+BbPFYPV/cLJt1YzufumFniKwIwdvaSL6XRi+WbZXpD9QMPZ1LDiuasZ/hccuaWtfSJkWOyueHQx/xk91wDfi3/etjehKnackiyWPtlS9cx7f5Lqfs763ZTUBhzkg19Y0O+HFwfLQ9K4sWWaxXtNSuJv7ioGhm+8Y4CDcpDK+YTIr9yntQvdPj5nZ3g0mRfqiZtLNQZodBxVTGFt8dKnKMOu1hdAgSVfBPtecI+BQq6vO2yhFv0qsol5wg/asFIbs65epCTC5j2Lja4iyyW2uTU7w1m8bcljjdo68b/6wqPPdMs9DQrxnnipEepbOl56gB2k3GI9pqgFsm5eTzgBiEuCmYmEHVKEYihuMlmPn0L00NwsOFiPiBadjPm6gvfOHuRLSrXaeDyKG6JRtzm+VHApMHitSSR75DrARQ2BGxN65huAWps+ouONecFfg2ByZXzJDtG0UFTVUdx+3Tnvko9bK0kNyJI8b60AMaatgoAuD3FkUO13X8YSx3JDGSRf7tHI4/Z5Imay4vlm1rqxp/ylZTjmtQB+n9FAW5ME5ygJH7o+5IVm+emLOT5xZGd3SaFw60lEGw6wPEM+2CDJ0JS6RF6qCHOsDwa/S9T3guTqKgU8ydCreUB2j0JQ9Bueqtw42cFDA9HAUbx41Xj87xtRjn/ySV+QevA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(22082099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ooedD78zGcUj5ov8yA0prd8fMgUbGpoWyimnh5dx6W4OcisFHUiHuCfXnFxx?=
 =?us-ascii?Q?dxnKzhdeUrCRSY0plzGz7aRtUZEt1JTDa2RjWlCXYFd6pn/wkhWku/dt/7v/?=
 =?us-ascii?Q?+kZn6I8h/FkfSEogyVo0zOJzwKE1YLY6w/YeTYF6HCJznVua7Ee5Z9oX8FJa?=
 =?us-ascii?Q?M69DAhLNEL8ryHefr4NcwMm/jskq8oYxHoIADOqQdKJP06VBC64DfurnLyN7?=
 =?us-ascii?Q?WXWL/tgveQxDUJaNR9t4e9lIHcazT8hBbOwcAjAMOylX1QlzXLHYbxPg6pbV?=
 =?us-ascii?Q?AjhOXD1lZbxdYH2B6iA/vUIUGG3svZNWbPKKzo17X8rq7XHTghYidbGFTHmz?=
 =?us-ascii?Q?0cRSTrFlLFBufdt3Zl0T7kJeucnEH1DZQmmq8qAECNws0oixKOoVxQGTTTPH?=
 =?us-ascii?Q?kHcKADs2sUkJ2+f+/vqXSROr58Lfyh8BJiEcX5oALUa4oeT98u5+iHoNdgrF?=
 =?us-ascii?Q?KAEZXd85kYrIvc2eNRRIoQc7TpmZZkjA0KNb6+inV/20WbH4buu4hnSkhpL0?=
 =?us-ascii?Q?e4Hm3TdYeOJjiGgslww5XCm4vs51YplGSC5zm0cDo5FSto6a4sxWLnHimmfr?=
 =?us-ascii?Q?Kv2Hkt4TyRL9tLeXZvyrXkLgcpIW2MU+sTL/u8WboiY32wbWhUJW+eQHFazK?=
 =?us-ascii?Q?YNXq4AbCStnIDwXQlBlTG2+ORUrniR0RtYOCMDfs88b+HGqe450JmOzux5VC?=
 =?us-ascii?Q?NhYTFK7ztX6mFghAbxZenobm1Hl5RErg9oOWCV7xJx6Ol5E7cXrOGSNgwlNh?=
 =?us-ascii?Q?MhgKClYiqNxgGK6Bue/P4PN9auy4wS1KwdNztX04oGbJ+W7pQFvDIpO3SV6B?=
 =?us-ascii?Q?QUC7LzS16SAUUqzB1sD19hEN+9zfE/5cvoQL11u65DwD4pIWQUluHyVB7WE2?=
 =?us-ascii?Q?sZzptpgnuTZUhJUKA+QUi4EWyHYXP5PYlGjeWJ8v3jvhsAHOVTT8AdWZAIJc?=
 =?us-ascii?Q?vZEGT6oCXwurLhpX9PiKyZk8CKbpaO8/TQDbrUzrRr7G/ksLEBjyJBN6oodb?=
 =?us-ascii?Q?6yMPSQ5hvK6/dPLP8Bf375z0fpsWiP94GaUWPhyc5a4yICanN12dO4Hds0V9?=
 =?us-ascii?Q?zw55rWPw4X5hEGvILO3/gasVFiZPfvZ2enb9QA4H0nCBTkG6Um+EwYjH2UUc?=
 =?us-ascii?Q?EudLWEdMxWu6c9NhjSlzl0DkgZKrfT9wLWstzqsMjN860GbjWpfHJPAlv/Cg?=
 =?us-ascii?Q?9mh3z46bvEfPmK1t8GsSY36absN+POCwo2bUKgquqH4n9gjlO/e3KZspJ/9V?=
 =?us-ascii?Q?J1CPtugYuXyO+3CgikIuSE10S1cJ8XFuUJiJ8TUJ+tt9eA7yqwh5hQCgXK+q?=
 =?us-ascii?Q?NtCE0zWMuRagilKsRes3+vS3t0yMvfIRMxITWLn+TvhFmqCS0RV3GCYxU2jQ?=
 =?us-ascii?Q?kGUfD6zp202fJeTAZWB+u2NC+Bw5Wz+uPI5BbAGURM0gyEwtibbPpDidQNIW?=
 =?us-ascii?Q?an8oOgbW39+hzl2tfLJH995IvG7DCM5M1HR45Vu2zvovtIC+5gk/7zERX0gA?=
 =?us-ascii?Q?4P8UK9m+QXuZd97BhwBfImNGDxL8xF/P0+CNlp/KCBpJLFe5uSY4Hi5RGJwi?=
 =?us-ascii?Q?gPzTmjph8tGRnw83sH2pi/nKW8CXfVIOB6EzKPUrH/IN+JkAmebCSfsQqVoC?=
 =?us-ascii?Q?zqJi7YhBrRyst/wggKobWQFNBGjvn6R6CN1gzAl3gEOvQmUNB4hBKYf1Lruj?=
 =?us-ascii?Q?+/QPXRjMJLZplzqKslJ3z+Ihg+89gzKaBljDp/WqvrDjBXUzA+RoLz1SwqA7?=
 =?us-ascii?Q?tfSp9geY1Q=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: edaaf994-c189-4cd7-03de-08df50661cf0
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 11:19:21.3226
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ojV+wGDNTq5kB5cHg2anUkRbpVNYmJfb+1MVmSh/XA9E6EC0fM7FVAetNqCuUOuZGsWanrqEX1VvTqfl25iJBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR03MB5224
X-purgate-ID: tlsNG-42698a/1796210364-AA8D99EA-53DCD677/0/0
X-purgate-type: clean
X-purgate-size: 806
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 02.12.2026 09:40, Chunjie Zhu wrote:
> Use gdprintk() so the message is only emitted in debug builds, while
> keeping the per-guest (rate-limited) aspect of the original
> XENLOG_G_WARNING.

On 02.12.2026 10:21, Jan Beulich wrote:
> I don't quite understand this part of the description: You retain the
> rate-limiting, yes, but the per-guest (really per-vCPU) aspect of the
> logging is an extra improvement.

You are right, the wording was inaccurate. How about,

  Use gdprintk() so the message is only emitted in debug builds.  This
  keeps the guest log level (XENLOG_GUEST), and thus the rate limiting,
  of the original XENLOG_G_WARNING, and additionally identifies the
  vCPU that triggered the message.

Thanks for offering to fold it in while committing.

Thanks,
Chunjie

