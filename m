Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEF6606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 14:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YQKnyU65
Received: from list by lists.xenproject.org with outflank-mailman.1540333.1718073 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9P-0002a3-K0; Fri, 18 Dec 2026 14:41:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1540333.1718073; Fri, 18 Dec 2026 14:41:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeZ9P-0002Zv-F0; Fri, 18 Dec 2026 14:41:39 +0000
Received: by outflank-mailman (input) for mailman id 1540333;
 Fri, 18 Dec 2026 14:41:38 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Roger.Pau@amd.com>) id 1xeZ9O-0002Xg-EJ
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 14:41:38 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeZ9N-00Cbax-R5
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 15:41:37 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b254619-2eae-0a2a0a5409dd-0a2a45099530-40
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:37 +0100
Received: from [52.101.46.28]
 (helo=CO1PR03CU002.outbound.protection.outlook.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Roger.Pau@amd.com>)
 id 6b25461e-be1a-0a2a45090019-34652e1cf85b-4
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 15:41:37 +0100
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13) by DM6PR12MB4186.namprd12.prod.outlook.com
 (2603:10b6:5:21b::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 14:41:34 +0000
Received: from SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9]) by SAWPR12MB999315.namprd12.prod.outlook.com
 ([fe80::5382:815f:5b37:73b9%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 14:41:34 +0000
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
 b=SzSbIoY9XRFJ2NHS0kChC+vxEzddmhqNgxRMfsbBRw9K1OvULefo/t9B0IyzzQs41tsr3MK1xQt+Z0KgMpPT40ZQQUFuo4NjjxO+1VRRQYsavEN2aATIdvvwH/aY+hsvhxPRUyjfVC2zjuurfLKq9kd5m5UQ2gCAkqF9NmqdpVUoEUI/n6E6uZFfXdmeEyrkTLtH/Pp1PEiEjxZ2nR+fNJz6E58AhKuSnyIihRhejIV4/x94Owc1YCnF9zfXUGa/A37NElaagq8BkQM87tSK2C/IOwTk9L9YAF0culDcBC89Qgb7zNGvJ3c3Nd7MrfBPwj0+peeV+Vr0n+Bg9KAJRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sE/JtJk8z0EyTr4A+FT554S3yYSjU8qUMHav3/fMqpo=;
 b=LTF7z4mNOTBN4k1Drav2GBiOJHCFlmk0SEH+diHKiYnIyj9KafHkyloKy/AoHsZ3OFc8hhNW9HpboSFqLfSUGQiVPOWyH/vBMZOXJSbZdZbchmD9k/TiQANWCVSfD9svQJWWzBMhneXVNC/SWOCt441ZvgUEb/jl/LdVUgKxBmAqiBcDCFrVn6u1sWaGHMxDQbnFOFdcmai7MYZHh9GlgCjuxZauyuHPwTFX0s+4zuLcUILjZooM0gh/wx4gcW112bEDJl6plBM8upJw/UeKFHl5jBSxwr66OaMeVPErZ1bHwhlwcJ8f18vVPdhINF1OLPuXMI5CDe7STrr8tNgCRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sE/JtJk8z0EyTr4A+FT554S3yYSjU8qUMHav3/fMqpo=;
 b=YQKnyU65Iwfpl4XfnEdiJOm9nxzFYFw5ZhEVqdZkmyK0whtUKuSyeqnS43kS07NLcqRxEJDIQvagzxbobq+oOChQARd0SvrhZHfdWEgiVubgPJ/gCorbsu4u2ph2VOLij0gjGUJK1VqO9L8rYmsRhWQgKX8Gz2b6tfDwgZSzV4A=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
From: Roger Pau Monne <roger.pau@amd.com>
To: xen-devel@lists.xenproject.org
Cc: Roger Pau Monne <roger.pau@amd.com>,
	Anthony PERARD <anthony.perard@vates.tech>
Subject: [PATCH v4 1/2] tests/pdx: check the ranges of examples that are not compressed
Date: Fri, 18 Dec 2026 15:40:32 +0100
Message-ID: <f8bd27ea09473aa4e4bb8c354f899c8b49472c6d.1797604516.git.roger.pau@amd.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797604516.git.roger.pau@amd.com>
References: <cover.1797604516.git.roger.pau@amd.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MA3P292CA0019.ESPP292.PROD.OUTLOOK.COM
 (2603:10a6:250:47::9) To SAWPR12MB999315.namprd12.prod.outlook.com
 (2603:10b6:806:560::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SAWPR12MB999315:EE_|DM6PR12MB4186:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a3c917f-f8d4-4c84-8f35-08df5d1503ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|18002099003|22082099003|261026121527099003|10067099003|261102123227099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261028144727099003|261026140227099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	ps7zcclD/75WuYZ2+T+1/SdX9l//cD7XQu0FZumlAYctzTTNeBAMguOv6/4BidNOey4KNTvwWHtHRKhmYPWYfamcJrJeHpo0le2IivCy/lOdDchlFUGcvjFMhEFpKhtNZgtT2gqWZ2ht6s5RxdEWDFTqHBEZFNug8HeYW9nI/RWzBayZ7KPhqmvFstqnrX9aowriQfTSPn/benKiBqeTeZk29XyH7vRk1CTtOD464KCEShwNHVctaFxKniQ4Mbak8sjdFgluFA6UdhnDjgYWEcirDp6zu9tlRAd7+GlOEr/nQWy8twpQImhDp4zhOZEvgo3OMzMwRI69QOAzh4G/7ZyBLkY9OBXrCUKMkBmVYKkFFVL4J0Ccc1u9kjQPypj4sSXU0nB+xuIrdV50NWsxjcbymDUHtIne3SBb6a08r3DsMU3OkNsb8CU6QMmzGSrgnOXxNSzN9cBwl1zTYSbqb77ngGO8SwBkv4HtviDFTH7aoWqw/P/UyG0FlsyftjO8oagfY4GwkLHtU47j+sG65q2WzuZwvhhg36yKGHb3nZiHyIjzFvrcFHTigejIxPONJ98r3A8aHvsigHgYja6fsD9F6A6XKf2MGqcrT310RmzJJ/0szzNUjcGOdZlaRhPQ6oTOF6/JTFZ5IEd98k6VvX4F8/eRMm/nXbBPAk4zNWE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAWPR12MB999315.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(18002099003)(22082099003)(261026121527099003)(10067099003)(261102123227099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fRxrulv6NIepiG1boyTxuMIuXBAUiCVxgLJV+cTjom5XiJncpPamKRi6W7lm?=
 =?us-ascii?Q?l3Aci80CM9sQh5LCLOZkWzyKOju3SRa86fYeBbKmhWA8smsZ80P0uXbZ7ZV2?=
 =?us-ascii?Q?Gqs/Pi8OmFFg7F13f1WHBh7gijizn32KPePfb7NN3pdzStl1RN2IG+BHqhHV?=
 =?us-ascii?Q?b0iTtAcCMNG1teuvSVsJKF/GnclXlJgVDmPUDWBHFnV7EGYp37LDqa4nOEJH?=
 =?us-ascii?Q?dTOV+V/nfMQEHo6xMvaSz1/X5sixT0ZvZgCRo9OdTlVD1K95FYJ2H/xo94eX?=
 =?us-ascii?Q?bdhZazAzd1qt/rL2b0h/v9bfggh+6uc+iBvG0648cWPwpAyIKW+JIfdjUCOO?=
 =?us-ascii?Q?iQQxgKmFZA+YhQcaklrCm8y7N5QctgMfQUsQw4nxS0OyVBL1qgDiLes1Z2QN?=
 =?us-ascii?Q?obAVnKAJ4JPwtovIOb0txU4LeljxgjZyXm8TzsqHGV361Zuqb6ODPcwShG78?=
 =?us-ascii?Q?dtJgoQxsDiZRagOZ0bqRofpSAewsngoZStbJDRT945roppsJDpJ2kMXnhJtR?=
 =?us-ascii?Q?UlfVJgW4dFt6DXNyCaQ1VifxDLdpUKrpLvDWvX2L3+9wxqQcmRRnmgA1mBp2?=
 =?us-ascii?Q?e36WAH0nI4PNW2KgsvSDRVVNMf7zhXBO7j8IlK9CbjfJu2/TXRlJyb1PWym3?=
 =?us-ascii?Q?8rq1Dum2jI5ThSDRwH+lXadW8PuhyFgVeX3lJi1Kypbv1Ya0S4m0C/wEON7X?=
 =?us-ascii?Q?+3FEDeC9fd941pdM5Zet+tszHifxrFCvjhi6Kem0lIkSNZmQna6sjBaxdoAs?=
 =?us-ascii?Q?Na31oDKPyD71azA0P5LeGIs8E8KwMtYNFV6AJUjFGO57sGsnaqKtFl8SzNmm?=
 =?us-ascii?Q?R6ks59II+p79S1SpQ+LUZXf/n4kzQA9WNzU27GEWQoRq8eyLMsOhN2YQ8swb?=
 =?us-ascii?Q?8CTpuW2swfOID/GRL2rk0K+0Ut7qWR8Si4GQop0AHgF4SBY4cpMSewN22Wtu?=
 =?us-ascii?Q?Ding3j5kSf4EFvCeYR4P3itW5uFO1eMfmE3z0xmVgAxa58MkRhoFAP8GnT0w?=
 =?us-ascii?Q?oBRMPS9c3HYIJAfbejah7YTgTaxGxOhgqUqQevAWG/beoTOZOpRCjTfVItNa?=
 =?us-ascii?Q?mFISgd2HMm2olybb/0UdUnH372yLU1vyuKdWlzSOe1T0TDFUD5ut++rtnjZ6?=
 =?us-ascii?Q?BRcWkNZsHd+7a6RSug4r8VP/jEdUWsMzRMOVGt/ViEH3aAIf0+6KjWJEDd2U?=
 =?us-ascii?Q?L/X72MhOVU6Nl9uoGUzNcMjASCe6pVGIJLz7h5ykW1QUcrIwkOpl2IrdiWdc?=
 =?us-ascii?Q?4blD0ZBIqNx1XKgSq5CNW13/mBoByKJNqMOd77NTcBVwBWsAH21fpJvTMmLc?=
 =?us-ascii?Q?hXH5lnaWkdsPiDai/LS1BUp3NUF8sY7srBrPnzGgPfebGN+z81s1tAAR59Fl?=
 =?us-ascii?Q?cWJfg93a+8AjAwmPDPAVjzeV+LvzzoLcOD1cMQXSolddhCKCQ5wLY88Xe8Mf?=
 =?us-ascii?Q?9LwMoBGfk1C6dMuOkSok2O2PVsdEfLVNrjRKjtfEeMSHlow/OfY7llfKBzvU?=
 =?us-ascii?Q?vde4YlkaWnqAkzen57Nqxh0flTC/LVsuq0ofg6wqwdwVXnAYJlZ45gRRrh/p?=
 =?us-ascii?Q?ychr/eiA3iLd/hLc/DNuX0gL7rHL6RFvJ0vFzxAyiW57oOgI2DsKKu3JN2q/?=
 =?us-ascii?Q?z0fNJtZjbT7RmGdRbZETPyNJqoN+LMSj6KFhAkx2QN4mWmThwZCyYpoeNuNl?=
 =?us-ascii?Q?N5RR88J1ykeVr3aW4BcoPlJOtKW6CQkutXldRUnOmT50hvL1?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a3c917f-f8d4-4c84-8f35-08df5d1503ac
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999315.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:41:34.7722
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u69yjdu6sqQeI0bvSSzAr5jfia0gtsTpb0knjqMOEXxMkkzQ7CA5PvLAVbvBLl8zye3vsoHEW8FkZc+lTlgveg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR12MB4186
X-purgate-ID: tlsNG-bad1c0/1797604897-BF2DC034-D5A3707A/0/0
X-purgate-type: clean
X-purgate-size: 878
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The checks on the ranges of an example are only done when the example is
expected to be compressed.  They hold without compression as well: every
page is compressible then, and a PFN and its PDX are the same.

Do the checks for every example.

Signed-off-by: Roger Pau Monne <roger.pau@amd.com>
---
New in v4.

 tools/tests/pdx/test-pdx.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/tools/tests/pdx/test-pdx.c b/tools/tests/pdx/test-pdx.c
index 6728ffc7a5e8..fcfd2a74c601 100644
--- a/tools/tests/pdx/test-pdx.c
+++ b/tools/tests/pdx/test-pdx.c
@@ -252,9 +252,6 @@ int main(int argc, char **argv)
             continue;
         }
 
-        if ( !tests[i].compress )
-            continue;
-
         for ( j = 0; j < ARRAY_SIZE(tests[i].ranges); j++ )
         {
             unsigned long start = tests[i].ranges[j].start;
-- 
2.47.3


