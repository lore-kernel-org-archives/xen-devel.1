Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7553C606A32A
	for <xen-devel@archiver.kernel.org>; Wed,  2 Dec 2026 06:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nJXWNeMG
Received: from list by lists.xenproject.org with outflank-mailman.1509246.1701957 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdYi-0007Qp-MC; Wed, 02 Dec 2026 06:11:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1509246.1701957; Wed, 02 Dec 2026 06:11:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xYdYi-0007Qe-GZ; Wed, 02 Dec 2026 06:11:16 +0000
Received: by outflank-mailman (input) for mailman id 1509246;
 Wed, 02 Dec 2026 03:16:56 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <ericcurtin17@gmail.com>) id 1xYapz-000624-MO
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 03:16:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xYapy-0070xs-BF
 for xen-devel@lists.xenproject.org; Wed, 02 Dec 2026 04:16:54 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <ericcurtin17@gmail.com>)
 id 6b0f8d73-e002-0a2a0a5209dd-0a2a4505ec4c-28
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:16:54 +0100
Received: from [209.85.221.45] (helo=mail-wr1-f45.google.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <ericcurtin17@gmail.com>)
 id 6b0f8da6-4cb1-0a2a45050019-d155dd2dd94d-3
 for <xen-devel@lists.xenproject.org>; Wed, 02 Dec 2026 04:16:54 +0100
Received: by mail-wr1-f45.google.com with SMTP id
 ffacd0b85a97d-4a32576da88so7228767f8f.3
 for <xen-devel@lists.xenproject.org>; Tue, 01 Dec 2026 19:16:54 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.16.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 19:16:53 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181414; x=1796786214; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4aFxtN1PpPaThkfTv9Jq4w5XHb+qDVLS/k9Yn1QV04=;
        b=nJXWNeMGTYPnM/HCcsCKTyQ1DmxQevTDXbrOWQ1LztTionl2G54zt0ks/TpaAFMvE6
         runjIB8w6qy5YSXCKFmZpJsssvbCQqSwCY9HRezGU+tUbPSNc9/VW766AWVKH0u+BP07
         WKzEZ4/wOrFe1ak58+JwRGHr7uAPaCSc5tJgCQEEp9PYKcXuw1W96pZ4ZUix82uqK+aD
         y1Lw6UpYe1GIeUE5no9g+4XPKoBPpLQzVh7TnTxklbgkY/kPnuAk4wTEFYNXj+beusiW
         j241Z/9J09G4Iy/wj+LpGcwoiLK8ZP5sLTTJP+AHEF5kJbgtT/24ylUBtV6e/WT9h9TS
         Iciw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181414; x=1796786214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o4aFxtN1PpPaThkfTv9Jq4w5XHb+qDVLS/k9Yn1QV04=;
        b=Cq0wJhvUpRJnK9rHk1oX2iuSAoqh6qx8xjfBa1mYoGVxKN24sikWTg/Gyu7Fh0NQkf
         LcSjcqywc7cu3KP0b5Cku+AVO2A5Hf1OjZ0zJ21k4OuRkD81j56OTPyo6qOln2jv01/U
         txEzjv49/WH8DO/Ot1T4ZOHha6OQ5EpcqFPnRcLVRnjX9y5b9xoFUi1TbCZDPWizUP6z
         2ePXWYpY7m43K2Un/VfounT09s2t/A1URzq40Hru4GHoV1gIrzCgW2jKvBt/LVjOpsOc
         hgrJidlkfj0xZ1MNBuMZAPK0FqSshGqbYFLeLl1K3tH0ReKVDZ6MQ1UhNyNYE1BCFtkd
         57Rw==
X-Forwarded-Encrypted: i=1; AL+hErHUk97yjJC+9ovOJdlO99gy8iG0yGxeYepAtUrZLxZms2FwYR8+nfZlbHiPiKVU3XlRfAMT0qr52PQ=@lists.xenproject.org
X-Gm-Message-State: APuU4Z/TEoU58urbXCH6RFtnuFQRVk4t/bFoK8LS9u0HQg6CcUUcPdeA
	6I7zcFHT6X1hBX/xIuUF3+k59fJSMi4uIfsQLKf4cXGmlpVJcZUOuDc1
