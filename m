Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB613606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=neRVkSwX
Received: from list by lists.xenproject.org with outflank-mailman.1514413.1705530 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwD-0004di-6g; Fri, 04 Dec 2026 14:07:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514413.1705530; Fri, 04 Dec 2026 14:07:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwC-0004cI-RH; Fri, 04 Dec 2026 14:07:00 +0000
Received: by outflank-mailman (input) for mailman id 1514413;
 Fri, 04 Dec 2026 14:06:59 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416127ce000feca@swg.vates.tech>)
 id 1xZTwB-0004Mr-OX
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTwB-005QVd-4t
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:59 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416127ce000feca@swg.vates.tech>)
 id 6b12c8fa-bab6-0a2a0a5309dd-0a2a4501ea1c-32
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:59 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416127ce000feca@swg.vates.tech>)
 id 6b12c902-5bcc-0a2a45010019-b9ff1c12a19d-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:59 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2416127ce000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:55 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 1B892834C5;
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
 q=dns/txt; s=selector1; bh=tqtI2QwlSJWu1r1HbHFGzjO7bqFWbHVTa1DYpmcOpVw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=neRVkSwXsGeEOkuIN7oyX84wRj3qSvH42uA+sbF2fDFT0oXdixhDYOxdvH0Q98eFTof2kiRj8
 7L+5JYokHiRJGVX3Rfq9wZaS95xSDb/mQxfQ0NifHK6DYoj+mThcR4Beqcshyb5YIr3cchpt/T0
 /l3xqgpE2BCwRGz+qaEBIc8iBdzVCwhL609qDgTPVhr5aP91WJ46yA1Ehtao/hsDjNw5A555bK9
 GoWYeG0sQWfsmFK7ZINZHRZr6na60g827W2+UAUaUt/uhXu8WKGnA8EJPkx2OC9Tc9Lj3MHDFgk
 rH+yU6p+rV9DkfHszaNeXsvTKHFyKT9RPAUQcwSeicYg==
X-Zone-Loop: 29abb7e553d491c8f2e14574221a3f1905c84ab96093
x-campaign-type: default
x-transaction-id: 43d42de0-da92-4a0c-9932-d3fb68a65365
x-swg-uid: 01-cddaea4a-d24e-482c-8c02-391102d477d2
X-Mailer: Sweego
Message-ID:
 <1796393216.8631fc262581453bbf619ec5b2062170.1a2416127ce000feca@vates.tech>
