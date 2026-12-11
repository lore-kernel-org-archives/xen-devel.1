Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECCA606A329
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 02:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBb2NWTW
Received: from list by lists.xenproject.org with outflank-mailman.1523157.1710063 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqMA-0007Ac-2l; Fri, 11 Dec 2026 02:27:34 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523157.1710063; Fri, 11 Dec 2026 02:27:34 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbqM9-0007AV-W5; Fri, 11 Dec 2026 02:27:33 +0000
Received: by outflank-mailman (input) for mailman id 1523157;
 Fri, 11 Dec 2026 02:27:32 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbqM8-00079K-Ll
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:27:32 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbqM7-004qxH-Ri
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 03:27:31 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5f86-e002-0a2a0a5209dd-0a2a450bdd02-12
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 03:27:31 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5f92-b7e8-0a2a450b0019-ac6904fe9916-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 03:27:31 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E2F9C61172;
 Fri, 11 Dec 2026 02:27:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90E921F0093B;
 Fri, 11 Dec 2026 02:27:27 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=k20260515 header.d=kernel.org header.i="@kernel.org" header.h="Date:From:To:cc:Subject:In-Reply-To:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956049;
	bh=aTiA4kO3yLpblGtATspGyj91q4Ag1pCSwo5+o9SJUB4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=cBb2NWTW95fX9p09RGzZlNEOo5eDbfF1G4OuJ7En8802xzcaxrUbaza/GrwKXXvB+
	 2Zy+9Ba7bdRCBP1Dpuk3+IbLSjbw5DRC9BHR11p1Wk076D8KREazTu5jubaRyf9DD9
	 L5lT5hU+/nmFOy394erh6ZGO3xLyOsdm0L1jIxNooP5xXZU8RiDfZRdUc5gM2Orae0
	 GTzo0q04ZO/ZpH79aQL/fF0iAt5F1JhFY927FeXTJm2z/AAlebZIrrh3k/4X+owZF8
	 WC+mu8NUr+YxxcsrxYmxwO/g4YPPQ4wdlls3imBTb1dam9MX4ygvcpP9UwPlqaOJ5Q
	 xhvSEVX9dmpcw==
Date: Thu, 10 Dec 2026 18:27:26 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksii Moisieiev <Oleksii_Moisieiev@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    George Dunlap <gwd@xenproject.org>, Jan Beulich <jbeulich@suse.com>, 
    Juergen Gross <jgross@suse.com>, Julien Grall <julien@xen.org>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Nick Rosbrook <enr0n@ubuntu.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    Grygorii Strashko <grygorii_strashko@epam.com>
Subject: Re: [PATCH v17 1/6] xen/domctl: chain SCI handling before IOMMU in
 assign_device domctl
