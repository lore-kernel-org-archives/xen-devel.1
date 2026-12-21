Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956A3606A33D
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=AzAPXYaX
Received: from list by lists.xenproject.org with outflank-mailman.1544373.1719631 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008EX-6X; Mon, 21 Dec 2026 18:02:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544373.1719631; Mon, 21 Dec 2026 18:02:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008EQ-3P; Mon, 21 Dec 2026 18:02:54 +0000
Received: by outflank-mailman (input) for mailman id 1544373;
 Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfhim-0008E9-TS
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfhil-006KlQ-RI
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:02:51 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969b4-e002-0a2a0a5209dd-0a2a45059ad8-42
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:51 +0100
Received: from [213.182.54.11] (helo=mailo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969cb-4cb1-0a2a45050019-d5b6360bb882-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:51 +0100
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:02:50 +0100 (CET)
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
	s=mailo; t=1797876171;
	bh=rpdsKdCorXrE/gqvFV9CUn0znY7cs++LWyMylLc/zq4=;
	h=X-EA-Auth:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	b=AzAPXYaXgGni9d6lkXQmJShnBtZzm+mFsI1KEVMN77j7efYRtwoObqRB551l4Z1vs
	 oJF3lgf8/8/3ZoDcixxTfK3eNDvdnrJw/EDMXpTpZD52k9aFH939vsZX1gEAotH5UM
	 st+TcoJLdHQ/BdLAzbrSog0vHkL5ODuBhr5t7OGc=
X-EA-Auth: 9K3Vc4jkcjmRv1AJtLgHwpuo55XpVJXQ33VQcmbdYq2Q9XvhLWnJmz4Mw7NqXSofqXFX0zVR+rY17tBY7kAxNzNQzYlpNv2dd1me+/Gi0vIQgmK01zz/NQ==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Date: Mon, 21 Dec 2026 19:02:28 +0100
Subject: [PATCH v2 1/7] docs: Include Markdown design docs in the Sphinx
 doc site
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-claims-docs-v8-v2-1-e941685ace3d@bernhard.kaindl.dev>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876168; l=9071;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=dM5p8JztalJ36kyw/CHknTU4hOmnLtx9znvhlfBzL7A=;
 b=KJC9ajtBheiCQTep+ZCFLcWQy8QPAH0VepNj2FSNkQwd+Qr+0CBhKSxWdBqeBQ7IJKDkGETu9
 ZbgRG38vOnEC+MQerCux7Iu2UVtUsWYDkem5OzFSmkDW3Vtn/N7pNAO
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-c201ff/1797876171-F62AB2A1-16FFF647/0/0
X-purgate-type: clean
X-purgate-size: 9077
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Some design docs are written in Markdown. With m2r2, the Sphinx site
gets Markdown support including alert blocks.

The Hyperlaunch Design Documents need rearranging and section levels
fixes. Rearrange them in the Hypervisor Guide and fix the section
level bugs that cause the title "1 Hypervisor Design Document".

As Sphinx issues big WARNING messages for documents not included in
the documentation, and we don't want to include outdated docs, move
the non-cooperative migration and qemu-deprivileged design docs to
designs/orphaned/ and add */orphaned to conf.py's exclude_patterns.

Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
v2:
- Added a Sphinx warning message when the m2r2 module is not found.
- Skip the rename of the nested virt document, but still fix its heading
  levels to fix WARNING messages issued by Sphinx when including it.
- Move docs on non-cooperative migration and qemu-deprivileged to orphaned
  and exclude whem while parsing to postpone decisions about them.
- Updated the Commit message
- Changed the venv for the sphinx-autobuild target to docs/sphinx/.venv
  to keep all sphinx build files below docs/sphinx.
- Note: While sphinx-autobuild declares that it ignores .venv dirs, this
  support is actually non-functional and venv dirs must be excluded on
  the Sphinx level in docs/conf.py itself to prevent Sphinx itself from
  parsing files inside the Python venv directory. The exclusions on the
  sphinx-autobuild level are to avoid triggering parsing runs that are
  not needed, while the exclusions on the Sphinx conf.py level are for
  which files Sphinx itself must never attempt to parse.
---
 .readthedocs.yaml                                       |  9 +++++----
 docs/conf.py                                            | 14 +++++++++++++-
 docs/designs/index.rst                                  | 17 +++++++++++++++++
 docs/designs/launch/hyperlaunch.rst                     |  4 ++--
 docs/designs/launch/index.rst                           | 10 ++++++++++
 docs/designs/nested-svm-cpu-features.md                 |  8 +++++---
 .../designs/{ => orphaned}/non-cooperative-migration.md |  0
 docs/designs/{ => orphaned}/qemu-deprivilege.md         |  0
 docs/hypervisor-guide/index.rst                         | 12 ++++++++++--
 docs/index.rst                                          |  2 --
 docs/requirements.txt                                   |  2 ++
 11 files changed, 64 insertions(+), 14 deletions(-)

diff --git a/.readthedocs.yaml b/.readthedocs.yaml
index d3aff7662e..edf79dc3d4 100644
--- a/.readthedocs.yaml
+++ b/.readthedocs.yaml
@@ -9,10 +9,11 @@ build:
   tools:
     python: "latest"
 
-  jobs:
-    post_install:
-      # Instead of needing a separate requirements.txt
-      - python -m pip install --upgrade --no-cache-dir sphinx-rtd-theme
+python:
+  install:
+    # Avoids fragmentation of the dependencies across multiple files,
+    # and makes it easier to maintain the dependencies in one place.
+    - requirements: docs/requirements.txt
 
 sphinx:
   configuration: docs/conf.py
diff --git a/docs/conf.py b/docs/conf.py
index 2fb8bafe65..cd3941b494 100644
--- a/docs/conf.py
+++ b/docs/conf.py
@@ -22,7 +22,9 @@ import sys
 # https://www.sphinx-doc.org/en/master/usage/configuration.html#project-information
 
 import sphinx
+import sphinx.util.logging
 
+logger = sphinx.util.logging.getLogger(__name__)
 project = u'Xen'
 copyright = u'2019-%Y, The Xen development community'
 author = u'The Xen development community'
@@ -63,6 +65,14 @@ needs_sphinx = '1.4'
 # ones.
 extensions = []
 
+# Markdown to reStructuredText conversion using M2R2
+try:
+    import m2r2
+
+    extensions.append("m2r2")
+except ImportError:
+    logger.warning("m2r2 not found, Markdown files will not be converted.")
+
 # Add any paths that contain templates here, relative to this directory.
 templates_path = ['_templates']
 
@@ -82,7 +92,9 @@ language = 'en'
 # List of patterns, relative to source directory, that match files and
 # directories to ignore when looking for source files.
 # This pattern also affects html_static_path and html_extra_path.
-exclude_patterns = [u'sphinx/output', 'Thumbs.db', '.DS_Store']
+exclude_patterns = [
+    "sphinx/output", "sphinx/.venv", "Thumbs.db", ".DS_Store", "*/orphaned"
+]
 
 # The name of the Pygments (syntax highlighting) style to use.
 pygments_style = None
diff --git a/docs/designs/index.rst b/docs/designs/index.rst
new file mode 100644
index 0000000000..274aa6483c
--- /dev/null
+++ b/docs/designs/index.rst
@@ -0,0 +1,17 @@
+.. SPDX-License-Identifier: CC-BY-4.0
+
+Design documents
+================
+
+Design documents and implementation details for the Xen hypervisor.
+
+These are intended for developers working on the Xen hypervisor,
+and for those interested in the internal workings of Xen.
+
+.. toctree::
+   :maxdepth: 2
+   :numbered: 2
+
+   launch/index
+   nested-svm-cpu-features
+   xenstore-migration
diff --git a/docs/designs/launch/hyperlaunch.rst b/docs/designs/launch/hyperlaunch.rst
index 3bed36f976..aa7c2798a3 100644
--- a/docs/designs/launch/hyperlaunch.rst
+++ b/docs/designs/launch/hyperlaunch.rst
@@ -2,8 +2,6 @@
 Hyperlaunch Design Document
 ###########################
 
-.. sectnum:: :depth: 4
-
 This post is a Request for Comment on the included v4 of a design document that
 describes Hyperlaunch: a new method of launching the Xen hypervisor, relating
 to dom0less and work from the Hyperlaunch project. We invite discussion of this
@@ -13,6 +11,8 @@ Xen Development mailing list.
 
 
 .. contents:: :depth: 3
+   :backlinks: entry
+   :local:
 
 
 Introduction
diff --git a/docs/designs/launch/index.rst b/docs/designs/launch/index.rst
new file mode 100644
index 0000000000..afd845296d
--- /dev/null
+++ b/docs/designs/launch/index.rst
@@ -0,0 +1,10 @@
+.. SPDX-License-Identifier: CC-BY-4.0
+
+Hyperlaunch
+===========
+
+.. toctree::
+   :maxdepth: 2
+
+   hyperlaunch
+   hyperlaunch-devicetree
diff --git a/docs/designs/nested-svm-cpu-features.md b/docs/designs/nested-svm-cpu-features.md
index ce168e68e1..4a1971ec84 100644
--- a/docs/designs/nested-svm-cpu-features.md
+++ b/docs/designs/nested-svm-cpu-features.md
@@ -1,4 +1,4 @@
-# Nested SVM (AMD) CPUID requirements
+# Nested SVM
 
 The first step in making nested SVM production-ready is to make sure
 that all features are implemented and well-tested.  To make this
@@ -7,10 +7,12 @@ nested virt to a specific subset of host and guest features.  This
 document describes the criteria for deciding on features, and the
 rationale behind each feature.
 
+## CPUID requirements
+
 For AMD, all virtualization-related features can be found in CPUID
 leaf 8000000A:edx
 
-# Criteria
+### Criteria
 
 - Processor support: At a minimum we want to support processors from
   the last 5 years.  All things being equal, we'd prefer to cover
@@ -36,7 +38,7 @@ leaf 8000000A:edx
   L0 / L1 CPUID bits that are faster than slower.
 
 
-# Bits
+### Bits
 
 - 0 `NP` *Nested Paging*: Required both for L0 and L1.
 
diff --git a/docs/designs/non-cooperative-migration.md b/docs/designs/orphaned/non-cooperative-migration.md
similarity index 100%
rename from docs/designs/non-cooperative-migration.md
rename to docs/designs/orphaned/non-cooperative-migration.md
diff --git a/docs/designs/qemu-deprivilege.md b/docs/designs/orphaned/qemu-deprivilege.md
similarity index 100%
rename from docs/designs/qemu-deprivilege.md
rename to docs/designs/orphaned/qemu-deprivilege.md
diff --git a/docs/hypervisor-guide/index.rst b/docs/hypervisor-guide/index.rst
index 520fe01554..9c80333055 100644
--- a/docs/hypervisor-guide/index.rst
+++ b/docs/hypervisor-guide/index.rst
@@ -1,11 +1,19 @@
 .. SPDX-License-Identifier: CC-BY-4.0
 
-Hypervisor documentation
-========================
+Hypervisor Guide
+================
+
+The Hypervisor Guide provides an overview of the Xen hypervisor's
+architecture and design, covering its core components, features,
+and how it manages resources for :term:`guest` domains.
+
+It serves as a comprehensive reference for developers and users interested
+in understanding the inner workings of the Xen hypervisor.
 
 .. toctree::
    :maxdepth: 2
 
+   ../designs/index
    code-coverage
 
    x86/index
diff --git a/docs/index.rst b/docs/index.rst
index 57da8c2708..32c4dcdcae 100644
--- a/docs/index.rst
+++ b/docs/index.rst
@@ -62,8 +62,6 @@ Documents in need of some rearranging.
 .. toctree::
    :maxdepth: 2
 
-   designs/launch/hyperlaunch
-   designs/launch/hyperlaunch-devicetree
    misc/xen-makefiles/makefiles
    misra/index
    fusa/index
diff --git a/docs/requirements.txt b/docs/requirements.txt
new file mode 100644
index 0000000000..46304f71c8
--- /dev/null
+++ b/docs/requirements.txt
@@ -0,0 +1,2 @@
+m2r2==2.1.0
+sphinx-rtd-theme==3.1.0

-- 
2.43.0




