Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DD606A32C
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=bwMWXKpY
Received: from list by lists.xenproject.org with outflank-mailman.1514407.1705483 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTw9-0003cD-3B; Fri, 04 Dec 2026 14:06:57 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514407.1705483; Fri, 04 Dec 2026 14:06:57 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTw8-0003c1-SU; Fri, 04 Dec 2026 14:06:56 +0000
Received: by outflank-mailman (input) for mailman id 1514407;
 Fri, 04 Dec 2026 14:06:55 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611985000feca@swg.vates.tech>)
 id 1xZTw6-0003Za-VL
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw6-000o2n-1Y
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:54 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611985000feca@swg.vates.tech>)
 id 6b12c8eb-8faa-0a2a0a5109dd-0a2a4506cc64-48
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:53 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611985000feca@swg.vates.tech>)
 id 6b12c8fd-195a-0a2a45060019-b9ff1c239445-3
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:53 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a241611985000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:52 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 3A57682E05;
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
 q=dns/txt; s=selector1; bh=nBhr2XB7nLBs5ORdgE2G4a6+cllfztq2oy4W4fVItos=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=bwMWXKpYetl1kYJeEbmAwDu5+Xuvzppt2sudunYwUSFHCXBy8noUhNgWFYCuk7r1eUFaZzXKE
 4xizXgIO9mYuw3+SuapdlO2C9cWdZPPUm6DHOfF73PiqiqBrQBYIQCszgFWUFSqwMHQArE/qReJ
 n7T/hPumsBUSqFnpA78F0ty1HRkcIpIl5Q1jmeFQDa8Tu5jtfvGrpqyhR2xrBLDzJoOiUtF/s5F
 Vf5FOISNswbxociOYKtDu0JnPQvMJsIpoFC6MN33vkiICOtHhb5/v0S4v5Z4RRqFv/pguQClgCb
 fHL7NuBzudiOU3DqoUEQR2sePn1D68/Bk53qqVLZU3MA==
X-Zone-Loop: bf811ef00e3365b89eaed04eaa68704f951f6506f614
x-campaign-type: default
x-transaction-id: 33070915-b307-4554-ba6c-5363002a602d
x-swg-uid: 01-7c743900-0faf-41ef-a900-8a9e592ffebf
X-Mailer: Sweego
Message-ID:
 <1796393212.8631fc262581453bbf619ec5b2062170.1a241611985000feca@vates.tech>
x-swg-bid: 1796393212.8631fc262581453bbf619ec5b2062170.1a241611985000feca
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
Subject: [PATCH v2 2/9] tools/ocaml: check physinfo in the bindings test
Date: Fri,  4 Dec 2026 15:06:37 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3da.42d428fce80d05f4.1a2416116ed.83d403974142084=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393211629
X-purgate-ID: tlsNG-16d1c6/1796393213-F687577B-389796E8/0/0
X-purgate-type: clean
X-purgate-size: 3179
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3da.42d428fce80d05f4.1a2416116ed.83d403974142084=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Call physinfo() and check the returned record, that the capability flags
are valid constructors, and the arch_capabilities variant, including the
Arm specific arm_physinfo_caps=2E Also print every field=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- New patch split out of the v1 patch
---
 tools/ocaml/tests/bindings/main=2Eml | 40 ++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/tools/ocaml/tests/bindings/main=2Eml b/tools/ocaml/tests/bind=
ings/main=2Eml
index 3302a7f054=2E=2Ef4ebb2b1e2 100644
--- a/tools/ocaml/tests/bindings/main=2Eml
+++ b/tools/ocaml/tests/bindings/main=2Eml
@@ -27,11 +27,50 @@ let check_enum name v ~nr =3D
     fail "%s: not one of the %d constructors" name nr;
   ok
=20
+let string_of_cap_flag =3D function
+  | CAP_HVM -> "hvm"
+  | CAP_PV -> "pv"
+  | CAP_DirectIO -> "directio"
+  | CAP_HAP -> "hap"
+  | CAP_Shadow -> "shadow"
+  | CAP_IOMMU_HAP_PT_SHARE -> "iommu_hap_pt_share"
+  | CAP_Vmtrace -> "vmtrace"
+  | CAP_Vpmu -> "vpmu"
+  | CAP_Gnttab_v1 -> "gnttab-v1"
+  | CAP_Gnttab_v2 -> "gnttab-v2"
+
 let test_xenversion () =3D
   let ver =3D version xch in
   check_record "version" ver ~size:3;
   printf "Xen version: %d=2E%d%s\n" ver=2Emajor ver=2Eminor ver=2Eextra
=20
+let test_physinfo () =3D
+  printf "Test physinfo\n";
+
+  let p =3D physinfo xch in
+  check_record "physinfo" p ~size:11;
+  printf "  threads_per_core %d, cores_per_socket %d, nr_cpus %d\n"
+    p=2Ethreads_per_core p=2Ecores_per_socket p=2Enr_cpus;
+  printf "  max_node_id %d, cpu_khz %d, max_nr_cpus %d\n"
+    p=2Emax_node_id p=2Ecpu_khz p=2Emax_nr_cpus;
+  printf "  total_pages %nd, free_pages %nd, scrub_pages %nd\n"
+    p=2Etotal_pages p=2Efree_pages p=2Escrub_pages;
+
+  (* Only match on the flags once they are known to be valid constructors=
=2E *)
+  if List=2Efor_all (fun f -> check_enum "physinfo cap flag" f ~nr:10)
+      p=2Ecapabilities then
+    printf "  capabilities: %s\n"
+      (String=2Econcat " " (List=2Emap string_of_cap_flag p=2Ecapabilitie=
s));
+
+  match p=2Earch_capabilities with
+  | ARM caps as a ->
+    check_block "arch_capabilities" a ~tag:0 ~size:1;
+    check_record "arm_physinfo_caps" caps ~size:1;
+    printf "  ARM: sve_vl %d\n" caps=2Esve_vl
+  | X86 flags as a ->
+    check_block "arch_capabilities" a ~tag:1 ~size:1;
+    printf "  x86: %d arch capability flags\n" (List=2Elength flags)
+
 let run name f =3D
   try f () with
   | Xenctrl=2EError e -> fail "%s: Xenctrl=2EError %s" name e
@@ -41,6 +80,7 @@ let () =3D
   printf "Test Ocaml Bindings\n%!";
=20
   run "version" test_xenversion;
+  run "physinfo" test_physinfo;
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
---=Part.3da.42d428fce80d05f4.1a2416116ed.83d403974142084=---

