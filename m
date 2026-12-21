Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCCDB606A641
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=csI23jqY
Received: from list by lists.xenproject.org with outflank-mailman.1544377.1719668 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhir-0000b0-T7; Mon, 21 Dec 2026 18:02:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544377.1719668; Mon, 21 Dec 2026 18:02:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhir-0000Zc-Ld; Mon, 21 Dec 2026 18:02:57 +0000
Received: by outflank-mailman (input) for mailman id 1544377;
 Mon, 21 Dec 2026 18:02:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfhiq-0000PM-Kc
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:02:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfhiq-002amL-1a
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:02:56 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969af-2eae-0a2a0a5409dd-0a2a4509db86-30
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:56 +0100
Received: from [213.182.54.12] (helo=mailo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969cf-be1a-0a2a45090019-d5b6360c91e6-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:55 +0100
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:02:55 +0100 (CET)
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
	s=mailo; t=1797876175;
	bh=2JE2AoC/SY0i/RWx2H4bS4KTZkFMwxjk9B0DgD4DW+g=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=csI23jqY+0pQ5sSQzV0CYDb7rsn1TdULvbKo8IP4bR/ez/ux5ag4AdErBbkhQAhMd
	 h9tAfAjUWWtAEortlOipm5kayYsxR9kRIReep3GKluH5PZFhjI9+kTvvaXQ2guQUnD
	 FqO7eqvOuZ7Fqbvz340/cuZ40z6qshuI+3e2Ppz8=
X-EA-Auth: 3Tu4cJ0bE1RHBzR1ZaUys2NUHhaY6e5dXNyvRhed1hGBg8bKCKkr9HlaOpBK14Jb12oPNQ0OIoonMgmeMLreRD0WGwic2sjHGPvGMrjycJwv1QVF7pNS/w==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:02:32 +0100
Subject: [PATCH v2 5/7] docs: Enable autosectionlabels and pre-endered
 Mermaid support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-claims-docs-v8-v2-5-e941685ace3d@bernhard.kaindl.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876168; l=2458;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=p+TvlLrXK2RnO+e6NYDCO9wPj5Ggy/o5R8A8kiV2IT8=;
 b=ztR3dnkIa7XU6j+3Gx3GBC7DZWBvw0DgRP6gbtaTaznADWTbjnPAsbw6goYYzWezHUFhvu76L
 ceduywsLLywC1nkqW5utrAGnhOwbCsf1cnRQ3I/gnLytZbYegVvhVgP
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-bad1c0/1797876176-FC610034-39610D43/0/0
X-purgate-type: clean
X-purgate-size: 2464
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable sphinx.ext.autosectionlabel which allows referencing sections
using their title, without needing to add explicit labels to each section.

Add generating Mermaid diagrams as SVG using mermaidx during docs build.
This avoids downloading Mermaid.js and its dependencies as users visit
the Sphix site. It solves data privacy issues and issues with privacy
laws and prevents extra traffic loading the Sphinx documentation site.

Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
v2:
- Added pre-endering Mermaid diagrams into SVG during the docs build.
---
 docs/conf.py          | 22 ++++++++++++++++++++++
 docs/requirements.txt |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/docs/conf.py b/docs/conf.py
index 58f471d6ab..957ff5a1d6 100644
--- a/docs/conf.py
+++ b/docs/conf.py
@@ -207,6 +207,28 @@ try:
 except ImportError:
     logger.warning("m2r2 not found, Markdown files will not be converted.")
 
+# autosectionlabel allows referencing sections using their title, without
+# needing to add explicit labels to each section. Used by design documents.
+extensions.append("sphinx.ext.autosectionlabel")
+# Setting autosectionlabel_prefix_document to True allows disambiguating
+# between sections with the same title in different documents by prefixing
+# the label with the document path.
+autosectionlabel_prefix_document = True
+
+# Mermaid diagrams may be used in design documents.
+try:
+    import sphinxcontrib.mermaid
+
+    # Generate Mermaid diagrams as SVG using mermaidx during docs build
+    # to avoid downloading Mermaid.js and its dependencies from the web
+    # when viewing the documentation (as the diagrams are pre-rendered),
+    # avoiding security risks and data privacy issues (law compliance).
+    extensions.append("sphinxcontrib.mermaid")
+    mermaid_output_format = "svg"
+    mermaid_cmd = "mermaidx"
+except ImportError:
+    logger.warning("Mermaid plugin missing, diagrams will not be rendered.")
+
 # Add any paths that contain templates here, relative to this directory.
 templates_path = ['_templates']
 
diff --git a/docs/requirements.txt b/docs/requirements.txt
index d72880f32e..8cd719483b 100644
--- a/docs/requirements.txt
+++ b/docs/requirements.txt
@@ -2,3 +2,5 @@ gitpython==3.1.49
 m2r2==2.1.0
 pydata-sphinx-theme==0.23.0
 sphinx-autobuild==2025.08.25
+sphinxcontrib-mermaid==2.1.1
+mermaidx==0.11.4

-- 
2.43.0




