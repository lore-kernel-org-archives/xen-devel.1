Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81239606A32F
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=TpmkgobJ
Received: from list by lists.xenproject.org with outflank-mailman.1514414.1705547 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwE-0005AA-R1; Fri, 04 Dec 2026 14:07:02 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514414.1705547; Fri, 04 Dec 2026 14:07:02 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwE-00058p-Fm; Fri, 04 Dec 2026 14:07:02 +0000
Received: by outflank-mailman (input) for mailman id 1514414;
 Fri, 04 Dec 2026 14:07:00 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612a03000feca@swg.vates.tech>)
 id 1xZTwC-0004T3-C2
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:07:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTwB-000CKy-Oz
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:59 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612a03000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-28
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:59 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612a03000feca@swg.vates.tech>)
 id 6b12c8fd-195a-0a2a45060019-b9ff1c239445-6
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:59 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a241612a03000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:56 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id A43C1834DE;
 Fri,  4 Dec 2026 15:06:55 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=rB27zV/89rwQkQrDstEeA96drXxgipPP/zNkF9IspR8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=TpmkgobJWeDrqD+IS5yQlbAuuUUAEDVoh7Xbq8wx/qHvBLs20cfJbWP8FY70Bl8W/OY6LgxaS
 cEOrkoRzBNSZ3zGIc+hjfXFMMHbZGH04FEGP9zHuiSbaI7xpWijLJM9m8vJ5LnSf7VQ5F1LfwoZ
 nQyuRTY5Ho1d16yFJJ1JHwjl97T3J/s0afLjqqr8tT45TqEgfkLwlpr72k9y9iu94lZJ7gycs7u
 mdodi9zXD62cDk9fvoZzRLoWIY0kdB6ha17MHk/WDwZSxfgNrSfrUqQubd+4g6yl+GHl078XfGh
 PqdGWsYOaMi/QgvUE+6BuFBqK67qQYGuJrWyL63wVJXA==
X-Zone-Loop: 7f9a1f86e0319d11d0a13d6b5eadfd82564537ebe9c5
x-campaign-type: default
x-transaction-id: 4684885e-91d9-45c7-9e74-9ab2cce64c77
x-swg-uid: 01-59422499-e237-4030-a1d5-ad12760362aa
X-Mailer: Sweego
Message-ID:
 <1796393216.8631fc262581453bbf619ec5b2062170.1a241612a03000feca@vates.tech>
x-swg-bid: 1796393216.8631fc262581453bbf619ec5b2062170.1a241612a03000feca
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Julian Vetter <julian.vetter@vates.tech>
To: Andrew Cooper <andrew.cooper3@citrix.com>,
	xen-devel@lists.xenproject.org
Cc: Doug Goldstein <cardoe@cardoe.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Andrii Sultanov <andriy.sultanov@vates.tech>,
	Guillaume Thouvenin <guillaume.thouvenin@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Julian Vetter <julian.vetter@vates.tech>
Subject: [PATCH v2 9/9] automation: run tools/tests on the Xilinx arm64 hardware
Date: Fri,  4 Dec 2026 15:06:44 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3e1.3b56c8e899104d0.1a24161283c.ab8e18391d4a4c73=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393216060
X-purgate-ID: tlsNG-16d1c6/1796393219-FC60277B-924A4759/0/0
X-purgate-type: clean
X-purgate-size: 1806
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3e1.3b56c8e899104d0.1a24161283c.ab8e18391d4a4c73=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Add the xilinx-tools-tests-arm64-gcc-debug job, which runs the
tools-tests variant of xilinx-smoke-dom0less-arm64=2Esh=2E Also collect
tests-junit=2Exml in the artifacts of the Xilinx arm64 jobs, and pass it
to GitLab as the JUnit report of the new job=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch
---
 automation/gitlab-ci/test=2Eyaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/automation/gitlab-ci/test=2Eyaml b/automation/gitlab-ci/test=
=2Eyaml
index b7c8f64729=2E=2Edb6a6f2237 100644
--- a/automation/gitlab-ci/test=2Eyaml
+++ b/automation/gitlab-ci/test=2Eyaml
@@ -108,6 +108,7 @@
       - smoke=2Eserial
       - '*=2Elog'
       - '*=2Edtb'
+      - tests-junit=2Exml
     when: always
   rules:
     - if: $CI_JOB_NAME =3D~ $SELECTED_JOBS_ONLY && $XILINX_JOBS =3D=3D "t=
rue"
@@ -237,6 +238,17 @@ xilinx-smoke-dom0less-arm64-gcc-debug-gem-passthrough=
:
     - *arm64-test-needs
     - alpine-3=2E24-arm64-gcc-debug
=20
+xilinx-tools-tests-arm64-gcc-debug:
+  extends: =2Exilinx-arm64
+  script:
+    - =2E/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh tools-tests=
 2>&1 | tee ${LOGFILE}
+  artifacts:
+    reports:
+      junit: tests-junit=2Exml
+  needs:
+    - *arm64-test-needs
+    - alpine-3=2E24-arm64-gcc-debug
+
 xilinx-smoke-dom0-x86_64-gcc-debug:
   extends: =2Exilinx-x86_64
   script:
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3e1.3b56c8e899104d0.1a24161283c.ab8e18391d4a4c73=---

