Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7DD606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 04:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=Ewj37C4J
Received: from list by lists.xenproject.org with outflank-mailman.1551537.1723259 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi2Ad-0003cC-7e; Mon, 28 Dec 2026 04:17:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551537.1723259; Mon, 28 Dec 2026 04:17:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi2Ad-0003c5-56; Mon, 28 Dec 2026 04:17:15 +0000
Received: by outflank-mailman (input) for mailman id 1551537;
 Mon, 28 Dec 2026 04:17:13 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <chunjie.zhu@citrix.com>) id 1xi2Ab-0003bz-89
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 04:17:13 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi2Aa-0076x7-24
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 05:17:12 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b31e26b-2eae-0a2a0a5409dd-0a2a450bc9f6-24
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 05:17:12 +0100
Received: from [52.101.46.26]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <chunjie.zhu@citrix.com>)
 id 6b31e2c6-c87a-0a2a450b0019-34652e1a32f3-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 05:17:11 +0100
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by IA3PPF2A2B3FADB.namprd03.prod.outlook.com
 (2603:10b6:20f:fc02::2dd) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 04:17:07 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 04:17:07 +0000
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
 b=rCrAqfwjEyH4t76OxPe2xgfOa2IMmqCkCEjFtMFF4yboVQOxjD+JPAO8qiGFdpKqwjW7dq+CXs5/wstzR8qWP97oau4ZWejGaZOdzmVb/8whp70mhEDKydCLjDS65yOCwBXeGWFxov5LHANDH336/+5fd3vVfDyzhofmKVrZIV/hVGB1WPH4q2UxMwMxZhpc95LxLnh7SSj3L6Zgj986rMj7q3TNeNbpEZ6Sj3rXZmrElKYgmqfS0kadIruCkKqwr21G7K8xL/Vi6Zyhh2Rn5TQsdGWITRrlCQh9IuIJ4utxQe6Mn/wWnJdEkOYF9KAQ2KiZ9WpZ2xlIzoHf63CVuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mlqrq+YfGs2Ayr8iHUzRyvQUWX1L1JmaM/xSD4vYDDo=;
 b=IZcS6/deqKb3xFnrIWyH3MaYir63YESpjfXqN3fOOqo0MpaETp9rMCgTCxVYi0PpkImFv6wvJeoUqxGKKHVUghDlNnehWAS0ZY8lt53/Bn0b+M9FEZG31zgwOmO9kZ4aOkOZXEvyOoldiS+r2zSz83qR5KDNrzjJXYH+dyM+Kf66Atoh7QunDf6Om1I6X4C0iALc/mxf07NGurrXPKesPK3C2O9kb6nmRhFpy7X4r+9tXQbgAymXxXKQ7SlPorZjd4rOII+EEEDuc0etxnjZVObyds4MtCbfdxBYnKBBTDwCRM0VcFIynFJHuBjpRVJw0oHhv5a/oLzpNd2HEbWgGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mlqrq+YfGs2Ayr8iHUzRyvQUWX1L1JmaM/xSD4vYDDo=;
 b=Ewj37C4JM+awMlqDCcLJK2noyC0dOLOBvU/1HiYX+A7k/4bs75ES4m0CbkQNC1GLmHSiKJ6mU0VBt9IomdviL7Jx8KCS717oDmrnwjGYzywJ5wsEUc9zvgFfIv9f0X4Euyy+OAUMPMYRemw9o16kAMiVJKSKkMhsn8yUYIMXOME=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: chunjie.zhu@citrix.com
To: andrew.cooper3@citrix.com
Cc: jan@xenproject.org,
	roger.pau@amd.com,
	roger@xenproject.org,
	teddy.astie@vates.tech,
	xen-devel@lists.xenproject.org
Subject: Re: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
Date: Mon, 28 Dec 2026 12:16:59 +0800
Message-Id: <20261228041659.11027-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226163709.304285-1-andrew.cooper3@citrix.com>
References: <20261226163709.304285-1-andrew.cooper3@citrix.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MI2P293CA0001.ITAP293.PROD.OUTLOOK.COM
 (2603:10a6:290:45::14) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|IA3PPF2A2B3FADB:EE_
