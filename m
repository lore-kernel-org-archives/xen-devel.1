Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D131606A696
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=svzHs4Yi
Received: from list by lists.xenproject.org with outflank-mailman.1523551.1710318 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxD1-0007Yo-VJ; Fri, 11 Dec 2026 09:46:35 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523551.1710318; Fri, 11 Dec 2026 09:46:35 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxD1-0007YS-QC; Fri, 11 Dec 2026 09:46:35 +0000
Received: by outflank-mailman (input) for mailman id 1523551;
 Fri, 11 Dec 2026 09:46:34 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@swg.vates.tech>)
 id 1xbxD0-0007J1-PK
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:34 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxD0-005rzR-5U
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:34 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@swg.vates.tech>)
 id 6b1bc678-2eae-0a2a0a5409dd-0a2a4502d332-6
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:34 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@swg.vates.tech>)
 id 6b1bc676-4900-0a2a45020019-b9ff1c23a567-4
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:34 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f1421000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:19 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id DC42981E26;
 Fri, 11 Dec 2026 10:46:18 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=fv8TI/XdqMqaRrt/sxgGPQgV9JhcxR7vbK9lx+i2pvo=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=svzHs4YicDbuQUtqr9tL0vbv/GEBj1B4PwozjQH0Lf9ZyQr2+tnYaWYk+/zjsYnTCg58lYlWN
 SmvEJrG/pwohK8HZJqPPSsPy0jRGE9CejIX/fB4oSUmtsOCteDH70Ojahf9iAzuhnh7ggEajTSq
 z33KdZC2RFQ9dK4BD+z8lnyYLUT3qrj61wtv9KVty3tyYEsktqVyGB/F5BuYpJGo4OcNYzD1d2A
 6+UOFiNFFUc3yKFMv7wjBC6rGNEhEqBImEyOJMjgOFqUxm99kBiKUuRUL7378XEzvYztDV4i9v5
 ZtCSbkMXlF7fb6Y04BloQa3NnlmP3Jy6fWKCaGbadS3g==
X-Zone-Loop: 7d7a45bac908bcb4093db22c0a895f7a0b128d7ca0ea
x-campaign-type: default
x-transaction-id: 9cc40f79-30e9-458e-98c7-1854274182f3
x-swg-uid: 01-ff9881dd-c7de-4b6a-aeed-685696353c95
X-Mailer: Sweego
Message-ID:
 <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d@vates.tech>
x-swg-bid: 1796982379.8631fc262581453bbf619ec5b2062170.1a2647f1421000607d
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
Subject: [PATCH v4 7/7] CI: drop the riscv64 expect-based smoke test
Date: Fri, 11 Dec 2026 10:46:12 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=2729; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=ztGtY4aLnRsIcuyCJPw6oiarzt4ZWxAr41WjkJYK6bA=; b=HcK5tJoa4TPyDXjoHxp8ZZxUmMOp1dX424V9NPhHeC0BudKsyMGW2budnh5EmyzvZ71dnWFCa 9JUhLgwSfL2BQiDihAZ3ZMlZnjcKs1vS0a6AHk7lYRkBb0w1jPHsevG
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982379169
X-purgate-ID: tlsNG-720697/1796982394-33B9F6C6-C3C765A0/0/0
X-purgate-type: clean
X-purgate-size: 2731
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qemu-smoke-qtb-riscv64-gcc boots Xen alone and waits for the same
"All set up" string on Xen's console as qemu-smoke-riscv64-gcc, so the
latter is redundant.

Drop qemu-smoke-riscv64-gcc, its .qemu-riscv64 template and
automation/scripts/qemu-smoke-riscv64.sh, which has no caller left.

Kept as a separate patch so it can be deferred until the QTB job has
proven itself.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
The debian:13-riscv64 container still installs qemu-system-riscv64 and
expect for the test phase, although nothing tests in it anymore. As it
needs a rebuild, dropping them is left to a follow-up if needed.
---
Changes in v4:
- Add Reviewed-by from Hiago.
- Drop the Assisted-by: tag, which has been removed from the contribution
  rules.
---
Changes in v3:
- New patch, split out of v2 "CI: run the riscv64 smoke test via QTB
  framework console-test".
---
 automation/gitlab-ci/test.yaml           | 20 --------------------
 automation/scripts/qemu-smoke-riscv64.sh | 19 -------------------
 2 files changed, 39 deletions(-)

diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
index 24735b4aa4..8048ce7efc 100644
--- a/automation/gitlab-ci/test.yaml
+++ b/automation/gitlab-ci/test.yaml
@@ -71,19 +71,6 @@
   variables:
     TEST_TIMEOUT_OVERRIDE: 120
 
-.qemu-riscv64:
-  extends: .test-jobs-common
-  variables:
-    CONTAINER: debian:13-riscv64
-    LOGFILE: qemu-smoke-riscv64.log
-  artifacts:
-    paths:
-      - smoke.serial
-      - '*.log'
-    when: always
-  tags:
-    - x86_64
-
 .qemu-qtb-riscv64:
   extends: .test-jobs-common
   variables:
@@ -821,13 +808,6 @@ qemu-xtf-argo-x86_64-gcc-debug:
   needs:
     - alpine-3.24-x86_64-gcc-debug
 
-qemu-smoke-riscv64-gcc:
-  extends: .qemu-riscv64
-  script:
-    - ./automation/scripts/qemu-smoke-riscv64.sh 2>&1 | tee ${LOGFILE}
-  needs:
-    - debian-13-riscv64-gcc-debug
-
 qemu-smoke-qtb-riscv64-gcc:
   extends: .qemu-qtb-riscv64
   variables:
diff --git a/automation/scripts/qemu-smoke-riscv64.sh b/automation/scripts/qemu-smoke-riscv64.sh
deleted file mode 100755
index c0b1082a08..0000000000
--- a/automation/scripts/qemu-smoke-riscv64.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-#!/bin/bash
-
-set -ex -o pipefail
-
-# Run the test
-rm -f smoke.serial
-
-export TEST_CMD="qemu-system-riscv64 \
-    -M virt,aia=aplic-imsic \
-    -cpu rv64,svpbmt=on \
-    -smp 1 \
-    -nographic \
-    -m 2g \
-    -kernel binaries/xen"
-
-export TEST_LOG="smoke.serial"
-export PASSED="All set up"
-
-./automation/scripts/console.exp |& sed 's/\r\+$//'

-- 
2.56.1


