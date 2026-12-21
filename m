Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04FA9606A33D
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 18:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bernhard.kaindl.dev header.i=@bernhard.kaindl.dev header.a=rsa-sha256 header.s=mailo header.b=b5+mSuSh
Received: from list by lists.xenproject.org with outflank-mailman.1544372.1719637 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008Gf-Ey; Mon, 21 Dec 2026 18:02:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544372.1719637; Mon, 21 Dec 2026 18:02:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfhio-0008GU-9c; Mon, 21 Dec 2026 18:02:54 +0000
Received: by outflank-mailman (input) for mailman id 1544372;
 Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xen-devel@bernhard.kaindl.dev>) id 1xfhim-0008E8-PB
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 18:02:53 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfhil-006KlQ-GD
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 19:02:51 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969c1-e002-0a2a0a5209dd-0a2a450b87c2-20
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:51 +0100
Received: from [213.182.54.8] (helo=mailo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xen-devel@bernhard.kaindl.dev>)
 id 6b2969ca-b7e8-0a2a450b0019-d5b63608eab0-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 19:02:50 +0100
Received: by be1-1.in.mailobj.net [192.168.91.11] with ESMTP
 via ip-206.mailobj.net [213.182.55.206]
 Mon, 21 Dec 2026 19:02:49 +0100 (CET)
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
	s=mailo; t=1797876170;
	bh=sSEveheJG7d4AtK6ri+Fp+Yjvu+EhMApt1FBZ4mpL1g=;
	h=X-EA-Auth:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:X-Mailer;
	b=b5+mSuSh52AtOJvg1Reu/D7QE2n6ZIeGH+e9IVPLhUaStPuYZ8Fidmn85ULLQM47y
	 2ug9C9JfN4j5bWOwzp2RsvobaKiMs/tJgQKRylxKYOVaFs3O7uIiWhE6fr8ITo/5VV
	 Jvi+/G6EN/80XLsBI/kRlz/SPeaFvuRx5LvrTG64=
X-EA-Auth: B1ZoEjB1z0BIbGTHVqH0U1SgwjEUU9Fu5cp9EjkFivbm0ZG+01kLweJAA72pMXkp33IAbyE+f+2N6Vf4g9x8L4Ez+us6p2PPFhM5EN3hfltYyTA3y2NyXw==
From: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
Subject: [PATCH v2 0/7] docs: Update the Sphinx docs site and add the NUMA
 claims v8 design
Date: Mon, 21 Dec 2026 19:02:27 +0100
Message-Id: <20261221-claims-docs-v8-v2-0-e941685ace3d@bernhard.kaindl.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALVpKWsC/12Nyw6CMBBFf8V07RCmNICu/A/Doo9BRrGYFhsN4
 d8FjBuXJzn33ElECkxRHHeTCJQ48uAXkPudsJ32FwJ2CwuZyxIlIthe8z2CG2yEVEN+MEoZVZR
 oSSyjR6CWX1vw3Hw5Ps2V7LhWVqPjOA7hvT0mXL1fvPyPJ4Qc0DipKrR10VYnQ8F3Orjsptm7P
 nOURDPP8weAZgSOyAAAAA==
X-Change-ID: 20261211-claims-docs-v8-09b44b4361ce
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797876168; l=5637;
 i=xen-devel@bernhard.kaindl.dev; s=20261024; h=from:subject:message-id;
 bh=3xukWtNM9/I6QtsSJFnasNefSUXe5fy2SCFEgUrjdJ4=;
 b=RdlGFXCkTMwIGklVsRNolCAVjR5Oc8AFLoYfFjSL0fypLJHii1ObMOzaeYRuDXZvouVZIz/YO
 GNceiJ25WUQCm5aETaHvC2Wa/WYHxKsbn6PzMDp/kcSZt/f2P/lBy/2
X-Developer-Key: i=xen-devel@bernhard.kaindl.dev; a=ed25519;
 pk=oIjnI/us0Uh5d/WP18V5IQq/FrLPUp+W0JAhJ9QCQIs=
X-purgate-ID: tlsNG-42698a/1797876170-A96C29EA-04016DD1/0/0
X-purgate-type: clean
X-purgate-size: 5643
X-Spam-Status: No, score=-22.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,NUMERIC_HTTP_ADDR,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks to Stefano Stabellini for the review of the v1 series.

This v2 series provides design docs for NUMA claims v8 from 1st December:
https://lore.kernel.org/xen-devel/20261201-claims-main-v8-v8-0-d0e0d1630cc1@citrix.com/

It:

1. fixes problems in the document structure of the Sphinx docs site,
2. creates a table of contents for design documents,
3. adds support for sphinx-autobuild, which uses inotify to watch for
   changes, builds them, hosts a localhost URL and makes a web browser
   that opened that localhost URL reload that URL after each change,
   which is an immense time saver when working on the Sphinx docs, and
4. adds the NUMA claims design for the NUMA claims v8 from 1st December.

It also modernizes the site using the current state-of-the-art PyData
theme with support for dark/light modes (manual and system-defined)
and a documentation branch selector that lets you switch branches
for different Xen versions or different patch submissions.