In-Reply-To: <b6642d12834c284f535c37e7e2c6300b7cb36811.1796919361.git.oleksii_moisieiev@epam.com>
Message-ID: <0c204762-7980-5acf-918f-17bf1dadb59f@kernel.org>
References: <cover.1796919361.git.oleksii_moisieiev@epam.com> <b6642d12834c284f535c37e7e2c6300b7cb36811.1796919361.git.oleksii_moisieiev@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-1235542412-1796956049=:2134713"
X-purgate-ID: tlsNG-42698a/1796956051-A88C99EA-000FBF7C/0/0
X-purgate-type: clean
X-purgate-size: 17930
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-1235542412-1796956049=:2134713
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Thu, 10 Dec 2026, Oleksii Moisieiev wrote:
> From: Grygorii Strashko <grygorii_strashko@epam.com>
> 
> Add chained handling of assigned DT devices to support access-controller
> functionality through SCI framework, so a DT device assign request can be
> passed to firmware for processing and enabling VM access to the requested
> device (for example, device power management through SCMI).
> 
> The SCI access-controller DT device processing is called before the IOMMU
> path. It runs for any DT-described device (protected or not, and even when
> the IOMMU is disabled). The IOMMU path remains unchanged for PCI devices;
> only the DT path is relaxed to permit non-IOMMU devices.
> 
> This lets xl.cfg:"dtdev" list both IOMMU-protected and non-protected DT
> devices:
> 
> dtdev = [
>     "/soc/video@e6ef0000", <- IOMMU protected device
>     "/soc/i2c@e6508000", <- not IOMMU protected device
> ]
> 
> The change is done in two parts:
> 1) call sci_do_domctl() in do_domctl() before IOMMU processing. If
> sci_do_domctl() reports an error other than -ENXIO, treat it as
> authoritative and skip the IOMMU path. A return of -ENXIO indicates
> that SCI did not handle the request and is ignored, allowing the
> existing IOMMU handling to run unchanged. sci_do_domctl() looks the
> device up under dt_host_lock with the same is_dying and flags checks as
> iommu_do_dt_domctl(). If the IOMMU path then fails, sci_revert_domctl()
> revokes the access granted by SCI through the new deassign_dt_device
> mediator callback, so no firmware permission outlives a failed
> assignment. A failure part-way through the access-controllers entries
> revokes the entries already granted. A mediator providing
> assign_dt_device must also provide deassign_dt_device.
> XEN_DOMCTL_deassign_device revokes the SCI access through the same
> callback before the IOMMU path, with the flags check of the IOMMU
> deassign path, so firmware resources are freed with the device. A
> failing IOMMU deassignment leaves the access revoked;
> 2) update iommu_do_dt_domctl() to check for dt_device_is_protected() and
> not fail if DT device is not protected by IOMMU, on assign and deassign.
> iommu_do_pci_domctl
> doesn't need to be updated because iommu_do_domctl first tries
> iommu_do_pci_domctl (when CONFIG_HAS_PCI) and falls back to
> iommu_do_dt_domctl only if PCI returns -ENODEV.
> 
> The new dt_device_is_protected() bypass in iommu_do_dt_domctl only
> applies to DT-described devices; SCI parameters are carried via DT
> nodes. PCI devices handled by iommu_do_pci_domctl do not carry DT/SCI
> metadata in this path, so there is no notion of “SCI parameters on a
> non-IOMMU-protected PCI device” for it to interpret or to skip. The PCI
> path should continue to report errors if assignment cannot be performed
> by the IOMMU layer. So we should leave iommu_do_pci_domctl unchanged; the
> SCI/DT-specific relaxations belong only in the DT path. Also SCI handling
> only exists when DT is present.
> 
> Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
> Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
> ---
> 
> Changes in v17:
> - look the device up under dt_host_lock and apply the is_dying and flags
>   checks done by iommu_do_dt_domctl()
> - add the deassign_dt_device mediator callback and sci_revert_domctl():
>   revoke the SCI grant when the IOMMU path fails, and revoke already
>   granted entries when a later access-controllers entry fails
> - require deassign_dt_device when assign_dt_device is provided
> - sci_revert_domctl() returns early unless the mediator provides both
>   assign_dt_device and deassign_dt_device
> - sci_deassign_dt_device() checks for the mediator and its
>   deassign_dt_device callback, as sci_assign_dt_device() does for
>   assign_dt_device, and returns the first error
> - handle XEN_DOMCTL_deassign_device: revoke the SCI access to the device
>   before the IOMMU path, so firmware resources are freed; a failing IOMMU
>   deassignment leaves the access revoked
> - let iommu_do_dt_domctl() deassign a DT device which is not protected by
>   an IOMMU, as it already does on assign
> - drop Stefano's R-b and Jan's Ack, as the patch logic changed

Some of my comments on the previous version were not addressed. To make
things easier, I made the changes myself and also added my reviewed-by.
If you are OK with it I can commit it.

---
xen/domctl: chain SCI handling before IOMMU in assign_device domctl

From: Grygorii Strashko <grygorii_strashko@epam.com>

Add chained handling of assigned DT devices to support access-controller
functionality through SCI framework, so a DT device assign request can be
passed to firmware for processing and enabling VM access to the requested
device (for example, device power management through SCMI).

The SCI access-controller DT device processing is called before the IOMMU
path. It runs for any DT-described device, protected by an IOMMU or not.
The domain must still have the IOMMU enabled: iommu_do_domctl() fails
otherwise and the SCI grant is revoked. The IOMMU path remains unchanged
for PCI devices; only the DT path is relaxed to permit non-IOMMU devices
which have an "access-controllers" property.

This lets xl.cfg:"dtdev" list both IOMMU-protected and non-protected DT
devices:

dtdev = [
    "/soc/video@e6ef0000", <- IOMMU protected device
    "/soc/i2c@e6508000", <- not IOMMU protected device
]

