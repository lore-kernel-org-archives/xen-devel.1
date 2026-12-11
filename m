Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4933C606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAdsV4S7
Received: from list by lists.xenproject.org with outflank-mailman.1523111.1710037 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpUC-0006nP-LI; Fri, 11 Dec 2026 01:31:48 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523111.1710037; Fri, 11 Dec 2026 01:31:48 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpUC-0006nI-GN; Fri, 11 Dec 2026 01:31:48 +0000
Received: by outflank-mailman (input) for mailman id 1523111;
 Fri, 11 Dec 2026 01:31:47 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbpUB-0006nC-66
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:31:47 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbpUA-007SPS-JH
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:31:46 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5273-2eae-0a2a0a5409dd-0a2a4504dd08-8
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:31:46 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5281-b57f-0a2a45040019-ac6904fe8ae2-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:31:46 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 8EBF560CBE;
 Fri, 11 Dec 2026 01:31:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6FFA1F0092B;
 Fri, 11 Dec 2026 01:31:40 +0000 (UTC)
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
	s=k20260515; t=1796952704;
	bh=0yTTZHALLz8vTBgurUdWqoky4rRci96JzGHI0IAewnc=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OAdsV4S7fEyPdK2N+XfmiAnYh7QcS2OjWNyqiUFoZsvVaOhPISuoUZv7vtFrXEKzp
	 uVHxVMlgLPOgZyOyS+DQU/fyR63pl742qfWv0K1tmjuIOaCtl9+Rw+yk9eVa0b54BL
	 /cAo1/5DOKQxspFApX3klcz7bqi+fs71P0sv3Z2dYsbdjLIur+dx6cbhJswHhWynJM
	 xkHKN5Q2WomWr4m4tLtIB+EmthneO5Lr3cLmXX9UW07qoNN9lP4Zw3eHgnA2+cJpv4
	 7GCPWwf3zv0rBG+TgFU/8o6ApGhPD5X/Bp0H6Ffw/4cnoc5VHR1/OsQmKHYcsbZ7L6
	 Q1v1toVUEo0gg==
Date: Thu, 10 Dec 2026 17:31:39 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stewart Hildebrand <stewart.hildebrand@amd.com>, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Community Manager <community.manager@xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.com>, 
    "Daniel P. Smith" <dpsmith@apertussolutions.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@citrix.com>
