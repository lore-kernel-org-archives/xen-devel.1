Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C6F9606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 23:30:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAllJc1M
Received: from list by lists.xenproject.org with outflank-mailman.1518750.1707399 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb4dX-0000dw-VZ; Tue, 08 Dec 2026 23:30:19 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518750.1707399; Tue, 08 Dec 2026 23:30:19 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xb4dX-0000dp-T2; Tue, 08 Dec 2026 23:30:19 +0000
Received: by outflank-mailman (input) for mailman id 1518750;
 Tue, 08 Dec 2026 23:30:18 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xb4dW-0000dj-Nm
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 23:30:18 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xb4dV-00FFG1-1a
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 00:30:17 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1892c4-bab6-0a2a0a5309dd-0a2a4502ea54-36
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 00:30:16 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b189307-4900-0a2a45020019-aceafc1fe836-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 00:30:16 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9981E4035E;
 Tue,  8 Dec 2026 23:30:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B24EE1F0092B;
 Tue,  8 Dec 2026 23:30:12 +0000 (UTC)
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
	s=k20260515; t=1796772614;
	bh=pLqKUaw8y8QTHSnQUshKjH7+ABd8C1b+C8EqA5n5NpQ=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=JAllJc1M+nNV9Wfr4zV3Zx2wJCLtcnqsuOrPkI5LtJaFVM1sdQzk9mUeW79/KnWI8
	 8iqW/+peFc3CNuPLlHQMck7xUsOaLn3/4FqcQj8PLsg2eboj+4TZ6HSBbbrpYIvK4x
	 xhAmSzhM4ka6QESE2g/BRV1FBSy3D2Ym0mnjo44g/zlLIOnxHPlmTqTImhN+vtpOsY
	 oGqKuwOqLltFz9+h2Onjn1xeNOH42S3P75Lwkd/Yp5ZbbTd9IjI7v96IBUssajgC/c
	 4oW/RrJIVATppAJCo/JdSx6MI0FYm7rC4bFYJ2ECEhnBkIq3XQlKnowjSMaR7LQdbo
	 KRHuKYnaYSoXA==
Date: Tue, 8 Dec 2026 15:30:11 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Oleksandr Tyshchenko <olekstysh@gmail.com>
cc: Mykyta Poturai <Mykyta_Poturai@epam.com>, 
    "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    "michal.orzel | Guest" <michal.orzel@amd.com>, 
    Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Bertrand Marquis <bertrand.marquis@arm.com>, 
    Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, 
    "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>
Subject: Re: [PATCH v2] arm/pci-designware: Make config space iATU index
 configurable
In-Reply-To: <b28015bd-ae2e-4f7c-a563-d90a7f65c4fc@gmail.com>
Message-ID: <c572223c-bdce-6f06-7a7e-dba7187e4abd@kernel.org>
References: <20261208-pci-dw-cfg-atu-v2-1-03bbfa729b25@epam.com> <b28015bd-ae2e-4f7c-a563-d90a7f65c4fc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-767236007-1796772614=:156362"
X-purgate-ID: tlsNG-720697/1796772616-F33936C6-FD34C20B/0/0
X-purgate-type: clean
X-purgate-size: 6277
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-767236007-1796772614=:156362
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8BIT