The change is done in two parts:
1) call sci_do_domctl() in do_domctl() before IOMMU processing. If
sci_do_domctl() reports an error other than -ENXIO, treat it as
authoritative and skip the IOMMU path. A return of -ENXIO indicates
that SCI did not handle the request and is ignored, allowing the
existing IOMMU handling to run unchanged. sci_do_domctl() looks the
device up under dt_host_lock with the same is_dying and flags checks as
iommu_do_dt_domctl(), and refuses an IOMMU-protected device which is
already assigned with -EBUSY before granting anything, so the revert
below cannot revoke the access of the device's owner. If the IOMMU
path then fails, sci_revert_domctl() revokes the access granted by SCI
through the new deassign_dt_device mediator callback, so no firmware
permission outlives a failed assignment. A failure part-way through the
access-controllers entries revokes the entries already granted. A
mediator providing assign_dt_device must also provide deassign_dt_device.
XEN_DOMCTL_deassign_device revokes the SCI access through the same
callback before the IOMMU path, with the flags check of the IOMMU
deassign path, so firmware resources are freed with the device. A
failing IOMMU deassignment leaves the access revoked;
2) update iommu_do_dt_domctl() not to fail, on assign and deassign, for
a DT device which is not protected by an IOMMU but has an
"access-controllers" property. Other unprotected DT devices are still
refused, as before.
iommu_do_pci_domctl
doesn't need to be updated because iommu_do_domctl first tries
iommu_do_pci_domctl (when CONFIG_HAS_PCI) and falls back to
iommu_do_dt_domctl only if PCI returns -ENODEV.

The new dt_device_is_protected() bypass in iommu_do_dt_domctl only
applies to DT-described devices; SCI parameters are carried via DT
nodes. PCI devices handled by iommu_do_pci_domctl do not carry DT/SCI
metadata in this path, so there is no notion of “SCI parameters on a
non-IOMMU-protected PCI device” for it to interpret or to skip. The PCI
path should continue to report errors if assignment cannot be performed
by the IOMMU layer. So we should leave iommu_do_pci_domctl unchanged; the
SCI/DT-specific relaxations belong only in the DT path. Also SCI handling
only exists when DT is present.

Signed-off-by: Grygorii Strashko <grygorii_strashko@epam.com>
Signed-off-by: Oleksii Moisieiev <oleksii_moisieiev@epam.com>
[stefano: limit the non-IOMMU bypass to access-controlled devices,
 refuse an already-assigned device before the SCI grant, fix commit
 message]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Link: https://lore.kernel.org/r/b6642d12834c284f535c37e7e2c6300b7cb36811.1796919361.git.oleksii_moisieiev@epam.com
---
 xen/arch/arm/firmware/sci.c             | 146 ++++++++++++++++++++++++
 xen/arch/arm/include/asm/firmware/sci.h |  24 ++++
 xen/common/domctl.c                     |  22 ++++
 xen/drivers/passthrough/device_tree.c   |  16 +++
 4 files changed, 208 insertions(+)

diff --git a/xen/arch/arm/firmware/sci.c b/xen/arch/arm/firmware/sci.c
index f73ed060921a..85a4983ed5a0 100644
--- a/xen/arch/arm/firmware/sci.c
+++ b/xen/arch/arm/firmware/sci.c
@@ -24,6 +24,10 @@ int sci_register(const struct sci_mediator_ops *ops)
     if ( !ops->domain_init || !ops->domain_destroy || !ops->handle_call )
         return -EINVAL;
 
+    /* A grant must be revocable if the rest of an assignment fails. */
+    if ( ops->assign_dt_device && !ops->deassign_dt_device )
+        return -EINVAL;
+
     cur_mediator = ops;
 
     return 0;
@@ -126,6 +130,148 @@ int sci_assign_dt_device(struct domain *d, struct dt_device_node *dev)
     return 0;
 }
 
