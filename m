Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D834606A334
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 08:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=W3y9ojbk
Received: from list by lists.xenproject.org with outflank-mailman.1529607.1712372 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd1g7-0000wS-CT; Mon, 14 Dec 2026 08:45:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529607.1712372; Mon, 14 Dec 2026 08:45:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd1g7-0000wL-9w; Mon, 14 Dec 2026 08:45:03 +0000
Received: by outflank-mailman (input) for mailman id 1529607;
 Mon, 14 Dec 2026 08:45:01 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <okamoto@valinux.co.jp>) id 1xd1g4-0000wF-Eh
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 08:45:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd1g3-00DagR-Bg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 09:44:59 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <okamoto@valinux.co.jp>)
 id 6b1fac83-bab6-0a2a0a5309dd-0a2a4508c16c-44
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:44:57 +0100
Received: from [52.101.228.100]
 (helo=OS0P286CU011.outbound.protection.outlook.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <okamoto@valinux.co.jp>)
 id 6b1fac87-f659-0a2a45080019-3465e46452a7-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 09:44:57 +0100
Received: from TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM (2603:1096:400:af::12)
 by TY6P286MB7348.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:362::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 08:44:52 +0000
Received: from TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM
 ([fe80::2067:ff0e:4c3:ad0b]) by TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM
 ([fe80::2067:ff0e:4c3:ad0b%3]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 08:44:52 +0000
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
 b=Yg5yZxoLLBFOwc0OIwVTQJIxj5Obwi38Dy/rcbWhCOF9nsOVyrn98BSsGf7i/bE++eFGePovggJPCIFBHPNvmLSJwj9X8m7GlqW+IvnK9vuJB0PuxbQlTcO76pm8+5dls4pEdiR4DSQP+uRFEGN9Q5EfCQXNjAZHVcseGH0GukWsJeTBwzwe/lFha0uIH2pdCKci8O7Q4bCFj2lKSu7w7wB6xxidZs3zFHIaud/+vNkcEh5NRXziPxnq4BALCqEAfoVIO7yleHcEpPJSJu/2zHOvN5/b8HjrVCR9rkskprOF0ZOZUMRMRFXNPDdDkF6uG2bPuVB+omqR153NnhdzqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E3a/GPF0Z6oJII9US2Bm+a9kIfdICf/VHy3M4mEe1LY=;
 b=Nk8ZP+4P3uDoQyq17vYyxVa/Dq4rwUxVX4tWM+Be5a3M6VRAl15nIzsfjb9Xl/0W8I8vDfSFsWY94LhgCKC+kxCb4PeB0W6JCV8sisA159kQC20PbswZ0XFfE6a0kAye9IqPwRLrYhKXa2WMYtJKthyRqM+yYU6piwtj//XWOIWbYDpasWDUh9RL/uAsH6mKE+oon0bnTpprC9khQ04tTMDBHIkC2FDUMQDQILkPXwaTcqyvlWwQqRiBrGOK38TjbO8JazJbVYwUl69C6huiS2DREhFH4SwaSpaEjDDUQXab1sKVzyaxP3wAqmbUxeygRsDuudRKMGfFOm1ElV97mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E3a/GPF0Z6oJII9US2Bm+a9kIfdICf/VHy3M4mEe1LY=;
 b=W3y9ojbk8gLV9/fc2UDi8ZyGBcbNonG3oWXx5njAdkDmyyElVun1ootkrHKjpcSMsMLxMrKH495xE0tqrw5xOTeAbi1FgdRlabtiwQaLzMhc20hiFS+75NNFZwxRJaqHfiV7r02+0Zm6LQCZGX1qdulxLjLoVDyDF7Zm1XELDsc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
From: Ryoji Okamoto <okamoto@valinux.co.jp>
To: xen-devel@lists.xenprojects.org
Cc: Ryoji Okamoto <okamoto@valinux.co.jp>,
	Anthony PERARD <anthony.perard@vates.tech>,
	xen-devel@lists.xenproject.org
Subject: [PATCH] tools/xl: allow unprivileged users to run 'xl help'
Date: Mon, 14 Dec 2026 17:43:24 +0900
Message-ID: <20261214084324.20603-1-okamoto@valinux.co.jp>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCPR01CA0174.jpnprd01.prod.outlook.com
 (2603:1096:400:2b2::13) To TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:af::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: TYCP286MB1053:EE_|TY6P286MB7348:EE_
X-MS-Office365-Filtering-Correlation-Id: 26642761-978d-4c65-d3c2-08df59be8516
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|10070799003|6133799003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|18002099003|3023799007|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	f7RUNLUirB2+bDJ4dXRPwGtWe4xf7dvI3b5gISLRVrKSi9xaZvvQwnzpRZ6XZqEOs/G4/CLlP8UTR86ywDUCS3kMUHbE9Z2W2JoXBBBDKJ212UqAgNr/Oa20cYsinF1HWPrg+DQU3eoF2iY1iW7PeWciL6tKWhmh048M7Oc3WehkKGH27oqPfRBKH0kfMWzqpZ3MtmHFcOBvV7VJzHbJtOxZgmu1HReu71SWmcvB6wSVnGJCvDdhOmWdTlm7PF0D34R6CpUz35QPV7qjyxHlFnM2s+T890vea4GCEaa1aLyAiyz2Nd3wwXAOwNoJrGk3jgQqt2ijHVcCiljc2WoUrKGH+s6bAfky6Q0PIlvIAJHA5nOKUMsz8R2SHnQVC+ivKm29XFeIA25WgZ1tK/QviPD7Hyz0BNySLDfY1hQXaw1FrRe6JsS2XANviujA1fSWHppSHIWhJpHGRhElp7qnF5ILdzB6ZxOqeqaWpyIxrJEbbtn6pTsWMxDAB8YoTzUeKAoewb6nRX2/QEhu535HKorOW6gZMkDyxUf24aE3nlIsvppCcvtauwmE2jNDOgmJSwf4jTFqTcdmX/UxLUcN8J/BvosnNgFtJF8ioDOSgzNOFSEZ4uFyVlL9BxXtME/Cm+gHxqa/kdV66ggwqQ1+fQ8wm56B7Ozx3P0IC7R3Qpk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(10070799003)(6133799003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(18002099003)(3023799007)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?HYlhOhtH0GsZpVRLmyAiBvGbw7V4ScFfrstVjUOiC8916Sa1JYbOlhblz0J4?=
 =?us-ascii?Q?9njk1eheiLqImqrN+GZF6Pyi1uzDRovlAfpzLzcKYWXDwy9VMOChLNm9d7Lu?=
 =?us-ascii?Q?Jxk+DJmEQDUKvLek3rOPxcI8CplD/OqqMI9tpOkhX9KcwX2gCBVwLsEFXUQt?=
 =?us-ascii?Q?cpubPD8LGeAuq7U7OYhDgLrYesNgLQ6Gk2NYhkwE3M6JXM6EpfeZCPhNcIFq?=
 =?us-ascii?Q?xztraeHm0CWgZxDL7o56YA8xA8sC07ANSPK5855lOlasZzpfLRG3fTeQSjbY?=
 =?us-ascii?Q?p8AqMzXaKo4dLmGV5A1EPEq6ENAV2xi60Ve00ivlUgDohwOFoypq8ebERfao?=
 =?us-ascii?Q?V7CYSIE48lH7Vhv4CZLuHaK/jGpjNoT1l+JxLRgFNudES7ddgmFiytmMRPO9?=
 =?us-ascii?Q?zQHt0/DmzC/OsOFGKh6YbHqX/5EEEv39tip+VSjaBjH0LTmT8VSVJcSzuVTa?=
 =?us-ascii?Q?raHPKulUDsgbKkZha2Oq/CEFwxrjcWLEGRucsWw+5dtnwKUxAL4FXiHPaFkw?=
 =?us-ascii?Q?RgKKhiRxIPfajL/+DBV1NB3Au0CHQ5hB+nfiIWTcgVYwOmO6HiV/bZPQfuf6?=
 =?us-ascii?Q?4ZHj0yvHHbtImrCyTL+lzaFh5G2R5DUUKmZqAQC66gCOdWDbboB7hgjcnu5G?=
 =?us-ascii?Q?DVyQ3b67n+5W4ImTINFgDXdfcw/p55cPcsBWOnagkyTYWHizBDKViJI0ujQD?=
 =?us-ascii?Q?YdFM8WRFLH23CM6+veBrc01yNLGNclS55A3tHZKKH+ecrnPACu8aHARgYHIH?=
 =?us-ascii?Q?2uvO387JNOYAX2HQzWto3FYvFmi1ATQrYTEAWzAS6qY94KypW2rla/Y28xZO?=
 =?us-ascii?Q?Anwlw152G34GR1Itw8qF0Q38hwq6Da8goSZgnv0ocuxtNgyg4UhvpNqKPP2u?=
 =?us-ascii?Q?5hZIWAhh/f5eXlcw/HckdJi3+FtIDHcdQGd5QbQOBpni/BTdLVp+AKdGfC/v?=
 =?us-ascii?Q?GwFSSVh/cy8vEmqJhB7e0oVKoSYXC4t0D0gxKqbXMUkBN6QhDZHaKpTT8eDy?=
 =?us-ascii?Q?cazrMWXBRgk1u22m3rpgfkyz0yNPa4LR6bnAbvic5/exALfk9r15gNBH2WLd?=
 =?us-ascii?Q?kCmcVjizsUXD92zKyf+a6vE7SwkVtD6MkvB9aXUc4cnwW9u0+LPaek3maVx6?=
 =?us-ascii?Q?oMi8OLZ3PiUNTHcJilez6KmnTkCuxeq3AYAc0A8ku3XlPVv0Tukrk91/qoMc?=
 =?us-ascii?Q?YGeGZIJ1xflYRsLI0e5+Pa5/GBSro8JN6USro085f0oWyPDhua28qZVXyEzb?=
 =?us-ascii?Q?o2OvecGqWygp6uOei1hlynYQLu24ptudpeL9caFAoDJqcP2ymmcww3o0DEZ1?=
 =?us-ascii?Q?OEnvVT4j0FvCWFJOXfkC53ZHjFj8DHGp1rBKII0/tRlMqxHEOJJwOJD+YVt1?=
 =?us-ascii?Q?iuXo/6AjOEqy5I8CqqEuTHijCTPhF3CIf0fU8zK5YDZu3V4py/tpiLqdOai7?=
 =?us-ascii?Q?10wzRy3lHN/2TMWQcQHB87273PmMXvc5OF97XftySHYGxJYG7ofjHJSH5gMR?=
 =?us-ascii?Q?VfqPahq9FEIUJbxTln5et/g7P7pWeMeaA8vLnUO6L2BepvgAa3aW0pFqCkNe?=
 =?us-ascii?Q?MYqn8TGSl1smL8wm2BiKMkP+z814Rzk5UYiBFm99OK+O1t5xzGFa+hS0zNaZ?=
 =?us-ascii?Q?qmuDuimraQABvHVq4y+HpwvQ/w/pH7ABOCScztt8DHd5vXcpWZQstxINDVJ4?=
 =?us-ascii?Q?+36OR1HTZ/u+hC8QT1URI8sFcb4GQlP+pFr+08ibDCrEq5quRb7rXaUxLxDW?=
 =?us-ascii?Q?QVh9I0NyYb0p+idJfmYgN6MnLYulCeUyXQuImTiW0PwNJ10NkZXznv+wbhPI?=
X-MS-Exchange-AntiSpam-MessageData-1: 9IXvVB2+BDs3EA==
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: 26642761-978d-4c65-d3c2-08df59be8516
X-MS-Exchange-CrossTenant-AuthSource: TYCP286MB1053.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 08:44:52.2503
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 34mcG2GP5tgzRNaU7g4QZESlMBZURJ981q/LnwLgoHU1MEfm3rhh6yW2zFx8IOiDV41xiISpidL6GtXr7TlHvA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY6P286MB7348
X-purgate-ID: tlsNG-c1860d/1797237897-CF35D87B-A9D78A19/0/0
X-purgate-type: clean
X-purgate-size: 1934
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently, 'xl help' requires privileged access to Xen because main() in
xl.c initializes libxl before handling the help command. This prevents
unprivileged users from using Bash completion for xl subcommands.

Move the help command handler before libxl initialization, as displaying
help messages does not require a libxl context.

Signed-off-by: Ryoji Okamoto <okamoto@valinux.co.jp>
---
 tools/xl/xl.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/tools/xl/xl.c b/tools/xl/xl.c
index b3abc91b60..9f27d250d5 100644
--- a/tools/xl/xl.c
+++ b/tools/xl/xl.c
@@ -417,6 +417,16 @@ int main(int argc, char **argv)
     }
     opterr = 0;
 
+    /* Reset options for per-command use of getopt. */
+    argv += optind;
+    argc -= optind;
+    optind = 1;
+
+    if (!strcmp(cmd, "help")) {
+        help(argv[1]);
+        return EXIT_SUCCESS;
+    }
+
     if (progress_use_cr)
         xtl_flags |= XTL_STDIOSTREAM_PROGRESS_USE_CR;
     if (timestamps)
@@ -436,28 +446,19 @@ int main(int argc, char **argv)
     parse_global_config(XL_GLOBAL_CONFIG, config_data, config_len);
     free(config_data);
 
-    /* Reset options for per-command use of getopt. */
-    argv += optind;
-    argc -= optind;
-    optind = 1;
-
     cspec = cmdtable_lookup(cmd);
     if (cspec) {
         if (dryrun_only && !cspec->can_dryrun) {
             fprintf(stderr, "command does not implement -N (dryrun) option\n");
             ret = EXIT_FAILURE;
-            goto xit;
+        } else {
+            ret = cspec->cmd_impl(argc, argv);
         }
-        ret = cspec->cmd_impl(argc, argv);
-    } else if (!strcmp(cmd, "help")) {
-        help(argv[1]);
-        ret = EXIT_SUCCESS;
     } else {
         fprintf(stderr, "command not implemented\n");
         ret = EXIT_FAILURE;
     }
 
- xit:
     return ret;
 }
 
-- 
2.53.0


