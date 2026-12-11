Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502EE606A32F
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=TlMixHiL
Received: from list by lists.xenproject.org with outflank-mailman.1525833.1711555 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcF9r-0004CH-3p; Sat, 12 Dec 2026 04:56:31 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525833.1711555; Sat, 12 Dec 2026 04:56:31 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcF9q-0004C8-Ul; Sat, 12 Dec 2026 04:56:30 +0000
Received: by outflank-mailman (input) for mailman id 1525833;
 Sat, 12 Dec 2026 04:56:29 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcF9p-0004C2-8g
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:56:29 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcF9o-008jyq-M0
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:56:28 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd3b8-8faa-0a2a0a5109dd-0a2a450ccad6-26
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:28 +0100
Received: from [109.224.244.25] (helo=mail-24425.protonmail.ch)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd3fc-f479-0a2a450c0019-6de0f419b1d3-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:28 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=protonmail2 header.d=proton.me header.i="@proton.me" header.h="Date:To:From:Cc:Subject:Message-ID:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797051386; x=1797310586;
	bh=wKLJlb+IUHqIbg/Ag3lkk7UuaL1mxz9P9zzk/qn2RbE=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=TlMixHiLYTRRtmuoipdPLi+U0ZP+ELY5m1uTpYfrJT7EE30gRRN1S8Gm8nsce4wWx
	 WKN6WTtT6gN1G1UoTrSKfu5qsEFNvCkjC1pvtX9eAK7dKKbklhHcck/X0X2zR8hgs6
	 Yqe1d337EoCcw3A0xy3e3xNAEyoQqPrOiuoCl5GM/3wvYMh9RStpiAtNv7oltXNkwh
	 R/dRyM/nVvPkTtZTDSiZtx2yBeKaXKXkZJzPsm0HjH08tooJ+bJyorPL65rBZnTDxy
	 5A/Ougvutr7jh0+//sOpCvsaJv4YqHXblpV5Z2e5cZ7aYgxEzNY0I9a16FsKmNMT6F
	 KxWhqBmLLf+Xw==
Date: Fri, 11 Dec 2026 20:45:57 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, Anthony PERARD <anthony.perard@vates.tech>, Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, Stefano Stabellini <sstabellini@kernel.org>
Subject: [RFC PATCH] x86/ioreq: prevent mapping freed page into guest P2M
Message-ID: <179702194587.2145632.16535361742872397876@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 7e34abc36a0d261f2d2a2457ce0ed3999dbc0cf8
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797051388-010C9A5B-F60B3303/0/0
X-purgate-type: clean
X-purgate-size: 5450
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a non-default IOREQ server is enabled before its legacy ioreq or
bufioreq GFN is mapped via XEN_DMOP_get_ioreq_server_info, or when the
target HVM guest removes the legacy GFN with XENMEM_decrease_reservation
before the server is disabled or destroyed:

1. hvm_alloc_ioreq_mfn() allocates a domheap page with count_info =3D=3D
   PGC_allocated | 1 and inserts it into the target P2M even while
   s->enabled is already true, without calling hvm_remove_ioreq_gfn().
2. If the guest calls guest_remove_page() on that GFN, PGC_allocated is
   cleared and the page's refcount drops to 0, returning the MFN to the
   domheap free list while iorp->page still points to it.
3. Disabling or destroying the IOREQ server then calls hvm_add_ioreq_gfn()
   unconditionally, mapping the freed MFN back into the target guest's
   EPT/NPT (and shared IOMMU tables) as p2m_ram_rw.

Reject late legacy GFN allocation in ioreq_server_get_info() when the
server is already enabled, verify under get_gfn_query() in
hvm_remove_ioreq_gfn() that the GFN still maps iorp->page with
PGC_allocated set (crashing the target domain otherwise), and re-add the
page in hvm_add_ioreq_gfn() only when hvm_remove_ioreq_gfn() actually
removed it and PGC_allocated remains set.

Found and fixed with an AI coding assistant.