X-Gm-Gg: AZFdTZf7FiJ/Vwx/vjh/FtM5Uvhj+UuOogsRAn7ft3n8ZEh+y5rez7xMmpuyyUPqxec
	VSX2NIMHYoKlNB5uVUXy4Afq1Fye0FcgjO5eF1kX87Xz6jPWr+k9RZnIwGPipb0ZZjMub3q/DKl
	RIKNSMYRM/m2EgI1qdI4XwnbZVAYc2JDkzPJWKMjg4hHz4ss21L7duKZIqtp3zvBP2IcEOFROLu
	AM/G95tZwXDFXLZM1OKfeEsUUSaZMGyYFYHLXvsw+Uqz1oQEJz81R8Y2Vap3lo46i/yAkoBys14
	/psynn0DHGa08dhCVbtOngS7C/5Zvvr028wsMUkCol6w9gg2UmrnziarYNaZfjtvmNmPiKstaM/
	RcUQDxrV8nN3xaEzdSCU4wN+gyzK+3VEYtMGfkrSu8o+8bsZcZBAHYiJsoQprVdl1+XZH/7KdeB
	jL01eomi5bu5hZQGsM+gy2wk8o7S93cG16a4qS4CJpY9IjG3iR6eQVFx3BxY9soz4xbniNsO2QL
	fjD5hMm74wP3I4Tt7LeS8hq8/kbnMb0JG0MFfWsQKxm4tShSr2blxpR3ETwTd4SG/rqL9qsyB08
	Lh6cSvtSiLbEpLIH6ZoT39SqesOpK/L90xMBGw==
X-Received: by 2002:a05:6000:616:b0:4a6:e1ed:771 with SMTP id ffacd0b85a97d-4abb5db73c9mr86703863f8f.34.1796181413539;
        Tue, 01 Dec 2026 19:16:53 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	"Juergen E. Fischer" <fischer@norbit.de>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Varun Prakash <varun@chelsio.com>,
	Oliver Neukum <oliver@neukum.org>,
	Ali Akcaagac <aliakc@web.de>,
	Jamie Lenehan <lenehan@twibble.org>,
	Finn Thain <fthain@linux-m68k.org>,
	Michael Schmitz <schmitzmic@gmail.com>,
	Lee Duncan <lduncan@suse.com>,
	Chris Leech <cleech@redhat.com>,
	Mike Christie <michael.christie@oracle.com>,
	GOTO Masanori <gotom@debian.or.jp>,
	YOKOTA Hiroshi <yokota@netlab.is.tsukuba.ac.jp>,
	Matthew Wilcox <willy@infradead.org>,
	Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	linux-scsi@vger.kernel.org,
	open-iscsi@googlegroups.com,
	xen-devel@lists.xenproject.org
Subject: [RFC PATCH v2 01/13] scsi: core: Add dma_boundary_page for page-size DMA boundaries
Date: Wed,  2 Dec 2026 03:16:22 +0000
Message-ID: <20261202031647.1690622-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-c201ff/1796181414-F4CA02A1-B89F1C3A/0/0
X-purgate-type: clean
X-purgate-size: 14342
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so scsi_host_template instances, which are static const,
cannot set .dma_boundary = PAGE_SIZE - 1.

Add a dma_boundary_page flag to struct scsi_host_template. When set,
scsi_host_alloc() uses PAGE_SIZE - 1 as the DMA boundary, taking
precedence over .dma_boundary. Convert the drivers that used PAGE_SIZE -
1 (aha152x, cxgb3i, cxgb4i, dc395x, dmx3191d, fdomain, g_NCR5380,
iscsi_tcp, mvumi, nsp32, nsp_cs, qlogic_stub, qlogicfas, stex and uas)
to use the flag.

