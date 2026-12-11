Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E44B606A31A
	for <xen-devel@archiver.kernel.org>; Sat, 12 Dec 2026 04:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=U6jXkKTm
Received: from list by lists.xenproject.org with outflank-mailman.1525839.1711572 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAF-0004kd-F0; Sat, 12 Dec 2026 04:56:55 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1525839.1711572; Sat, 12 Dec 2026 04:56:55 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcFAF-0004kW-CB; Sat, 12 Dec 2026 04:56:55 +0000
Received: by outflank-mailman (input) for mailman id 1525839;
 Sat, 12 Dec 2026 04:56:54 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <uugzozefng@proton.me>) id 1xcFAE-0004k8-KX
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 04:56:54 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcFAE-008jyq-1W
 for xen-devel@lists.xenproject.org; Sat, 12 Dec 2026 05:56:54 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd3b8-8faa-0a2a0a5109dd-0a2a450ccad6-40
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:54 +0100
Received: from [79.135.106.102] (helo=mail-106102.protonmail.ch)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <uugzozefng@proton.me>)
 id 6b1cd415-f479-0a2a450c0019-4f876a66bdfb-3
 for <xen-devel@lists.xenproject.org>; Sat, 12 Dec 2026 05:56:53 +0100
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
	s=protonmail2; t=1797051413; x=1797310613;
	bh=0eyICOqPRGZOx+CGRO0ja5cxAzMVm6pIkEqm9srCY9E=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=U6jXkKTmXi4+5olIp/cAoK6TvZigMogvTz6GiL6jZpfocmI3FA3eUpNy7rR3gorUW
	 spRRYC824tZ5FbwutyXVmtjfnkISuAGAQl1iEFcf3blNwIyIrFT4HiZ9cL6C1ijx30
	 3xhA7JPcKQm/KYMf6FDnN1kYFZVnFF1kI6FGwTk+1gWzKkhpRuLusgSggehnSjgVsM
	 KU8lckhNZ3evt/Suk9For2M9Jel/9f54XTFySb8kGTCdX4rLICs3v8PczKt+4lz0mY
	 TktaxjCA+kVKp9h1LsqB+ZLxE2OWYJlJus/H7pVXCYsBx5nmoJ5NmbrE3ijI4Fd/KZ
	 DguGRvq0dCzcA==
Date: Fri, 11 Dec 2026 20:46:27 +0000
To: xen-devel@lists.xenproject.org
From: faycalbaklouti <uugzozefng@proton.me>
Cc: Jan Beulich <jbeulich@suse.com>, Andrew Cooper <andrew.cooper3@citrix.com>, =?utf-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, Teddy Astie <teddy.astie@vates.tech>, "Daniel P. Smith" <dpsmith@apertussolutions.com>
Subject: [RFC PATCH] x86/passthrough: validate PCI device and intx bounds in pt_irq
Message-ID: <179702198104.2145776.11015581065963018861@proton.me>
Feedback-ID: 238960084:user:proton
X-Pm-Message-ID: 2b5c932df421ae23c49cc460412627235127cd1b
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1797051414-01EC2A5B-63BFFF5E/0/0
X-purgate-type: clean
X-purgate-size: 4536
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

XEN_DOMCTL_bind_pt_irq and XEN_DOMCTL_unbind_pt_irq authorize via
xsm_pt_irq_binding(XSM_DM_PRIV, ...), so a deprivileged device-model
stubdomain can invoke them for its target HVM guest on any permitted
IRQ. Two validation checks are missing:

1. In arch_do_domctl(), when domain_pirq_to_irq(d, bind->machine_irq)
   returns <=3D 0, XEN_DOMCTL_bind_pt_irq sets ret =3D -EPERM without
   breaking out, falling through into irq_access_permitted(currd, irq)
   and overwriting ret =3D 0 before calling pt_irq_create_bind().
   XEN_DOMCTL_unbind_pt_irq lacks the irq <=3D 0 check altogether.
2. pt_irq_create_bind() and pt_irq_destroy_bind() read 8-bit
   pt_irq_bind->u.pci.device (0..255) and u.pci.intx (0..255) without
   bounding device <=3D 0x1f or intx <=3D 3, and then index the 32x4 bitmap
   d->arch.hvm.irq->dpci->mapping and 32-entry mirq->domid_map /
   girq[device][intx] arrays out of bounds in hypervisor heap memory.

