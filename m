Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A926A606A327
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 14:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XGVppD1l
Received: from list by lists.xenproject.org with outflank-mailman.1532677.1714913 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdT7d-0005E0-Pw; Tue, 15 Dec 2026 14:03:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1532677.1714913; Tue, 15 Dec 2026 14:03:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdT7d-0005Dt-NH; Tue, 15 Dec 2026 14:03:17 +0000
Received: by outflank-mailman (input) for mailman id 1532677;
 Tue, 15 Dec 2026 14:03:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <andrewprecious388@gmail.com>) id 1xdT7c-0005Dn-KJ
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 14:03:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdT7c-00AwPX-0z
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 15:03:16 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <andrewprecious388@gmail.com>)
 id 6b2148a0-2eae-0a2a0a5409dd-0a2a4504e7a4-22
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 15:03:15 +0100
Received: from [209.85.128.44] (helo=mail-wm1-f44.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <andrewprecious388@gmail.com>)
 id 6b2148a3-b57f-0a2a45040019-d155802cac5c-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 15:03:15 +0100
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so5751525e9.0
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 06:03:15 -0800 (PST)
Received: from andrew-B650M-DS3H.. ([102.213.49.86])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8c775a68sm57045295e9.9.2026.12.15.06.03.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 06:03:13 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:To:From"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343395; x=1797948195; darn=lists.xenproject.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eW+oZJsgsI1QpfzNKDqU9MXnckVS8Z4L0n5UQqxH08I=;
        b=XGVppD1lbQwYq6mHqZHSQ1LKgLbek1I5eKp2/pFCx8n7XQeDfqngtpcaSb/6xOlJvc
         djaNZYPQ8cdhV7oRovmj6ojsaacCVRcPPZxaDDxDBlOiaPBkXjutTpFtpzN38BoxhCQZ
         lO0VCcoqpX9FRV3Gc+FRCDu6nKUkeoyqnI558u+O92BzBuySTJXItZqKDrHp9jHQpTWm
         3i/dnz3dRQKFIayGXkro5F0FwqT7YkVqHrFZdh8IXeUgspvL/XRv4WZ6L0BINHGsa8sT
         hTOLLm+kDRj4JPK82MqFjFixV+vdAXK7XqrhMhoNT+WIjpetzYs85++GFzwESU9prSsf
         ewqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343395; x=1797948195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eW+oZJsgsI1QpfzNKDqU9MXnckVS8Z4L0n5UQqxH08I=;
        b=ZeAZJibwceqfps0Lnarc/ZzDi3b+wM8w02fN1lQ1zJkc3DSQl3OtJeDU+/+qzwEL44
         BK9T1lPX5RJoUWuVXibgBCLZQ7hmZB8eyxDMJ+Dj/2mofIvhVqcqqnZl4X1gSUY+YCsG
         Hhco8Bpc0BcpT77DApzTn3UlqD+dRsmokx4xV8qsXNwx71X6bU+QjVONdtihrYjcAtc7
         Pr23FYn9mjvgj0JZBRCHcOInQR1tHoAe3YyfDwyVoFL4GieKjNYtyyr+AF9P2oWLzDei
         8cwW8k/WYhV3I5cDEQ+b1GK7fBN9H4wbQUqQkVeKm3VfV42B0dsh8BfM/3PWD6KlWPBG
         l06g==
X-Gm-Message-State: AB4q+uG+jhOkYmzgTMC9nEyvcucIMY50U+UYPBL8bKgOdxI+FMCCIiSo
	gRVtkd6z+eifmU5pZ1ue1bwU4BRIeEa6R7D64PN3nkk98FmiyBnLXmJ7hQqnRg==
X-Gm-Gg: AZFdTZdrmskx65NyHApfEt6vpgguR2X6rgxOkZ5jpoDTwn3mXqUck7Y14ZSQXCTVgCa
	30GJuL49Ll7Bm6TTkWX+QppD8cPeazudq3zXDMUEP/MylmX0HZ1/5GAaROQ/L9mMmD9O1OyP5Xy
	MKrQi6zFvrO+TmalpXxSRQ+x2N36ogOToC6FFXaa2V1jY4R+Px42vYvS92wYbVpvNOwU4lubZxe
	SL9nCHSlJ6d2d980xmw6DTCMa18dYg0zIlrIHoVzWmVcJNEdzpQnoczfRkPfxWpUT/b2Gbra9xk
	M/WBO6eZjdl5F53RUHhj2hLgv3WFsfZmKPLP3IICcUqZFxLNyGNvd7sHJMoj+absr5d09xhcLx2
	aZZD/Uq9SHbaNSiOP9vNRrPCT/RavnfiBh+r/IZze6f5vNsJTz4+FB0v+VI/aFeNV7crv8kq4vf
	tnFxMdzzN87EHZh0msGZ+4t7e81IYEAP9EFhl9kBoJ1rc3WeMv7BsBDam5O9RuNhhK+dtlhtoX0
	EY6U0PfT+IGjQ5wzqgghlXtctbtdkFun52R944VOUcfUaOB2KPcSRcB1SccACvqARdvmbB9JdVF
	UOJWyGvezHrnePUNlyBUM0JAuLx7mvQlVj0I7/4hKEx1euiFRtzqZzvuE57GRpGWTfAL