On Tue, 8 Dec 2026, Oleksandr Tyshchenko wrote:
> 
> 08.12.2026 15:17, Mykyta Poturai пишет:
> 
> Hello Mykyta
> 
> > Xen programs outbound iATU window 1 for child bus config space
> > accesses, following the pre-5.11 Linux layout. Since Linux commit
> > 9f9e59a48095 ("PCI: dwc: Support multiple ATU memory regions") the
> > hardware domain uses window 0 for config space and windows 1 and up
> > for MEM ranges, so every config access from Xen overwrites the first
> > MEM window.
> > 
> > Use window 0 by default to match current Linux, and add the
> > "pci-dw-legacy-cfg-atu" boolean option to go back to window 1 for
> > hardware domain kernels older than 5.11.
> > 
> > Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> > ---
> > v1->v2
> > * replace the integer "pci-dw-cfg-atu" option with the boolean
> >    "pci-dw-legacy-cfg-atu"
> > ---
> >   docs/misc/xen-command-line.pandoc | 10 ++++++++++
> >   xen/arch/arm/pci/pci-designware.c | 16 +++++++++++++---
> >   xen/arch/arm/pci/pci-designware.h |  1 +
> >   3 files changed, 24 insertions(+), 3 deletions(-)
> > 
> > diff --git a/docs/misc/xen-command-line.pandoc
> > b/docs/misc/xen-command-line.pandoc
> > index a6f08463d1..f14a989fe8 100644
> > --- a/docs/misc/xen-command-line.pandoc
> > +++ b/docs/misc/xen-command-line.pandoc
> > @@ -2077,6 +2077,16 @@ behavior.**
> >     In its negative form, allows to suppress certain quirk workarounds, in
> > case
> >     they cause issues.
> >   +### pci-dw-legacy-cfg-atu (arm)
> > +> `= <boolean>`
> > +
> > +> Default: `false`
> > +
> > +Use outbound iATU window 1 instead of window 0 for config space accesses by
> > +Xen on DesignWare PCIe host bridges.  The window must not clash with the
> > +windows programmed by the hardware domain.  Linux 5.11 and later use window
> > 0
> > +for config space, older versions use window 1 and need this option.
> > +
> >   ### pci-phantom
> >   > `=[<seg>:]<bus>:<device>,<stride>`
> >   diff --git a/xen/arch/arm/pci/pci-designware.c
> > b/xen/arch/arm/pci/pci-designware.c
> > index 902da19e8c..26ceb5ebeb 100644
> > --- a/xen/arch/arm/pci/pci-designware.c
> > +++ b/xen/arch/arm/pci/pci-designware.c
> > @@ -8,6 +8,7 @@
> >    */
> >     #include <xen/delay.h>
> > +#include <xen/param.h>
> >   #include <asm/io.h>
> >     #include "pci-designware.h"
> > @@ -27,6 +28,15 @@
> >    */
> >   #define lower_32_bits(n) ((uint32_t)((n) & 0xffffffffU))
> >   +/* Linux >= 5.11 uses outbound window 0 for config space, older ones use
> > 1. */
> > +static bool __ro_after_init legacy_cfg_atu;
> > +boolean_param("pci-dw-legacy-cfg-atu", legacy_cfg_atu);
> > +
> > +static unsigned int cfg_atu_index(void)
> > +{
> > +    return legacy_cfg_atu ? PCIE_ATU_REGION_INDEX1 :
> > PCIE_ATU_REGION_INDEX0;
> > +}
> > +
> >   static int dw_pcie_read(void __iomem *addr, unsigned int len, uint32_t
> > *val)
> >   {
> >       if ( !IS_ALIGNED((uintptr_t)addr, len) )
> > @@ -282,7 +292,7 @@ void __iomem *dw_pcie_child_map_bus(struct
> > pci_host_bridge *bridge,
> >                PCIE_ATU_FUNC(PCI_FUNC(sbdf.devfn));
> >         /* FIXME: Parent is the root bus, so use PCIE_ATU_TYPE_CFG0. */
> > -    ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> > +    ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
> >                                       PCIE_ATU_TYPE_CFG0,
> >                                       bridge->child_cfg->phys_addr, busdev,
> >                                       bridge->child_cfg->size);
> > @@ -313,7 +323,7 @@ int dw_pcie_child_config_read(struct pci_host_bridge
> > *bridge, pci_sbdf_t sbdf,
> >         ret = pci_generic_config_read(bridge, sbdf, reg, len, value);
> >       if ( !ret && (priv->num_viewport <= 2) )
> > -        ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> > +        ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
> >                                           PCIE_ATU_TYPE_IO,
> >                                           bridge->child_cfg->phys_addr, 0,
> >                                           bridge->child_cfg->size);
> > @@ -329,7 +339,7 @@ int dw_pcie_child_config_write(struct pci_host_bridge
> > *bridge, pci_sbdf_t sbdf,
> >         ret = pci_generic_config_write(bridge, sbdf, reg, len, value);
> >       if ( !ret && (priv->num_viewport <= 2) )
> > -        ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> > +        ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
> >                                           PCIE_ATU_TYPE_IO,
> >                                           bridge->child_cfg->phys_addr, 0,
> >                                           bridge->child_cfg->size);
> 
> It looks good to me. All three uses of window 1 are converted consistently and
> legacy option is expained clearly in the commit message and doc.
> 
> The default moves from window 1 to window 0. Setups with a hardware domain
> kernel older than 5.11 will break unless they add pci-dw-legacy-cfg-atu,
> please consider adding CHANGELOG.md entry.

I did it on commit


> Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>

Acked-by: Stefano Stabellini <sstabellini@kernel.org>
 
 
> > diff --git a/xen/arch/arm/pci/pci-designware.h
> > b/xen/arch/arm/pci/pci-designware.h
> > index bd93dab6f2..f9849d13dc 100644
> > --- a/xen/arch/arm/pci/pci-designware.h
> > +++ b/xen/arch/arm/pci/pci-designware.h
> > @@ -25,6 +25,7 @@
> >   #define PCIE_ATU_UPPER_TARGET           0x91C
> >   #define PCIE_ATU_UPPER_LIMIT            0x924
> >   +#define PCIE_ATU_REGION_INDEX0  0x0
> >   #define PCIE_ATU_REGION_INDEX1  0x1
> >   #define PCIE_ATU_TYPE_IO        0x2
> >   #define PCIE_ATU_TYPE_CFG0      0x4
> > 
> > ---
> > base-commit: abc47aca98fa87e9fdebd0e9f7fbbbaa482056fb
> > change-id: 20261202-pci-dw-cfg-atu-0117d18b4630
> 
--8323329-767236007-1796772614=:156362--

