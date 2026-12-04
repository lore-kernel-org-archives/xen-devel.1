Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D9A606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=nJtuPkfy
Received: from list by lists.xenproject.org with outflank-mailman.1514411.1705519 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwC-0004Sc-CR; Fri, 04 Dec 2026 14:07:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514411.1705519; Fri, 04 Dec 2026 14:07:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwC-0004S5-14; Fri, 04 Dec 2026 14:07:00 +0000
Received: by outflank-mailman (input) for mailman id 1514411;
 Fri, 04 Dec 2026 14:06:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612365000feca@swg.vates.tech>)
 id 1xZTwA-0003yu-Db
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw9-000CKy-QW
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:57 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612365000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-16
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:57 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241612365000feca@swg.vates.tech>)
 id 6b12c8ff-195a-0a2a45060019-b9ff1c22addb-4
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:57 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a241612365000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:54 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 01DA7823A7;
 Fri,  4 Dec 2026 15:06:53 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=Kos1tkAcnDR5wVofTNWrpdD5kYL8YgDINA+7S3SH+b4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=nJtuPkfyBqT00ifn5xc4qsCFp1jeqDE2T88ZJmMNX2BWVJMCkQwqQ6+d9/F0A3UNihpHFGBGK
 QG85opiq6XXTyIbQrOkBr+d4S8elhA+HUI7qqJP9H7GObWCM0P9aRl49IWMS1W8udI24N9U8XG3
 OSAO1Wv0T8VWs9nQqOZRDQmb/2+db+B/VZ4DFeaJXlBneA7yCOWxqjjPmlk9nAYmdmxONIHWaXz
 lC7PcAZq0MS72WEkXYBeRnUoF1QYW1KX3yhfMgCtxtEmbb8SYcDmAzype593kMYPsNznar5tTk+
 3iG4bEc2VCC10twqSzOAp/Tv2VvHFWEZinJp7wH12ufw==
X-Zone-Loop: 4074c47009be18bce0a357af966c54a1f6b867523a85
x-campaign-type: default
x-transaction-id: f3ce3c5f-faa1-43e4-90ae-3c2e3c91da4e
x-swg-uid: 01-1c244b57-7816-40e3-b839-340d75e75b9e
X-Mailer: Sweego
Message-ID:
 <1796393214.8631fc262581453bbf619ec5b2062170.1a241612365000feca@vates.tech>
x-swg-bid: 1796393214.8631fc262581453bbf619ec5b2062170.1a241612365000feca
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
Subject: [PATCH v2 6/9] automation: allow run-tools-tests to exclude tests
Date: Fri,  4 Dec 2026 15:06:41 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3de.386bb261b58efc3e.1a2416121c3.2c25698117c0f2b6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393214403
X-purgate-ID: tlsNG-16d1c6/1796393217-1F6C877B-5A804D09/0/0
X-purgate-type: clean
X-purgate-size: 2383
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3de.386bb261b58efc3e.1a2416121c3.2c25698117c0f2b6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

As run-tools-tests runs all tests in the directory, a failing test leads
to the whole job to fail, so the other tests can't be used to block
regressions=2E

To fix this, take a list of shell patterns after the JUnit output file,
and report tests whose name matches one of them as skipped instead of
running them=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch
---
 automation/scripts/run-tools-tests | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/automation/scripts/run-tools-tests b/automation/scripts/run-t=
ools-tests
index 15766ca0f0=2E=2E4cb3d278a5 100755
--- a/automation/scripts/run-tools-tests
+++ b/automation/scripts/run-tools-tests
@@ -1,10 +1,15 @@
 #!/bin/bash
=20
 usage() {
-    echo "Usage: $0 tests-dir xml-out"
+    echo "Usage: $0 tests-dir xml-out [exclude-pattern=2E=2E=2E]"
+    echo "Tests whose name matches an exclude-pattern (a shell glob) are"
+    echo "reported as skipped instead of being run=2E"
 }
=20
+tests_dir=3D$1
 xml_out=3D$2
+excludes=3D("${@:3}")
+
 if [ -z "$xml_out" ]; then
   xml_out=3D/dev/null
 fi
@@ -12,7 +17,21 @@ printf '<?xml version=3D"1=2E0" encoding=3D"UTF-8"?>\n'=
 > "$xml_out"
 printf '<testsuites name=3D"tools=2Etests">\n' >> "$xml_out"
 printf ' <testsuite name=3D"tools=2Etests">\n' >> "$xml_out"
 failed=3D
-for f in "$1"/*; do
+for f in "$tests_dir"/*; do
+    excluded=3D
+    for pattern in "${excludes[@]}"; do
+        if [[ "${f##*/}" =3D=3D $pattern ]]; then
+            excluded=3D1
+            break
+        fi
+    done
+    if [ -n "$excluded" ]; then
+        echo "SKIP: $f excluded"
+        printf '  <testcase name=3D"%s">\n' "$f" >> "$xml_out"
+        printf '   <skipped message=3D"excluded"/>\n' >> "$xml_out"
+        printf '  </testcase>\n' >> "$xml_out"
+        continue
+    fi
     if [ ! -x "$f" ]; then
         echo "SKIP: $f not executable"
         continue
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3de.386bb261b58efc3e.1a2416121c3.2c25698117c0f2b6=---