Break out immediately with -EPERM when domain_pirq_to_irq() <=3D 0 in both
domctl cases, bound machine_gsi < d->nr_pirqs in pt_irq_destroy_bind(),
and reject device > 0x1f or intx > 3 for non-hardware target domains in
PT_IRQ_TYPE_PCI and PT_IRQ_TYPE_MSI_TRANSLATE.

Found and fixed with an AI coding assistant.

Fixes: fbe487b996b5 ("PCI passthru: VT-d I/O hooks.")
---
Not signed off: I contribute anonymously, and a Xen Signed-off-by needs
the author's real name. If the change looks right to you, please take it
over under your own name.

Note: this issue was also sent to security@xenproject.org on 2026-12-10.

Tested: hypervisor builds cleanly with -Wall -Werror (CONFIG_DEBUG=3Dn and
CONFIG_DEBUG=3Dy) on staging (f0afc445e945); reproduced pre-fix Ring -1
#GP crash in hvm_dpci_eoi() from an XSM_DM_PRIV stubdomain and post-fix
-EINVAL rejection on booted staging (CONFIG_DEBUG=3Dn) under Intel VT-d.

An AI coding assistant prepared this patch and email.

 xen/arch/x86/domctl.c             | 12 +++++++++++-
 xen/drivers/passthrough/x86/hvm.c | 14 ++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/xen/arch/x86/domctl.c b/xen/arch/x86/domctl.c
index 3383d32db6..210660902b 100644
--- a/xen/arch/x86/domctl.c
+++ b/xen/arch/x86/domctl.c
@@ -627,7 +627,10 @@ long arch_do_domctl(
=20
         irq =3D domain_pirq_to_irq(d, bind->machine_irq);
         if ( irq <=3D 0 )
+        {
             ret =3D -EPERM;
+            break;
+        }
=20
         read_lock(&currd->caps_lock);
=20
@@ -653,7 +656,7 @@ long arch_do_domctl(
     case XEN_DOMCTL_unbind_pt_irq:
     {
         struct xen_domctl_bind_pt_irq *bind =3D &domctl->u.bind_pt_irq;
-        int irq =3D domain_pirq_to_irq(d, bind->machine_irq);
+        int irq;
=20
         ret =3D -EINVAL;
         if ( !is_hvm_domain(d) )
@@ -663,6 +666,13 @@ long arch_do_domctl(
         if ( ret )
             break;
=20
+        irq =3D domain_pirq_to_irq(d, bind->machine_irq);
+        if ( irq <=3D 0 )
+        {
+            ret =3D -EPERM;
+            break;
+        }
+
         read_lock(&currd->caps_lock);
=20
         if ( !irq_access_permitted(currd, irq) )
diff --git a/xen/drivers/passthrough/x86/hvm.c b/xen/drivers/passthrough/x8=
6/hvm.c
index 9f8e6c8cd5..9f0c1e8383 100644
--- a/xen/drivers/passthrough/x86/hvm.c
+++ b/xen/drivers/passthrough/x86/hvm.c
@@ -228,6 +228,12 @@ int pt_irq_create_bind(
     if ( pirq < 0 || pirq >=3D d->nr_pirqs )
         return -EINVAL;
=20
+    if ( (pt_irq_bind->irq_type =3D=3D PT_IRQ_TYPE_PCI ||
+          pt_irq_bind->irq_type =3D=3D PT_IRQ_TYPE_MSI_TRANSLATE) &&
+         !is_hardware_domain(d) &&
+         (pt_irq_bind->u.pci.device > 0x1f || pt_irq_bind->u.pci.intx > 3)=
 )
+        return -EINVAL;
+
     ASSERT(local_irq_is_enabled());
=20
  restart:
@@ -589,12 +595,20 @@ int pt_irq_destroy_bind(
     struct pirq *pirq;
     const char *what =3D NULL;
=20
+    if ( machine_gsi >=3D d->nr_pirqs )
+        return -EINVAL;
+
     ASSERT(local_irq_is_enabled());
=20
     switch ( pt_irq_bind->irq_type )
     {
     case PT_IRQ_TYPE_PCI:
     case PT_IRQ_TYPE_MSI_TRANSLATE:
+        if ( !is_hardware_domain(d) &&
+             (pt_irq_bind->u.pci.device > 0x1f ||
+              pt_irq_bind->u.pci.intx > 3) )
+            return -EINVAL;
+
         if ( iommu_verbose )
         {
             unsigned int device =3D pt_irq_bind->u.pci.device;

base-commit: f0afc445e94540f0ebc60905225b11b28da822c6
--=20
2.43.0



