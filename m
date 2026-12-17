Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA70606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 12:53:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ZFcW63mT
Received: from list by lists.xenproject.org with outflank-mailman.1537135.1716806 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyx-0000Qb-If; Thu, 17 Dec 2026 12:53:15 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537135.1716806; Thu, 17 Dec 2026 12:53:15 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeAyx-0000QU-F3; Thu, 17 Dec 2026 12:53:15 +0000
Received: by outflank-mailman (input) for mailman id 1537135;
 Thu, 17 Dec 2026 12:53:14 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284104477000b29b@swg.vates.tech>)
 id 1xeAyw-0000Pk-7O
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 12:53:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeAyv-00E3Ax-JW
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 13:53:13 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284104477000b29b@swg.vates.tech>)
 id 6b23db35-e002-0a2a0a5209dd-0a2a450b82ec-10
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:13 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a284104477000b29b@swg.vates.tech>)
 id 6b23db39-b7e8-0a2a450b0019-b9ff1c22936d-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 13:53:13 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a284104477000b29b.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 17 Dec 2026 12:53:08 +0000
Received: from bazzite.gpn.vates.fr (88-188-240-210.subs.proxad.net
 [88.188.240.210]) (Authenticated sender: teddy.astie@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id C8C3C9201DA;
 Thu, 17 Dec 2026 12:53:07 +0000 (UTC)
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
 q=dns/txt; s=selector1; bh=SRH2FJ0hctxpZDMsSuPuVodXlLvBVgy7B3ExOYUB8uw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=ZFcW63mTuYL82hy0LZziL1jiaC/U1Fi9CF/yT/Ajl9Q89PGMoITfNHbi2Ek6Y6how7Jr4RUdf
 QFlFeu/usA9eLqV2WaoQO0t6NPQhtiHVrhRTsTVIjTg/gBR9ASTZ3xNdCrvjlc5FSj7w78Yk6hk
 z6gF2kAj5IthwVmuEUbk8aRDqp6dG0sQFcVMjfK3v5qQk+Ot8pB2I9Gd7Uki8fUN13wH+3s+OFo
 QrXY0PdqqsmLyzJS87Ofznpa5Qoi7lhU3fFHvXj8a3oY2cNJ2kO2blZSt7R8JGdjv0uKkpaypa0
 dwfVTn0s2f5Rg1W4aQC1VinoTpsaPOgQA+VQCPv+YXyg==
X-Zone-Loop: 0e29672f743d0584cdda146498b89006a92fed5c622a
x-campaign-type: default
x-transaction-id: c66e0ef5-819c-45ef-841d-0ac2008c5d3e
x-swg-uid: 01-88f94dc6-9012-4449-9ea5-98a00fd07430
X-Mailer: Sweego
Message-ID:
 <1797511988.8631fc262581453bbf619ec5b2062170.1a284104477000b29b@vates.tech>
x-swg-bid: 1797511988.8631fc262581453bbf619ec5b2062170.1a284104477000b29b
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
From: Teddy Astie <teddy.astie@vates.tech>
To: xen-devel@lists.xenproject.org
Cc: Teddy Astie <teddy.astie@vates.tech>,
	Anthony PERARD <anthony.perard@vates.tech>,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v2 04/12] tools/libxl: Create a restored domain's vCPUs once its CPU policy is set
Date: Thu, 17 Dec 2026 13:53:02 +0100
In-Reply-To: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.ee.316c4443aed9628f.1a2841042e0.16eb3eabee63598f=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797511987936
X-purgate-ID: tlsNG-42698a/1797511993-18ECE9EA-4508D292/0/0
X-purgate-type: clean
X-purgate-size: 12231
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.ee.316c4443aed9628f.1a2841042e0.16eb3eabee63598f=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A domain being restored or migrated in gets its CPU policy from the
stream, in the static_data_done() callback, but libxl__build_pre() has
already created its vCPUs by then=2E  Xen configures each vCPU from the
domain's CPU policy, so they are constructed against the default policy
and have to be updated afterwards=2E