The changes can be reviewed on this readthedocs branch, and the design
docs are in Hypervisor Guide -> Design Documents -> Memory Claims:
https://xen.kaindl.dev/claims-docs-v8/designs/claims/

The new hypercalls are documented in the guest guide:
https://xen.kaindl.dev/claims-docs-v8/guest-guide/dom/set_memory_claims.html
https://xen.kaindl.dev/claims-docs-v8/guest-guide/dom/get_memory_claims.html

The docs can be built and viewed locally (and updated live) with autobuild:

git pull git@gitlab.com:bernhardkaindl/xen.git claims-docs-v8
make -C docs/ sphinx-autobuild, then open http://127.0.0.1:8000

Signed-off-by: Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>
---
Changes in v2:
- Review comments by Stefano Stabellini applied (see the individual mails)
- Omit Patch 8(results of the pre-reviews of language models) as not needed
- Link to v1: https://patch.msgid.link/20261216-claims-docs-v8-v1-0-1bd2471c83f7@bernhard.kaindl.dev

---
Bernhard Kaindl (7):
      docs: Include Markdown design docs in the Sphinx doc site
      docs: Add sphinx-autobuild and support selecting the theme
      docs: Show the Xen Project logo in the sidebar
      docs: Switch to the PyData theme with light and dark mode
      docs: Enable autosectionlabels and pre-endered Mermaid support
      docs: Move the unsorted documents to the hypervisor guide
      docs: Design Document for per-node memory claims

 .readthedocs.yaml                                  |   9 +-
 docs/Makefile                                      |  19 +-
 docs/_static/favicon-xen-32x32.png                 | Bin 0 -> 1841 bytes
 docs/_static/logo-xen-reverse.svg                  | 363 +++++++++++++++++++
 docs/_static/logo-xen.svg                          | 368 ++++++++++++++++++++
 docs/_static/pydata-custom.css                     |  32 ++
 docs/_static/rtd-versions.js                       |  79 +++++
 docs/_static/version-switcher.json                 |   1 +
 docs/conf.py                                       | 387 ++++++++++++++++++++-
 docs/{misc => designs}/cache-coloring.rst          |   4 +-
 docs/designs/claims/accounting.rst                 | 320 +++++++++++++++++
 docs/designs/claims/design.rst                     | 240 +++++++++++++
 docs/designs/claims/domain-install-claims.mmd      |  28 ++
 docs/designs/claims/domain-install-claims.rst      |  10 +
 docs/designs/claims/domain-set-claims.mmd          |  27 ++
 docs/designs/claims/domain-set-claims.rst          |  10 +
 .../claims/domain-validate-claim-request.mmd       |  38 ++
 .../claims/domain-validate-claim-request.rst       |  13 +
 docs/designs/claims/implementation.rst             | 313 +++++++++++++++++
 docs/designs/claims/index.rst                      |  21 ++
 docs/designs/claims/installation.rst               | 133 +++++++
 docs/designs/claims/invariants.mmd                 |  19 +
 docs/designs/claims/protection.rst                 | 205 +++++++++++
 docs/designs/claims/redeeming.rst                  |  53 +++
 docs/designs/claims/terminology.rst                | 181 ++++++++++
 docs/designs/index.rst                             |  19 +
 docs/designs/launch/hyperlaunch.rst                |   4 +-
 docs/designs/launch/index.rst                      |  10 +
 docs/designs/nested-svm-cpu-features.md            |   8 +-
 .../{ => orphaned}/non-cooperative-migration.md    |   0
 docs/designs/{ => orphaned}/qemu-deprivilege.md    |   0
 docs/faq.rst                                       |   4 +-
 docs/glossary.rst                                  |   6 +
 docs/guest-guide/dom/DOMCTL-claims-get-data.mmd    |  24 ++
 docs/guest-guide/dom/DOMCTL-claims-set-data.mmd    |  40 +++
 .../guest-guide/dom/DOMCTL_claim_memory-seqdia.mmd |  16 +
 .../dom/DOMCTL_claim_memory-workflow.mmd           |  25 ++
 docs/guest-guide/dom/get_memory_claims.rst         |  47 +++
 docs/guest-guide/dom/index.rst                     |  15 +
 docs/guest-guide/dom/set_memory_claims.rst         |  97 ++++++
 docs/guest-guide/index.rst                         |  27 +-
 docs/guest-guide/mem/XENMEM_claim_pages.rst        |  92 +++++
 docs/guest-guide/mem/index.rst                     |  12 +
 docs/hypervisor-guide/index.rst                    |  18 +-
 docs/index.rst                                     |  18 +-
 docs/requirements.txt                              |   6 +
 46 files changed, 3313 insertions(+), 48 deletions(-)
---
base-commit: 43574145f7b2b9ac89d0b59d7ddb7f2781ddb279
change-id: 20261211-claims-docs-v8-09b44b4361ce

Best regards,
--  
Bernhard Kaindl <xen-devel@bernhard.kaindl.dev>