Fix the remaining compile-time uses. In ncr53c8xx and sym53c8xx_2, test
PAGE_SIZE_MIN in #if and size the m_pool h[] array from PAGE_SHIFT_MAX.
In sym_hipd.h add SYM_MEM_CLUSTER_SHIFT_MIN/MAX and
SYM_MEM_CLUSTER_SIZE_MIN, and clamp SYM_CONF_MAX_QUEUE against the
smallest cluster size. In xen-scsifront, size the shadow arrays and the
gref array from PAGE_SIZE_MAX and PAGE_SIZE_MIN, and set can_queue in
scsifront_probe() instead of the static template.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/scsi/aha152x.c              |  2 +-
 drivers/scsi/cxgbi/cxgb3i/cxgb3i.c  |  2 +-
 drivers/scsi/cxgbi/cxgb4i/cxgb4i.c  |  2 +-
 drivers/scsi/dc395x.c               |  2 +-
 drivers/scsi/dmx3191d.c             |  2 +-
 drivers/scsi/fdomain.c              |  2 +-
 drivers/scsi/g_NCR5380.c            |  2 +-
 drivers/scsi/hosts.c                |  4 +++-
 drivers/scsi/iscsi_tcp.c            |  2 +-
 drivers/scsi/mvumi.c                |  2 +-
 drivers/scsi/ncr53c8xx.c            |  4 ++--
 drivers/scsi/nsp32.c                |  2 +-
 drivers/scsi/pcmcia/nsp_cs.c        |  2 +-
 drivers/scsi/pcmcia/qlogic_stub.c   |  2 +-
 drivers/scsi/qlogicfas.c            |  2 +-
 drivers/scsi/stex.c                 |  2 +-
 drivers/scsi/sym53c8xx_2/sym_hipd.h |  9 ++++++---
 drivers/scsi/xen-scsifront.c        | 12 ++++++++----
 include/scsi/scsi_host.h            |  7 +++++++
 19 files changed, 40 insertions(+), 24 deletions(-)

diff --git a/drivers/scsi/aha152x.c b/drivers/scsi/aha152x.c
index d751dc8093cc..fe5b334ec456 100644
--- a/drivers/scsi/aha152x.c
+++ b/drivers/scsi/aha152x.c
@@ -2954,7 +2954,7 @@ static const struct scsi_host_template aha152x_driver_template = {
 	.can_queue			= 1,
 	.this_id			= 7,
 	.sg_tablesize			= SG_ALL,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 	.cmd_size			= sizeof(struct aha152x_cmd_priv),
 };
 
