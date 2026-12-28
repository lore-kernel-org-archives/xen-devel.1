Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B3D606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=buresg/k
Received: from list by lists.xenproject.org with outflank-mailman.1551652.1723412 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AH-0000lc-65; Mon, 28 Dec 2026 10:41:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551652.1723412; Mon, 28 Dec 2026 10:41:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xi8AH-0000lP-2m; Mon, 28 Dec 2026 10:41:17 +0000
Received: by outflank-mailman (input) for mailman id 1551652;
 Mon, 28 Dec 2026 10:41:16 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@swg.vates.tech>)
 id 1xi8AG-0000dQ-FQ
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 10:41:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xi8AF-006lIY-SY
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 11:41:15 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@swg.vates.tech>)
 id 6b323cb2-8faa-0a2a0a5109dd-0a2a4508c592-40
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:15 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@swg.vates.tech>)
 id 6b323cc4-f659-0a2a45080019-b9ff1c228a05-6
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 11:41:15 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2bc3d56100005ffa.007 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 28 Dec 2026 10:41:06 +0000
Received: from leducb.tail4c4a28.ts.net
 (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
 (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 71B31920046;
 Mon, 28 Dec 2026 10:41:05 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=D506IciVJsL2H9NYhERj9PQ5fD68Hzus3hnQNlUZspA=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=buresg/ktsq1jtnobW5C36/lGcxapZPqvqOJL1e377hHWnjNxN9w35ZJRWMceIAqfescJNkq/
 sMF+cvVk2vCgpIR24S/jep3gBzr8kFfdSSFIRdLDPz94PWvSBTXipaCIk2EwEL9jJZ0Z/VH/Kij
 pE7TvWzi3Bcwf7nnqMfRlTcwMy5v+yhNwCDBiiYOgfNKjEO2ZGCh5yZXidd5c0sl+QrolQFyAxP
 eLay5pO3OPQlxdUDap07xWkCr8NtIX5sF/ENKPp+vhPmQMZIDygb8kzQQjB50kQOIZ66yFJH3Vs
 x4Lm5jWbAuT3jZGkcUEQtab3PJEs1IpIMeXYMPjS1tsw==
X-Zone-Loop: 732b05eab9546bb58194006ed386d233adf561236181
x-campaign-type: default
x-transaction-id: 5f0341ae-eb1f-41f6-aa38-eb02c145d4b9
x-swg-uid: 01-b18457d2-dfdf-4278-8007-c2e12fcd6b6e
X-Mailer: Sweego
Message-ID:
 <1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa@vates.tech>
x-swg-bid: 1798454466.8631fc262581453bbf619ec5b2062170.1a2bc3d56100005ffa
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Michal Orzel <michal.orzel@amd.com>,
	Jan Beulich <jan@xenproject.org>,
	Julien Grall <julien@xen.org>,
	=?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	Alistair Francis <alistair.francis@wdc.com>,
	Connor Davis <connojdavis@gmail.com>,
	Oleksii Kurochko <oleksii.kurochko@gmail.com>
Subject: [XTF][PATCH v2 7/8] CI: build-test RISC-V
Date: Mon, 28 Dec 2026 11:40:53 +0100
In-Reply-To: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
References: <1798454137.8631fc262581453bbf619ec5b2062170.1a2bc3851060005ffa@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798454084; l=5121; i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id; bh=Ec23fBKja0Pdk9cV0lAc0ayL7TX7lzSztRNtMLP9pRs=; b=ULMowPYop8ajBlIoxuZLNuZkAxjNuTYV1BeBQdGbnh61ce4Q6yvVaSTZvXMVqnpyjDmXABSPa 1iK404Kph7CBZ4omhfxPn9tORz1AU6buBcl0SeINDWTdLdq1H0e4afe
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519; pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
Content-Transfer-Encoding: 8bit
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1798454465661
X-purgate-ID: tlsNG-c1860d/1798454475-D715E87B-E75D947E/0/0
X-purgate-type: clean
X-purgate-size: 5123
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Build RISC-V in CI so that the RISC-V support keeps compiling.

Add riscv entries to the matrix, so that RISC-V is built with the same
toolchains as x86: each LLVM version, each clang version with GNU binutils,
and the distro gcc-{12..15}-riscv64-linux-gnu. Leave the older GCC versions
x86 only, as Xen requires at least GCC 12.2 on RISC-V. Each riscv entry
gives its cross toolchain prefix.

Have each job set ARCH and CROSS_COMPILE in its environment, as Xen's CI
does with XEN_TARGET_ARCH. Prefix CC= with CROSS_COMPILE, so that a gcc job
is written the same way whether it cross-compiles or not. Clang needs no
prefix, as the build system gives it the matching --target=, and links with
the GNU binutils of CROSS_COMPILE.

Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Changes in v2:
- Rebase onto the Ubuntu 24.04/26.04 matrix, and build RISC-V with the
  newer GCC, clang and LLVM versions it adds.
- Leave --target= to the build system for clang jobs.
- Use a separate pkg variable for the name of the compiler package.
- Reword and rewrap the commit message, and explain why the older GCC
  versions aren't used for RISC-V.
- Drop Hiago's Reviewed-by because of the above changes.
---
 .github/workflows/build.yml | 44 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 22003f7..e6983d5 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -80,31 +80,65 @@ jobs:
           - { os: ubuntu-26.04, arch: x86, compiler: llvm-21 }
           - { os: ubuntu-26.04, arch: x86, compiler: llvm-22 }
 
+          # Xen requires at least GCC 12.2 on RISC-V.
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-12 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-13 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-14 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: gcc-15 }
+
+          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-14 }
+          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-16 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-17 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-18 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-19 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-20 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-21 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: clang-22 }
+          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-14 }
+          - { os: ubuntu-24.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-16 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-17 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-18 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-19 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-20 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-21 }
+          - { os: ubuntu-26.04, arch: riscv, cross: riscv64-linux-gnu-, compiler: llvm-22 }
+
     runs-on: ${{ matrix.os }}
     timeout-minutes: 20
 