Subject: Re: [PATCH v5 4/5] vpci: add SR-IOV support for PVH Dom0
In-Reply-To: <a577bf8e46be350709ac56248d958729e24cb673.1795603723.git.mykyta_poturai@epam.com>
Message-ID: <eb4e4c99-5d44-790b-3d52-e4611e1d22dc@kernel.org>
References: <cover.1795603723.git.mykyta_poturai@epam.com> <a577bf8e46be350709ac56248d958729e24cb673.1795603723.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-32040183-1796952704=:2134713"
X-purgate-ID: tlsNG-ebf023/1796952706-52CCFB50-55C1129E/0/0
X-purgate-type: clean
X-purgate-size: 32652
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-32040183-1796952704=:2134713
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Wed, 25 Nov 2026, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> This code is expected to only be used by privileged domains,
> unprivileged domains should not get access to the SR-IOV capability.
> 
> Implement a write handler for the SR-IOV control register, so Xen can
> discover the VFs a PF enables and map their BARs. VF BARs live in the
> PF's capability and are re-sized on every VF Enable, as the System Page
> Size register can change them. They decode only while both VF Enable
> and VF MSE are set.
> 
> We need to modify vf_rlen in control_write but we can't do it cleanly
> from pdev because write callback only accepts const pdev. Moving vf_rlen
> inside of struct vpci_sriov is also not possible because it is used
> before vpci init. So pass it to control_write as additional data to not
> require dropping const inside.
> 
> Xen adds the VFs itself: on VF Enable their routing IDs are recorded
> and config space accesses to them terminated for 100ms, as the spec
> permits; the first access past that adds the VF. Clearing VF Enable
> removes them again.
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> ---
> v4->v5:
> * re-check pending VFs under pcidevs_lock to prevent races
> * make VF marking all-or-nothing, reject 0 VF stride
> * replace ~0 SBDF sentinel with a dedicated atomic flag
> * only skip PHYSDEVOP_pci_device_add for VFs when the caller has vPCI
> * check is_hardware_domain(pdev->domain) instead of XSM
> * drop unlikely(), physfn_vf_bars and a redundant ASSERT()
> * limit the CHANGELOG entry to x86 and sort sriov.o in the Makefile
> * message, comment and style fixes
> 
> v3->v4:
> * add VFs in Xen instead of requiring the hardware domain to report
>   them
> * drop the emulated command register read for VFs; PCI_COMMAND_MEMORY
>   is read-only 0 on a VF and must not control mapping
> * require VF Enable in addition to MSE before mapping
> * cache the SR-IOV capability position at init
> * address review comments on vf_init_bars(), init_sriov(),
>   cleanup_sriov() and size_vf_bars()
> * change SOB order
> 
> v2->v3:
> * rework adding VFs with multiple mapping operations support
> * switch back to no longer adding VFs withing Xen
> * use private.h
> * style fixes
> * fixup cleanup_sriov
> * emulate command register read for VFs
> 
> v1->v2:
> * switch to VF discovery by Xen
> * fix sequential vpci_modify_bars calls
> * move documentation changes to a separate commit
> ---
>  CHANGELOG.md                  |   2 +
>  SUPPORT.md                    |   2 -
>  tools/tests/vpci/emul.h       |   6 +
>  xen/drivers/passthrough/pci.c |  46 ++++
>  xen/drivers/pci/physdev.c     |   3 +
>  xen/drivers/vpci/Makefile     |   1 +
>  xen/drivers/vpci/header.c     |  10 +-
>  xen/drivers/vpci/private.h    |  14 +
>  xen/drivers/vpci/sriov.c      | 506 ++++++++++++++++++++++++++++++++++
>  xen/drivers/vpci/vpci.c       |  39 +++
>  xen/include/xen/pci.h         |   3 +
>  xen/include/xen/vpci.h        |  25 +-
>  12 files changed, 653 insertions(+), 4 deletions(-)
>  create mode 100644 xen/drivers/vpci/sriov.c
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index 225397f128..34278a133b 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -16,6 +16,8 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>       afterwards.
>  
>  ### Added
> + - On x86:
> +   - PCI SR-IOV is supported for PVH dom0.
>  
>  ### Removed
>   - On Arm:
> diff --git a/SUPPORT.md b/SUPPORT.md
> index eb07332462..62c9fd54e8 100644
> --- a/SUPPORT.md
> +++ b/SUPPORT.md
> @@ -170,8 +170,6 @@ unexpected behavior or issues on some hardware.
>  
>  At least the following features are missing on a PVH dom0:
>  
> -  * PCI SR-IOV.
> -
>    * Native NMI forwarding (nmi=dom0 command line option).
>  
>    * MCE handling.
> diff --git a/tools/tests/vpci/emul.h b/tools/tests/vpci/emul.h
> index 38211afbb8..ccc25d0a9b 100644
> --- a/tools/tests/vpci/emul.h
> +++ b/tools/tests/vpci/emul.h
> @@ -63,6 +63,8 @@ typedef bool spinlock_t;
>  #define read_unlock(l) (*(l) = false)
>  #define write_lock(l) (*(l) = true)
>  #define write_unlock(l) (*(l) = false)
> +#define pcidevs_lock()
> +#define pcidevs_unlock()
>  
>  typedef union {
>      uint32_t sbdf;
> @@ -101,6 +103,10 @@ typedef union {
>  #define pci_get_pdev(...) (&test_pdev)
>  #define pci_get_ro_map(...) NULL
>  
> +#define pci_vf_setup_pending(...) false
> +#define vpci_sriov_add_vf(...) false
> +#define vpci_sriov_drop_vfs(...)
> +
>  #define test_bit(...) false
>  
>  /* Dummy native helpers. Writes are ignored, reads return 1's. */
> diff --git a/xen/drivers/passthrough/pci.c b/xen/drivers/passthrough/pci.c
> index 578472d068..5eba3b4813 100644
> --- a/xen/drivers/passthrough/pci.c
> +++ b/xen/drivers/passthrough/pci.c
> @@ -32,6 +32,7 @@
>  #include <xen/softirq.h>
>  #include <xen/tasklet.h>
>  #include <xen/vpci.h>
> +#include <xen/xvmalloc.h>
>  #include <xen/msi.h>
>  #include <xsm/xsm.h>
>  #include "ats.h"
> @@ -40,6 +41,8 @@ struct pci_seg {
>      struct list_head alldevs_list;
>      u16 nr;
>      unsigned long *ro_map;
> +    /* BDFs of VFs which have been enabled but which Xen has not added yet. */
> +    unsigned long *vf_setup_map;
>      /* bus2bridge_lock protects bus2bridge array */
>      spinlock_t bus2bridge_lock;
>  #define MAX_BUSES 256
> @@ -139,6 +142,49 @@ const unsigned long *pci_get_ro_map(u16 seg)
>      return pseg ? pseg->ro_map : NULL;
>  }
>  
> +/*
> + * vf_setup_map is allocated on first use, serialised by the hardware domain's
> + * pci_lock held by the SR-IOV control register write handler. Readers take
> + * no lock, hence the barrier before publishing it.
> + */
> +int pci_vf_setup_begin(pci_sbdf_t sbdf)
> +{
> +    struct pci_seg *pseg = get_pseg(sbdf.seg);
> +
> +    if ( !pseg )
> +        return -ENODEV;
> +
> +    if ( !pseg->vf_setup_map )
> +    {
> +        unsigned int nr = PCI_BDF(-1, -1, -1) + 1;
> +        unsigned long *map = xvzalloc_array(unsigned long, BITS_TO_LONGS(nr));
> +
> +        if ( !map )
> +            return -ENOMEM;
> +
> +        smp_wmb();
> +        pseg->vf_setup_map = map;
> +    }
> +
> +    return test_and_set_bit(sbdf.bdf, pseg->vf_setup_map) ? -EEXIST : 0;
> +}
> +
> +void pci_vf_setup_end(pci_sbdf_t sbdf)
> +{
> +    const struct pci_seg *pseg = get_pseg(sbdf.seg);
> +
> +    if ( pseg && pseg->vf_setup_map )
> +        clear_bit(sbdf.bdf, pseg->vf_setup_map);
> +}
> +
> +bool pci_vf_setup_pending(pci_sbdf_t sbdf)
> +{
> +    const struct pci_seg *pseg = get_pseg(sbdf.seg);
> +
> +    return pseg && pseg->vf_setup_map &&
> +           test_bit(sbdf.bdf, pseg->vf_setup_map);
> +}
> +
>  static struct phantom_dev {
>      u16 seg;
>      u8 bus, slot, stride;
> diff --git a/xen/drivers/pci/physdev.c b/xen/drivers/pci/physdev.c
> index 5695c300f7..307b19ad84 100644
> --- a/xen/drivers/pci/physdev.c
> +++ b/xen/drivers/pci/physdev.c
> @@ -26,6 +26,9 @@ ret_t pci_physdev_op(int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          if ( copy_from_guest(&add, arg, 1) != 0 )
>              break;
>  
> +        if ( add.flags & XEN_PCI_DEV_VIRTFN && has_vpci(current->domain) )
> +            return 0;

This contradicts the comment in vpci_sriov_add_vf. 


>          pdev_info.is_extfn = (add.flags & XEN_PCI_DEV_EXTFN);
>          if ( add.flags & XEN_PCI_DEV_VIRTFN )
>          {
> diff --git a/xen/drivers/vpci/Makefile b/xen/drivers/vpci/Makefile
> index 9793a4f9b0..888ed349b0 100644
> --- a/xen/drivers/vpci/Makefile
> +++ b/xen/drivers/vpci/Makefile
> @@ -1,3 +1,4 @@
>  obj-y += cap.o
>  obj-y += vpci.o header.o rebar.o
>  obj-$(CONFIG_HAS_PCI_MSI) += msi.o msix.o
> +obj-y += sriov.o
> diff --git a/xen/drivers/vpci/header.c b/xen/drivers/vpci/header.c
> index f3fb420672..98360eca8a 100644
> --- a/xen/drivers/vpci/header.c
> +++ b/xen/drivers/vpci/header.c
> @@ -626,8 +626,13 @@ static void cf_check cmd_write(
>       * Let Dom0 play with all the bits directly except for the memory
>       * decoding one. Bits that are not allowed for DomU are already
>       * handled above and by the rsvdp_mask.
> +     *
> +     * PCI_COMMAND_MEMORY is hardwired to 0 for VFs, so for the hardware domain
> +     * it must not control the mapping: VF memory space is enabled by MSE in the
> +     * PF's SR-IOV control register.
>       */
> -    if ( header->bars_mapped != !!(cmd & PCI_COMMAND_MEMORY) )
> +    if ( !(pdev->info.is_virtfn && is_hardware_domain(pdev->domain)) &&
> +         header->bars_mapped != !!(cmd & PCI_COMMAND_MEMORY) )
>          /*
>           * Ignore the error. No memory has been added or removed from the p2m
>           * (because the actual p2m changes are deferred in defer_map) and the
> @@ -888,6 +893,9 @@ int vpci_init_header(struct pci_dev *pdev)
>  
>      header->guest_cmd = cmd;
>  
> +    if ( pdev->info.is_virtfn )
> +        return vpci_vf_init_header(pdev);
> +
>      /* Disable memory decoding before sizing. */
>      if ( !is_hwdom || (cmd & PCI_COMMAND_MEMORY) )
>          pci_conf_write16(pdev->sbdf, PCI_COMMAND, cmd & ~PCI_COMMAND_MEMORY);
> diff --git a/xen/drivers/vpci/private.h b/xen/drivers/vpci/private.h
> index 45cbc8de37..649576d07c 100644
> --- a/xen/drivers/vpci/private.h
> +++ b/xen/drivers/vpci/private.h
> @@ -58,6 +58,7 @@ struct vpci_map_task {
>  };
>  
>  int __must_check vpci_init_header(struct pci_dev *pdev);
> +int __must_check vpci_vf_init_header(struct pci_dev *pdev);
>  
>  int vpci_init_capabilities(struct pci_dev *pdev, bool ext_only);
>  void vpci_cleanup_capabilities(struct pci_dev *pdev, bool ext_only);
> @@ -154,6 +155,19 @@ static inline size_t vmsix_table_size(const struct vpci *vpci, unsigned int nr)
>  /* Map/unmap the BARs of a vPCI device. */
>  int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only);
>  
> +/*
> + * Handle a config space access to a VF which is enabled in hardware but not
> + * known to Xen yet.  Returns false while the VF need not respond, in which
> + * case the access has to be terminated.
> + */
> +bool vpci_sriov_add_vf(pci_sbdf_t sbdf);
> +
> +/*
> + * Remove the VFs of the PF whose VF Enable the config space write in progress
> + * has cleared.  Same locking requirement as above.
> + */
> +void vpci_sriov_drop_vfs(void);
> +
>  void cf_check vpci_guest_mem_bar_write(const struct pci_dev *pdev,
>                                         unsigned int reg, uint32_t val,
>                                         void *data);
> diff --git a/xen/drivers/vpci/sriov.c b/xen/drivers/vpci/sriov.c
> new file mode 100644
> index 0000000000..be415a98da
> --- /dev/null
> +++ b/xen/drivers/vpci/sriov.c
> @@ -0,0 +1,506 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Handlers for accesses to the SR-IOV capability structure.
> + *
> + * Copyright (C) 2026 Citrix Systems R&D
> + */
> +
> +#include "private.h"
> +
> +#include <xen/sched.h>
> +#include <xen/softirq.h>
> +#include <xen/time.h>
> +#include <xen/vpci.h>
> +#include <xen/xvmalloc.h>
> +
> +static int vf_init_bars(struct pci_dev *vf_pdev)
> +{
> +    int vf_idx;
> +    unsigned int i;
> +    const struct pci_dev *pf_pdev = vf_pdev->pf_pdev;
> +    struct vpci_bar *bars = vf_pdev->vpci->header.bars;
> +    struct vpci_sriov *sriov = pf_pdev->vpci->sriov;
> +
> +    vf_idx = vf_pdev->sbdf.sbdf - (pf_pdev->sbdf.sbdf + sriov->offset);
> +    if ( vf_idx < 0 )
> +        return -EINVAL;
> +
> +    if ( sriov->num_vfs > 1 && !sriov->stride )
> +        return -EINVAL;
> +
> +    if ( sriov->stride )
> +    {
> +        if ( vf_idx % sriov->stride )
> +            return -EINVAL;
> +        vf_idx /= sriov->stride;
> +    }
> +
> +    if ( vf_idx >= sriov->num_vfs )
> +        return -EINVAL;
> +
> +    /*
> +     * Set up BARs for this VF out of PF's VF BARs taking into account
> +     * the index of the VF.
> +     */
> +    for ( i = 0; i < PCI_SRIOV_NUM_BARS; i++ )
> +    {
> +        struct vpci_bar *pf_bar = &pf_pdev->vpci->sriov->vf_bars[i];
> +        struct vpci_bar *bar = &bars[i];
> +
> +        /*
> +         * The upper half of a 64-bit BAR holds no address or size of its own;
> +         * the handlers reach the lower half through its type alone.
> +         */
> +        if ( pf_bar->type == VPCI_BAR_MEM64_HI )
> +        {
> +            bar->type = VPCI_BAR_MEM64_HI;
> +            continue;
> +        }
> +
> +        if ( pf_bar->type != VPCI_BAR_MEM32 &&
> +             pf_bar->type != VPCI_BAR_MEM64_LO )
> +            continue;
> +
> +        bar->addr         = pf_bar->addr + vf_idx * pf_bar->size;
> +        bar->guest_addr   = is_hardware_domain(vf_pdev->domain) ? bar->addr : 0;
> +        bar->size         = pf_bar->size;
> +        bar->type         = pf_bar->type;
> +        bar->prefetchable = pf_bar->prefetchable;
> +    }
> +
> +    return 0;
> +}
> +
> +int vpci_vf_init_header(struct pci_dev *vf_pdev)
> +{
> +    const struct pci_dev *pf_pdev;
> +    int rc = 0;
> +    uint16_t ctrl;
> +
> +    ASSERT(rw_is_write_locked(&vf_pdev->domain->pci_lock));
> +    ASSERT(vf_pdev->info.is_virtfn);
> +
> +    pf_pdev = vf_pdev->pf_pdev;
> +    ASSERT(pf_pdev);
> +
> +    rc = vf_init_bars(vf_pdev);
> +    if ( rc )
> +        return rc;
> +
> +    ctrl = pci_conf_read16(pf_pdev->sbdf,
> +                           pf_pdev->vpci->sriov->pos + PCI_SRIOV_CTRL);
> +
> +    if ( (pf_pdev->domain == vf_pdev->domain) && (ctrl & PCI_SRIOV_CTRL_MSE) )
> +    {
> +        rc = vpci_modify_bars(vf_pdev, PCI_COMMAND_MEMORY, false);
> +        if ( rc )
> +            return rc;
> +    }
> +
> +    return rc;
> +}
> +
> +static int map_vfs(const struct pci_dev *pf_pdev, uint16_t cmd)
> +{
> +    struct pci_dev *vf_pdev;
> +    int rc;
> +
> +    ASSERT(rw_is_write_locked(&pf_pdev->domain->pci_lock));
> +
> +    list_for_each_entry(vf_pdev, &pf_pdev->vf_list, vf_list)
> +    {
> +        /* Don't try to change mapping if it is already in the correct state. */
> +        if ( vf_pdev->vpci->header.bars_mapped == !!cmd )
> +            continue;

A VF that was made assignable (dom_io) or assigned to a domain without
vPCI has vf_pdev->vpci == NULL, so dom0 clearing VF MSE or VF Enable
could crashes? For a VF owned by another domain we don't hold
its pci_lock. I think this needs to skip VFs not owned by the PF's
domain, like vpci_vf_init_header() already does.


> +        rc = vpci_modify_bars(vf_pdev, cmd, false);
> +        if ( rc )
> +        {
> +            gprintk(XENLOG_ERR, "failed to %s VF %pp: %d\n",
> +                    (cmd & PCI_COMMAND_MEMORY) ? "map" : "unmap",
> +                    &vf_pdev->sbdf, rc);
> +            return rc;
> +        }
> +    }
> +
> +    return 0;
> +}
> +
> +static void size_vf_bars(const struct pci_dev *pf_pdev, unsigned int sriov_pos,
> +                         uint64_t *vf_rlen)
> +{
> +    struct vpci_bar *bars = pf_pdev->vpci->sriov->vf_bars;
> +    unsigned int i;
> +    int rc = 0;
> +
> +    ASSERT(rw_is_write_locked(&pf_pdev->domain->pci_lock));
> +    ASSERT(!pf_pdev->info.is_virtfn);
> +
> +    /* Set the BARs addresses and size. */
> +    for ( i = 0; i < PCI_SRIOV_NUM_BARS; i += rc )
> +    {
> +        unsigned int idx = sriov_pos + PCI_SRIOV_BAR + i * 4;
> +        uint32_t bar;
> +        uint64_t addr, size;
> +
> +        bar = pci_conf_read32(pf_pdev->sbdf, idx);
> +
> +        rc = pci_size_mem_bar(pf_pdev->sbdf, idx, &addr, &size,
> +                              PCI_BAR_VF |
> +                              ((i == PCI_SRIOV_NUM_BARS - 1) ? PCI_BAR_LAST
> +                                                             : 0));
> +
> +        /*
> +         * Update vf_rlen on the PF. According to the spec the size of
> +         * the BARs can change if the system page size register is
> +         * modified, so always update rlen when enabling VFs.
> +         */
> +        vf_rlen[i] = size;
> +
> +        if ( !size )
> +        {
> +            bars[i].type = VPCI_BAR_EMPTY;
> +            continue;
> +        }
> +
> +        bars[i].addr = addr;
> +        bars[i].guest_addr = addr;
> +        bars[i].size = size;
> +        bars[i].prefetchable = bar & PCI_BASE_ADDRESS_MEM_PREFETCH;
> +
> +        switch ( rc )
> +        {
> +        case 1:
> +            bars[i].type = VPCI_BAR_MEM32;
> +            break;
> +
> +        case 2:
> +            bars[i].type = VPCI_BAR_MEM64_LO;
> +            bars[i + 1].type = VPCI_BAR_MEM64_HI;
> +            break;
> +
> +        default:
> +            ASSERT_UNREACHABLE();
> +            rc = 1;
> +        }
> +    }
> +}
> +
> +static pci_sbdf_t vf_sbdf(const struct pci_dev *pf_pdev, unsigned int idx)
> +{
> +    const struct vpci_sriov *sriov = pf_pdev->vpci->sriov;
> +    pci_sbdf_t sbdf = pf_pdev->sbdf;
> +
> +    sbdf.bdf += sriov->offset + sriov->stride * idx;
> +
> +    return sbdf;
> +}
> +
> +static int mark_vfs(const struct pci_dev *pf_pdev)
> +{
> +    struct vpci_sriov *sriov = pf_pdev->vpci->sriov;
> +    unsigned int i;
> +
> +    /* VF Offset and VF Stride are only valid while VF Enable is set. */
> +    sriov->offset = pci_conf_read16(pf_pdev->sbdf,
> +                                    sriov->pos + PCI_SRIOV_VF_OFFSET);
> +    sriov->stride = pci_conf_read16(pf_pdev->sbdf,
> +                                    sriov->pos + PCI_SRIOV_VF_STRIDE);
> +
> +    if ( sriov->num_vfs > 1 && !sriov->stride )
> +        return -EINVAL;
> +
> +    for ( i = 0; i < sriov->num_vfs; i++ )
> +    {
> +        pci_sbdf_t sbdf = vf_sbdf(pf_pdev, i);
> +        int rc = pci_vf_setup_begin(sbdf);
> +
> +        if ( rc )
> +        {
> +            gprintk(XENLOG_WARNING, "%pp: cannot set up VF %pp: %d\n",
> +                    &pf_pdev->sbdf, &sbdf, rc);
> +            while ( i-- )
> +                pci_vf_setup_end(vf_sbdf(pf_pdev, i));
> +            return rc;
> +        }
> +    }
> +
> +    sriov->vfs_ready = NOW() + MILLISECS(100);
> +
> +    return 0;
> +}
> +
> +static void unmark_vfs(const struct pci_dev *pf_pdev)
> +{
> +    struct vpci_sriov *sriov = pf_pdev->vpci->sriov;
> +    unsigned int i;
> +
> +    if ( !sriov->vfs_ready )
> +        return;
> +
> +    sriov->vfs_ready = 0;
> +
> +    for ( i = 0; i < sriov->num_vfs; i++ )
> +        pci_vf_setup_end(vf_sbdf(pf_pdev, i));
> +}
> +
> +/* Find the PF which has enabled @sbdf, if that VF is ready to be added. */
> +static const struct pci_dev *ready_pf(const struct domain *d, pci_sbdf_t sbdf)
> +{
> +    const struct pci_dev *pdev;
> +
> +    ASSERT(rw_is_locked(&d->pci_lock));
> +
> +    for_each_pdev ( d, pdev )
> +    {
> +        const struct vpci_sriov *sriov = pdev->vpci ? pdev->vpci->sriov : NULL;
> +        unsigned int i;
> +
> +        if ( !sriov || !sriov->vfs_ready || NOW() < sriov->vfs_ready )
> +            continue;
> +
> +        for ( i = 0; i < sriov->num_vfs; i++ )
> +            if ( vf_sbdf(pdev, i).sbdf == sbdf.sbdf )
> +                return pdev;
> +    }
> +
> +    return NULL;
> +}
> +
> +bool vpci_sriov_add_vf(pci_sbdf_t sbdf)
> +{
> +    struct domain *d = current->domain;
> +    struct pci_dev_info info = { .is_virtfn = true };
> +    const struct pci_dev *pf;
> +    pci_sbdf_t pf_sbdf;
> +    nodeid_t node;
> +    int rc;
> +
> +    read_lock(&d->pci_lock);
> +    pf = ready_pf(d, sbdf);
> +    if ( !pf )
> +    {
> +        read_unlock(&d->pci_lock);
> +        gprintk(XENLOG_DEBUG, "%pp: config space access during VF setup\n",
> +                &sbdf);
> +        return false;
> +    }
> +
> +    pf_sbdf = pf->sbdf;
> +    info.physfn.bus = pf_sbdf.bus;
> +    info.physfn.devfn = pf_sbdf.devfn;
> +    node = pf->node;
> +    read_unlock(&d->pci_lock);
> +
> +    rc = pci_add_device(sbdf.seg, sbdf.bus, sbdf.devfn, &info, node);
> +    if ( rc )
> +        gprintk(XENLOG_ERR, "%pp: cannot add VF %pp: %d\n", &pf_sbdf, &sbdf,
> +                rc);
> +
> +    /*
> +     * Stop terminating accesses either way: a VF which Xen failed to add is
> +     * left for the hardware domain to register.
> +     */
> +    pci_vf_setup_end(sbdf);
> +
> +    return true;
> +}
> +
> +void vpci_sriov_drop_vfs(void)
> +{
> +    struct vcpu *curr = current;
> +    pci_sbdf_t pf_sbdf;
> +    struct pci_dev *pf, *vf, *tmp;
> +
> +    if ( likely(!xchg(&curr->vpci.drop_vfs, false)) )
> +        return;
> +
> +    pf_sbdf = curr->vpci.drop_vfs_pf;
> +
> +    /*
> +     * The unmapping queued by control_write() still references the VF pdevs,
> +     * so it has to complete before they are freed.
> +     */
> +    while ( vpci_process_pending(curr) )
> +        process_pending_softirqs();
> +
> +    pcidevs_lock();
> +    pf = pci_get_pdev(curr->domain, pf_sbdf);
> +    if ( pf )
> +    {
> +        list_for_each_entry_safe(vf, tmp, &pf->vf_list, vf_list)
> +        {
> +            pci_sbdf_t sbdf = vf->sbdf;
> +            int rc = pci_remove_device(sbdf.seg, sbdf.bus, sbdf.devfn);
> +
> +            if ( rc )
> +                gprintk(XENLOG_ERR, "%pp: cannot remove VF %pp: %d\n",
> +                        &pf_sbdf, &sbdf, rc);
> +        }
> +    }
> +    pcidevs_unlock();
> +}
> +
> +static void cf_check control_write(const struct pci_dev *pdev, unsigned int reg,
> +                                   uint32_t val, void *data)
> +{
> +    unsigned int sriov_pos = reg - PCI_SRIOV_CTRL;
> +    struct vpci_sriov *sriov = pdev->vpci->sriov;
> +    uint16_t control = pci_conf_read16(pdev->sbdf, reg);
> +    bool enabled = control & PCI_SRIOV_CTRL_VFE;
> +    bool new_enabled = val & PCI_SRIOV_CTRL_VFE;
> +    /* VF BARs decode only while both VF Enable and VF MSE are set. */
> +    bool decoding = enabled && (control & PCI_SRIOV_CTRL_MSE);
> +    bool new_decoding = new_enabled && (val & PCI_SRIOV_CTRL_MSE);
> +    int rc;
> +
> +    ASSERT(!pdev->info.is_virtfn);
> +
> +    if ( new_enabled == enabled && new_decoding == decoding )
> +    {
> +        pci_conf_write16(pdev->sbdf, reg, val);
> +        return;
> +    }
> +
> +    /* Unmap while the VF pdevs are still around for vpci_modify_bars(). */
> +    if ( decoding && !new_decoding )
> +        map_vfs(pdev, 0);
> +
> +    if ( enabled && !new_enabled )
> +    {
> +        unmark_vfs(pdev);
> +
> +        /* The VFs cease to exist below, so Xen has to remove them. */
> +        if ( !list_empty(&pdev->vf_list) )
> +        {
> +            ASSERT(!current->vpci.drop_vfs);
> +            current->vpci.drop_vfs_pf = pdev->sbdf;
> +            current->vpci.drop_vfs = true;
> +        }
> +    }
> +
> +    if ( !enabled && new_enabled )
> +    {
> +        size_vf_bars(pdev, sriov_pos, data);
> +
> +        /*
> +         * Only update the number of active VFs when enabling, when
> +         * disabling use the cached value in order to always remove the same
> +         * number of VFs that were active.
> +         */
> +        sriov->num_vfs = pci_conf_read16(pdev->sbdf,
> +                                         sriov_pos + PCI_SRIOV_NUM_VF);
> +        if ( mark_vfs(pdev) )
> +            return;
> +    }
> +
> +    if ( !decoding && new_decoding )
> +    {
> +        rc = map_vfs(pdev, PCI_COMMAND_MEMORY);
> +
> +        if ( rc )
> +            map_vfs(pdev, 0);
> +    }
> +
> +    pci_conf_write16(pdev->sbdf, reg, val);
> +}
> +
> +static int cf_check init_sriov(struct pci_dev *pdev)
> +{
> +    unsigned int pos;
> +
> +    if ( pdev->info.is_virtfn )
> +        return -EINVAL;
> +
> +    pos = pci_find_ext_capability(pdev, PCI_EXT_CAP_ID_SRIOV);
> +
> +    ASSERT(pos);
> +
> +    if ( !is_hardware_domain(pdev->domain) )
> +    {
> +        printk(XENLOG_ERR
> +               "%pp: SR-IOV configuration unsupported for unpriv %pd\n",
> +               &pdev->sbdf, pdev->domain);
> +        return -EACCES;
> +    }
> +
> +    pdev->vpci->sriov = xvzalloc(struct vpci_sriov);
> +    if ( !pdev->vpci->sriov )
> +        return -ENOMEM;
> +
> +    pdev->vpci->sriov->pos = pos;
> +
> +    return vpci_add_register(pdev->vpci, vpci_hw_read16, control_write,
> +                             pos + PCI_SRIOV_CTRL, 2, &pdev->physfn.vf_rlen);
> +}
> +
> +static int cf_check cleanup_sriov(const struct pci_dev *pdev, bool hide)
> +{
> +    unsigned int pos;
> +    int rc;
> +
> +    if ( !pdev->vpci->sriov )
> +        return 0;
> +
> +    ASSERT(!pdev->info.is_virtfn);
> +
> +    unmark_vfs(pdev);
> +
> +    if ( !list_empty(&pdev->vf_list) )
> +    {
> +        struct pci_dev *vf_pdev, *temp;
> +
> +        printk(XENLOG_WARNING
> +               "Attempting to remove SR-IOV PF %pp, VFs will be forcefully removed first\n",
> +               &pdev->sbdf);
> +
> +        map_vfs(pdev, 0);
> +        list_for_each_entry_safe_reverse(vf_pdev, temp, &pdev->vf_list, vf_list)
> +            pci_remove_device(vf_pdev->sbdf.seg, vf_pdev->sbdf.bus,
> +                              vf_pdev->sbdf.devfn);

cleanup_sriov() is reached from vpci_deassign_device() with
pdev->domain->pci_lock write-locked. pci_remove_device() then
write-locks the same lock for the VF, which deadlocks. The reset path
also takes pcidevs_lock inside pci_lock.


> +    }
> +
> +    pos = pdev->vpci->sriov->pos;
> +    if ( !hide )
> +    {
> +        XVFREE(pdev->vpci->sriov);
> +        return 0;
> +    }
> +
> +    rc = vpci_remove_registers(pdev->vpci, pos + PCI_SRIOV_CTRL, 2);
> +    if ( rc )
> +    {
> +        printk(XENLOG_ERR "%pd %pp: fail to remove SRIOV handlers rc=%d\n",
> +                pdev->domain, &pdev->sbdf, rc);
> +        ASSERT_UNREACHABLE();
> +        return rc;
> +    }
> +    XVFREE(pdev->vpci->sriov);
> +
> +    /*
> +     * Unprivileged domains have a deny by default register access policy, no
> +     * need to add any further handlers for them.
> +     */
> +    if ( !is_hardware_domain(pdev->domain) )
> +        return 0;
> +
> +    rc = vpci_add_register(pdev->vpci, vpci_hw_read16, NULL,
> +                           pos + PCI_SRIOV_CTRL, 2, NULL);
> +    if ( rc )
> +        printk(XENLOG_ERR "%pd %pp: fail to re-add SRIOV ctrl handler rc=%d\n",
> +               pdev->domain, &pdev->sbdf, rc);
> +
> +    return rc;
> +}
> +
> +REGISTER_VPCI_EXTCAP(SRIOV, init_sriov, cleanup_sriov);
> +
> +/*
> + * Local variables:
> + * mode: C
> + * c-file-style: "BSD"
> + * c-basic-offset: 4
> + * tab-width: 4
> + * indent-tabs-mode: nil
> + * End:
> + */
> diff --git a/xen/drivers/vpci/vpci.c b/xen/drivers/vpci/vpci.c
> index c71c3b07a2..77d096d5e0 100644
> --- a/xen/drivers/vpci/vpci.c
> +++ b/xen/drivers/vpci/vpci.c
> @@ -481,6 +481,24 @@ uint32_t vpci_read(pci_sbdf_t sbdf, unsigned int reg, unsigned int size)
>          return data;
>      }
>  
> +    /*
> +     * Check whether a VF is still to be added before the guest accesses it.
> +     * pcidevs_lock() protects against parallel additions of the same VF; the
> +     * outer test avoids taking it on every vPCI access.  The lock is
> +     * recursive, so pci_add_device() acquiring it again is fine.
> +     */
> +    if ( is_hardware_domain(d) && pci_vf_setup_pending(sbdf) )
> +    {
> +        bool done;
> +
> +        pcidevs_lock();
> +        done = pci_vf_setup_pending(sbdf) && !vpci_sriov_add_vf(sbdf);
> +        pcidevs_unlock();
> +
> +        if ( done )
> +            return data;
> +    }
> +
>      /*
>       * Find the PCI dev matching the address, which for hwdom also requires
>       * consulting DomXEN.  Passthrough everything that's not trapped.
> @@ -602,6 +620,24 @@ void vpci_write(pci_sbdf_t sbdf, unsigned int reg, unsigned int size,
>          return;
>      }
>  
> +    /*
> +     * Check whether a VF is still to be added before the guest accesses it.
> +     * pcidevs_lock() protects against parallel additions of the same VF; the
> +     * outer test avoids taking it on every vPCI access.  The lock is
> +     * recursive, so pci_add_device() acquiring it again is fine.
> +     */
> +    if ( is_hardware_domain(d) && pci_vf_setup_pending(sbdf) )
> +    {
> +        bool done;
> +
> +        pcidevs_lock();
> +        done = pci_vf_setup_pending(sbdf) && !vpci_sriov_add_vf(sbdf);
> +        pcidevs_unlock();
> +
> +        if ( done )
> +            return;
> +    }
> +
>      /*
>       * Find the PCI dev matching the address, which for hwdom also requires
>       * consulting DomXEN.  Passthrough everything that's not trapped.
> @@ -675,6 +711,9 @@ void vpci_write(pci_sbdf_t sbdf, unsigned int reg, unsigned int size,
>          /* Tailing gap, write the remaining. */
>          vpci_write_hw(sbdf, reg + data_offset, size - data_offset,
>                        data >> (data_offset * 8));
> +
> +    /* Only once every lock has been released, as removal acquires them. */
> +    vpci_sriov_drop_vfs();
>  }
>  
>  /* Helper function to check an access size and alignment on vpci space. */
> diff --git a/xen/include/xen/pci.h b/xen/include/xen/pci.h
> index f7482112df..8326628b82 100644
> --- a/xen/include/xen/pci.h
> +++ b/xen/include/xen/pci.h
> @@ -229,6 +229,9 @@ void setup_hwdom_pci_devices(struct domain *d,
>  int pci_release_devices(struct domain *d);
>  int pci_add_segment(u16 seg);
>  const unsigned long *pci_get_ro_map(u16 seg);
> +int pci_vf_setup_begin(pci_sbdf_t sbdf);
> +void pci_vf_setup_end(pci_sbdf_t sbdf);
> +bool pci_vf_setup_pending(pci_sbdf_t sbdf);
>  int pci_add_device(u16 seg, u8 bus, u8 devfn,
>                     const struct pci_dev_info *info, nodeid_t node);
>  int pci_remove_device(u16 seg, u8 bus, u8 devfn);
> diff --git a/xen/include/xen/vpci.h b/xen/include/xen/vpci.h
> index 0da2fb821b..aa3f35e8b9 100644
> --- a/xen/include/xen/vpci.h
> +++ b/xen/include/xen/vpci.h
> @@ -4,6 +4,7 @@
>  #ifdef CONFIG_HAS_VPCI
>  
>  #include <xen/pci.h>
> +#include <xen/time.h>
>  #include <xen/types.h>
>  #include <xen/list.h>
>  
> @@ -82,7 +83,6 @@ struct vpci {
>           * upon to know whether BARs are mapped into the guest p2m.
>           */
>          bool bars_mapped      : 1;
> -        /* FIXME: currently there's no support for SR-IOV. */
>      } header;
>  
>      /* MSI data. */
> @@ -143,6 +143,22 @@ struct vpci {
>          unsigned int nbars:3;
>      } rebar;
>  
> +    struct vpci_sriov {
> +        /* PF only */
> +        struct vpci_bar vf_bars[PCI_SRIOV_NUM_BARS];
> +        /*
> +         * When the VFs which are enabled but not added to Xen yet are
> +         * guaranteed to respond to config space accesses.  Zero if there are
> +         * none.
> +         */
> +        s_time_t vfs_ready;
> +        /* Routing ID offset of the first VF, and stride between VFs. */
> +        unsigned int offset;
> +        unsigned int stride;
> +        unsigned int num_vfs;
> +        unsigned int pos;
> +    } *sriov;
> +
>  #ifdef CONFIG_HAS_VPCI_GUEST_SUPPORT
>      /* Guest SBDF of the device. */
>  #define INVALID_GUEST_SBDF ((pci_sbdf_t){ .sbdf = ~0U })
> @@ -154,6 +170,13 @@ struct vpci {
>  #ifdef __XEN__
>  struct vpci_vcpu {
>      struct list_head task_queue;
> +    /*
> +     * PF whose VFs have been disabled by the config space write in progress,
> +     * and which Xen has to remove once the PCI locks have been dropped.  Only
> +     * valid while drop_vfs is set.
> +     */
> +    pci_sbdf_t drop_vfs_pf;
> +    bool drop_vfs;
>  };
>  
>  static inline void vpci_vcpu_init(struct vpci_vcpu *v)
> -- 
> 2.56.1
> 
--8323329-32040183-1796952704=:2134713--

