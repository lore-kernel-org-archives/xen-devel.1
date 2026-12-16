Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5437606A324
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=nP8q7Zbk
Received: from list by lists.xenproject.org with outflank-mailman.1534818.1716047 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdsCs-0003nv-9s; Wed, 16 Dec 2026 16:50:22 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534818.1716047; Wed, 16 Dec 2026 16:50:22 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdsCs-0003no-76; Wed, 16 Dec 2026 16:50:22 +0000
Received: by outflank-mailman (input) for mailman id 1534818;
 Wed, 16 Dec 2026 16:50:20 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xdsCq-0003l2-Je
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:50:20 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdsCq-00FJB3-0U
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:50:20 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22c13d-8faa-0a2a0a5109dd-0a2a450aab18-38
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:50:19 +0100
Received: from [213.182.54.11] (helo=mailo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b22be3e-f2d2-0a2a450a0019-d5b6360ba1d0-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:37:19 +0100
Received: by be1-3.in.mailobj.net [192.168.91.13] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Wed, 16 Dec 2026 16:58:19 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=mailo header.d=bernhard.kaindl.dev header.i="@bernhard.kaindl.dev" header.h="X-EA-Auth:From:Subject:Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:To:Cc:X-Mailer"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bernhard.kaindl.dev;
	s=mailo; t=1797436734;
	bh=pVUbbBhysF2CtrPr7a95a+Xj29JLBNH/uL7bm9FspXY=;
	h=X-EA-Auth:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	b=nP8q7ZbksiBuw1yFgKerWLSRaKk16O5KfQ9oppHEQTf0gVbs13m0lku6iYDWUesjV
	 9ZDWbloK5HkYduFfeJ1rvudzAHoY7XlQYlBFehD7W+SbHVVOhDDORY9FA/7Yb65TfM
	 fQ8Ti2oUVEyuNfmrWXkBSrz5Bk7ItmxYYI9ILiUY=
X-EA-Auth: 7qgpSGbyur/jfEwXBco7DCMOFgBj6rdRH+4fBqwkaWsxs09cljr8MCrnXByFRx5l0CPzs79gLN/dyLYJvkDorOqnn+7VaxE+JLiXNysBt+vdPz3Kqx7V8g==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Subject: [PATCH 0/8] docs: Update the Sphinx docs site and add the NUMA
 claims v8 design
Date: Wed, 16 Dec 2026 16:58:03 +0100
Message-Id: <20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAy1ImsC/yXMQQqDQAxA0atI1g2YcRDrVaQLJ6Y1pVWZqAji3
 Z3a5Vv8v4NJVDGosx2irGo6Dgl0y4D7dngJapcMLnclOSLkT6tfw25kw7XC/B68D74oiQVSNEV
 56nYNm8fftoS38Py7wHGcck4nknIAAAA=
X-Change-ID: 20261211-claims-docs-v8-09b44b4361ce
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436697; l=7366;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=klPSQegOEWlgaFURyfdtNsVY+NkbSqXEk2q4dRRoE5Y=;
 b=KGZFFBf1Vy7qu5mqAVVojjgmiI3Ebygezh6IwHu9QqGQCBRjnMWPC5rz9vJphWxMmsH5GEK6P
 Tndwr1HZiM/AFjHOkXnG3x+8tJCgXKBshAiDD7NtHW2T3dGqk/pvswA
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-4011c0/1797439039-53AD4CFC-FC14DAFF/0/0
X-purgate-type: clean
X-purgate-size: 7370
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The submitted NUMA claims patches were originally developed at Citrix,
and as I'll be leaving Citrix, my Citrix email is in the "From" body line.
while my new <xen-devel@bernhard.kaindl.dev> is the sender to reply-to.

Anyone is encouraged to continue the NUMA claims series in case I don't
respond to mail for some reason. NUMA is likewise important for Vates,
and Baptiste Le Duc also offered to pick up the NUMA claims series:
https://lore.kernel.org/xen-devel/LV3PR03MB77078CDF9C9EC6B9EB74D219874D2@LV3PR03MB7707.namprd03.prod.outlook.com/

This series is a follow-up to the NUMA claims v8 submitted 15 days ago
on 1st December:
https://lore.kernel.org/xen-devel/20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com/

This series provides the corresponding design documentation. It:

- fixes problems in the document structure of the Sphinx docs site,
- creates a table of contents for design documents,
- adds support for sphinx-autobuild, which uses inotify to watch for
  changes, builds them, hosts a localhost URL and makes a web browser
  that opened that localhost URL reload that URL after each change,
  which is an immense time saver when working on the Sphinx docs, and
- adds the NUMA claims design.

It also modernizes the site using the current state-of-the-art PyData
theme with support for dark/light modes (manual and system-defined)
and a documentation branch selector that lets you switch branches
for different Xen versions or different patch submissions.

The changes in this series can be reviewed on this readthedocs branch:
https://xen.kaindl.dev/claims-docs-v8/hypervisor-guide

The NUMA claims design document at the end of the series documents the
design of the per-node NUMA claims v8 series submitted on 1st Dec:
https://lore.kernel.org/xen-devel/20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com/T/#t

You'll find it in Hypervisor Guide -> Design Documents -> Memory Claims:
https://xen.kaindl.dev/claims-docs-v8/designs/claims/

The Sphinx site can be built and viewed locally with autobuild like so:

git pull git@gitlab.com:bernhardkaindl/xen.git claims-docs-v8
make -C docs/ sphinx-autobuild, then xdg-open http://127.0.0.1:8000

Assisted-by: Copilot:claude-sonnet, Copilot:claude-haiku # updates for v8, review
Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
Bernhard Kaindl (8):
      docs: Include Markdown design docs in the Sphinx doc site
      docs: Add autobuild and support selecting the theme
      docs: Show the Xen Project logo in the sidebar
      docs: Switch to the PyData theme with light and dark mode
      docs: Enable autosectionlabels and Mermaid support
      docs: Move the unsorted documents to the hypervisor guide
      docs: Design Document for per-node memory claims
      docs: Add code review results for NUMA memory claims

 .readthedocs.yaml                                  |   9 +-
 docs/.gitignore                                    |   1 +
 docs/Makefile                                      |  16 +-
 docs/_static/favicon-xen-32x32.png                 | Bin 0 -> 1841 bytes
 docs/_static/logo-xen-reverse.svg                  |  57 ++++
 docs/_static/logo-xen.svg                          |  61 ++++
 docs/_static/pydata-custom.css                     |  32 ++
 docs/_static/rtd-versions.js                       |  79 +++++
 docs/_static/version-switcher.json                 |   1 +
 docs/conf.py                                       | 351 ++++++++++++++++++++-
 docs/{misc => designs}/cache-coloring.rst          |   4 +-
 docs/designs/claims/accounting.rst                 | 320 +++++++++++++++++++
 .../claims/code-review/01-protect-node-claims.rst  |  59 ++++
 .../claims/code-review/02-release-node-claims.rst  |  96 ++++++
 .../claims/code-review/03-redeem-numa-claims.rst   | 159 ++++++++++
 .../claims/code-review/04-set-claim-entries.rst    |  93 ++++++
 .../code-review/05-domctl-set-memory-claims.rst    |  38 +++
 .../code-review/06-libxc-set-memory-claims.rst     |  36 +++
 .../code-review/07-domctl-get-memory-claims.rst    |  86 +++++
 .../code-review/08-libxc-get-memory-claims.rst     |  71 +++++
 .../Mistral-Medium-3.5/01-protect-node-claims.md   |  31 ++
 .../Mistral-Medium-3.5/02-release-node-claims.md   |  42 +++
 .../Mistral-Medium-3.5/04-set-claim-entries.md     |  41 +++
 .../Mistral-Medium-3.5/05-add-domctl-set.md        |  47 +++
 .../Mistral-Medium-3.5/06-libxc-set.md             |  55 ++++
 .../Mistral-Medium-3.5/07-add-domctl-get.md        |  87 +++++
 .../Mistral-Medium-3.5/08-libxc-get.md             |  63 ++++
 .../Mistral-Vibe/Mistral-Medium-3.5/index.md       | 144 +++++++++
 docs/designs/claims/code-review/index.rst          |  27 ++
 docs/designs/claims/design.rst                     | 242 ++++++++++++++
 docs/designs/claims/development.rst                | 195 ++++++++++++
 docs/designs/claims/domain-install-claims.mmd      |  27 ++
 docs/designs/claims/domain-install-claims.rst      |  10 +
 docs/designs/claims/domain-set-claims.mmd          |  27 ++
 docs/designs/claims/domain-set-claims.rst          |  10 +
 .../claims/domain-validate-claim-request.mmd       |  38 +++
 .../claims/domain-validate-claim-request.rst       |  13 +
 docs/designs/claims/implementation.rst             | 274 ++++++++++++++++
 docs/designs/claims/index.rst                      |  48 +++
 docs/designs/claims/installation.rst               | 129 ++++++++
 docs/designs/claims/invariants.mmd                 |  19 ++
 docs/designs/claims/performance.rst                |  38 +++
 docs/designs/claims/protection.rst                 | 205 ++++++++++++
 docs/designs/claims/redeeming.rst                  |  53 ++++
 docs/designs/claims/terminology.rst                | 181 +++++++++++
 docs/designs/claims/use-cases.rst                  |  39 +++
 docs/designs/index.rst                             |  21 ++
 docs/designs/launch/hyperlaunch.rst                |   4 +-
 docs/designs/launch/index.rst                      |  10 +
 .../{nested-svm-cpu-features.md => nested-svm.md}  |   8 +-
 docs/designs/non-cooperative-migration.md          |   4 +-
 docs/designs/qemu-deprivilege.md                   |   7 +-
 docs/glossary.rst                                  |  12 +-
 docs/guest-guide/dom/DOMCTL_claim_memory-data.mmd  |  50 +++
 .../guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd |  16 +
 .../dom/DOMCTL_claim_memory-workflow.mmd           |  25 ++
 docs/guest-guide/dom/DOMCTL_claim_memory.rst       | 166 ++++++++++
 docs/guest-guide/dom/index.rst                     |  14 +
 docs/guest-guide/index.rst                         |  23 ++
 docs/guest-guide/mem/XENMEM_claim_pages.rst        |  92 ++++++
 docs/guest-guide/mem/index.rst                     |  12 +
 docs/hypervisor-guide/index.rst                    |  18 +-
 docs/index.rst                                     |  18 --
 docs/{ => misc/xen-makefiles}/faq.rst              |   0
 docs/misc/xen-makefiles/makefiles.rst              |   2 +
 docs/requirements.txt                              |   5 +
 66 files changed, 4108 insertions(+), 53 deletions(-)
---
base-commit: 60618bdba47e0a4cad26ceaab32cfe060691d89d
change-id: 20261211-claims-docs-v8-09b44b4361ce

Best regards,
--  
Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>