X-Received: by 2002:a05:600c:4e16:b0:4bc:3aff:57b5 with SMTP id 5b1f17b1804b1-4bd8c2d9e81mr38248505e9.6.1797343394562;
        Tue, 15 Dec 2026 06:03:14 -0800 (PST)
From: Andrew Mbugua <andrewprecious388@gmail.com>
To: xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
	Andrew Mbugua <andrewprecious388@gmail.com>
Subject: [PATCH] tools/xen-foreign: replace __align8__ FIXME for strict ANSI builds
Date: Tue, 15 Dec 2026 17:03:08 +0300
Message-ID: <20261215140308.1080148-1-andrewprecious388@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1797343395-506DAB50-5450495D/0/0
X-purgate-type: clean
X-purgate-size: 3656
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mkheader.py previously guarded __align8__ under
defined(__GNUC__) && !defined(__STRICT_ANSI__), falling back to a 
FIXME in the #else branch for arm32, arm64, and x86_64.
Passing strict standard flags such as -ansi, -std=c99, -std=c11
defines __STRICT_ANSI__ in GCC and Clang causing builds including
the generated foreign headers to fail.

Decouple __align8__ from !defined(__STRICT_ANSI__) and use
__attribute__((__aligned__(8))) whenever __GNUC__ is defined, which
GCC and Clang accepts in strict ISO modes without pedantic warnings.

Provide standard C23 (alignas(8)), C11 (_Alignas(8)), and
MSVC (__declspec(align(8))) fallbacks for non-GNU compilers, and emit
#error otherwise rather than risking silent struct layout mismatches
on 32-bit hosts.

Also #undef __align8__ in the arm32, arm64, and x86_64 footers so the
internal helper macro does not leak into callers.

Signed-off-by: Andrew Mbugua <andrewprecious388@gmail.com>
---
 tools/include/xen-foreign/mkheader.py | 34 ++++++++++++++++++++-------
 1 file changed, 25 insertions(+), 9 deletions(-)

diff --git a/tools/include/xen-foreign/mkheader.py b/tools/include/xen-foreign/mkheader.py
index 128b0f3014..bef744b508 100644
--- a/tools/include/xen-foreign/mkheader.py
+++ b/tools/include/xen-foreign/mkheader.py
@@ -18,6 +18,19 @@ inttypes = {}
 header = {}
 footer = {}
 
+align8_def = """#if defined(__GNUC__)
+# define __align8__ __attribute__((__aligned__(8)))
+#elif (defined(__cplusplus) && __cplusplus >= 201103L) || \\
+      (defined(__STDC_VERSION__) && __STDC_VERSION__ >= 202311L)
+# define __align8__ alignas(8)
+#elif defined(__STDC_VERSION__) && __STDC_VERSION__ >= 201112L
+# define __align8__ _Alignas(8)
+#elif defined(_MSC_VER)
+# define __align8__ __declspec(align(8))
+#else
+# error "Compiler does not support 8-byte alignment specifier"
+#endif"""
+
 #arm
 inttypes["arm32"] = [
     ("unsigned long", "__danger_unsigned_long_on_arm32"),
@@ -30,14 +43,15 @@ header["arm32"] = """
 #define __arm___ARM32 1
 #if defined(__GNUC__) && !defined(__STRICT_ANSI__)
 # define __DECL_REG(n64, n32) union { uint64_t n64; uint32_t n32; }
-# define __align8__ __attribute__((aligned (8)))
 #else
 # define __DECL_REG(n64, n32) uint64_t n64
-# define __align8__ FIXME
 #endif
-"""
+
+%s
+""" % align8_def
 footer["arm32"] = """
 #undef __DECL_REG
+#undef __align8__
 """
 
 inttypes["arm64"] = [
@@ -51,14 +65,15 @@ header["arm64"] = """
 #define __aarch64___ARM64 1
 #if defined(__GNUC__) && !defined(__STRICT_ANSI__)
 # define __DECL_REG(n64, n32) union { uint64_t n64; uint32_t n32; }
-# define __align8__ __attribute__((aligned (8)))
 #else
 # define __DECL_REG(n64, n32) uint64_t n64
-# define __align8__ FIXME
 #endif
-"""
+
+%s
+""" % align8_def
 footer["arm64"] = """
 #undef __DECL_REG
+#undef __align8__
 """
 
 # x86_32
@@ -90,23 +105,24 @@ inttypes["x86_64"] = [
 header["x86_64"] = """
 #if defined(__GNUC__) && !defined(__STRICT_ANSI__)
 # define __DECL_REG(name) union { uint64_t r ## name, e ## name; }
-# define __align8__ __attribute__((aligned (8)))
 #else
 # define __DECL_REG(name) uint64_t r ## name
-# define __align8__ FIXME
 #endif
+%s
 #define __DECL_REG_LOHI(name) __DECL_REG(name ## x)
 #define __DECL_REG_LO8        __DECL_REG
 #define __DECL_REG_LO16       __DECL_REG
 #define __DECL_REG_HI         __DECL_REG
 #define __x86_64___X86_64 1
-"""
+
+""" % align8_def
 footer["x86_64"] = """
 #undef __DECL_REG
 #undef __DECL_REG_LOHI
 #undef __DECL_REG_LO8
 #undef __DECL_REG_LO16
 #undef __DECL_REG_HI
+#undef __align8__
 """
 
-- 
2.43.0