diff --git a/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c b/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
index 69de9657f7cb..d6eccebf4578 100644
--- a/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
+++ b/drivers/scsi/cxgbi/cxgb3i/cxgb3i.c
@@ -95,7 +95,7 @@ static const struct scsi_host_template cxgb3i_host_template = {
 	.eh_device_reset_handler = iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
 	.target_alloc	= iscsi_target_alloc,
-	.dma_boundary	= PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id	= -1,
 	.track_queue_depth = 1,
 	.cmd_size	= sizeof(struct iscsi_cmd),
diff --git a/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c b/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
index 42676627c3af..8545cce3cb8f 100644
--- a/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
+++ b/drivers/scsi/cxgbi/cxgb4i/cxgb4i.c
@@ -113,7 +113,7 @@ static struct scsi_host_template cxgb4i_host_template = {
 	.eh_device_reset_handler = iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
 	.target_alloc	= iscsi_target_alloc,
-	.dma_boundary	= PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id	= -1,
 	.track_queue_depth = 1,
 	.cmd_size	= sizeof(struct iscsi_cmd),
diff --git a/drivers/scsi/dc395x.c b/drivers/scsi/dc395x.c
index 5a4f2713dcfa..8738122907cf 100644
--- a/drivers/scsi/dc395x.c
+++ b/drivers/scsi/dc395x.c
@@ -3942,7 +3942,7 @@ static const struct scsi_host_template dc395x_driver_template = {
 	.cmd_per_lun            = DC395x_MAX_CMD_PER_LUN,
 	.eh_abort_handler       = dc395x_eh_abort,
 	.eh_bus_reset_handler   = dc395x_eh_bus_reset,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 
diff --git a/drivers/scsi/dmx3191d.c b/drivers/scsi/dmx3191d.c
index d6d091b2f3c7..c6ef207ec816 100644
--- a/drivers/scsi/dmx3191d.c
+++ b/drivers/scsi/dmx3191d.c
@@ -51,7 +51,7 @@ static const struct scsi_host_template dmx3191d_driver_template = {
 	.this_id		= 7,
 	.sg_tablesize		= SG_ALL,
 	.cmd_per_lun		= 2,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct NCR5380_cmd),
 };
 
diff --git a/drivers/scsi/fdomain.c b/drivers/scsi/fdomain.c
index b5766f752cdd..06cc2384e225 100644
--- a/drivers/scsi/fdomain.c
+++ b/drivers/scsi/fdomain.c
@@ -508,7 +508,7 @@ static const struct scsi_host_template fdomain_template = {
 	.can_queue		= 1,
 	.this_id		= 7,
 	.sg_tablesize		= 64,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct scsi_pointer),
 };
 
diff --git a/drivers/scsi/g_NCR5380.c b/drivers/scsi/g_NCR5380.c
index 41731a7304dd..95ad0b0fbfa7 100644
--- a/drivers/scsi/g_NCR5380.c
+++ b/drivers/scsi/g_NCR5380.c
@@ -702,7 +702,7 @@ static const struct scsi_host_template driver_template = {
 	.this_id		= 7,
 	.sg_tablesize		= SG_ALL,
 	.cmd_per_lun		= 2,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.cmd_size		= sizeof(struct NCR5380_cmd),
 	.max_sectors		= 128,
 };
diff --git a/drivers/scsi/hosts.c b/drivers/scsi/hosts.c
index e8361ba65564..108940d2e230 100644
--- a/drivers/scsi/hosts.c
+++ b/drivers/scsi/hosts.c
@@ -511,7 +511,9 @@ struct Scsi_Host *scsi_host_alloc(const struct scsi_host_template *sht, int priv
 	/*
 	 * assume a 4GB boundary, if not set
 	 */
-	if (sht->dma_boundary)
+	if (sht->dma_boundary_page)
+		shost->dma_boundary = PAGE_SIZE - 1;
+	else if (sht->dma_boundary)
 		shost->dma_boundary = sht->dma_boundary;
 	else
 		shost->dma_boundary = 0xffffffff;
diff --git a/drivers/scsi/iscsi_tcp.c b/drivers/scsi/iscsi_tcp.c
index 9260b1c9b0e0..31dcef428df8 100644
--- a/drivers/scsi/iscsi_tcp.c
+++ b/drivers/scsi/iscsi_tcp.c
@@ -1038,7 +1038,7 @@ static const struct scsi_host_template iscsi_sw_tcp_sht = {
 	.eh_abort_handler       = iscsi_eh_abort,
 	.eh_device_reset_handler= iscsi_eh_device_reset,
 	.eh_target_reset_handler = iscsi_eh_recover_target,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 	.sdev_configure		= iscsi_sw_tcp_sdev_configure,
 	.proc_name		= "iscsi_tcp",
 	.this_id		= -1,
diff --git a/drivers/scsi/mvumi.c b/drivers/scsi/mvumi.c
index 91c2db697c69..f984ec25b5d5 100644
--- a/drivers/scsi/mvumi.c
+++ b/drivers/scsi/mvumi.c
@@ -2177,7 +2177,7 @@ static const struct scsi_host_template mvumi_template = {
 	.eh_timed_out = mvumi_timed_out,
 	.eh_host_reset_handler = mvumi_host_reset,
 	.bios_param = mvumi_bios_param,
-	.dma_boundary = PAGE_SIZE - 1,
+	.dma_boundary_page = 1,
 	.this_id = -1,
 	.cmd_size = sizeof(struct mvumi_cmd_priv),
 };
diff --git a/drivers/scsi/ncr53c8xx.c b/drivers/scsi/ncr53c8xx.c
index 5369ca3fe4fd..dc010e65fe73 100644
--- a/drivers/scsi/ncr53c8xx.c
+++ b/drivers/scsi/ncr53c8xx.c
@@ -184,7 +184,7 @@ static inline struct list_head *ncr_list_pop(struct list_head *head)
 */
 
 #define MEMO_SHIFT	4	/* 16 bytes minimum memory chunk */
-#if PAGE_SIZE >= 8192
+#if PAGE_SIZE_MIN >= 8192
 #define MEMO_PAGE_ORDER	0	/* 1 PAGE  maximum */
 #else
 #define MEMO_PAGE_ORDER	1	/* 2 PAGES maximum */
@@ -221,7 +221,7 @@ typedef struct m_pool {		/* Memory pool of a given kind */
 	int nump;
 	m_vtob_s *(vtob[VTOB_HASH_SIZE]);
 	struct m_pool *next;
-	struct m_link h[PAGE_SHIFT-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
+	struct m_link h[PAGE_SHIFT_MAX-MEMO_SHIFT+MEMO_PAGE_ORDER+1];
 } m_pool_s;
 
 static void *___m_alloc(m_pool_s *mp, int size)
diff --git a/drivers/scsi/nsp32.c b/drivers/scsi/nsp32.c
index 98550c73d8a0..b73dc38a0d03 100644
--- a/drivers/scsi/nsp32.c
+++ b/drivers/scsi/nsp32.c
@@ -270,7 +270,7 @@ static const struct scsi_host_template nsp32_template = {
 	.sg_tablesize			= NSP32_SG_SIZE,
 	.max_sectors			= 128,
 	.this_id			= NSP32_HOST_SCSIID,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 	.eh_abort_handler		= nsp32_eh_abort,
 	.eh_host_reset_handler		= nsp32_eh_host_reset,
 /*	.highmem_io			= 1, */
diff --git a/drivers/scsi/pcmcia/nsp_cs.c b/drivers/scsi/pcmcia/nsp_cs.c
index ae70fda96ae9..ecd40c9f82f6 100644
--- a/drivers/scsi/pcmcia/nsp_cs.c
+++ b/drivers/scsi/pcmcia/nsp_cs.c
@@ -87,7 +87,7 @@ static struct scsi_host_template nsp_driver_template = {
 	.can_queue		 = 1,
 	.this_id		 = NSP_INITIATOR_ID,
 	.sg_tablesize		 = SG_ALL,
-	.dma_boundary		 = PAGE_SIZE - 1,
+	.dma_boundary_page	 = 1,
 	.cmd_size		 = sizeof(struct scsi_pointer),
 };
 
diff --git a/drivers/scsi/pcmcia/qlogic_stub.c b/drivers/scsi/pcmcia/qlogic_stub.c
index 5d8a434d3f66..d3f543703b9b 100644
--- a/drivers/scsi/pcmcia/qlogic_stub.c
+++ b/drivers/scsi/pcmcia/qlogic_stub.c
@@ -75,7 +75,7 @@ static struct scsi_host_template qlogicfas_driver_template = {
 	.can_queue		= 1,
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 /*====================================================================*/
diff --git a/drivers/scsi/qlogicfas.c b/drivers/scsi/qlogicfas.c
index 8f05e3707d69..929e25ea928e 100644
--- a/drivers/scsi/qlogicfas.c
+++ b/drivers/scsi/qlogicfas.c
@@ -197,7 +197,7 @@ static struct scsi_host_template qlogicfas_driver_template = {
 	.can_queue		= 1,
 	.this_id		= -1,
 	.sg_tablesize		= SG_ALL,
-	.dma_boundary		= PAGE_SIZE - 1,
+	.dma_boundary_page	= 1,
 };
 
 static __init int qlogicfas_init(void)
diff --git a/drivers/scsi/stex.c b/drivers/scsi/stex.c
index d4899816f7dc..988f2c3dee96 100644
--- a/drivers/scsi/stex.c
+++ b/drivers/scsi/stex.c
@@ -1484,7 +1484,7 @@ static const struct scsi_host_template driver_template = {
 	.eh_abort_handler		= stex_abort,
 	.eh_host_reset_handler		= stex_reset,
 	.this_id			= -1,
-	.dma_boundary			= PAGE_SIZE - 1,
+	.dma_boundary_page		= 1,
 };
 
 static const struct pci_device_id stex_pci_tbl[] = {
diff --git a/drivers/scsi/sym53c8xx_2/sym_hipd.h b/drivers/scsi/sym53c8xx_2/sym_hipd.h
index aa365e8ba66f..4f17d91215cb 100644
--- a/drivers/scsi/sym53c8xx_2/sym_hipd.h
+++ b/drivers/scsi/sym53c8xx_2/sym_hipd.h
@@ -142,6 +142,8 @@
 
 #define SYM_MEM_PAGE_ORDER 0	/* 1 PAGE  maximum */
 #define SYM_MEM_CLUSTER_SHIFT	(PAGE_SHIFT+SYM_MEM_PAGE_ORDER)
+#define SYM_MEM_CLUSTER_SHIFT_MIN	(PAGE_SHIFT_MIN+SYM_MEM_PAGE_ORDER)
+#define SYM_MEM_CLUSTER_SHIFT_MAX	(PAGE_SHIFT_MAX+SYM_MEM_PAGE_ORDER)
 #define SYM_MEM_FREE_UNUSED	/* Free unused pages immediately */
 /*
  *  Shortest memory chunk is (1<<SYM_MEM_SHIFT), currently 16.
@@ -165,9 +167,10 @@
 #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
 #endif
 
-#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE/8
+#define SYM_MEM_CLUSTER_SIZE_MIN	(1UL << SYM_MEM_CLUSTER_SHIFT_MIN)
+#if	SYM_CONF_MAX_QUEUE > SYM_MEM_CLUSTER_SIZE_MIN/8
 #undef	SYM_CONF_MAX_QUEUE
-#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE/8)
+#define	SYM_CONF_MAX_QUEUE (SYM_MEM_CLUSTER_SIZE_MIN/8)
 #undef	SYM_CONF_MAX_START
 #define	SYM_CONF_MAX_START (SYM_CONF_MAX_QUEUE-2)
 #endif
@@ -1158,7 +1161,7 @@ typedef struct sym_m_pool {
 	int nump;
 	m_vtob_p vtob[VTOB_HASH_SIZE];
 	struct sym_m_pool *next;
-	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT - SYM_MEM_SHIFT + 1];
+	struct sym_m_link h[SYM_MEM_CLUSTER_SHIFT_MAX - SYM_MEM_SHIFT + 1];
 } *m_pool_p;
 
 /*
diff --git a/drivers/scsi/xen-scsifront.c b/drivers/scsi/xen-scsifront.c
index b37657953245..d00306670734 100644
--- a/drivers/scsi/xen-scsifront.c
+++ b/drivers/scsi/xen-scsifront.c
@@ -68,10 +68,14 @@
 #define VSCSIIF_MAX_LUN             255
 
 #define VSCSIIF_RING_SIZE	__CONST_RING_SIZE(vscsiif, PAGE_SIZE)
+#define VSCSIIF_RING_SIZE_MAX	__CONST_RING_SIZE(vscsiif, PAGE_SIZE_MAX)
 #define VSCSIIF_MAX_REQS	VSCSIIF_RING_SIZE
+#define VSCSIIF_MAX_REQS_MAX	VSCSIIF_RING_SIZE_MAX
 
 #define vscsiif_grants_sg(_sg)	(PFN_UP((_sg) *		\
 				sizeof(struct scsiif_request_segment)))
+#define vscsiif_grants_sg_max(_sg)				\
+	DIV_ROUND_UP((_sg) * sizeof(struct scsiif_request_segment), PAGE_SIZE_MIN)
 
 struct vscsifrnt_shadow {
 	/* command between backend and frontend */
@@ -96,7 +100,7 @@ struct vscsifrnt_shadow {
 
 	/* Requested struct scsi_cmnd is stored from kernel. */
 	struct scsi_cmnd *sc;
-	int gref[vscsiif_grants_sg(SG_ALL) + SG_ALL];
+	int gref[vscsiif_grants_sg_max(SG_ALL) + SG_ALL];
 };
 
 struct vscsifrnt_info {
@@ -117,8 +121,8 @@ struct vscsifrnt_info {
 	struct vscsiif_response	ring_rsp;
 
 	spinlock_t shadow_lock;
-	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS);
-	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS];
+	DECLARE_BITMAP(shadow_free_bitmap, VSCSIIF_MAX_REQS_MAX);
+	struct vscsifrnt_shadow *shadow[VSCSIIF_MAX_REQS_MAX];
 
 	/* Following items are protected by the host lock. */
 	wait_queue_head_t wq_sync;
@@ -781,7 +785,6 @@ static const struct scsi_host_template scsifront_sht = {
 	.sdev_configure		= scsifront_sdev_configure,
 	.sdev_destroy		= scsifront_sdev_destroy,
 	.cmd_per_lun		= VSCSIIF_DEFAULT_CMD_PER_LUN,
-	.can_queue		= VSCSIIF_MAX_REQS,
 	.this_id		= -1,
 	.cmd_size		= sizeof(struct vscsifrnt_shadow),
 	.sg_tablesize		= VSCSIIF_SG_TABLESIZE,
@@ -924,6 +927,7 @@ static int scsifront_probe(struct xenbus_device *dev,
 
 	snprintf(name, TASK_COMM_LEN, "vscsiif.%d", host->host_no);
 
+	host->can_queue   = VSCSIIF_MAX_REQS;
 	host->max_id      = VSCSIIF_MAX_TARGET;
 	host->max_channel = 0;
 	host->max_lun     = VSCSIIF_MAX_LUN;
diff --git a/include/scsi/scsi_host.h b/include/scsi/scsi_host.h
index daaf1247673f..d293e41a4f9c 100644
--- a/include/scsi/scsi_host.h
+++ b/include/scsi/scsi_host.h
@@ -431,6 +431,13 @@ struct scsi_host_template {
 	 */
 	unsigned long dma_boundary;
 
+	/*
+	 * Set to use PAGE_SIZE - 1 as the DMA boundary. Unlike a fixed
+	 * @dma_boundary this tracks the run-time page size. Takes
+	 * precedence over @dma_boundary.
+	 */
+	unsigned dma_boundary_page:1;
+
 	unsigned long virt_boundary_mask;
 
 	/*

