Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EB3606A6A2
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 09:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=OcM0E4Vg
Received: from list by lists.xenproject.org with outflank-mailman.1523549.1710309 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxD0-0007Ir-Lv; Fri, 11 Dec 2026 09:46:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523549.1710309; Fri, 11 Dec 2026 09:46:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbxD0-0007Id-GR; Fri, 11 Dec 2026 09:46:34 +0000
Received: by outflank-mailman (input) for mailman id 1523549;
 Fri, 11 Dec 2026 09:46:33 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@swg.vates.tech>)
 id 1xbxCz-000739-3t
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 09:46:33 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbxCy-008bat-6I
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 10:46:32 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@swg.vates.tech>)
 id 6b1bc670-e002-0a2a0a5209dd-0a2a4505a5d2-26
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:32 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@swg.vates.tech>)
 id 6b1bc677-4cb1-0a2a45050019-b9ff1c12ac09-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 10:46:32 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2647f129d000607d.00b for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 11 Dec 2026 09:46:19 +0000
Received: from leducb.tail4c4a28.ts.net (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 80064834D8;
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
 q=dns/txt; s=selector1; bh=CabXIzSVhy1Uytk97LQUzCydclRecqjefvQC06EJODI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=OcM0E4VgOtuUbMei79tZjdTVMNY3AGTrEfnWnNHiM5m3NXWcISbgByxOE+1qSDRD+0DzQNSqZ
 Y2LDf+ONqN+2xFkqizjYgKtgqn+oSUHla7Z3guNJGdOlZoxsU8JWoCcOFODydnYBcVAsjRgHMo5
 f4h3Svra2Nqki31HoCS3h3mYYmKIVjKbgbB1bdqSIf6OYY4yMaN6SogtZYpouaDPCTgB4+XaeJR
 bzMvUwnfUFD3XSHdwDl9Uf23r4OL0wLx8srT0+s7ldyMDyLxZ5Lu59Ezr87LC7pgEwKZsTsoWlG
 MLmDwQxlG8ULGSH9RVTdaQpMD6yTjH0DbY2TFmQjBjuw==
X-Zone-Loop: 78b9dd835e00213788d25c76230402d2d2dc46426474
x-campaign-type: default
x-transaction-id: ed94542a-1352-4fb0-8a87-694adb1280f8
x-swg-uid: 01-c0ae25cc-9837-4f08-bdc9-b480c7e9d835
X-Mailer: Sweego
Message-ID:
 <1796982379.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d@vates.tech>
x-swg-bid: 1796982379.8631fc262581453bbf619ec5b2062170.1a2647f129d000607d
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
Subject: [PATCH v4 6/7] CI: add a riscv64 smoke test job using the QTB console-test
Date: Fri, 11 Dec 2026 10:46:11 +0100
In-Reply-To: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
References: <1796982117.8631fc262581453bbf619ec5b2062170.1a2647b1343000607d@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796978644; l=2490; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=pclTQSpMCXUYy/dVn3dAH9VruZqfUPZNvs5ZE/yJqow=; b=sg5PiGwRicqxIvzkBP7ez5SALF98tSTeaRtjE7vq0EWLaFUPOrm+oACJUfeDGrd7zlG2qhMyL 691gkMN9xrQAN/J+nc4zyxzBPtOjStB9qhbWKlSxxaNeYSoQHoTZR/3
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796982378782
X-purgate-ID: tlsNG-c201ff/1796982392-72CB02A1-D4BB8368/0/0
X-purgate-type: clean
X-purgate-size: 2492
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add QTB console-test in CI next to the existing qemu-smoke-riscv64-gcc
job, which is left unchanged.

Add .qemu-qtb-riscv64, a template running the pytest module named by
QTB_TEST in the debian:13-riscv64-qtb container. --binaries-dir points
at the artifacts of the job, Xen from the build job. The per-test logs
are collected under qtb-logs, kept on failure and on success, and the
JUnit report is uploaded so GitLab shows per-test results.

Add qemu-smoke-qtb-riscv64-gcc job on top of it, running test_console.py:
its test boots Xen alone on one pCPU and waits for "All set up" on
Xen's console, the same string as the existing qemu-smoke-riscv64-gcc.

Both jobs use Debian's QEMU and its bundled OpenSBI.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Reviewed-by: Hiago De Franco <hfranco@baylibre.com>
---
Changes in v4:
- Add Reviewed-by from Hiago.
- Drop the Assisted-by: tag, which has been removed from the contribution
  rules.
---
Changes in v3:
- Add the QTB job next to qemu-smoke-riscv64-gcc instead of replacing it,
  the drop moves to its own patch.
- Rename the template and job with "qtb".
- Run pytest and upload its JUnit report.
- Use the container from xen.git, drop ARTIFACTS_REGISTRY.
---
 automation/gitlab-ci/test.yaml | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/automation/gitlab-ci/test.yaml b/automation/gitlab-ci/test.yaml
index b7c8f64729..24735b4aa4 100644
--- a/automation/gitlab-ci/test.yaml
+++ b/automation/gitlab-ci/test.yaml
@@ -84,6 +84,26 @@
   tags:
     - x86_64
 
+.qemu-qtb-riscv64:
+  extends: .test-jobs-common
+  variables:
+    CONTAINER: debian:13-riscv64-qtb
+  script:
+    - python3 -m pytest
+      "automation/scripts/qtb/riscv/tests/${QTB_TEST}"
+      -p no:cacheprovider
+      --log-dir qtb-logs
+      --binaries-dir "${CI_PROJECT_DIR}/binaries"
+      --junitxml tests-junit.xml
+  artifacts:
+    paths:
+      - qtb-logs
+    reports:
+      junit: tests-junit.xml
+    when: always
+  tags:
+    - x86_64
+
 .qemu-ppc64le:
   extends: .test-jobs-common
   variables:
@@ -808,6 +828,13 @@ qemu-smoke-riscv64-gcc:
   needs:
     - debian-13-riscv64-gcc-debug
 
+qemu-smoke-qtb-riscv64-gcc:
+  extends: .qemu-qtb-riscv64
+  variables:
+    QTB_TEST: test_console.py
+  needs:
+    - debian-13-riscv64-gcc-debug
+
 qemu-smoke-ppc64le-powernv9-gcc:
   extends: .qemu-ppc64le
   script:

-- 
2.56.1


