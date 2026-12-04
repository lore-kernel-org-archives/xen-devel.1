Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE85606A332
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=C45KACh2
Received: from list by lists.xenproject.org with outflank-mailman.1514412.1705521 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwC-0004WF-IP; Fri, 04 Dec 2026 14:07:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514412.1705521; Fri, 04 Dec 2026 14:07:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwC-0004Tv-C7; Fri, 04 Dec 2026 14:07:00 +0000
Received: by outflank-mailman (input) for mailman id 1514412;
 Fri, 04 Dec 2026 14:06:59 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416125a3000feca@swg.vates.tech>)
 id 1xZTwA-00047q-Ud
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTwA-000CKy-BR
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:58 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416125a3000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-22
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:58 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416125a3000feca@swg.vates.tech>)
 id 6b12c8ff-195a-0a2a45060019-b9ff1c22addb-5
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:58 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2416125a3000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:55 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 85C9A82807;
 Fri,  4 Dec 2026 15:06:54 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=Gs2Uf6TrWhWb0qFYJF9lPp/VJtRl7MGnuRzpe2Z4oro=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=C45KACh2KREMv2NSUir2iqBPogLP0L7dvywsS3j4C98vzEU8reYpZNZXFCCKYtWMAXu9f2p1z
 2khsNt1sUgvkIKETWtEq7HUvVAqQN7NaDVTJoggf7P//r0p+pY919lRDH2FS0CHyUOhV8lP9Mhl
 G5opV8ay7XnTG1gSLH97h59EIJy8ElwjaN4G3uT5GJB1nin06u5fzUJfC3r2BsntIRnSn6AtTV1
 1eSqZHPjh8MmGRyMaVjVmvbS36vIm9n5rA+rQ4NIyLeQcGqkTyrDDggmr0GxJmHnolLuVpxxwBT
 oODwcIKA8bED6VjmqImPh8cITsUyHiI0QR7s/FZBw8lQ==
X-Zone-Loop: 613ad1b6090b929f96db63858e6e5feaafcf0e7cbe26
x-campaign-type: default
x-transaction-id: 9a356e38-725c-43ae-8a46-01dcd20a16f1
x-swg-uid: 01-2b56a8b0-3dfd-4c50-9b30-04bb3067711b
X-Mailer: Sweego
Message-ID:
 <1796393215.8631fc262581453bbf619ec5b2062170.1a2416125a3000feca@vates.tech>
x-swg-bid: 1796393215.8631fc262581453bbf619ec5b2062170.1a2416125a3000feca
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
Subject: [PATCH v2 7/9] automation: make the domU of the Xilinx arm64 test optional
Date: Fri,  4 Dec 2026 15:06:42 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3df.6fdf94d7f7801abe.1a2416123db.1688c5442edd5ea6=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393214939
X-purgate-ID: tlsNG-16d1c6/1796393218-FD40B77B-307570D5/0/0
X-purgate-type: clean
X-purgate-size: 3432
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3df.6fdf94d7f7801abe.1a2416123db.1688c5442edd5ea6=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Every variant of xilinx-smoke-dom0less-arm64=2Esh boots a dom0less domU
next to dom0, and runs its check, domU_check, in that domU=2E A variant
that only runs a check in dom0 can't leave the domU out=2E

So, only create the domU if the variant sets domU_check=2E Without it,
no domU rootfs is built, the ImageBuilder config gets NUM_DOMUS=3D0, and
only dom0 boots=2E

The existing variants both set domU_check, so they still boot the domU
as before=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch
---
 =2E=2E=2E/scripts/xilinx-smoke-dom0less-arm64=2Esh    | 45 ++++++++++++--=
-----
 1 file changed, 28 insertions(+), 17 deletions(-)

diff --git a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh b/automat=
ion/scripts/xilinx-smoke-dom0less-arm64=2Esh
index 343937d422=2E=2E0060bdbd9b 100755
--- a/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
+++ b/automation/scripts/xilinx-smoke-dom0less-arm64=2Esh
@@ -9,6 +9,7 @@ test_variant=3D$1
=20
 ### defaults
 dom0_check=3D
+domU_check=3D
 domU_passthrough_dtb=3D
 domU_passthrough_path=3D
=20
@@ -57,21 +58,23 @@ echo \"${passed}\"
         ;;
 esac
=20
-# DomU rootfs
-cp binaries/rootfs=2Ecpio=2Egz binaries/domU-rootfs=2Ecpio=2Egz
+if [ -n "${domU_check}" ]; then
+    # DomU rootfs
+    cp binaries/rootfs=2Ecpio=2Egz binaries/domU-rootfs=2Ecpio=2Egz
=20
-# test-local configuration
-mkdir -p rootfs
-cd rootfs
-mkdir -p etc/local=2Ed
-echo "#!/bin/sh
+    # test-local configuration
+    mkdir -p rootfs
+    cd rootfs
+    mkdir -p etc/local=2Ed
+    echo "#!/bin/sh
=20
 ${domU_check}
 /bin/sh" > etc/local=2Ed/xen=2Estart
-chmod +x etc/local=2Ed/xen=2Estart
-find =2E | cpio -R 0:0 -H newc -o | gzip >> =2E=2E/binaries/domU-rootfs=
=2Ecpio=2Egz
-cd =2E=2E
-rm -rf rootfs
+    chmod +x etc/local=2Ed/xen=2Estart
+    find =2E | cpio -R 0:0 -H newc -o | gzip >> =2E=2E/binaries/domU-root=
fs=2Ecpio=2Egz
+    cd =2E=2E
+    rm -rf rootfs
+fi
=20
 # Dom0 rootfs
 cp binaries/rootfs=2Ecpio=2Egz binaries/dom0-rootfs=2Ecpio=2Egz
@@ -107,19 +110,27 @@ DOM0_KERNEL=3D"Image"
 DOM0_RAMDISK=3D"dom0-rootfs=2Ecpio=2Egz"
 XEN_CMD=3D"console=3Ddtuart dtuart=3Dserial0 dom0_mem=3D1024M console_tim=
estamps=3Dboot"
=20
-NUM_DOMUS=3D1
-DOMU_KERNEL[0]=3D"Image"
-DOMU_RAMDISK[0]=3D"domU-rootfs=2Ecpio=2Egz"
-DOMU_MEM[0]=3D"1024"
-
 LOAD_CMD=3D"tftpb"
 UBOOT_SOURCE=3D"boot=2Esource"
 UBOOT_SCRIPT=3D"boot=2Escr"' > $TFTP/config
=20
+if [ -n "${domU_check}" ]; then
+    echo '
+NUM_DOMUS=3D1
+DOMU_KERNEL[0]=3D"Image"
+DOMU_RAMDISK[0]=3D"domU-rootfs=2Ecpio=2Egz"
+DOMU_MEM[0]=3D"1024"' >> $TFTP/config
+else
+    echo '
+NUM_DOMUS=3D0' >> $TFTP/config
+fi
+
 cp -f binaries/xen $TFTP/
 cp -f binaries/Image $TFTP/
 cp -f binaries/dom0-rootfs=2Ecpio=2Egz $TFTP/
-cp -f binaries/domU-rootfs=2Ecpio=2Egz $TFTP/
+if [ -n "${domU_check}" ]; then
+    cp -f binaries/domU-rootfs=2Ecpio=2Egz $TFTP/
+fi
 # export dtb to artifacts
 cp $TFTP/mpsoc_smmu=2Edtb =2E
=20
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3df.6fdf94d7f7801abe.1a2416123db.1688c5442edd5ea6=---

