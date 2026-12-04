Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD5D606A32D
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=NZkbZz3U
Received: from list by lists.xenproject.org with outflank-mailman.1514408.1705495 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwA-0003yb-6Z; Fri, 04 Dec 2026 14:06:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514408.1705495; Fri, 04 Dec 2026 14:06:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwA-0003yS-2y; Fri, 04 Dec 2026 14:06:58 +0000
Received: by outflank-mailman (input) for mailman id 1514408;
 Fri, 04 Dec 2026 14:06:56 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611bbc000feca@swg.vates.tech>)
 id 1xZTw8-0003Zl-R6
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:56 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw8-000CHl-7j
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:56 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611bbc000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-6
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:56 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611bbc000feca@swg.vates.tech>)
 id 6b12c8ff-195a-0a2a45060019-b9ff1c22addb-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a241611bbc000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:52 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 04ABD81F81;
 Fri,  4 Dec 2026 15:06:51 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=ciRNInaPRjpoIg+bjGjPpDFkmd7yTfHcuPP6LpAXPBI=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=NZkbZz3UblFdkruISzQAcmd0UP/qlKCkX599ywkIhRYH1q052FpmMBEb3HV/o3CSc1Y5gxWoG
 SnPiydrbB3GNE34FXuP+/OOZowUhGGrQGnIX351fodOAoJVP8lsjJ2xb6FdTEquffTKruipp+wY
 njVpCFZ1nJ5RneryZt5W5Hgtl/DlktVAe2+axokQLib96s562t/hK80mxFLa58h0QXk5Y1C0n2H
 huX/jumHKC/zYBENTQ1oZ1xTJ2ieWfjG9Jr9dLRqe9abUE5YPCBLKQ1y+kOSfBC/hxwZQtfjbp1
 U08jXcwLrqfaCem9XIJ2vKSLdPfcRBDygJqjEQPfqilA==
X-Zone-Loop: 16a8ba4320de3369890aa8babe33a9a7b9ad39c5278f
x-campaign-type: default
x-transaction-id: 3ff64a1f-7bd2-480f-9298-db2c7fddedd2
x-swg-uid: 01-921962fb-40f9-42fd-b4f2-54d45e985a0b
X-Mailer: Sweego
Message-ID:
 <1796393212.8631fc262581453bbf619ec5b2062170.1a241611bbc000feca@vates.tech>
x-swg-bid: 1796393212.8631fc262581453bbf619ec5b2062170.1a241611bbc000feca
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
Subject: [PATCH v2 3/9] tools/ocaml: check domain_getinfolist in the bindings test
Date: Fri,  4 Dec 2026 15:06:38 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3db.197d86eaba635007.1a2416119f8.44da870e3b124168=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393212408
X-purgate-ID: tlsNG-16d1c6/1796393216-F460277B-70274F70/0/0
X-purgate-type: clean
X-purgate-size: 3834
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3db.197d86eaba635007.1a2416119f8.44da870e3b124168=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Call domain_getinfolist() and check the domaininfo record of each
domain, including the arch_config variant, i=2Ee=2E the
xen_arm_arch_domainconfig record, or the xen_x86_arch_domainconfig
record and its flag lists=2E Also print every field=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch split out of the v1 patch
---
 tools/ocaml/tests/bindings/main=2Eml | 50 ++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/tools/ocaml/tests/bindings/main=2Eml b/tools/ocaml/tests/bind=
ings/main=2Eml
index f4ebb2b1e2=2E=2E9c85829275 100644
--- a/tools/ocaml/tests/bindings/main=2Eml
+++ b/tools/ocaml/tests/bindings/main=2Eml
@@ -27,6 +27,12 @@ let check_enum name v ~nr =3D
     fail "%s: not one of the %d constructors" name nr;
   ok
=20
+(* XEN_DOMCTL_CONFIG_GIC_* *)
+let string_of_gic_version =3D function
+  | 1 -> "GICv2"
+  | 2 -> "GICv3"
+  | v -> fail "unknown gic_version %d" v; "unknown"
+
 let string_of_cap_flag =3D function
   | CAP_HVM -> "hvm"
   | CAP_PV -> "pv"
@@ -71,6 +77,49 @@ let test_physinfo () =3D
     check_block "arch_capabilities" a ~tag:1 ~size:1;
     printf "  x86: %d arch capability flags\n" (List=2Elength flags)
=20
+let test_domain_getinfolist () =3D
+  printf "Test domain_getinfolist\n";
+
+  let doms =3D domain_getinfolist xch 0 in
+  if doms =3D [] then fail "no domains, expected at least d0";
+
+  let check_dom (d : domaininfo) =3D
+    let name =3D sprintf "d%d" d=2Edomid in
+
+    check_record name d ~size:17;
+    if Array=2Elength d=2Ehandle <> 16 then
+      fail "%s: handle has %d bytes, expected 16"
+        name (Array=2Elength d=2Ehandle);
+
+    printf "  %s: dying %b, shutdown %b (code %d), paused %b, blocked %b,=
 running %b, hvm %b\n"
+      name d=2Edying d=2Eshutdown d=2Eshutdown_code
+      d=2Epaused d=2Eblocked d=2Erunning d=2Ehvm_guest;
+    printf "  %s: pages %nd/%nd, shared_info_frame %Ld, cpu_time %Ld\n"
+      name d=2Etotal_memory_pages d=2Emax_memory_pages
+      d=2Eshared_info_frame d=2Ecpu_time;
+    printf "  %s: vcpus %d (max id %d), ssidref %ld\n"
+      name d=2Enr_online_vcpus d=2Emax_vcpu_id d=2Essidref;
+
+    match d=2Earch_config with
+    | ARM arm as a ->
+      check_block (name ^ " arch_config") a ~tag:0 ~size:1;
+      check_record (name ^ " xen_arm_arch_domainconfig") arm ~size:2;
+      printf "  %s: ARM %s, nr_spis %d\n" name
+        (string_of_gic_version arm=2Egic_version) arm=2Enr_spis
+    | X86 x86 as a ->
+      check_block (name ^ " arch_config") a ~tag:1 ~size:1;
+      check_record (name ^ " xen_x86_arch_domainconfig") x86 ~size:2;
+      List=2Eiter (fun f -> ignore (check_enum (name ^ " emulation flag")=
 f ~nr:11))
+        x86=2Eemulation_flags;
+      List=2Eiter (fun f -> ignore (check_enum (name ^ " misc flag") f ~n=
r:1))
+        x86=2Emisc_flags;
+      printf "  %s: x86, %d emulation flags, %d misc flags\n" name
+        (List=2Elength x86=2Eemulation_flags)
+        (List=2Elength x86=2Emisc_flags)
+  in
+
+  List=2Eiter check_dom doms
+
 let run name f =3D
   try f () with
   | Xenctrl=2EError e -> fail "%s: Xenctrl=2EError %s" name e
@@ -81,6 +130,7 @@ let () =3D
=20
   run "version" test_xenversion;
   run "physinfo" test_physinfo;
+  run "domain_getinfolist" test_domain_getinfolist;
=20
   printf "Starting GC=2Ecompact()\n%!";
   Gc=2Ecompact ();
--=20
2=2E53=2E0



-- 
Julian Vetter | Vates Hypervisor & Kernel Developer

XCP-ng & Xen Orch=
estra - Vates solutions

web: https://vates=2Etech
---=Part.3db.197d86eaba635007.1a2416119f8.44da870e3b124168=---

