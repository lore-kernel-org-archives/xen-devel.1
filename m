Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67B2606A32F
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=X9gnJwlu
Received: from list by lists.xenproject.org with outflank-mailman.1514406.1705476 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTw8-0003Zt-PH; Fri, 04 Dec 2026 14:06:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514406.1705476; Fri, 04 Dec 2026 14:06:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTw8-0003Zm-Mj; Fri, 04 Dec 2026 14:06:56 +0000
Received: by outflank-mailman (input) for mailman id 1514406;
 Fri, 04 Dec 2026 14:06:54 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416116b3000feca@swg.vates.tech>)
 id 1xZTw6-0003ZZ-Nh
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw5-007DSF-PI
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:53 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416116b3000feca@swg.vates.tech>)
 id 6b12c8fa-bab6-0a2a0a5309dd-0a2a4501ea1c-12
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:53 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2416116b3000feca@swg.vates.tech>)
 id 6b12c8fd-5bcc-0a2a45010019-b9ff1c12b1b7-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:53 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2416116b3000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:51 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 81EB981F81;
 Fri,  4 Dec 2026 15:06:50 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=u19cPvewkz3ETu5+sG5ardQOCIkzKsEEaamNFkBqxt0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=X9gnJwlugSjn/sZHzsQ+mc6hxwCqp6h6ILrQEdp3NC5/mXDLWSyl3CbuqstwaCggxrUATOqyA
 QtUUA254Tp33qL8Jaj4CNWN98pyf5CWVzFA3MqOcHvw+ua60zIyTLZ2d6cBtkxZMCxitjBX42MQ
 xzIM2TrD1vynQzXkcAc9Npm4R6gkAquoPP0/fEJAgmOdRmBdXhl88yq2uwjvqqNjVdAJMiP7q2y
 DpgsTM5gaoVnwOydOxq18WXKnJ4jKw4gRE3kYsqFR43MciaKsqrZIlF43QQUJZ45l60M8TpTkqc
 TFjsw3TJeh7CQicMbJi3W9MCSPCiZXVFKI10Lk5m3S3Q==
X-Zone-Loop: 7435bd47015433fbddfc0472f8d78e2c79b6cf4c69e9
x-campaign-type: default
x-transaction-id: d1a00763-6ab6-4a38-afeb-5c1cb73e02b2
x-swg-uid: 01-af353359-97a4-4c94-970b-5db8727513af
X-Mailer: Sweego
Message-ID:
 <1796393211.8631fc262581453bbf619ec5b2062170.1a2416116b3000feca@vates.tech>
x-swg-bid: 1796393211.8631fc262581453bbf619ec5b2062170.1a2416116b3000feca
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
Subject: [PATCH v2 1/9] tools/ocaml: add block checks to the bindings test
Date: Fri,  4 Dec 2026 15:06:36 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3d9.ada0a671189a9ed2.1a241611432.98dd1b4fb364eeb7=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393210930
X-purgate-ID: tlsNG-d62444/1796393213-4E9475FD-BDC55B7A/0/0
X-purgate-type: clean
X-purgate-size: 3340
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3d9.ada0a671189a9ed2.1a241611432.98dd1b4fb364eeb7=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The Xenctrl C stubs build OCaml values by hand, and nothing checks that
the blocks they allocate match the types declared in xenctrl=2Emli=2E A
mismatch, e=2Eg=2E a record or variant argument with a different number of
fields, isn't caught at build time=2E

So, add helpers to test-ocaml-bindings that check the tag and size of a
block, and that a value is one of the constant constructors of a
variant, and check the version record with them=2E Also, count the
failures, report Xenctrl=2EError per test instead of aborting, and exit
with an error if any check failed=2E

OCaml values don't carry their type at run time, so the expected sizes
are written down by hand and have to be updated together with
xenctrl=2Emli=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- Split out of the v1 patch
- Open Xenctrl, to remove the Xenctrl=2E prefixes
---
 tools/ocaml/tests/bindings/main=2Eml | 41 +++++++++++++++++++++++++++---
 1 file changed, 38 insertions(+), 3 deletions(-)

diff --git a/tools/ocaml/tests/bindings/main=2Eml b/tools/ocaml/tests/bind=
ings/main=2Eml
index 785837e270=2E=2E3302a7f054 100644
--- a/tools/ocaml/tests/bindings/main=2Eml
+++ b/tools/ocaml/tests/bindings/main=2Eml
@@ -1,19 +1,54 @@
 open Printf
+open Xenctrl
=20
-let xch =3D Xenctrl=2Einterface_open ()
+let xch =3D interface_open ()
+
+let nr_failures =3D ref 0
+
+let fail fmt =3D
+  ksprintf (fun s -> incr nr_failures; printf "  Fail: %s\n%!" s) fmt
+
+(* Check that [v] is a block with the given tag and number of fields=2E *=
)
+let check_block name v ~tag ~size =3D
+  let r =3D Obj=2Erepr v in
+  if Obj=2Eis_int r then
+    fail "%s: immediate value, expected a block" name
+  else if Obj=2Etag r <> tag || Obj=2Esize r <> size then
+    fail "%s: tag %d, size %d, expected tag %d, size %d"
+      name (Obj=2Etag r) (Obj=2Esize r) tag size
+
+let check_record name v ~size =3D check_block name v ~tag:0 ~size
+
+(* Check that [v] is one of the [nr] constant constructors of a variant=
=2E *)
+let check_enum name v ~nr =3D
+  let r =3D Obj=2Erepr v in
+  let ok =3D Obj=2Eis_int r && (Obj=2Eobj r : int) >=3D 0 && (Obj=2Eobj r=
 : int) < nr in
+  if not ok then
+    fail "%s: not one of the %d constructors" name nr;
+  ok
=20
 let test_xenversion () =3D
-  let ver =3D Xenctrl=2Eversion xch in
+  let ver =3D version xch in
+  check_record "version" ver ~size:3;
   printf "Xen version: %d=2E%d%s\n" ver=2Emajor ver=2Eminor ver=2Eextra
=20
+let run name f =3D
+  try f () with
+  | Xenctrl=2EError e -> fail "%s: Xenctrl=2EError %s" name e
+
=20
 let () =3D
   printf "Test Ocaml Bindings\n%!";
=20
-  test_xenversion ();
+  run "version" test_xenversion;
=20
   printf "Starting GC=2Ecompact()\n%!";
   Gc=2Ecompact ();
   printf "GC done\n";
=20
+  if !nr_failures > 0 then begin
+    printf "%d failures\n" !nr_failures;
+    exit 1
+  end;
+
   ()
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3d9.ada0a671189a9ed2.1a241611432.98dd1b4fb364eeb7=---

