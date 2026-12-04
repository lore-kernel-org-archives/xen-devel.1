Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA595606A330
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=AYOVPTdF
Received: from list by lists.xenproject.org with outflank-mailman.1514410.1705513 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwB-0004Pf-TZ; Fri, 04 Dec 2026 14:06:59 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514410.1705513; Fri, 04 Dec 2026 14:06:59 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwB-0004P9-O5; Fri, 04 Dec 2026 14:06:59 +0000
Received: by outflank-mailman (input) for mailman id 1514410;
 Fri, 04 Dec 2026 14:06:58 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a24161214c000feca@swg.vates.tech>)
 id 1xZTw9-0003vp-Vc
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw9-000CKy-CK
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:57 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a24161214c000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-12
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:57 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a24161214c000feca@swg.vates.tech>)
 id 6b12c8fd-195a-0a2a45060019-b9ff1c239445-5
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:57 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a24161214c000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:54 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3D15C82279;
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
 q=dns/txt; s=selector1; bh=dcurdj6EQqBBFtmTo1iHVYL1LfmdLM3SEFZz1+EjkHw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=AYOVPTdFbVXcG8oOpTTMk5Vp80XOlEvANSgNd/hjYuVDwATki8GespAtIbDxaKkb6d3/hCyIZ
 XUlaPn6LTu0mnFK0gS3dxSiAcRsjtSCJXKa48Crl6/tbnFl9c+EADYSQElxuCkdrV9rtQpEY+sm
 6yIGVN2pB29CAuxufCNVqT77IENFvuQyQVYuL1HqIqMwkBa3+IzRp75ZfFHZCO6tS/Gx9UGNvCy
 iaEyZ2S9uKeLKKDEawdbaRBQfMsVQozLdbozNSmmsGt2h04xLK3nqiFwX0XO+oWZBHl3qD7AYut
 yMq6WqIFk98I49Gb4jpNgP/1XmXVwx/Bws/ilv9HxOgw==
X-Zone-Loop: 2c8e2024cb3731349555e67d790327bbe520a4778b76
x-campaign-type: default
x-transaction-id: decb2414-17b3-4ff8-8218-163292c0b261
x-swg-uid: 01-39d1154b-8c85-4996-8f4c-9dfcdbffd553
X-Mailer: Sweego
Message-ID:
 <1796393214.8631fc262581453bbf619ec5b2062170.1a24161214c000feca@vates.tech>
x-swg-bid: 1796393214.8631fc262581453bbf619ec5b2062170.1a24161214c000feca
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
Subject: [PATCH v2 5/9] automation: use a case statement for the Xilinx arm64 test variants
Date: Fri,  4 Dec 2026 15:06:40 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3dd.6fa07ba79715ee41.1a241611ed0.72c03e0b7ecfe336=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393213649
X-purgate-ID: tlsNG-16d1c6/1796393217-FE27077B-8A781637/0/0
X-purgate-type: clean
X-purgate-size: 3931
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3dd.6fa07ba79715ee41.1a241611ed0.72c03e0b7ecfe336=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

xilinx-smoke-dom0less-arm64=2Esh checks the test variant in several
places, e=2Eg=2E again for the passthrough settings when writing the
ImageBuilder config=2E

So, like qubes-x86_64=2Esh, select the variant in a single case statement,
which only sets variables, and make the rest of the script act on them=2E
Also reject unknown variants, instead of running with nothing to check=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch
---
 =2E=2E=2E/scripts/xilinx-smoke-dom0less-arm64=2Esh    | 53 +++++++++++++-=
-----
 1 file changed, 36 insertions(+), 17 deletions(-)

diff --git a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh b/automat=
ion/scripts/xilinx-smoke-dom0less-arm64=2Esh
index 61d6c686f7=2E=2E343937d422 100755
--- a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
+++ b/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
@@ -2,11 +2,21 @@
=20
 set -ex -o pipefail
=20
+# One of:              Testing:
+#  - (none)              dom0less domU, ping dom0 via a vif
+#  - gem-passthrough     dom0less domU, ping the gateway via a passed thr=
ough GEM
 test_variant=3D$1
=20
-if [ -z "${test_variant}" ]; then
-    passed=3D"ping test passed"
-    dom0_check=3D"
+### defaults
+dom0_check=3D
+domU_passthrough_dtb=3D
+domU_passthrough_path=3D
+
+case "${test_variant}" in
+    ### test: smoke test
+    "")
+        passed=3D"ping test passed"
+        dom0_check=3D"
 brctl addbr xenbr0
 brctl addif xenbr0 eth0
 ifconfig eth0 up
@@ -14,29 +24,38 @@ ifconfig xenbr0 up
 ifconfig xenbr0 192=2E168=2E0=2E1
 xl network-attach 1 type=3Dvif
 "
-    domU_check=3D"
+        domU_check=3D"
 until ifconfig eth0 192=2E168=2E0=2E2 &> /dev/null && ping -c 10 192=2E16=
8=2E0=2E1; do
     sleep 30
 done
 echo \"${passed}\"
 "
-fi
+        ;;
=20
-if [[ "${test_variant}" =3D=3D "gem-passthrough" ]]; then
-    passed=3D"${test_variant} test passed"
+    ### test: gem-passthrough
+    "gem-passthrough")
+        passed=3D"${test_variant} test passed"
=20
-    # For a passthroughed GEM:
-    # - bring up the network interface
-    # - dynamically assign IP
-    # - ping the default gateway
-    domU_check=3D"
+        # For a passthroughed GEM:
+        # - bring up the network interface
+        # - dynamically assign IP
+        # - ping the default gateway
+        domU_check=3D"
 set -ex
 ifconfig eth0 up
 udhcpc -i eth0 -n
 ping -c 10 \$(ip route | awk '/^default/ {print \$3}')
 echo \"${passed}\"
 "
-fi
+        domU_passthrough_dtb=3D"eth0=2Edtb"
+        domU_passthrough_path=3D"/amba/ethernet@ff0e0000"
+        ;;
+
+    *)
+        echo "Unrecognised test_variant '${test_variant}'" >&2
+        exit 1
+        ;;
+esac
=20
 # DomU rootfs
 cp binaries/rootfs=2Ecpio=2Egz binaries/domU-rootfs=2Ecpio=2Egz
@@ -104,13 +123,13 @@ cp -f binaries/domU-rootfs=2Ecpio=2Egz $TFTP/
 # export dtb to artifacts
 cp $TFTP/mpsoc_smmu=2Edtb =2E
=20
-if [[ "${test_variant}" =3D=3D "gem-passthrough" ]]; then
+if [ -n "${domU_passthrough_dtb}" ]; then
     echo "
-    DOMU_PASSTHROUGH_DTB[0]=3D\"eth0=2Edtb\"
-    DOMU_PASSTHROUGH_PATHS[0]=3D\"/amba/ethernet@ff0e0000\"" >> $TFTP/con=
fig
+    DOMU_PASSTHROUGH_DTB[0]=3D\"${domU_passthrough_dtb}\"
+    DOMU_PASSTHROUGH_PATHS[0]=3D\"${domU_passthrough_path}\"" >> $TFTP/co=
nfig
=20
     # export passthrough dtb to artifacts
-    cp $TFTP/eth0=2Edtb =2E
+    cp $TFTP/${domU_passthrough_dtb} =2E
 fi
=20
 rm -rf imagebuilder
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3dd.6fa07ba79715ee41.1a241611ed0.72c03e0b7ecfe336=---

