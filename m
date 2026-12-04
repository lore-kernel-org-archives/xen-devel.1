Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9ED606A322
	for <xen-devel@archiver.kernel.org>; Fri,  4 Dec 2026 14:07:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=VMZ85XYW
Received: from list by lists.xenproject.org with outflank-mailman.1514409.1705500 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwA-00040v-Fc; Fri, 04 Dec 2026 14:06:58 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1514409.1705500; Fri, 04 Dec 2026 14:06:58 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xZTwA-00040k-A7; Fri, 04 Dec 2026 14:06:58 +0000
Received: by outflank-mailman (input) for mailman id 1514409;
 Fri, 04 Dec 2026 14:06:57 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611e5d000feca@swg.vates.tech>)
 id 1xZTw9-0003hs-CV
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 14:06:57 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xZTw8-000CHl-PJ
 for xen-devel@lists.xenproject.org; Fri, 04 Dec 2026 15:06:56 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611e5d000feca@swg.vates.tech>)
 id 6b12c8fe-e002-0a2a0a5209dd-0a2a4506e9a4-8
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:56 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a241611e5d000feca@swg.vates.tech>)
 id 6b12c8fd-195a-0a2a45060019-b9ff1c239445-4
 for <xen-devel@lists.xenproject.org>; Fri, 04 Dec 2026 15:06:56 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a241611e5d000feca.004 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Fri, 04 Dec 2026 14:06:53 +0000
