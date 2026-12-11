Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F91606A32E
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=JTPzsToB
Received: from list by lists.xenproject.org with outflank-mailman.1523545.1710272 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCs-0006MO-LZ; Fri, 11 Dec 2026 09:46:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523545.1710272; Fri, 11 Dec 2026 09:46:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxCs-0006MD-Hg; Fri, 11 Dec 2026 09:46:26 +0000
Received: by outflank-mailman (input) for mailman id 1523545;
 Fri, 11 Dec 2026 09:46:25 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) id 1xbxCr-0006Jh-64
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:25 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxCq-00BTZ0-Ik
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:24 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d@swg.vates.tech>)
 id 6b1bc663-8faa-0a2a0a5109dd-0a2a45019d0a-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:24 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d@swg.vates.tech>)
 id 6b1bc670-5bcc-0a2a45010019-b9ff1c228837-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:24 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f0a39000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:17 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 2E99F834E3;
 Fri, 11 Dec 2026 10:46:16 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=IvBSq3+VSeaxX29WxhsimHhkLcnZL1I01Bo0qxLUg+k=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=JTPzsToBYT+6cG2B4OXMc85XVgKWpurtIFNg5+z04yzQQrttqzYK4MRLwanwm0g/9UQ7mHJIB
 oOYYB9LBlemYGvF4D6GKi+Or6eSRjSXUkH8Y++xDqXTaoaP/q/zJDnLRkjohwPRJ9HlC6pfY9BC
 eYHj/peF43zwbju1PjrkA1Z7uivt6wRc/jCPWtBbiWeD2j4WCBLeLoqAmXjlA7WGVVaKdUP7z6V
 gsNDyqspviG3dME4+95Zytslb6T357BeL6JcCERwioqVjljZN5ZJyo+C5qFk+BeWG6bT1aCTzOZ
 eWU+eD4/xIWXzEyMbGApWBZS28Fq/V9XS+oXNGD4YqGw==
X-Zone-Loop: 59a50d5d1e9f5068336f02e2f972a6d9cb22e9a0d478
x-campaign-type: default
x-transaction-id: 6c99726b-fce3-4556-964f-af9d708c8bd4
x-swg-uid: 01-68f2c548-53c8-416d-9f6a-84d5dc626617
X-Mailer: Sweego
Message-ID:
 <1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d@vates.tech>
x-swg-bid: 1796982377.8631fc262581453bbf619ec5b2062170.1a2647f0a39000607d
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>,
	Alejandro Vallejo <alejandro.garciavallejo@amd.com>,
	Zhang Zheng <zhangzheng@iscas.ac.cn>,
	Denis Mukhin <dmukhin@ford.com>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jbeulich@suse.com>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
	Hiago De Franco <hfranco@baylibre.com>
Subject: [PATCH v4 2/7] CI: add a Debian 13 riscv64 QTB container
Date: Fri, 11 Dec 2026 10:46:07 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=4346; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=GUxeJeQyp6h/0PEHv5pFx/Sr7J6xg+PkPYwIiADVaKA=; b=YL5qVNktZc8Cnr7PeKK3Ib6jFO/jztwJv7xl5D7Zt3/G0UYoMOrWfGcrQA0fg+18DT6n8Wjkt dhHxL7tWGzdBJPkqvN3immIHWVhVhB2vR3V7gBCeLJnMnavd1cnetqI
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982376446
X-purgate-ID: tlsNG-d62444/1796982384-BD8E95FD-06F2E3C7/10/63158204843
X-purgate-type: spam
X-purgate-size: 4348
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The riscv64 QTB tests use QTB (QEMU Test Bench) Python package. QTB is part
of AMD's work on the 'safety' branch [1] of their QEMU fork and is not
upstream in QEMU yet. The tests also need pytest and qemu-system-riscv64.

Add debian:13-riscv64-qtb, a Debian Trixie container with those packages
and the QTB package installed from the python/ directory of AMD's QEMU
fork, at the commit pinned by QEMU_REPO/QEMU_COMMIT. Make it available to
containerize script as trixie-riscv64-qtb.

QTB depends on pexpect, ptyprocess, pygdbmi and qemu.qmp. Rather than
fetching them from PyPI, install them from the wheels vendored in the
python/wheels/ directory of the same fork commit, with pip --no-index.