X-MS-Office365-Filtering-Correlation-Id: faeaca44-609d-49fa-6f88-08df64996f8d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|11063799006|56012099006|18002099003|22082099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	OIo/s9R08CAyaGL/0R8KrUlx9d06mzzwYhTF28g0viFQ0aPNsFgfX3Adzmf8MCQQqsupTLSYwucljeCVG/6sXT+56zqxTv4T0nlDgaAXLm3KYaeYny58YlqvfoW3hDkGiUXJ27NFrtH9UknsrSNNhaH1kFkQr02OXdxTQuxXU00ySxxe0ml/G1yX8rJl263kgx8JKSaJE/3EYV4gYqPynQQ82fjCPblbQv+LdeLI0P1SDwLzlD+4RE9/lmgjxr9q4fI4TDqk+0oB23649sWw/M/Tas5dyLEAmo0NNi8XQn4xjcxVDN60EXiR3cuPHegfpkYeqExtAV7znoEExRAnpVE9kbG5Gsy/hoXtRh3eS2hfv8I6XV4IMkxlRc7jlBhykZ6O/uAjIZxr+TrMAZNWGLGUoTDT9EPPBHcEF3d8KsK84bPh649VJ7Yb7PVbsMMo7Ko5IC+CMAai0kC/FhFHQDEdpGxCps/ueDmA4fRsItw/W8G3bHIl9SXkkVMmfuiLom70Xkfv6fx/1uWbUuGy1YAppBzfnjm5nRo8Rxd9cbnZa+xm+S6jdI3JkpSIujNeVm+FykBjXWtKy788kMJASHdQV32g+z6tAs7PEChMJnDFA1sLs4lzEjuHvbpQs9XBTBrODgnASMEWvAeI7cRDzHjE5H/1s2yJgzEAgmX+qqk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(18002099003)(22082099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?XimZH82IrIhIOi8L4ayBQATrZGICHwp+mo4DI9NnwpScItgFGdxuot9uCeo7?=
 =?us-ascii?Q?HYoPVVG/PWAE9GQs2VUDsGd+vApk410bOxlhMnfzFVMvUYbMEebbF4pTv0OF?=
 =?us-ascii?Q?W+vqhgcCS4SIvbi8rUPrxH1UnYTfFo1Hfv/vglSCIE1rTlUsSlKiWGu752Rb?=
 =?us-ascii?Q?5iLoe0wgOfrNKG1xAk1Qd29XxTHH1B7+Mc2dXGL1q+XcJn08nUgGpiGr0bfL?=
 =?us-ascii?Q?eELWOUPonwMC2yHemD4ISnzvBb0k02+UZ+f6hdSK3kutBJVtgwLiG0MWwwy6?=
 =?us-ascii?Q?BWey759dSaSAT4Esqt80+236iUxjZEtBPHt/77glCHwi50ZHgkmrNI0lhYXl?=
 =?us-ascii?Q?4AEtIdhFZD70Nv3p0R+q8pU4XRXc1V6zc3uA18inBtGtv1QX6w6Liq8wt6mK?=
 =?us-ascii?Q?gJTLfLISkKP9tKdMaH0GKSVJIkhqan8Q7QTqadSxjKMX9MJ/OXMr9wYkVtEG?=
 =?us-ascii?Q?G6NQa8enFJrJ4mx0n60PMqT+stbW8If8IP7V0sZHTPjjh/v5+WvW6MBYw6nH?=
 =?us-ascii?Q?TEyNFE6xQF7Ak+kIGaHNTf4GL5U2UyL1338Fqi2FMj2T20AaG7CTB3cdC75j?=
 =?us-ascii?Q?Yv3sre5HBQj423z0PVpBPIjlXIZGk+phewP+3A7DYBMLsRQtfqQ/zwkHBr2m?=
 =?us-ascii?Q?ttKp7ToBSUcQgMOCJYe6p2ZJg7fgE0+57PtDG7yyC6HY2W4qCDkPkr2A7z0k?=
 =?us-ascii?Q?wDtNMKKugEg7DoMGGMG/1mUC1U3FfzpFICXSWo9lVUfw67dZ3PMiBWAOG/ES?=
 =?us-ascii?Q?d2wP0F5cckfUxxUExM53ke4KeArqOmfGfi6F43fZYtOPPf4H66sqMBEMSvwQ?=
 =?us-ascii?Q?pFOazcihVz0vKj7CntkbHZNGocTn98e5tzquE5lV79AZicP01xCQsKuUD4pF?=
 =?us-ascii?Q?fLgQaQ46Rf5TxeWWty9VehgLeaoxN8VP4elpT9fLOL1g4xww7xX0vPhLkD+P?=
 =?us-ascii?Q?q6qVAYzmrjI6IrFVQwhGkqQ89NWp55W6sqrPXd91d7GgzfR6uFqBd/u+bT5P?=
 =?us-ascii?Q?ueokbkzT1F6pEsChgAjO3D/FCfHNuSE9BvwNeZJSIDMAaucKl/3Km0BoAjeM?=
 =?us-ascii?Q?cHlhf2LR3EraZrOYgshrBXIvHC8VaujlixXnFdb8VMLIN9pgJxPA8j0tq3j+?=
 =?us-ascii?Q?Erp0BQ+W2oIZP5kW+Fbx9Ye2+9zW2CJQyR0xvvJJhwp7eGIyM798wRzj2SuD?=
 =?us-ascii?Q?A95kzvRMu/PifOnqrpJPIAi6ZtXTxXTklEAUbaJVnheahDSvwuy+p839DJ2V?=
 =?us-ascii?Q?wZWEgAazbvXHh1TUfIxE9T30m/AxCOikf8qY/5lcxV8VrKVLuyLI2jSFFiE6?=
 =?us-ascii?Q?0JauOVSLsyZOKYWx5o6U0Zvo8b5vI5AHJeQbgl5UGiRba1pAb02S3FUMzqmv?=
 =?us-ascii?Q?JupPFmh15/M2qQTuj9G3m0SoNxA/LUs0DBSn3PqRMWvZ90nux6ndd352XSSQ?=
 =?us-ascii?Q?MnEdv4MoWOe/BLW4EMfHFsbYuuuj07vDpKwtRo4HrbxKr1fKdb+h+kDw6LkL?=
 =?us-ascii?Q?nbtnUVAJX0+d3yUSzm1BRn8Dz1Afgku2Q+/2bcF0SIiJ3XSBuoARPGtR1hQH?=
 =?us-ascii?Q?KaUKy3fT9ZPuskiDrEVfZIA25FI1i26SK2kaCqYGN/8UhUmQQh/+UrDglJmI?=
 =?us-ascii?Q?iztUYVjDhlBldBSZBri3KzFQNKgyv4cMu8HjYfsAkqoabzK8uPXF6eIUfsCG?=
 =?us-ascii?Q?GCFoUb3s+YdeTtnnRt/iwmxJ0RCKzzLK2Z62GTgLtrUg/r4gbpDr3RASlcnA?=
 =?us-ascii?Q?Nx3BgtX2rQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: faeaca44-609d-49fa-6f88-08df64996f8d
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 04:17:07.6434
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pCzz5Sd+ESxOZyNWJ6dVJEirqSmyqPlcZbZcMiyqIht4COOhlkMH2d6dz7dqnCFfO/6HiccqtTO6XsLuB3LJxA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF2A2B3FADB
X-purgate-ID: tlsNG-42698a/1798431432-F4B7F64D-647706D1/0/0
X-purgate-type: clean
X-purgate-size: 442
X-Spam-Status: No, score=-9.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26.12.2026 16:37, Andrew Cooper wrote:
> XSAVEC indicates support for the compressed xsave format, and supervisor
> states do not exist in the uncompressed format.

Is there an architectural requirement that XSAVES implies XSAVEC?
I couldn't find an explicit statement to that effect in the SDM.

I noticed that check_new_xstate() already warns if CPUID.0xD.1:EBX
reports a non-zero compacted size when cpu_has_xsavec is false.