Received: from julian.home (82-67-211-29.subs.proxad.net [82.67.211.29])
 (Authenticated sender: julian.vetter@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id 8DAA682807;
 Fri,  4 Dec 2026 15:06:52 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=0oASCVmwX26zJgeyLplhWKfDLaDTBvp8E1Cls5m7Atk=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=VMZ85XYWGbnd45YienAeVcNYAgnmzL3KGzU5efhTkVvb/VOuPOLg02VO/ug9jTigAahemUfk1
 X4EFzT/CpDHNZwm2RvstoCaiZzSmngfbk/RujHFpoCN9e6aC5mn0vlsityhdbn+9URrTTwtLVR0
 UmqsxtXNdL8DOMzjEzkXtRwkrd6VnmwexFbbvzWACJ5izZOKRKy2+xJ8m4gfbwFefqmHeO7sUx/
 bV9KuTMa+QF7srclWrj/4Ry8WqF/ez8taXTWdguoXPZ8VtHzs3NecJJUpkOvc5fsJGdOsx3VjKv
 xsLqB7gyLxUoKFQwCCWG7lILVqafRn4J4TfRQc1DUXOQ==
X-Zone-Loop: 9fa52b8baffd02611014a394cb862ef39d39480e2056
x-campaign-type: default
x-transaction-id: 0a4ebb57-7fc9-4d5d-a5f4-2b6c67ce54b1
x-swg-uid: 01-88219995-8bec-43f4-a0a0-cc981ec6e1ff
X-Mailer: Sweego
Message-ID:
 <1796393213.8631fc262581453bbf619ec5b2062170.1a241611e5d000feca@vates.tech>
x-swg-bid: 1796393213.8631fc262581453bbf619ec5b2062170.1a241611e5d000feca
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
Subject: [PATCH v2 4/9] tools/ocaml: check domain_create in the bindings test
Date: Fri,  4 Dec 2026 15:06:39 +0100
In-Reply-To: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
References: <1796392818.8631fc262581453bbf619ec5b2062170.1a2415b17da000feca@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.3dc.7095172c6472cb44.1a241611c30.d7e38952dc0a33cd=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796393212976
X-purgate-ID: tlsNG-16d1c6/1796393216-1ECC577B-2AA8F84D/0/0
X-purgate-type: clean
X-purgate-size: 7196
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.3dc.7095172c6472cb44.1a241611c30.d7e38952dc0a33cd=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The bindings test so far only checks values the C stubs build for OCaml=2E
The opposite direction, stub_xc_domain_create() reading the
domctl_create_config record, accesses its fields by hard coded index, so
a field added to or moved in xenctrl=2Emli without updating the stub
passes the wrong values to Xen without any error=2E

So, create a domain with distinct values, i=2Ee=2E the handle, max_vcpus a=
nd
the arch config, read it back with domain_getinfo() and compare=2E On Arm
the domain gets the GIC version, on x86 it is PVH, or PV without HVM=2E

domain_create() only sets the vCPU limit, the vCPUs are created by
XEN_DOMCTL_max_vcpus with the same number, so check max_vcpu_id before
and after domain_max_vcpus()=2E XEN_DOMCTL_getdomaininfo reports neither
nr_spis nor misc_flags, so those can't be compared=2E

Signed-off-by: Julian Vetter <julian=2Evetter@vates=2Etech>
---
Changes in v2:
- Open Xenctrl, to remove the Xenctrl=2E prefixes
- Destroy domain without Fun=2Eprotect (needs OCaml >=3D 4=2E08)
---
 tools/ocaml/tests/bindings/main=2Eml | 116 +++++++++++++++++++++++++++++
 1 file changed, 116 insertions(+)

diff --git a/tools/ocaml/tests/bindings/main=2Eml b/tools/ocaml/tests/bind=
ings/main=2Eml
index 9c85829275=2E=2E3f670f1158 100644
--- a/tools/ocaml/tests/bindings/main=2Eml
+++ b/tools/ocaml/tests/bindings/main=2Eml
@@ -120,6 +120,121 @@ let test_domain_getinfolist () =3D
=20
   List=2Eiter check_dom doms
=20
+(* Check the domain test_domain_create created against the values it was
+   created with=2E *)
+let check_created_domain domid ~handle ~handle_bytes ~max_vcpus ~flags
+    ~(arch : arch_domainconfig) =3D
+  let name =3D sprintf "d%d" domid in
+
+  (* domain_create only sets the limit, the vCPUs are created by
+     XEN_DOMCTL_max_vcpus, which must pass the same number=2E Until then
+     there is no vCPU and it will just report XEN_INVALID_MAX_VCPU_ID=2E =
*)
+  let di =3D domain_getinfo xch domid in
+  if di=2Emax_vcpu_id >=3D 0 && di=2Emax_vcpu_id < max_vcpus then
+    fail "%s: max_vcpu_id %d before creating the vCPUs" name di=2Emax_vcp=
u_id;
+  domain_max_vcpus xch domid max_vcpus;
+
+  let di =3D domain_getinfo xch domid in
+  check_record name di ~size:17;
+
+  if di=2Edomid <> domid then
+    fail "%s: domid %d" name di=2Edomid;
+  if di=2Ehandle <> handle_bytes then
+    fail "%s: handle %s, expected %s" name
+      (String=2Econcat ":" (Array=2Eto_list (Array=2Emap (sprintf "%02x")=
 di=2Ehandle)))
+      handle;
+  if di=2Essidref <> 0l then
+    fail "%s: ssidref %ld, expected 0" name di=2Essidref;
+  if di=2Emax_vcpu_id <> max_vcpus - 1 then
+    fail "%s: max_vcpu_id %d, expected %d" name di=2Emax_vcpu_id (max_vcp=
us - 1);
+  if di=2Enr_online_vcpus <> 0 then
+    fail "%s: %d vCPUs online, expected 0" name di=2Enr_online_vcpus;
+  if di=2Ehvm_guest <> List=2Emem CDF_HVM flags then
+    fail "%s: hvm_guest %b" name di=2Ehvm_guest;
+  if not di=2Epaused then
+    fail "%s: not paused after creation" name;
+
+  (* XEN_DOMCTL_getdomaininfo reports neither nr_spis nor misc_flags=2E *=
)
+  match di=2Earch_config, arch with
+  | (ARM got as a), ARM want ->
+    check_block (name ^ " arch_config") a ~tag:0 ~size:1;
+    check_record (name ^ " xen_arm_arch_domainconfig") got ~size:2;
+    printf "  %s: ARM %s\n" name (string_of_gic_version got=2Egic_version=
);
+    if got=2Egic_version <> want=2Egic_version then
+      fail "%s: gic_version %d, expected %d" name
+        got=2Egic_version want=2Egic_version
+  | (X86 got as a), X86 want ->
+    check_block (name ^ " arch_config") a ~tag:1 ~size:1;
+    check_record (name ^ " xen_x86_arch_domainconfig") got ~size:2;
+    printf "  %s: x86, %d emulation flags\n" name
+      (List=2Elength got=2Eemulation_flags);
+    if List=2Esort compare got=2Eemulation_flags
+       <> List=2Esort compare want=2Eemulation_flags then
+      fail "%s: emulation_flags differ from the requested ones" name
+  | _ ->
+    fail "%s: arch_config of a different architecture" name
+
+(* Create a domain, read it back and check that the values made the round
+   trip through the stubs and Xen=2E *)
+let test_domain_create () =3D
+  printf "Test domain_create\n";
+
+  let p =3D physinfo xch in
+  let has cap =3D List=2Emem cap p=2Ecapabilities in
+
+  (* ARM: HVM and HAP are mandatory, and the vGIC of d0 is the GIC of the=
 host=2E
+     x86: a PVH guest (HAP if available, else shadow), or PV without HVM=
=2E *)
+(* ARM and X86 are constructors of both arch_domainconfig and
+   arch_physinfo_cap_flags=2E Without the annotation, ARM { =2E=2E=2E } a=
nd X86 {=2E=2E=2E }
+   below would be taken as arch_physinfo_cap_flags, the type defined last=
 in
+   xenctrl=2Emli, and fail to compile=2E *)
+  let flags, (arch : arch_domainconfig) =3D
+    match (domain_getinfo xch 0)=2Earch_config with
+    | ARM d0 ->
+      [ CDF_HVM; CDF_HAP ],
+      ARM { gic_version =3D d0=2Egic_version; nr_spis =3D 0 }
+    | X86 _ when has CAP_HVM
+                         && (has CAP_HAP || has CAP_Shadow) ->
+      CDF_HVM :: (if has CAP_HAP then [ CDF_HAP ] else []),
+      X86 { emulation_flags =3D [ X86_EMU_LAPIC ];
+                    misc_flags =3D [] }
+    | X86 _ ->
+      [],
+      X86 { emulation_flags =3D []; misc_flags =3D [] }
+  in
+
+  (* Xen just copies the handle as is, so use a recognizable pattern=2E *=
)
+  let handle =3D "00112233-4455-6677-8899-aabbccddeeff" in
+  let handle_bytes =3D Array=2Einit 16 (fun i -> i * 0x11) in
+  let max_vcpus =3D 2 in
+
+  let config =3D {
+    ssidref =3D 0l;
+    handle;
+    flags;
+    iommu_opts =3D [];
+    max_vcpus;
+    max_evtchn_port =3D -1;
+    max_grant_frames =3D -1;
+    max_maptrack_frames =3D -1;
+    max_grant_version =3D if has CAP_Gnttab_v2 then 2 else 1;
+    altp2m_opts =3D 0l;
+    altp2m_count =3D 0l;
+    vmtrace_buf_kb =3D 0l;
+    cpupool_id =3D 0l;
+    arch;
+  } in
+
+  let domid =3D domain_create xch config in
+  printf "  Created d%d\n" domid;
+
+  (* Destroy the domain also if a check raises, e=2Eg=2E Xenctrl=2EError,=
 so a
+     failing test doesn't leave it behind=2E *)
+  match check_created_domain domid ~handle ~handle_bytes ~max_vcpus ~flag=
s
+          ~arch with
+  | () -> domain_destroy xch domid
+  | exception e -> domain_destroy xch domid; raise e
+
 let run name f =3D
   try f () with
   | Xenctrl=2EError e -> fail "%s: Xenctrl=2EError %s" name e
@@ -131,6 +246,7 @@ let () =3D
   run "version" test_xenversion;
   run "physinfo" test_physinfo;
   run "domain_getinfolist" test_domain_getinfolist;
+  run "domain_create" test_domain_create;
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
---=Part.3dc.7095172c6472cb44.1a241611c30.d7e38952dc0a33cd=---

