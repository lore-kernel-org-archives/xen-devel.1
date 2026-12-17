Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BEB606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 03:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=BCzNio3z
Received: from list by lists.xenproject.org with outflank-mailman.1535933.1716483 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe20x-0004KA-Ko; Thu, 17 Dec 2026 03:18:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1535933.1716483; Thu, 17 Dec 2026 03:18:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xe20x-0004K2-Hz; Thu, 17 Dec 2026 03:18:43 +0000
Received: by outflank-mailman (input) for mailman id 1535933;
 Thu, 17 Dec 2026 03:18:42 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Changlei.Li@citrix.com>) id 1xe20w-0004Jv-Gy
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 03:18:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xe20v-005XZK-U6
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 04:18:41 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b235446-bab6-0a2a0a5309dd-0a2a450ad634-28
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 04:18:41 +0100
Received: from [52.101.57.26]
 (helo=BN8PR05CU002.outbound.protection.outlook.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Changlei.Li@citrix.com>)
 id 6b235490-f2d2-0a2a450a0019-3465391a747d-4
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 04:18:41 +0100
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d) by LV1PR03MB989626.namprd03.prod.outlook.com
 (2603:10b6:408:3f8::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 03:18:38 +0000
Received: from LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::2dbf:2a07:162a:e87]) by LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 ([fe80::2dbf:2a07:162a:e87%8]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 03:18:38 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=citrix.com header.i="@citrix.com" header.h="From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck"
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EeL5Btr6rVH8bLrw30f7zdnz8fbyDavepYT6uJSbkXZKnKlrhTjSXOqC3KRllLdzL2O3Zv6HhU1XYS4IEUN6xQXkXa+YWLbPG2rwu/HpDQlxrZH1Ueh45+otFD+5jgCG0h9AHZo3sY7ewvS9FUGWPsKGukzJ5ArJtq79Kib4txvTJI0Bf8CVtqIlTTdFtYfukNA8nNKmItMDmXcgicbxte2zE47L6Ay41EFSE/Vl4DS0SAKu7SE8SE6Xxa0A97lyunjuVsawEsFQh7VZcjiI+9TvTq6j1XmO6f25sbZavK2HT4zMaRQKX0CnWShDffBmraK+573qobaY3pvSsUbKYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AQtKpQaxiUDddHR91x4Qm1ok+BmyTXgRlPlNh2ujQOM=;
 b=vIDle3z2mIDA49zfEJ6ZfksQMpzPTzbwLnJ8tkSe4omXe+FcBlS6YeXjB77s3H5VkeQJLpTUZBdkZFYAk8fx0MST0m9MsQKDuCW0ENt1/DvgSmGEzD4V7vwLmhkEDm0bkb1hyFkcnJ8/QUJ4KS0kB21IEz0EUY44ilkhU5XMzNcQkHV5pQEmaM1wdaXvWEI+5vlmqxZyj5iihUbRFXsw/Q3BEB/Tbi0lf4Dg0W30Y4ZJev7HfWaLyho6iEMimqG7lwaTg+1AL2TgUOGILrSJiVSv4qVx7oETWUvOswk0stuiXZHtzsQbSgaNbVARCuHRhos3RP3RLC1cMIKF+zptXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=AQtKpQaxiUDddHR91x4Qm1ok+BmyTXgRlPlNh2ujQOM=;
 b=BCzNio3z51UcXJxgP9jD7Fx5mW0GgAnlztXuWfd+FTc0a3L7bex5QyTCIp2nQ10fb7JtX5F3ECxt+n1/hfHOEZEpu8fESUF24rK8PjwxLjRb8S3Y6BaxwfeMTug6ruaQjyu8mGv5di7SZqJtlvlm7joHIEXJIebCNXrj9Iro3is=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
From: Changlei Li <changlei.li@citrix.com>
To: xen-devel@lists.xenproject.org
Cc: anthony.perard@vates.tech,
	andrew.cooper3@citrix.com,
	ross.lagerwall@citrix.com,
	oleksii.kurochko@gmail.com,
	community.manager@xenproject.org,
	stephen.cheng@citrix.com,
	lin.liu01@citrix.com,
	chunjie.zhu@citrix.com
Subject: [PATCH v2] tools/xenconsoled: add --syslog option
Date: Thu, 17 Dec 2026 11:18:00 +0800
Message-ID: <20261217031800.86796-1-changlei.li@citrix.com>
X-Mailer: git-send-email 2.52.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI3PR03CA0008.apcprd03.prod.outlook.com
 (2603:1096:4:297::14) To LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
 (2603:10b6:40f:fc02::20d)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV4PPF5EFB6ADBA:EE_|LV1PR03MB989626:EE_
X-MS-Office365-Filtering-Correlation-Id: 16a4332b-fa23-4580-216d-08df5bec719d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|10067099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261022113327099003|261102123227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	oIRREzcyBEPfp4Z26aKZErRbKcfWsA6MkDVJ0BEBNAQLvCqKwbCwgeMG3iAydTPREKjaT0ZPgnx5w05S0NUqfo3js7qj9KcNaV85Tn68G7+nQuGFvhOuG4boCkI9cPuwf31uSQshHeNdQdlDewQmIwkKDbHkpqCQCM54OdArfZQMWllLgN7zAaN3QzxlH8aORM8HlMeyt1+x9EW0Wo/wmfx/wT2neYT/ulAIZQLGz0yyyekOL8BTUCLWRWm0dzTSmBhkA1pWKEdub9fFIHY5oN231Z4ucrZgE6UcC83jSVuzJZAgolpaZMSoH9OTRY+6TlJnQLQBXbRISgud1q8lCP5xiJsKyRtpl5jGZ1e8Ozvl8kV3InispMLyb4Wekp/Rzw2GwCc1eMEStRcV/zoHGiz8U24WF5vnXH/lZV3+Mqj287o1Q2w+Bsxb7KG4TlXdCKxLMH1A0uFv3XZd/QUPJtuEvt2/e9ySnfyygoifT/PY7gxOwteINb4Ya08cpy+42KxvT44lLiVuml60uvqc/5ugoQdrrXz/ypSNCIyerWqTcn6Ggd3WW21ccLl6BuBZXTSdbdT/R1YXz1lGAVdPi1v8RRBl4BSEEz7HoW0iMJM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV4PPF5EFB6ADBA.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261022113327099003)(261102123227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?GAhIgIRJZ8LbvvlGuilu1/ZTl7939nS1z2D7yQPJyB2a02oeJNFhI71OpJLz?=
 =?us-ascii?Q?VvBbq17KkkJgUPaahN5GRlv08ajnL9jT5Q48wu+rFao01rjI7cFFDLmQRBwP?=
 =?us-ascii?Q?nYF7rBjI/HfNuRmmF/C/8rU5JFgLvxjWrTFgF7uS7urV83aWG8jAZqvwjo9P?=
 =?us-ascii?Q?6doWCdKFckcGefYs+J/be5dxAOsTuI3JqzuLnB+1XZdQTWZ6bvma2gFTiAxf?=
 =?us-ascii?Q?ZnUqcsUchG7JpSJGbg36Eromo607geAXR5BY1gnl7O8jiU7VYJKoWAwNs5zS?=
 =?us-ascii?Q?fwfJC4oPrYC5MjasidvUgtoMeaekvYpvyyWsPjLk36vmYws6lKl/r5rTzvF6?=
 =?us-ascii?Q?aYHyvqE1oheB20UpKNaJ+ePkMzSK9+99yboKyrIezU6HfdmtcXH1SBXhr5Hz?=
 =?us-ascii?Q?sB2PNWcSud/AOe6ZD6OzOPMGZJ4G/cWsiGu33eeXI+m0mcesrK3Lt17Ncak1?=
 =?us-ascii?Q?VQAHK6y0ZTg/qpfC2MUPJi/Xmzix+x7uegoZFO0QUMoCN8gL8ITGvOI9UkRn?=
 =?us-ascii?Q?pB5oorTlhQS+GU7+7xVQ06s0JboTpTJgzc4wZJlIpJk22g+1JJWxSY14kxt8?=
 =?us-ascii?Q?5zXULUjeH0GSFb62E5+h83n19+WBFUVu3Oee0NQDeYumr5dLUo2WZBAHEi6X?=
 =?us-ascii?Q?i8lcj5tpBJjcO1lMkd2y6QI/SbQS9zvwfWjYJKpR87QoSv/Y73brBfSJYi7c?=
 =?us-ascii?Q?xRJY0EmUgkprlqQfiBIenp1Udpd9i0dlAMrHdd50xrpNB9Rw3AItzNdHUE8b?=
 =?us-ascii?Q?WeHZDTrlbR+LIw91tRD0HCRTjeIR0CY5mYhM/DxwFts/SWRXO+vxrb8qw+4Z?=
 =?us-ascii?Q?JzA9dRviuZCX+5snEaqGgykdmt8eGKqafNK9pSl2dHsJRhc1fNYPDqhvW8Ra?=
 =?us-ascii?Q?Vs5dm3hQDdz4kcY7uT7Tgr6pKT2C1Qwz6cGWVbk+qSC1+vjyeo+9uAT7T/qe?=
 =?us-ascii?Q?5ae7itC4aa+hV4OYA8iJqid5j36fweJHHGNMuXxsZMrEOkwJM9RTyI01RB5u?=
 =?us-ascii?Q?wzepiNQOnfR72yL/m7mwiC3gxerX4TVj/hPRDTfslUN4dafKC1er5/fSKO6R?=
 =?us-ascii?Q?AXWQx5hjhhGsWROg9Tw9So4HrvDLSFpM9eb8I/HSvgB4hHFzjcRzhWkUAjJ8?=
 =?us-ascii?Q?i2AXXSXgdx+LWD8SVdZkhO4RZ1MnfwEEB4wG1hbRJHAr4YMYYnKUDdbKq/l7?=
 =?us-ascii?Q?qf4yUZ/eoCMcKFxM3RMnjSKyITjb4ydxM4q1wzbkSlWVwAv2UueZiJkWz1FQ?=
 =?us-ascii?Q?zQidmukCcuesNEk5Rgqs4Cuj3OSplEriBmwJX3Yhtvulc3A3QDulsBKmtaW1?=
 =?us-ascii?Q?r2NOXkpXHdygCdDa0q9qhFULgy4iV/OmW2vfMHcwm+6foqEp/iQ839SOia1L?=
 =?us-ascii?Q?jqClY9MspnAUCtPEFysPi9XUGFaZxCKhMXf9zsuUJAtbXVCPJrZS/vS1AgoC?=
 =?us-ascii?Q?DG87+oW3v6u5Qzupf+5hgXinDEzEfmlnts1WelX6smSqLFngA4n8zdzne5Bd?=
 =?us-ascii?Q?+z6khwCQRjczemdfvxdHRsO6DktnJvEGQO/NNlqAoGdkcAyVJ4Q65aHeG4dy?=
 =?us-ascii?Q?pnvyqf3n2SQod+/qRRkYo7c17z3NULTA/6t2+aLsRmd+h4rPgLzH6k4jIrbe?=
 =?us-ascii?Q?DODyGy1GFIalAREOOdME0IAfPrEsi4NjQm/6eSx6olWaioj/1ZhvDp/DkM7G?=
 =?us-ascii?Q?PA3sonxPZGsKiabTzDGbsic07H0NaOQoN5idwDv/VQZ7ybEslcu5KRp4U7iy?=
 =?us-ascii?Q?AYpenKx8cQ=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 16a4332b-fa23-4580-216d-08df5bec719d
X-MS-Exchange-CrossTenant-AuthSource: LV4PPF5EFB6ADBA.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 03:18:38.7323
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s9gjG15kq3aqoBYQiNtG69+j2JiluN6y5rv1vWa1vAe/jwvBh8mkf/Ufz8TYkepzjB6QATZdlIhfsl0xOEtZ9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR03MB989626
X-purgate-ID: tlsNG-4011c0/1797477521-5A9D9CFC-0DFE7630/0/0
X-purgate-type: clean
X-purgate-size: 15547
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The hypervisor and guest console logs can only be written to files
today, so they are not part of the host's syslog stream and are not
forwarded with it.

Add a --syslog=none|guest|hv|all option, with the same values as --log.
Each line of console output is sent to syslog at LOG_INFO, facility
LOG_DAEMON. Hypervisor lines use the ident "hypervisor". Guest lines use
"guest-<name>" ("guest-<name>-vuart0" for the vUART), which matches the
guest log file name. xenconsoled keeps its own "xenconsoled" ident for
its messages, so the sources can be told apart without relying on
levels.

syslog(3) keeps one ident, option set and log mask per process. For
each console line, the ident, options and mask are switched and then
restored, so xenconsoled's own logging is unchanged. Only the main
thread calls syslog(), so no other message can be logged in between.

Each console has its own line buffer, and so does the hypervisor log.
A line is sent when its newline arrives, so a line written in several
parts becomes one syslog message. A line longer than 960 bytes is split.
A partial line is sent when a guest console is cleaned up, or when
xenconsoled leaves its main loop. It is lost when xenconsoled is killed,
for example by SIGTERM. A trailing '\r' is removed, as guest consoles
usually end lines with "\r\n". Empty lines are not sent, as each syslog
message is a separate record and a blank one carries no text. A NUL
byte would end the message early in syslog(), so it is replaced with
'.'. Guest output is passed to its buffer in buffer_append(), where it
is written to the guest log file, so overflow discard does not affect
it. If the buffer of a guest console cannot be allocated, that console
is not sent to syslog.

The guest name comes from xenstore. In the ident, ASCII characters other
than A-Z, a-z, 0-9, '.', '_' and '-' are replaced with '_', so the name
cannot break syslog tag parsing. Non-ASCII (UTF-8) bytes are kept, so
names in other scripts stay readable and distinct. The ident is limited
to 127 bytes, cut on a UTF-8 character boundary, and keeps the vUART
suffix. The xenstore read of the name is shared with the guest log file
code.

--log keeps controlling file output and the two options are independent,
so --log=none --syslog=hv sends the hypervisor log to syslog only.
--timestamp and --log-dir only apply to file output; --replace-escape
applies to both. An unknown --syslog value is an error.

Signed-off-by: Changlei Li <changlei.li@citrix.com>
---
Changes in v2:
- Replace NUL with '.' before syslog(), and say so (Chunjie)
- Say in the commit message that empty lines are not sent (Chunjie)
- Do not exit when the syslog buffer of a guest console cannot be
  allocated; that console is not sent to syslog instead (Chunjie)
- Only the main thread logs; libxenstore starts a reader thread, so
  xenconsoled is not single-threaded. Fix the commit message and the
  comment (Stephen)
- Rebase onto current staging

Anthony, v1 has no review from a tools maintainer yet. Could you take
a look when you have time? Comments on the approach are welcome too.

A similar option was proposed in 2012 [1] and was seen as useful,
but it was not reposted after the 4.2 freeze.

[1] https://lore.kernel.org/xen-devel/CAEBdQ917PBj=NBgHsPMKeWuFHM2iggyAgU_fHNQqKcOMzg0SHQ@mail.gmail.com/
---
 CHANGELOG.md                |   2 +
 tools/console/daemon/io.c   | 196 +++++++++++++++++++++++++++++++-----
 tools/console/daemon/main.c |  26 ++++-
 3 files changed, 197 insertions(+), 27 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index f4798d13c5..ea477427b2 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -25,6 +25,8 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
      afterwards.
 
 ### Added
+ - xenconsoled: new --syslog=none|guest|hv|all option to send console output
+   to syslog.
  - On Arm:
    - R-Car Gen5 PCI host controller support.
 
diff --git a/tools/console/daemon/io.c b/tools/console/daemon/io.c
index b6c46d11de..189e47df59 100644
--- a/tools/console/daemon/io.c
+++ b/tools/console/daemon/io.c
@@ -63,16 +63,29 @@
 extern int log_reload;
 extern int log_guest;
 extern int log_hv;
+extern int syslog_guest;
+extern int syslog_hv;
 extern int log_time_hv;
 extern int log_time_guest;
 extern char *log_dir;
 extern int discard_overflowed_data;
 extern int replace_escape;
+extern int syslog_option;
 
 static int log_time_hv_needts = 1;
 static int log_time_guest_needts = 1;
 static int log_hv_fd = -1;
 
+struct syslog_line {
+	/* glibc keeps the whole ident; musl keeps at most 31 bytes. */
+	char ident[128];
+	size_t len;
+	/* No limit in glibc; fits musl's 1024-byte buffer with the header. */
+	char data[960];
+};
+
+static struct syslog_line hv_syslog = { .ident = "hypervisor" };
+
 static xengnttab_handle *xgt_handle = NULL;
 static xenforeignmemory_handle *xfm_handle;
 
@@ -94,6 +107,7 @@ struct console {
 	int master_pollfd_idx;
 	int slave_fd;
 	int log_fd;
+	struct syslog_line *syslog;
 	struct buffer buffer;
 	char *xspath;
 	const char *log_suffix;
@@ -296,6 +310,53 @@ static int write_with_timestamp(int fd, const char *data, size_t sz,
 	return 0;
 }
 
+static void syslog_line_flush(struct syslog_line *line)
+{
+	int mask;
+
+	/* Guest consoles usually end lines with "\r\n". */
+	while (line->len && line->data[line->len - 1] == '\r')
+		line->len--;
+	if (!line->len)
+		return;
+
+	/*
+	 * Own tag, no flags and own mask, restored afterwards; safe as only
+	 * the main thread logs. No LOG_CONS/LOG_PERROR: the line must not loop
+	 * back into the console ring or be duplicated on stderr.
+	 */
+	mask = setlogmask(LOG_MASK(LOG_INFO));
+	openlog(line->ident, 0, LOG_DAEMON);
+	syslog(LOG_INFO, "%.*s", (int)line->len, line->data);
+	openlog("xenconsoled", syslog_option, LOG_DAEMON);
+	setlogmask(mask);
+	line->len = 0;
+}
+
+static void syslog_line_write(struct syslog_line *line, const char *data,
+			      size_t sz)
+{
+	size_t i;
+
+	for (i = 0; i < sz; i++) {
+		char c = data[i];
+
+		if (c == '\n') {
+			syslog_line_flush(line);
+			continue;
+		}
+		/* Strip \r after a newline, like write_with_timestamp(). */
+		if (c == '\r' && !line->len)
+			continue;
+		if (c == '\0' || (c == '\033' && replace_escape))
+			c = '.';
+
+		line->data[line->len++] = c;
+		if (line->len == sizeof(line->data))
+			syslog_line_flush(line);
+	}
+}
+
 static inline bool buffer_available(struct console *con)
 {
 	if (discard_overflowed_data ||
@@ -361,6 +422,10 @@ static void buffer_append(struct console *con)
 			      dom->domid, errno, strerror(errno));
 	}
 
+	if (con->syslog)
+		syslog_line_write(con->syslog,
+				  buffer->data + buffer->size - size, size);
+
 	if (discard_overflowed_data && buffer->max_capacity &&
 	    buffer->size > 5 * buffer->max_capacity / 4) {
 		if (buffer->consumed > buffer->max_capacity / 4) {
@@ -433,30 +498,37 @@ static int create_hv_log(void)
 	return fd;
 }
 
-static int create_console_log(struct console *con)
+static char *read_domain_name(struct domain *dom)
 {
-	char logfile[PATH_MAX];
 	char *namepath, *data, *s;
-	int fd;
 	unsigned int len;
-	struct domain *dom = con->d;
 
 	namepath = xs_get_domain_path(xs, dom->domid);
 	s = realloc(namepath, strlen(namepath) + 6);
 	if (s == NULL) {
 		free(namepath);
-		return -1;
+		return NULL;
 	}
 	namepath = s;
 	strcat(namepath, "/name");
 	data = xs_read(xs, XBT_NULL, namepath, &len);
 	free(namepath);
-	if (!data)
-		return -1;
-	if (!len) {
+	if (data && !len) {
 		free(data);
-		return -1;
+		return NULL;
 	}
+	return data;
+}
+
+static int create_console_log(struct console *con)
+{
+	char logfile[PATH_MAX];
+	char *data;
+	int fd;
+
+	data = read_domain_name(con->d);
+	if (!data)
+		return -1;
 
 	snprintf(logfile, PATH_MAX-1, "%s/guest-%s%s.log",
 		 log_dir, data, con->log_suffix);
@@ -482,6 +554,46 @@ static int create_console_log(struct console *con)
 	return fd;
 }
 
+static struct syslog_line *create_console_syslog(struct console *con)
+{
+	struct syslog_line *line;
+	char *name, *p;
+	size_t len, name_max;
+
+	name = read_domain_name(con->d);
+	if (!name)
+		return NULL;
+
+	line = calloc(1, sizeof(*line));
+	if (line == NULL) {
+		dolog(LOG_ERR, "Memory allocation failed");
+		free(name);
+		return NULL;
+	}
+
+	/* Keep the suffix and whole UTF-8 characters if the name is cut. */
+	name_max = sizeof(line->ident) - strlen("guest-") -
+		   strlen(con->log_suffix) - 1;
+	len = strlen(name);
+	if (len > name_max) {
+		len = name_max;
+		while (len && ((unsigned char)name[len] & 0xc0) == 0x80)
+			len--;
+	}
+	snprintf(line->ident, sizeof(line->ident), "guest-%.*s%s",
+		 (int)len, name, con->log_suffix);
+	free(name);
+
+	/* Replace ASCII that could break tag parsing; keep UTF-8 bytes. */
+	for (p = line->ident; *p; p++)
+		if (!((*p >= 'a' && *p <= 'z') || (*p >= 'A' && *p <= 'Z') ||
+		      (*p >= '0' && *p <= '9') || *p == '.' || *p == '_' ||
+		      *p == '-' || (unsigned char)*p >= 0x80))
+			*p = '_';
+
+	return line;
+}
+
 static void console_close_tty(struct console *con)
 {
 	if (con->master_fd != -1) {
@@ -780,6 +892,9 @@ static int console_create_ring(struct console *con)
 	if (log_guest && (con->log_fd == -1))
 		con->log_fd = create_console_log(con);
 
+	if (syslog_guest && !con->syslog)
+		con->syslog = create_console_syslog(con);
+
  out:
 	/* Mark the console connected. */
 	if (!err && con->interface)
@@ -827,6 +942,7 @@ static int console_init(struct console *con, struct domain *dom, void **data)
 	con->master_pollfd_idx = -1;
 	con->slave_fd = -1;
 	con->log_fd = -1;
+	con->syslog = NULL;
 	con->ring_ref = -1;
 	con->local_port = -1;
 	con->remote_port = -1;
@@ -916,6 +1032,12 @@ static void remove_domain(struct domain *dom)
 	}
 }
 
+static void console_flush_syslog(struct console *con)
+{
+	if (con->syslog)
+		syslog_line_flush(con->syslog);
+}
+
 static void console_cleanup(struct console *con)
 {
 	if (con->log_fd != -1) {
@@ -923,6 +1045,12 @@ static void console_cleanup(struct console *con)
 		con->log_fd = -1;
 	}
 
+	if (con->syslog) {
+		syslog_line_flush(con->syslog);
+		free(con->syslog);
+		con->syslog = NULL;
+	}
+
 	free(con->buffer.data);
 	con->buffer.data = NULL;
 
@@ -1175,22 +1303,29 @@ static void handle_hv_logs(xenevtchn_handle *xce_handle, bool force)
 
 	do
 	{
-		int logret;
-
 		size = sizeof(buffer);
 		if (xc_readconsolering(xc, bufptr, &size, 0, 1, &index) != 0 ||
 		    size == 0)
 			break;
 
-		if (log_time_hv)
-			logret = write_with_timestamp(log_hv_fd, buffer, size,
-						      &log_time_hv_needts);
-		else
-			logret = write_all(log_hv_fd, buffer, size);
+		if (syslog_hv)
+			syslog_line_write(&hv_syslog, buffer, size);
 
-		if (logret < 0)
-			dolog(LOG_ERR, "Failed to write hypervisor log: "
-				       "%d (%s)", errno, strerror(errno));
+		if (log_hv) {
+			int logret;
+
+			if (log_time_hv)
+				logret = write_with_timestamp(
+					log_hv_fd, buffer, size,
+					&log_time_hv_needts);
+			else
+				logret = write_all(log_hv_fd, buffer, size);
+
+			if (logret < 0)
+				dolog(LOG_ERR,
+				      "Failed to write hypervisor log: %d (%s)",
+				      errno, strerror(errno));
+		}
 	} while (size == sizeof(buffer));
 
 	if (port != -1)
@@ -1324,17 +1459,20 @@ void handle_io(void)
 	int xce_pollfd_idx = -1;
 	int xs_pollfd_idx = -1;
 	xenevtchn_handle *xce_handle = NULL;
+	bool read_hv = log_hv || syslog_hv;
 
-	if (log_hv) {
+	if (read_hv) {
 		xce_handle = xenevtchn_open(NULL, 0);
 		if (xce_handle == NULL) {
 			dolog(LOG_ERR, "Failed to open xce handle: %d (%s)",
 			      errno, strerror(errno));
 			goto out;
 		}
-		log_hv_fd = create_hv_log();
-		if (log_hv_fd == -1)
-			goto out;
+		if (log_hv) {
+			log_hv_fd = create_hv_log();
+			if (log_hv_fd == -1)
+				goto out;
+		}
 		log_hv_evtchn = xenevtchn_bind_virq(xce_handle, VIRQ_CON_RING);
 		if (log_hv_evtchn == -1) {
 			dolog(LOG_ERR, "Failed to bind to VIRQ_CON_RING: "
@@ -1371,7 +1509,7 @@ void handle_io(void)
 
 		xs_pollfd_idx = set_fds(xs_fileno(xs), POLLIN|POLLPRI);
 
-		if (log_hv)
+		if (read_hv)
 			xce_pollfd_idx = set_fds(xenevtchn_fd(xce_handle),
 						 POLLIN|POLLPRI);
 
@@ -1421,7 +1559,7 @@ void handle_io(void)
 			break;
 		}
 
-		if (log_hv && xce_pollfd_idx != -1) {
+		if (read_hv && xce_pollfd_idx != -1) {
 			if (fds[xce_pollfd_idx].revents & ~(POLLIN|POLLOUT|POLLPRI)) {
 				dolog(LOG_ERR,
 				      "Failure in poll xce_handle: %d (%s)",
@@ -1472,6 +1610,14 @@ void handle_io(void)
 		close(log_hv_fd);
 		log_hv_fd = -1;
 	}
+	if (syslog_hv)
+		syslog_line_flush(&hv_syslog);
+	if (syslog_guest) {
+		struct domain *d;
+
+		for (d = dom_head; d; d = d->next)
+			console_iter_void_arg1(d, console_flush_syslog);
+	}
 	if (xce_handle != NULL) {
 		xenevtchn_close(xce_handle);
 		xce_handle = NULL;
diff --git a/tools/console/daemon/main.c b/tools/console/daemon/main.c
index 798077ac2f..56b2bb79d8 100644
--- a/tools/console/daemon/main.c
+++ b/tools/console/daemon/main.c
@@ -35,11 +35,14 @@
 int log_reload = 0;
 int log_guest = 0;
 int log_hv = 0;
+int syslog_guest = 0;
+int syslog_hv = 0;
 int log_time_hv = 0;
 int log_time_guest = 0;
 char *log_dir = NULL;
 int discard_overflowed_data = 1;
 int replace_escape = 0;
+int syslog_option = LOG_CONS;
 
 static void handle_hup(int sig)
 {
@@ -48,8 +51,9 @@ static void handle_hup(int sig)
 
 static void usage(char *name)
 {
-	printf("Usage: %s [-h] [-V] [-v] [-i] [--log=none|guest|hv|all] [--log-dir=DIR] [--pid-file=PATH] [-t, --timestamp=none|guest|hv|all] [-o, --overflow-data=discard|keep] [--replace-escape]\n", name);
+	printf("Usage: %s [-h] [-V] [-v] [-i] [--log=none|guest|hv|all] [--log-dir=DIR] [--pid-file=PATH] [-t, --timestamp=none|guest|hv|all] [-o, --overflow-data=discard|keep] [--replace-escape] [--syslog=none|guest|hv|all]\n", name);
 	printf("  --replace-escape  - replace ESC character with dot when writing console log\n");
+	printf("  --syslog          - send console output to syslog (independent of --log)\n");
 }
 
 static void version(char *name)
@@ -106,11 +110,11 @@ int main(int argc, char **argv)
 		{ "timestamp", 1, 0, 't' },
 		{ "overflow-data", 1, 0, 'o'},
 		{ "replace-escape", 0, 0, 'e'},
+		{ "syslog", 1, 0, 'S'},
 		{ 0 },
 	};
 	bool is_interactive = false;
 	int ch;
-	int syslog_option = LOG_CONS;
 	int syslog_mask = LOG_MASK(LOG_WARNING)|LOG_MASK(LOG_ERR)|LOG_MASK(LOG_CRIT)|\
 		          LOG_MASK(LOG_ALERT)|LOG_MASK(LOG_EMERG);
 	int opt_ind = 0;
@@ -173,6 +177,24 @@ int main(int argc, char **argv)
 		case 'e':
 			replace_escape = 1;
 			break;
+		case 'S':
+			if (!strcmp(optarg, "all")) {
+				syslog_hv = 1;
+				syslog_guest = 1;
+			} else if (!strcmp(optarg, "hv")) {
+				syslog_hv = 1;
+			} else if (!strcmp(optarg, "guest")) {
+				syslog_guest = 1;
+			} else if (!strcmp(optarg, "none")) {
+				syslog_hv = 0;
+				syslog_guest = 0;
+			} else {
+				fprintf(stderr, "Invalid --syslog value '%s'\n",
+					optarg);
+				usage(argv[0]);
+				exit(EINVAL);
+			}
+			break;
 		case '?':
 			fprintf(stderr,
 				"Try `%s --help' for more information\n",
-- 
2.52.0