Move the creation of the vCPUs, and the setting of their affinity, from
libxl__build_pre() into a new libxl__build_vcpus()=2E  libxl__build_pre()
calls it for a new domain, after the policy is set as before, and
static_data_done() calls it for a domain being restored, once the policy
from the stream, or the legacy one for a stream without one, is set=2E

NUMA placement still runs in libxl__build_pre(), and the node affinity
is still set before anything is allocated for the domain: it is a
property of the domain, not of its vCPUs=2E  Only the soft affinity
derived from the placement needs the vCPUs, so libxl__build_pre()
records in the build state that placement happened, and
libxl__build_vcpus() applies it=2E

The libxenguest restore code copes with the vCPUs being created during
the restore since the previous patch=2E

Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
---
 tools/libs/light/libxl_create=2Ec   |   9 +-
 tools/libs/light/libxl_dom=2Ec      | 147 ++++++++++++++++++------------
 tools/libs/light/libxl_internal=2Eh |   6 ++
 3 files changed, 100 insertions(+), 62 deletions(-)

diff --git a/tools/libs/light/libxl_create=2Ec b/tools/libs/light/libxl_cr=
eate=2Ec
index a8b0c8c500=2E=2E7101114782 100644
--- a/tools/libs/light/libxl_create=2Ec
+++ b/tools/libs/light/libxl_create=2Ec
@@ -1523,10 +1523,15 @@ int libxl__srm_callout_callback_static_data_done(u=
nsigned int missing,
      * on migrate=2E  Continue to do so for backwards compatibility when =
the
      * stream doesn't contain any CPUID data=2E
      */
-    if (missing & XGR_SDD_MISSING_CPUID)
+    if (missing & XGR_SDD_MISSING_CPUID) {
         rc =3D libxl__cpuid_legacy(ctx, dcs->guest_domid, true, info);
+        if (rc)
+            return rc;
+    }
=20
-    return rc;
+    /* The CPU policy is now final: create the vCPUs=2E */
+    return libxl__build_vcpus(gc, dcs->guest_domid, d_config,
+                              &dcs->build_state);
 }
