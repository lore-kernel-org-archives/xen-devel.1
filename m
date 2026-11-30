Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3001606A68C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 14:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=RR4bNGq3
Received: from list by lists.xenproject.org with outflank-mailman.1507736.1700769 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2UT-0008Hl-Kc; Mon, 30 Nov 2026 14:36:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507736.1700769; Mon, 30 Nov 2026 14:36:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xY2UT-0008H3-EM; Mon, 30 Nov 2026 14:36:25 +0000
Received: by outflank-mailman (input) for mailman id 1507736;
 Mon, 30 Nov 2026 14:36:23 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <BATV+51eb82882c79c9fb32be+8499+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 1xY2UQ-00088h-Ud
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 14:36:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xY2UQ-00Aw0H-5G; Mon, 30 Nov 2026 15:36:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <BATV+51eb82882c79c9fb32be+8499+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 6b0d89d0-bab6-0a2a0a5309dd-0a2a4509e146-42
 for <multiple-recipients>; Mon, 30 Nov 2026 15:36:21 +0100
Received: from [90.155.50.34] (helo=casper.infradead.org)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <BATV+51eb82882c79c9fb32be+8499+infradead.org+dwmw2@casper.srs.infradead.org>)
 id 6b0d89e5-be1a-0a2a45090019-5a9b322285da-3
 for <multiple-recipients>; Mon, 30 Nov 2026 15:36:21 +0100
Received: from [2001:8b0:10b:1::425] (helo=i7.infradead.org)
 by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xY2UO-0000000EoKq-26xN; Mon, 30 Nov 2026 14:36:20 +0000
Received: from dwoodhou by i7.infradead.org with local (Exim 4.99.5 #2 (Red
 Hat Linux)) id 1xY2UO-00000000v5x-1PDS;
 Mon, 30 Nov 2026 14:36:20 +0000
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=casper.20170209 header.d=infradead.org header.i="@infradead.org" header.h="Sender:Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Sender:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Q7t5NUDxoU1GoNQ21iBiSpHgJ0v6MWFBIepEKLODh2k=; b=RR4bNGq3KevMpXh+t3Wa4UrefC
	C/2olhNyR3LgFm5GPwBwziMXds3t7+XgJSuQs8d/tOObZpgcJuf6tPYA/juC7pEsZx3aBGyLv9f1S
	lME7toAt9Ks52LujNFGbTb4J9htQPKSUhmsW0BHKBXwIQnEAa9SBfGJhGWgdRbiJ2yLiE+TJ7igHp
	cJld9+GWEbh+oA+cx0J9GJOb24tW28Eh4UGQO6azOPAk6HNi2O7iEXzh3/IEvXOPq5byRrt0Kg87W
	pA0LUi0/Trn7jnPTcCfiqASmqDRAkxDMCEmYdeSqF8fquvQsaKdkvMQv5LG90FY5nKDmNX1lfT4Vj
	u4wFeW7A==;
From: David Woodhouse <dwmw2@infradead.org>
To: qemu-devel@nongnu.org
Cc: xen-devel@lists.xenproject.org,
	kvm@vger.kernel.org,
	Paolo Bonzini <pbonzini@redhat.com>,
	Peter Maydell <peter.maydell@linaro.org>,
	Paul Durrant <paul@xen.org>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony@xenproject.org>,
	"Edgar E . Iglesias" <edgar.iglesias@gmail.com>,
	"Michael S . Tsirkin" <mst@redhat.com>,
	Richard Henderson <richard.henderson@linaro.org>,
	Marcelo Tosatti <mtosatti@redhat.com>,
	=?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	=?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
	Hui Peng <benquike@gmail.com>,
	Mark Syms <mark.syms@citrix.com>,
	Feifan Qian <bea1e@proton.me>,
	David Woodhouse <dwmw@amazon.co.uk>
Subject: [PULL 12/21] hw/i386/kvm/xen_xenstore: Apply offset before truncation in xs_append_strings()
Date: Mon, 30 Nov 2026 14:36:10 +0000
Message-ID: <20261130143619.219423-13-dwmw2@infradead.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130143619.219423-1-dwmw2@infradead.org>
References: <20261130143619.219423-1-dwmw2@infradead.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Sender: David Woodhouse <dwmw2@infradead.org>
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html
X-purgate-ID: tlsNG-bad1c0/1796049381-BEEDE034-7F249726/0/0
X-purgate-type: clean
X-purgate-size: 2095
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: David Woodhouse <dwmw@amazon.co.uk>

Truncating a string to the remaining payload space before applying the
requested starting offset corrupts the offset accounting, so
XS_DIRECTORY_PART returned wrong data for non-zero offsets. Skip to the
offset first, then check what fits.

Fixes: 0254c4d19df3 ("hw/xen: Add xenstore wire implementation and implementation stubs")
Reported-by: Hui Peng <benquike@gmail.com>
Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/4525
Reviewed-by: Paul Durrant <paul@xen.org>
Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
---
 hw/i386/kvm/xen_xenstore.c | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/hw/i386/kvm/xen_xenstore.c b/hw/i386/kvm/xen_xenstore.c
index ff0dfb1bff..7aa5d97e01 100644
--- a/hw/i386/kvm/xen_xenstore.c
+++ b/hw/i386/kvm/xen_xenstore.c
@@ -614,6 +614,21 @@ static void xs_append_strings(XenXenstoreState *s, struct xsd_sockmsg *rsp,
         size_t len = strlen(l->data) + 1; /* Including the NUL termination */
         char *str = l->data;
 
+        /*
+         * Skip to the requested offset before checking what fits, so that
+         * truncation does not corrupt the offset accounting.
+         */
+        if (start) {
+            if (start >= len) {
+                start -= len;
+                continue;
+            }
+
+            str += start;
+            len -= start;
+            start = 0;
+        }
+
         if (rsp->len + len > XENSTORE_PAYLOAD_MAX) {
             if (truncate) {
                 len = XENSTORE_PAYLOAD_MAX - rsp->len;
@@ -626,17 +641,6 @@ static void xs_append_strings(XenXenstoreState *s, struct xsd_sockmsg *rsp,
             }
         }
 
-        if (start) {
-            if (start >= len) {
-                start -= len;
-                continue;
-            }
-
-            str += start;
-            len -= start;
-            start = 0;
-        }
-
         memcpy(&rsp_data[rsp->len], str, len);
         rsp->len += len;
     }
-- 
2.55.0