+/*
+ * Revoke the access to every access-controllers entry of @dev. All entries
+ * are tried; the first error is returned.
+ */
+static int sci_deassign_dt_device(struct domain *d,
+                                  struct dt_device_node *dev)
+{
+    struct dt_phandle_args ac_spec;
+    int index = 0;
+    int ret = 0, rc;
+
+    if ( !cur_mediator )
+        return 0;
+
+    if ( !cur_mediator->deassign_dt_device )
+        return 0;
+
+    while ( !dt_parse_phandle_with_args(dev, "access-controllers",
+                                        "#access-controller-cells", index,
+                                        &ac_spec) )
+    {
+        rc = cur_mediator->deassign_dt_device(d, &ac_spec);
+        if ( rc )
+        {
+            printk(XENLOG_WARNING "sci: cannot revoke %s access for %pd\n",
+                   dt_node_full_name(dev), d);
+            if ( !ret )
+                ret = rc;
+        }
+
+        index++;
+    }
+
+    return ret;
+}
+
+int sci_do_domctl(struct xen_domctl *domctl, struct domain *d,
+                  XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
+{
+    struct dt_device_node *dev;
+    int ret = 0;
+
+    switch ( domctl->cmd )
+    {
+    case XEN_DOMCTL_assign_device:
+        ret = -ENXIO;
+        if ( domctl->u.assign_device.dev != XEN_DOMCTL_DEV_DT )
+            break;
+
+        if ( !cur_mediator )
+            break;
+
+        if ( !cur_mediator->assign_dt_device )
+            break;
+
+        read_lock(&dt_host_lock);
+
+        if ( d->is_dying || domctl->u.assign_device.flags )
+            ret = -EINVAL;
+        else
+            ret = dt_find_node_by_gpath(domctl->u.assign_device.u.dt.path,
+                                        domctl->u.assign_device.u.dt.size,
+                                        &dev);
+
+        /*
+         * Refuse a device the IOMMU path would reject as already assigned,
+         * before granting: the revert would revoke its owner's access.
+         * domain_list only changes under the domctl lock or with
+         * dt_host_lock held for writing.
+         */
+        if ( !ret && dt_device_is_protected(dev) &&
+             !list_empty(&dev->domain_list) )
+            ret = -EBUSY;
+
+        if ( !ret )
+        {
+            ret = sci_assign_dt_device(d, dev);
+            /* Do not leave a partial grant behind. */
+            if ( ret )
+                sci_deassign_dt_device(d, dev);
+        }
+
+        read_unlock(&dt_host_lock);
+
+        break;
+
+    case XEN_DOMCTL_deassign_device:
+        ret = -ENXIO;
+        if ( domctl->u.assign_device.dev != XEN_DOMCTL_DEV_DT )
+            break;
+
+        if ( !cur_mediator )
+            break;
+
+        if ( !cur_mediator->deassign_dt_device )
+            break;
+
+        read_lock(&dt_host_lock);
+
+        /* Same checks as the IOMMU deassign path. */
+        if ( domctl->u.assign_device.flags )
+            ret = -EINVAL;
+        else
+            ret = dt_find_node_by_gpath(domctl->u.assign_device.u.dt.path,
+                                        domctl->u.assign_device.u.dt.size,
+                                        &dev);
+
+        if ( !ret )
+            ret = sci_deassign_dt_device(d, dev);
+
+        read_unlock(&dt_host_lock);
+
+        break;
+
+    default:
+        /* do not fail here as call is chained with iommu handling */
+        break;
+    }
+
+    return ret;
+}
+
+void sci_revert_domctl(struct xen_domctl *domctl, struct domain *d)
+{
+    struct dt_device_node *dev;
+
+    /* Only revert what the grant path in sci_do_domctl() could do. */
+    if ( domctl->cmd != XEN_DOMCTL_assign_device ||
+         domctl->u.assign_device.dev != XEN_DOMCTL_DEV_DT ||
+         !cur_mediator || !cur_mediator->assign_dt_device ||
+         !cur_mediator->deassign_dt_device )
+        return;
+
+    read_lock(&dt_host_lock);
+
+    if ( !dt_find_node_by_gpath(domctl->u.assign_device.u.dt.path,
+                                domctl->u.assign_device.u.dt.size, &dev) )
+        sci_deassign_dt_device(d, dev);
+
+    read_unlock(&dt_host_lock);
+}
+
 static int __init sci_init(void)
 {
     struct dt_device_node *np;
diff --git a/xen/arch/arm/include/asm/firmware/sci.h b/xen/arch/arm/include/asm/firmware/sci.h
index 1d566be8e251..51be79720f64 100644
--- a/xen/arch/arm/include/asm/firmware/sci.h
+++ b/xen/arch/arm/include/asm/firmware/sci.h
@@ -72,6 +72,15 @@ struct sci_mediator_ops {
      * Optional.
      */
     int (*assign_dt_device)(struct domain *d, struct dt_phandle_args *ac_spec);
+
+    /*
+     * SCI driver callback to revoke access granted by assign_dt_device,
+     * when a DT device is deassigned or the IOMMU part of its assignment
+     * failed.
+     * Mandatory if assign_dt_device is provided.
+     */
+    int (*deassign_dt_device)(struct domain *d,
+                              struct dt_phandle_args *ac_spec);
 };
 
 
@@ -146,6 +155,21 @@ int sci_dt_finalize(struct domain *d, void *fdt);
  * control" functionality.
  */
 int sci_assign_dt_device(struct domain *d, struct dt_device_node *dev);
+
+/*
+ * SCI domctl handler
+ *
+ * XEN_DOMCTL_assign_device and XEN_DOMCTL_deassign_device are handled for
+ * DT devices.
+ */
+int sci_do_domctl(struct xen_domctl *domctl, struct domain *d,
+                  XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl);
+
+/*
+ * Revoke the access granted by sci_do_domctl() when the IOMMU handling of
+ * the same request failed.
+ */
+void sci_revert_domctl(struct xen_domctl *domctl, struct domain *d);
 #else
 
 #include <public/arch-arm.h>
diff --git a/xen/common/domctl.c b/xen/common/domctl.c
index b1a56600c65e..42d9033259f9 100644
--- a/xen/common/domctl.c
+++ b/xen/common/domctl.c
@@ -29,6 +29,9 @@
 #include <xen/xvmalloc.h>
 
 #include <asm/current.h>
+#ifdef CONFIG_ARM
+#include <asm/firmware/sci.h>
+#endif
 #include <asm/irq.h>
 #include <asm/page.h>
 #include <asm/p2m.h>
@@ -921,7 +924,26 @@ long do_domctl(XEN_GUEST_HANDLE_PARAM(xen_domctl_t) u_domctl)
     case XEN_DOMCTL_assign_device:
     case XEN_DOMCTL_test_assign_device:
     case XEN_DOMCTL_deassign_device:
+        /*
+         * Chain SCI DT handling ahead of the IOMMU path so an SCI mediator
+         * can authorise or revoke access to access-controlled DT devices.
+         * Unhandled cases report -ENXIO, which is ignored. Any other SCI
+         * error aborts before the IOMMU path runs. If the IOMMU path fails
+         * an assignment, the SCI access granted for the device is revoked;
+         * a failed deassignment leaves the access revoked.
+         */
+#ifdef CONFIG_ARM_SCI
+        ret = sci_do_domctl(op, d, u_domctl);
+        if ( ret < 0 && ret != -ENXIO )
+            break;
+#endif
+
         ret = iommu_do_domctl(op, d, u_domctl);
+
+#ifdef CONFIG_ARM_SCI
+        if ( ret < 0 )
+            sci_revert_domctl(op, d);
+#endif
         break;
 
     case XEN_DOMCTL_get_paging_mempool_size:
diff --git a/xen/drivers/passthrough/device_tree.c b/xen/drivers/passthrough/device_tree.c
index d739a0a648eb..d15bd80f0cd9 100644
--- a/xen/drivers/passthrough/device_tree.c
+++ b/xen/drivers/passthrough/device_tree.c
@@ -381,6 +381,14 @@ int iommu_do_dt_domctl(struct xen_domctl *domctl, struct domain *d,
             break;
         }
 
+        /* Only SCI access-controlled devices may lack IOMMU protection. */
+        if ( !dt_device_is_protected(dev) &&
+             dt_property_read_bool(dev, "access-controllers") )
+        {
+            ret = 0;
+            break;
+        }
+
         ret = iommu_assign_dt_device(d, dev);
 
         if ( ret )
@@ -414,6 +422,14 @@ int iommu_do_dt_domctl(struct xen_domctl *domctl, struct domain *d,
             break;
         }
 
+        /* Only SCI access-controlled devices may lack IOMMU protection. */
+        if ( !dt_device_is_protected(dev) &&
+             dt_property_read_bool(dev, "access-controllers") )
+        {
+            ret = 0;
+            break;
+        }
+
         ret = iommu_deassign_dt_device(d, dev);
 
         if ( ret )
-- 
2.47.3

--8323329-1235542412-1796956049=:2134713--