+    env:
+      ARCH: ${{matrix.arch}}
+      CROSS_COMPILE: ${{matrix.cross}}
+
     steps:
     - name: Install
       run: |
         c=${{matrix.compiler}}
+        pkg=$c
         v=${c##llvm-}
         case $c in
             # Need all {llvm,clang,lld}-$v packages
-            llvm-*) EXTRA="clang-${v} lld-${v}" ;;
+            llvm-*)  EXTRA="clang-${v} lld-${v}" ;;
+            # Cross gcc-N is packaged as gcc-N-<triple>
+            gcc-*)   pkg=$c${CROSS_COMPILE:+-${CROSS_COMPILE%-}} ;;
+            # Clang cross-compiles natively, but links with GNU binutils
+            clang-*) EXTRA=${CROSS_COMPILE:+binutils-${CROSS_COMPILE%-}} ;;
         esac
 
         sudo apt-get update -q
-        sudo apt-get install -y build-essential python3 ${{matrix.compiler}} ${EXTRA}
+        sudo apt-get install -y build-essential python3 $pkg ${EXTRA}
 
     - uses: actions/checkout@v7
 
     - name: Build
       run: |
-        # Select appropriate LLVM= or CC=
         c=${{matrix.compiler}}
+
+        # Select appropriate LLVM= or CC=
         case $c in
             llvm-*)  COMP="LLVM=${c#llvm}" ;;
-            *)       COMP="CC=$c" ;;
+            clang-*) COMP="CC=$c" ;;
+            *)       COMP="CC=${CROSS_COMPILE}$c" ;;
         esac
 
-        make -j`nproc` ARCH=${{matrix.arch}} $CROSS $COMP
+        make -j`nproc` "$COMP"

-- 
2.56.1