=20
 void libxl__srm_callout_callback_restore_results(xen_pfn_t store_mfn,
diff --git a/tools/libs/light/libxl_dom=2Ec b/tools/libs/light/libxl_dom=
=2Ec
index 9fc1b80740=2E=2Ee12a3a005b 100644
--- a/tools/libs/light/libxl_dom=2Ec
+++ b/tools/libs/light/libxl_dom=2Ec
@@ -235,6 +235,81 @@ static int numa_place_domain(libxl__gc *gc, uint32_t =
domid,
     return rc;
 }
=20
+/*
+ * Create the domain's vCPUs, and set their affinity=2E  Xen configures e=
ach
+ * vCPU from the domain's CPU policy, which can't change any more once vC=
PUs
+ * exist: this must run after the policy has been set=2E
+ */
+int libxl__build_vcpus(libxl__gc *gc, uint32_t domid,
+                       libxl_domain_config *d_config,
+                       libxl__domain_build_state *state)
+{
+    libxl_domain_build_info *const info =3D &d_config->b_info;
+    libxl_ctx *ctx =3D libxl__gc_owner(gc);
+
+    if (xc_domain_max_vcpus(ctx->xch, domid, info->max_vcpus) !=3D 0) {
+        LOG(ERROR, "Couldn't set max vcpu count");
+        return ERROR_FAIL;
+    }
+
+    if (state->numa_placed) {
+        libxl_bitmap cpumap_soft;
+        int rc;
+
+        rc =3D libxl_cpu_bitmap_alloc(ctx, &cpumap_soft, 0);
+        if (rc)
+            return rc;
+
+        /*
+         * All we need to do now is converting the result of automatic
+         * placement from nodemap to cpumap, and then use such cpumap
+         * as the soft affinity for all the vcpus of the domain=2E
+         *
+         * When calling libxl_set_vcpuaffinity_all(), it is ok to use
+         * NULL as hard affinity, as we know we don't have one, or
+         * placement wouldn't have run=2E
+         */
+        libxl_nodemap_to_cpumap(ctx, &info->nodemap, &cpumap_soft);
+        libxl_set_vcpuaffinity_all(ctx, domid, info->max_vcpus,
+                                   NULL, &cpumap_soft);
+
+        libxl_bitmap_dispose(&cpumap_soft);
+    }
+
+    if (info->num_vcpu_hard_affinity || info->num_vcpu_soft_affinity) {
+        libxl_bitmap *hard_affinity, *soft_affinity;
+        int i, n_vcpus;
+
+        n_vcpus =3D info->num_vcpu_hard_affinity > info->num_vcpu_soft_af=
finity ?
+            info->num_vcpu_hard_affinity : info->num_vcpu_soft_affinity;
+
+        for (i =3D 0; i < n_vcpus; i++) {
+            /*
+             * Prepare hard and soft affinity pointers in a way that allo=
ws
+             * us to issue only one call to libxl_set_vcpuaffinity(), set=
ting,
+             * for each vcpu, both hard and soft affinity "atomically"=2E
+             */
+            hard_affinity =3D NULL;
+            if (info->num_vcpu_hard_affinity &&
+                i < info->num_vcpu_hard_affinity)
+                hard_affinity =3D &info->vcpu_hard_affinity[i];
+
+            soft_affinity =3D NULL;
+            if (info->num_vcpu_soft_affinity &&
+                i < info->num_vcpu_soft_affinity)
+                soft_affinity =3D &info->vcpu_soft_affinity[i];
+
+            if (libxl_set_vcpuaffinity(ctx, domid, i,
+                                       hard_affinity, soft_affinity)) {
+                LOG(ERROR, "setting affinity failed on vcpu `%d'", i);
+                return ERROR_FAIL;
+            }
+        }
+    }
+
+    return 0;
+}
+
 int libxl__build_pre(libxl__gc *gc, uint32_t domid,
               libxl_domain_config *d_config, libxl__domain_build_state *s=
tate)
 {
@@ -256,11 +331,6 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
             return rc;
     }
=20
-    if (xc_domain_max_vcpus(ctx->xch, domid, info->max_vcpus) !=3D 0) {
-        LOG(ERROR, "Couldn't set max vcpu count");
-        return ERROR_FAIL;
-    }
-
     /*
      * Check if the domain has any CPU or node affinity already=2E If not=
, try
      * to build up the latter via automatic NUMA placement=2E In fact, in=
 case
@@ -272,8 +342,8 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
      * As far as scheduling is concerned, we achieve NUMA-aware schedulin=
g
      * by having the results of placement affect the soft affinity of all
      * the vcpus of the domain=2E Of course, we want that iff placement i=
s
-     * enabled and actually happens, so we only change info->cpumap_soft =
to
-     * reflect the placement result if that is the case
+     * enabled and actually happens, so state->numa_placed records whethe=
r
+     * that is the case, for libxl__build_vcpus() to apply it=2E
      */
     if (libxl_defbool_val(info->numa_placement)) {
         if (info->cpumap=2Esize || info->num_vcpu_soft_affinity)
@@ -283,37 +353,16 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
             LOG(WARN, "Can't run NUMA placement, as the domain has "
                       "NUMA node affinity set already");
         else {
-            libxl_bitmap cpumap_soft;
-
             rc =3D libxl_node_bitmap_alloc(ctx, &info->nodemap, 0);
             if (rc)
                 return rc;
             libxl_bitmap_set_any(&info->nodemap);
=20
-            rc =3D libxl_cpu_bitmap_alloc(ctx, &cpumap_soft, 0);
-            if (rc)
-                return rc;
-
             rc =3D numa_place_domain(gc, domid, d_config);
-            if (rc) {
-                libxl_bitmap_dispose(&cpumap_soft);
+            if (rc)
                 return rc;
-            }
=20
-            /*
-             * All we need to do now is converting the result of automati=
c
-             * placement from nodemap to cpumap, and then use such cpumap
-             * as the soft affinity for all the vcpus of the domain=2E
-             *
-             * When calling libxl_set_vcpuaffinity_all(), it is ok to use
-             * NULL as hard affinity, as we know we don't have one, or we
-             * won't be here=2E
-             */
-            libxl_nodemap_to_cpumap(ctx, &info->nodemap, &cpumap_soft);
-            libxl_set_vcpuaffinity_all(ctx, domid, info->max_vcpus,
-                                       NULL, &cpumap_soft);
-
-            libxl_bitmap_dispose(&cpumap_soft);
+            state->numa_placed =3D true;
=20
             /*
              * Placement has run, so avoid for it to be re-run, if this
@@ -329,38 +378,16 @@ int libxl__build_pre(libxl__gc *gc, uint32_t domid,
     if (info->nodemap=2Esize)
         libxl_domain_set_nodeaffinity(ctx, domid, &info->nodemap);
=20
-    if (info->num_vcpu_hard_affinity || info->num_vcpu_soft_affinity) {
-        libxl_bitmap *hard_affinity, *soft_affinity;
-        int i, n_vcpus;
-
-        n_vcpus =3D info->num_vcpu_hard_affinity > info->num_vcpu_soft_af=
finity ?
-            info->num_vcpu_hard_affinity : info->num_vcpu_soft_affinity;
-
-        for (i =3D 0; i < n_vcpus; i++) {
-            /*
-             * Prepare hard and soft affinity pointers in a way that allo=
ws
-             * us to issue only one call to libxl_set_vcpuaffinity(), set=
ting,
-             * for each vcpu, both hard and soft affinity "atomically"=2E
-             */
-            hard_affinity =3D NULL;
-            if (info->num_vcpu_hard_affinity &&
-                i < info->num_vcpu_hard_affinity)
-                hard_affinity =3D &info->vcpu_hard_affinity[i];
-
-            soft_affinity =3D NULL;
-            if (info->num_vcpu_soft_affinity &&
-                i < info->num_vcpu_soft_affinity)
-                soft_affinity =3D &info->vcpu_soft_affinity[i];
-
-            if (libxl_set_vcpuaffinity(ctx, domid, i,
-                                       hard_affinity, soft_affinity)) {
-                LOG(ERROR, "setting affinity failed on vcpu `%d'", i);
-                return ERROR_FAIL;
-            }
-        }
+    /*
+     * Domains being migrated-in/restored create their vCPUs during the
+     * static_data_done() callback, once their CPU policy is known=2E
+     */
+    if (!state->restore) {
+        rc =3D libxl__build_vcpus(gc, domid, d_config, state);
+        if (rc)
+            return rc;
     }
=20
-
     rc =3D libxl__arch_extra_memory(gc, info, &size);
     if (rc < 0) {
         LOGE(ERROR, "Couldn't get arch extra constant memory size");
diff --git a/tools/libs/light/libxl_internal=2Eh b/tools/libs/light/libxl_=
internal=2Eh
index f4fde8009e=2E=2Ed7142b5938 100644
--- a/tools/libs/light/libxl_internal=2Eh
+++ b/tools/libs/light/libxl_internal=2Eh
@@ -1407,6 +1407,9 @@ typedef struct {
      * applicable to the primary domain, not support domains (e=2Eg=2E st=
ub QEMU)=2E */
     bool restore;
     bool soft_reset;
+
+    /* Whether automatic NUMA placement chose the domain's nodes=2E */
+    bool numa_placed;
 } libxl__domain_build_state;
=20
 _hidden void libxl__domain_build_state_init(libxl__domain_build_state *s)=
;
@@ -1415,6 +1418,9 @@ _hidden void libxl__domain_build_state_dispose(libxl=
__domain_build_state *s);
 _hidden int libxl__build_pre(libxl__gc *gc, uint32_t domid,
               libxl_domain_config * const d_config,
               libxl__domain_build_state *state);
+_hidden int libxl__build_vcpus(libxl__gc *gc, uint32_t domid,
+                               libxl_domain_config *d_config,
+                               libxl__domain_build_state *state);
 _hidden int libxl__build_post(libxl__gc *gc, uint32_t domid,
                libxl_domain_build_info *info, libxl__domain_build_state *=
state,
                char **vms_ents, char **local_ents);
--=20
2=2E56=2E1



-- 
Teddy Astie | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates s=
olutions

web: https://vates=2Etech
---=Part.ee.316c4443aed9628f.1a2841042e0.16eb3eabee63598f=---

