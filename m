Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84675606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:11:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=OjV4p9/3
Received: from list by lists.xenproject.org with outflank-mailman.1534737.1716000 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrbM-00034D-0h; Wed, 16 Dec 2026 16:11:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534737.1716000; Wed, 16 Dec 2026 16:11:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrbL-000346-UG; Wed, 16 Dec 2026 16:11:35 +0000
Received: by outflank-mailman (input) for mailman id 1534737;
 Wed, 16 Dec 2026 16:11:35 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xdrbL-00032v-3K
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:11:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrbJ-00AogS-OZ
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:11:33 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b82a-8faa-0a2a0a5109dd-0a2a450185ee-48
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:11:33 +0100
Received: from [213.182.54.15] (helo=mailo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b528-5bcc-0a2a45010019-d5b6360fdb70-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:58:32 +0100
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 16 Dec 2026 16:58:28 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mailo header.d=bernhard.kaindl.dev header.i="@bernhard.kaindl.dev" header.h="X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:X-Mailer"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bernhard.kaindl.dev;
	s=mailo; t=1797436708;
	bh=d66Rcx6ipCMe4sORuM5LLUAr3Ne4V992gfsGehiAuIs=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=OjV4p9/3WDDdjg3NIiW5iIf5cRXfKRb3KVOrJeUFnOVOrZ718LXwLgMhVhbtN68wv
	 5cxpE6ZLhQ4qkvkcwhMMSVDO4qxB66onPz2nU3ZXIkBuc2haNOlx3EUG9SsNUKUpvc
	 EIq3J4beQte39/oVGg59tb7x3g8swrjzDXO/zAxI=
X-EA-Auth: 24WP+AitlbSa3p31RMio2iGMLQ3ElBa8Z/1qz0b282i78fOV9eUU6wsvLOe8RnuWrgv6PeBAXxgXMastnCS4fBVxDiIsJgmj1m/fvE1x+gqP2rrcmA2GwA==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Wed, 16 Dec 2026 16:58:09 +0100
Subject: [PATCH 6/8] docs: Move the unsorted documents to the hypervisor
 guide
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-claims-docs-v8-v1-6-1bd2471c83f7@bernhard.kaindl.dev>
References: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
In-Reply-To: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
To: xen-devel@lists.xenproject.org
Cc: Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>, 
 Bernhard Kaindl <bernhard.kaindl@citrix.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436697; l=3206;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=WhISFg9Secy37qusXqrAKGdUUv7967EZp7Os5VigbVM=;
 b=d2nO6YdY5wh8IlYgRKGFAOeeDZ9dsVu3jwW+ki5PKfAwKD+J2zBtHCFEjUTasI+gYv0botArg
 yHxyk9MEh4PBT7EJiiVy2EwdY94kBWpvehtBUgctbwZXPSCHApgQQuc
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-d62444/1797436712-BD0ED5FD-7034B830/0/0
X-purgate-type: clean
X-purgate-size: 3266
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Kaindl <bernhard.kaindl@citrix.com>

The docs have a few misc documents that aren't sorted yet.
Group these documents into the sections they belong to.

Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review
Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
 docs/{misc => designs}/cache-coloring.rst |  4 ++--
 docs/designs/index.rst                    |  1 +
 docs/hypervisor-guide/index.rst           |  6 +++++-
 docs/index.rst                            | 16 ----------------
 docs/{ => misc/xen-makefiles}/faq.rst     |  0
 docs/misc/xen-makefiles/makefiles.rst     |  2 ++
 6 files changed, 10 insertions(+), 19 deletions(-)

diff --git a/docs/misc/cache-coloring.rst b/docs/designs/cache-coloring.rst
similarity index 99%
rename from docs/misc/cache-coloring.rst
rename to docs/designs/cache-coloring.rst
index e156062aa2..0c078e2946 100644
--- a/docs/misc/cache-coloring.rst
+++ b/docs/designs/cache-coloring.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: CC-BY-4.0
 
-Xen cache coloring user guide
-=============================
+Cache Coloring
+==============
 
 The cache coloring support in Xen allows to reserve Last Level Cache (LLC)
 partitions for Dom0, DomUs and Xen itself. Currently only ARM64 is supported.
diff --git a/docs/designs/index.rst b/docs/designs/index.rst
index 58dceb359c..6813983619 100644
--- a/docs/designs/index.rst
+++ b/docs/designs/index.rst
@@ -17,3 +17,4 @@ and for those interested in the internal workings of Xen.
    non-cooperative-migration
    qemu-deprivilege
    xenstore-migration
+   cache-coloring
diff --git a/docs/hypervisor-guide/index.rst b/docs/hypervisor-guide/index.rst
index 9c80333055..e6644e5951 100644
--- a/docs/hypervisor-guide/index.rst
+++ b/docs/hypervisor-guide/index.rst
@@ -14,7 +14,11 @@ in understanding the inner workings of the Xen hypervisor.
    :maxdepth: 2
 
    ../designs/index
+   ../misc/xen-makefiles/makefiles
+   ../misc/ci
    code-coverage
 
    x86/index
-   arm/index
\ No newline at end of file
+   arm/index
+   ../misra/index
+   ../fusa/index
diff --git a/docs/index.rst b/docs/index.rst
index 32c4dcdcae..bf8fafaced 100644
--- a/docs/index.rst
+++ b/docs/index.rst
@@ -51,21 +51,6 @@ kind of development environment.
    :maxdepth: 2
 
    hypervisor-guide/index
-   misc/ci
-
-
-Unsorted documents
-------------------
-
-Documents in need of some rearranging.
-
-.. toctree::
-   :maxdepth: 2
-
-   misc/xen-makefiles/makefiles
-   misra/index
-   fusa/index
-   misc/cache-coloring
 
 
 Miscellanea
@@ -73,5 +58,4 @@ Miscellanea
 
 .. toctree::
 
-   faq
    glossary
diff --git a/docs/faq.rst b/docs/misc/xen-makefiles/faq.rst
similarity index 100%
rename from docs/faq.rst
rename to docs/misc/xen-makefiles/faq.rst
diff --git a/docs/misc/xen-makefiles/makefiles.rst b/docs/misc/xen-makefiles/makefiles.rst
index bc2f932fbc..f5f1444b09 100644
--- a/docs/misc/xen-makefiles/makefiles.rst
+++ b/docs/misc/xen-makefiles/makefiles.rst
@@ -183,3 +183,5 @@ Custom commands
 		MKFLASK include/flask.h
 
 	will be displayed with "make V=0". (V=0 is the default)
+
+.. include:: faq.rst

-- 
2.43.0




