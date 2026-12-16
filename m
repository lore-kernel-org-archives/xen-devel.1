Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A433D606A32C
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=yKVPZKnB
Received: from list by lists.xenproject.org with outflank-mailman.1534673.1715958 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrXn-0007JO-SA; Wed, 16 Dec 2026 16:07:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534673.1715958; Wed, 16 Dec 2026 16:07:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrXn-0007J2-Mh; Wed, 16 Dec 2026 16:07:55 +0000
Received: by outflank-mailman (input) for mailman id 1534673;
 Wed, 16 Dec 2026 15:58:33 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xdrOj-0003wy-5f
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 15:58:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrOi-0049c0-Ig
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:58:32 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b512-2eae-0a2a0a5409dd-0a2a4501e74c-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:58:32 +0100
Received: from [213.182.54.12] (helo=mailo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22b528-5bcc-0a2a45010019-d5b6360ce18e-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 16:58:32 +0100
Received: by be1-5.in.mailobj.net [192.168.91.15] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 16 Dec 2026 16:58:27 +0100 (CET)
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
	s=mailo; t=1797436707;
	bh=vKwnMuTdx7ve/uPQNGmhaxfbtXGFV6CDuf9/oNYyDHc=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=yKVPZKnBPv5Iqn9JPuOkjANoNXXNUQYRGvPB9yl42OpwTriDHq4b4OMoUQe4PjjOc
	 e7IEH7hSh4q139tWtAJNGivUkJIgUjR9toK5mj8e1WKMr0R2Th3aRXgsxTApXqq5dJ
	 Gjpxzc6hnW7/Uk1uuLghS3XPagXp5fz967ugeZNk=
X-EA-Auth: 9JCPsDqCua9nuyvgjEUC69Z/63SSeQnyAPlSk5lEWOaaA8Mklgynf0+pOZeeEbFMT2AZDxr7OrgPmbxsLv55ndLWsFEfZNXcgfVLuLDnD54iVESx40CnaA==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Wed, 16 Dec 2026 16:58:08 +0100
Subject: [PATCH 5/8] docs: Enable autosectionlabels and Mermaid support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-claims-docs-v8-v1-5-1bd2471c83f7@bernhard.kaindl.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436697; l=1938;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=3CbUhF+p7ykti4mlcVvakFCysRTTeWHmuO2mQz1zFBE=;
 b=osKaCPqvhNo6em8RoI1US0zAdJ8dfiOFd+jdB8QO0y9DfKdNNScD4uGvqVp2Ts+i35HFKtMqK
 XMCy9nlO2V8DaaFTUVqNv5WKC7s8kIqbaOS+zTgxSSQDmWzzKJLYafI
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-d62444/1797436712-4E15B5FD-C7A4D597/0/0
X-purgate-type: clean
X-purgate-size: 1998
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Bernhard Kaindl <bernhard.kaindl@citrix.com>

Enable sphinx.ext.autosectionlabel which allows referencing sections
using their title, without needing to add explicit labels to each section,
and enable support for Mermaid diagrams for design documents.

Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review
Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
 docs/conf.py          | 19 +++++++++++++++++++
 docs/requirements.txt |  1 +
 2 files changed, 20 insertions(+)

diff --git a/docs/conf.py b/docs/conf.py
index 53b7f28b09..9ff834c2fa 100644
--- a/docs/conf.py
+++ b/docs/conf.py
@@ -180,6 +180,25 @@ try:
 except ImportError:
     pass
 
+# autosectionlabel allows referencing sections using their title, without
+# needing to add explicit labels to each section. Used by design documents.
+extensions.append("sphinx.ext.autosectionlabel")
+# Setting autosectionlabel_prefix_document to True allows disambiguating
+# between sections with the same title in different documents by prefixing
+# the label with the document path.
+autosectionlabel_prefix_document = True
+
+# Mermaid diagrams are used in the design documents, so we try to
+# load the extension if it's available, but don't fail if it's not:
+try:
+    import sphinxcontrib.mermaid
+
+    extensions.append("sphinxcontrib.mermaid")
+    # For included Mermaid diagram files, init the extension explicitly.
+    mermaid_init_js = "mermaid.initialize({ startOnLoad: true });"
+except ImportError:
+    pass
+
 # Add any paths that contain templates here, relative to this directory.
 templates_path = ['_templates']
 
diff --git a/docs/requirements.txt b/docs/requirements.txt
index d72880f32e..dd639e6c02 100644
--- a/docs/requirements.txt
+++ b/docs/requirements.txt
@@ -2,3 +2,4 @@ gitpython==3.1.49
 m2r2==2.1.0
 pydata-sphinx-theme==0.23.0
 sphinx-autobuild==2025.08.25
+sphinxcontrib-mermaid==2.1.1

-- 
2.43.0