[1] https://gitlab.com/xen-project/people/amd/qemu/-/tree/safety?ref_type=heads

Suggested-by: Stefano Stabellini <sstabellini@kernel.org>
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Tested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Reviewed-by: Denis Mukhin <dmukhin@ford.com>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
The CI jobs running the tests in this container come in a later patch.
The resulting Docker image needs to be built and pushed to the GitLab
registry.
---
Changes in v4:
- Drop python3-minimal, as python3-pip already includes it.
- Reformat the comment as requested in review.
- Add Reviewed-by from Oleksii, Denis and Hiago, and Tested-by from
  Oleksii.
- Drop the Assisted-by: tag, which has been removed from the contribution
  rules.
---
Changes in v3:
- Move the container from test-artifacts to xen.git (automation/build/),
  renamed debian:13-riscv64-qtb.
- Install the QTB dependencies from the wheels vendored in the fork, with
  pip --no-index.
- Add pytest, drop jinja2, yaml and device-tree-compiler.
- Comment that the pinned commit is the tip of the safety branch.
- Reword the commit title and message.
---
 automation/build/debian/13-riscv64-qtb.dockerfile | 47 +++++++++++++++++++++++
 automation/scripts/containerize                   |  1 +
 2 files changed, 48 insertions(+)

diff --git a/automation/build/debian/13-riscv64-qtb.dockerfile b/automation/build/debian/13-riscv64-qtb.dockerfile
new file mode 100644
index 0000000000..e3b6b1986c
--- /dev/null
+++ b/automation/build/debian/13-riscv64-qtb.dockerfile
@@ -0,0 +1,47 @@
+# syntax=docker/dockerfile:1
+FROM --platform=linux/amd64 debian:trixie-slim
+LABEL maintainer.name="The Xen Project"
+LABEL maintainer.email="xen-devel@lists.xenproject.org"
+
+ENV DEBIAN_FRONTEND=noninteractive
+
+ARG QEMU_REPO=https://gitlab.com/xen-project/people/amd/qemu.git
+# Tip of the safety branch
+ARG QEMU_COMMIT=24cd7e5c0d7e4db8e651f091d0b9da2e7c58dbab
+
+RUN <<EOF
+#!/bin/bash
+    set -eu
+
+    useradd --create-home user
+
+    apt-get update
+
+    DEPS=(
+        # Base environment
+        ca-certificates
+        git
+        python3-pip
+        python3-pytest
+        python3-setuptools
+
+        # QEMU for the tests
+        qemu-system-riscv64
+    )
+
+    apt-get -y --no-install-recommends install "${DEPS[@]}"
+
+    # QTB framework
+    git init /tmp/qemu
+    git -C /tmp/qemu fetch --depth 1 "$QEMU_REPO" "$QEMU_COMMIT"
+    git -C /tmp/qemu checkout FETCH_HEAD
+
+    pip install --break-system-packages --no-index --no-build-isolation \
+                --find-links /tmp/qemu/python/wheels "/tmp/qemu/python[qtb]"
+
+    rm -rf /tmp/qemu
+    rm -rf /var/lib/apt/lists/*
+EOF
+
+USER user
+WORKDIR /build
diff --git a/automation/scripts/containerize b/automation/scripts/containerize
index 8a175fcd0b..67c9e241c4 100755
--- a/automation/scripts/containerize
+++ b/automation/scripts/containerize
@@ -33,6 +33,7 @@ case "_${CONTAINER}" in
     _trixie-ppc64le) CONTAINER="${BASE}/debian:13-ppc64le" ;;
     _bookworm-riscv64) CONTAINER="${BASE}/debian:12-riscv64" ;;
     _trixie-riscv64) CONTAINER="${BASE}/debian:13-riscv64" ;;
+    _trixie-riscv64-qtb) CONTAINER="${BASE}/debian:13-riscv64-qtb" ;;
     _bookworm-x86_64-gcc-ibt) CONTAINER="${BASE}/debian:12-x86_64-gcc-ibt" ;;
     _bookworm|_bookworm-x86_64) CONTAINER="${BASE}/debian:12-x86_64" ;;
     _trixie-x86_64|_) CONTAINER="${BASE}/debian:13-x86_64" ;;

-- 
2.56.1