Fixes: 85a787c97be0 ("ioreq-server: remove p2m entries when server is enabl=
ed")
---
Not signed off: I contribute anonymously, and a Xen Signed-off-by needs
the author's real name. If the change looks right to you, please take it
over under your own name.

Note: this issue was also reported to security@xenproject.org on
2026-12-10 and published downstream in https://github.com/QubesOS/qubes-iss=
ues/issues/11325.

Tested: hypervisor builds cleanly with -Wall -Werror (CONFIG_DEBUG=3Dn and
CONFIG_DEBUG=3Dy) on staging (f0afc445e945) and stable-4.19; pre-fix freed
MFN P2M mapping and post-fix -EBUSY / clean teardown verified on booted
Xen 4.19.6.

An AI coding assistant prepared this patch and email.

 xen/arch/x86/hvm/ioreq.c | 35 ++++++++++++++++++++++++++++++++++-
 xen/common/ioreq.c       |  7 +++++++
 xen/include/xen/ioreq.h  |  1 +
 3 files changed, 42 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/hvm/ioreq.c b/xen/arch/x86/hvm/ioreq.c
index a5fa97e149..06ca446d6a 100644
--- a/xen/arch/x86/hvm/ioreq.c
+++ b/xen/arch/x86/hvm/ioreq.c
@@ -130,6 +130,7 @@ static void hvm_unmap_ioreq_gfn(struct ioreq_server *s,=
 bool buf)
=20
     destroy_ring_for_helper(&iorp->va, iorp->page);
     iorp->page =3D NULL;
+    iorp->p2m_removed =3D false;
=20
     hvm_free_ioreq_gfn(s, iorp->gfn);
     iorp->gfn =3D INVALID_GFN;
@@ -175,12 +176,37 @@ static void hvm_remove_ioreq_gfn(struct ioreq_server =
*s, bool buf)
 {
     struct domain *d =3D s->target;
     struct ioreq_page *iorp =3D buf ? &s->bufioreq : &s->ioreq;
+    p2m_type_t p2mt;
+    mfn_t mfn;
+    int rc;
=20
     if ( gfn_eq(iorp->gfn, INVALID_GFN) )
         return;
=20
-    if ( p2m_remove_page(d, iorp->gfn, page_to_mfn(iorp->page), 0) )
+    /*
+     * Verify under the P2M lock that the GFN still maps iorp->page as an
+     * allocated RAM page before removing it.  Otherwise a concurrent
+     * guest_remove_page() may have cleared PGC_allocated, and re-adding t=
he
+     * MFN in hvm_add_ioreq_gfn() would leave a freed page mapped in the P=
2M.
+     */
+    mfn =3D get_gfn_query(d, gfn_x(iorp->gfn), &p2mt);
+    if ( !p2m_is_ram(p2mt) ||
+         !mfn_eq(mfn, page_to_mfn(iorp->page)) ||
+         !(iorp->page->count_info & PGC_allocated) )
+    {
+        put_gfn(d, gfn_x(iorp->gfn));
+        domain_crash(d);
+        return;
+    }
+
+    rc =3D p2m_remove_page(d, iorp->gfn, mfn, 0);
+    put_gfn(d, gfn_x(iorp->gfn));
+
+    if ( rc )
         domain_crash(d);
+    else
+        iorp->p2m_removed =3D true;
+
     clear_page(iorp->va);
 }
=20
@@ -193,8 +219,15 @@ static int hvm_add_ioreq_gfn(struct ioreq_server *s, b=
ool buf)
     if ( gfn_eq(iorp->gfn, INVALID_GFN) )
         return 0;
=20
+    if ( !iorp->p2m_removed )
+        return 0;
+
     clear_page(iorp->va);
=20
+    iorp->p2m_removed =3D false;
+    if ( !(iorp->page->count_info & PGC_allocated) )
+        return -EINVAL;
+
     rc =3D p2m_add_page(d, iorp->gfn, page_to_mfn(iorp->page), 0, p2m_ram_=
rw);
     if ( rc =3D=3D 0 )
         paging_mark_pfn_dirty(d, _pfn(gfn_x(iorp->gfn)));
diff --git a/xen/common/ioreq.c b/xen/common/ioreq.c
index 727187c12f..44687b9246 100644
--- a/xen/common/ioreq.c
+++ b/xen/common/ioreq.c
@@ -764,6 +764,13 @@ static int ioreq_server_get_info(struct domain *d, ios=
ervid_t id,
=20
     if ( ioreq_gfn || bufioreq_gfn )
     {
+        if ( s->enabled &&
+             (!s->ioreq.page || (HANDLE_BUFIOREQ(s) && !s->bufioreq.page))=
 )
+        {
+            rc =3D -EBUSY;
+            goto out;
+        }
+
         rc =3D arch_ioreq_server_map_pages(s);
         if ( rc )
             goto out;
diff --git a/xen/include/xen/ioreq.h b/xen/include/xen/ioreq.h
index e86f0869fa..1cd8772705 100644
--- a/xen/include/xen/ioreq.h
+++ b/xen/include/xen/ioreq.h
@@ -27,6 +27,7 @@ struct ioreq_page {
     gfn_t gfn;
     struct page_info *page;
     void *va;
+    bool p2m_removed;
 };
=20
 struct ioreq_vcpu {

base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
--=20
2.43.0