x-swg-bid: 1796393216.8631fc262581453bbf619ec5b2062170.1a2416127ce000feca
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
Subject: [PATCH v2 8/9] automation: add a tools-tests variant to the Xilinx arm64 script
Date: Fri,  4 Dec 2026 15:06:43 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3e0.4eb669af3bd6ac59.1a24161260e.15612471b35c0591=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393215502
X-purgate-ID: tlsNG-d62444/1796393219-4C9575FD-1A680796/0/0
X-purgate-type: clean
X-purgate-size: 4244
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3e0.4eb669af3bd6ac59.1a24161260e.15612471b35c0591=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The tests from tools/tests/* are only run on x86 hardware, by the
*-tools-tests-{pv,pvh}-x86_64-* CI jobs=2E Currently nothing runs them on
Arm=2E So, add a tools-tests variant to xilinx-smoke-dom0less-arm64=2Esh, =
to
run them on the Xilinx ZCU102 board=2E

The variant boots dom0 only, without a domU=2E Like on the x86 runners,
dom0 runs the tests with automation/scripts/run-tools-tests=2E As there is
no network access to the board, dom0 prints the JUnit report on the
console, which gets extracted from the log afterwards=2E

The domains created by test-mem-claim, test-paging-mempool and
test-resource have no P2M pool on Arm, so these tests would fail=2E
Exclude them for now=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v8:
- New patch
---
 =2E=2E=2E/scripts/xilinx-smoke-dom0less-arm64=2Esh    | 45 ++++++++++++++=
++++-
 1 file changed, 43 insertions(+), 2 deletions(-)

diff --git a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh b/automat=
ion/scripts/xilinx-smoke-dom0less-arm64=2Esh
index 0060bdbd9b=2E=2Efdf3c477df 100755
--- a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
+++ b/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
@@ -5,9 +5,12 @@ set -ex -o pipefail
 # One of:              Testing:
 #  - (none)              dom0less domU, ping dom0 via a vif
 #  - gem-passthrough     dom0less domU, ping the gateway via a passed thr=
ough GEM
+#  - tools-tests         Run tests from tools/tests/* in dom0
 test_variant=3D$1
=20
 ### defaults
+failed=3D
+junit=3D
 dom0_check=3D
 domU_check=3D
 domU_passthrough_dtb=3D
@@ -52,6 +55,31 @@ echo \"${passed}\"
         domU_passthrough_path=3D"/amba/ethernet@ff0e0000"
         ;;
=20
+    ### test: tools-tests
+    "tools-tests")
+        passed=3D"test passed"
+        failed=3D"test failed"
+
+        # The domains these tests create on Arm have no P2M pool, so the
+        # tests fail=2E Exclude them until that is resolved=2E
+        tools_tests_exclude=3D"test-mem-claim test-paging-mempool test-re=
source"
+
+        # Print the JUNIT output to the console=2E
+        junit=3D1
+        dom0_check=3D"
+if /root/run-tools-tests /usr/lib/xen/tests /tmp/tests-junit=2Exml ${tool=
s_tests_exclude}; then
+    result=3D\"${passed}\"
+else
+    result=3D\"${failed}\"
+fi
+
+echo '@@@ JUNIT BEGIN'
+cat /tmp/tests-junit=2Exml
+echo '@@@ JUNIT END'
+echo \"\${result}\"
+"
+        ;;
+
     *)
         echo "Unrecognised test_variant '${test_variant}'" >&2
         exit 1
@@ -83,7 +111,8 @@ cat binaries/xen-tools=2Ecpio=2Egz >> binaries/dom0-roo=
tfs=2Ecpio=2Egz
 # test-local configuration
 mkdir -p rootfs
 cd rootfs
-mkdir -p etc/local=2Ed
+mkdir -p etc/local=2Ed root
+cp -a =2E=2E/automation/scripts/run-tools-tests root/
 echo "#!/bin/bash
=20
 bash /etc/init=2Ed/xencommons start
@@ -161,7 +190,7 @@ set +e
 stty -F ${SERIAL_DEV} 115200 -echo
=20
 # Capture test result and power off board before exiting=2E
-export PASSED=3D"${passed}"
+export PASSED=3D"${passed}${failed:+|${failed}}"
 export BOOT_MSG=3D"Latest ChangeSet: "
 export LOG_MSG=3D"Welcome to Alpine Linux"
 export TEST_CMD=3D"cat ${SERIAL_DEV}"
@@ -170,4 +199,16 @@ export TEST_LOG=3D"smoke=2Eserial"
 =2E/automation/scripts/console=2Eexp |& sed 's/\r\+$//'
 TEST_RESULT=3D$?
 sh "/scratch/gitlab-runner/zcu102=2Esh" 2
+
+if [ -n "${junit}" ]; then
+    # Extract the JUnit report from the console=2E
+    sed -e 's/\r\+$//' -e '1,/^@@@ JUNIT BEGIN$/d' -e '/^@@@ JUNIT END$/,=
$d' \
+        smoke=2Eserial | grep -v -e '^(XEN)' -e '^$' > tests-junit=2Exml
+fi
+
+# console=2Eexp also stops on the failure message=2E
+if [ -n "${failed}" ] && ! grep -q "^${passed}$" <(sed 's/\r\+$//' smoke=
=2Eserial); then
+    TEST_RESULT=3D1
+fi
+
 exit ${TEST_RESULT}
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3e0.4eb669af3bd6ac59.1a24161260e.15612471b35c0591=---

