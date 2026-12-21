Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A8F606A643
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=wJUR7pyS
Received: from list by lists.xenproject.org with outflank-mailman.1544378.1719684 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhit-00010V-72; Mon, 21 Dec 2026 18:02:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544378.1719684; Mon, 21 Dec 2026 18:02:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhit-0000zY-1A; Mon, 21 Dec 2026 18:02:59 +0000
Received: by outflank-mailman (input) for mailman id 1544378;
 Mon, 21 Dec 2026 18:02:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfhir-0000Vx-KS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:02:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfhir-002amL-18
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:02:57 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969c7-2eae-0a2a0a5409dd-0a2a4504b8b8-4
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:57 +0100
Received: from [213.182.54.12] (helo=mailo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969d0-b57f-0a2a45040019-d5b6360cae4c-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:56 +0100
Received: by be1-7.in.mailobj.net [192.168.91.17] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:02:56 +0100 (CET)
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
	s=mailo; t=1797876176;
	bh=1WoRQ08DnVSX2Ho4H9Q+Yc5wc/VjaAiXPwg9SagxIpE=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=wJUR7pySkpMjRgFDXsGbIbPrJ0AhYnzATxdPtszYOTpsGzxN3rvbmPxW0rMH41CKG
	 eCrsSTeLcSTpjIznxiqPj6cf8leIo1OiqxAurmSyMcikN61/nPBEnWlFgnBG8PCKBw
	 YjeJOU/vZaEzQGUMmQ/228MkbfuNgrlKbi3+nU68=
X-EA-Auth: GnyuSo3nqbc+x1cjXxWhwSvf3FSQnwcfmadZ0gaPx5EcLmmLo0/NFCY2p4e9fsEmQB0T96A8cOxjqq1KwbI+aMRQlfrNluhHBBzmSDVlS5ltjunVYmM6rg==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:02:33 +0100
Subject: [PATCH v2 6/7] docs: Move the unsorted documents to the hypervisor
 guide
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-claims-docs-v8-v2-6-e941685ace3d@bernhard.kaindl.dev>
References: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev>
In-Reply-To: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev>
To: xen-devel@lists.xenproject.org
Cc: Stefano Stabellini <sstabellini@kernel.org>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
 Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876168; l=3352;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=xrNixlkkmTiSEreAZBzXziiY5gh4ulN6fL2srTt/8vg=;
 b=50jydIq1lVemZxaijmY2gy1n1TcwzY5rhcAQiu1+FKnXrwM2MyzMZigjTlwasWSxQO81jQW2a
 I5iD8a3MLNsD/zySc75w9vyJqsFciSFGcZIwahFa2GE+hVc/p/3fYIn
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-ebf023/1797876177-C08D9B50-77C87FFE/0/0
X-purgate-type: clean
X-purgate-size: 3358
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The docs have a few misc documents that aren't sorted yet.
Group these documents into the sections they belong to.

With the navbar-nav component in the header, the title
of the FAQ page would fill a lot of space in the header,
so abbreviate its title to FAQ and to not list all FAQ
entries at the end of the site's start page, set the
maxdepth of the Miscellanea TOC to 1.

Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
v2:
- No longer move the FAQ from the misc area to the makefiles doc
- To not fill the header' navbar, abbreviate the title of the FAQ
- To not list all FAQ entries at the end of the site's start page,
  set the maxdepth of the Miscellanea TOC to 1.
---
 docs/{misc => designs}/cache-coloring.rst |  4 ++--
 docs/designs/index.rst                    |  1 +
 docs/faq.rst                              |  4 ++--
 docs/hypervisor-guide/index.rst           |  6 +++++-
 docs/index.rst                            | 16 +---------------
 5 files changed, 11 insertions(+), 20 deletions(-)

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
index 274aa6483c..e71b6c626b 100644
--- a/docs/designs/index.rst
+++ b/docs/designs/index.rst
@@ -15,3 +15,4 @@ and for those interested in the internal workings of Xen.
    launch/index
    nested-svm-cpu-features
    xenstore-migration
+   cache-coloring
diff --git a/docs/faq.rst b/docs/faq.rst
index a56b607814..3f66305d62 100644
--- a/docs/faq.rst
+++ b/docs/faq.rst
@@ -1,7 +1,7 @@
 .. SPDX-License-Identifier: CC-BY-4.0
 
-Frequently Asked Questions
-==========================
+FAQ
+===
 
 How do I...
 -----------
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
index 32c4dcdcae..da204d6f1b 100644
--- a/docs/index.rst
+++ b/docs/index.rst
@@ -51,27 +51,13 @@ kind of development environment.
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
 -----------
 
 .. toctree::
+   :maxdepth: 1
 
    faq
    glossary

-- 
2.43.0




