Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32F5606A325
	for <xen-devel@archiver.kernel.org>; Fri, 11 Dec 2026 01:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5ocdzQL
Received: from list by lists.xenproject.org with outflank-mailman.1523091.1710010 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpOb-000422-Ii; Fri, 11 Dec 2026 01:26:01 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1523091.1710010; Fri, 11 Dec 2026 01:26:01 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbpOb-00041u-FG; Fri, 11 Dec 2026 01:26:01 +0000
Received: by outflank-mailman (input) for mailman id 1523091;
 Fri, 11 Dec 2026 01:26:00 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xbpOa-00041o-Kh
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 01:26:00 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbpOa-00ALYw-1k
 for xen-devel@lists.xenproject.org; Fri, 11 Dec 2026 02:26:00 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5080-bab6-0a2a0a5309dd-0a2a4501a3f2-46
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:25:59 +0100
Received: from [172.234.252.31] (helo=sea.source.kernel.org)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b1b5126-5bcc-0a2a45010019-aceafc1f948e-3
 for <xen-devel@lists.xenproject.org>; Fri, 11 Dec 2026 02:25:59 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8A7A0455CE;
 Fri, 11 Dec 2026 01:25:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F17F1F0092B;
 Fri, 11 Dec 2026 01:25:56 +0000 (UTC)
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
	s=k20260515; t=1796952357;
	bh=E3QyCXFFhdWWzudm2N7hzZgqx7Bafieb8A0SC7+KcPU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=l5ocdzQLDbuopH14GWW1v3NndXaDJXGoBsuqPMhbxSLPPxU3lU/t8ZnuX9UWh9s+b
	 tYnx3HsXXLZdd5oHR3XH3MbLypeBHXE1g9f4MgO+ZTzwr8X2Dp2iqA38j5Mnxk0ckz
	 U0GlfIs2tWCVl/qar0FdmexMVY5V4DmtxGmL+80YLaVKnkh+MKpkATtxsdQo0oSX7V
	 yNJ6PrYEqhhn5xJqgEMRm+UPwmyxFMFMl3QY8VeCBsAQFhNmzpzli4oAVbnl/EOQUH
	 JA90OUNCQubH3uI1UXwvgyS4LlqniaqmwhONvg/ZGOZ3LbVcS/BqsTwO+glhER317a
	 gKE4913XamAmw==
Date: Thu, 10 Dec 2026 17:25:55 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    Stewart Hildebrand <stewart.hildebrand@amd.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
    Teddy Astie <teddy.astie@vates.tech>, 
    Jason Andryuk <jason.andryuk@amd.com>
Subject: Re: [PATCH v5 1/5] vpci: Export functions required for SR-IOV
 support
In-Reply-To: <5dc8e546ab8a9f71cf218306155c55bad087ee49.1795603723.git.mykyta_poturai@epam.com>
Message-ID: <86b454c9-3583-1e90-dc31-9f01fa2a2bf2@kernel.org>
References: <cover.1795603723.git.mykyta_poturai@epam.com> <5dc8e546ab8a9f71cf218306155c55bad087ee49.1795603723.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-d62444/1796952359-BE4D75FD-EF80330B/0/0
X-purgate-type: clean
X-purgate-size: 7303
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 25 Nov 2026, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> Rename and export vpci_modify_bars, vpci_guest_mem_bar_{read,write}
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> Reviewed-by: Teddy Astie <teddy.astie@vates.tech>
> Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>

Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>


> ---
> v4->v5:
> * collect RBs
> v3->v4:
> * squash "vpci: rename and export vpci_guest_mem_bar_{read,write}" with
>   "vpci: rename and export vpci_modify_bars"
> v2->v3:
> * move declaration to private.h
> v1->v2
> * Collect RBs
> ---
>  xen/drivers/vpci/header.c  | 36 ++++++++++++++++++++----------------
>  xen/drivers/vpci/private.h |  9 +++++++++
>  2 files changed, 29 insertions(+), 16 deletions(-)
> 
> diff --git a/xen/drivers/vpci/header.c b/xen/drivers/vpci/header.c
> index 7e5f4b8a00..a4e575be4e 100644
> --- a/xen/drivers/vpci/header.c
> +++ b/xen/drivers/vpci/header.c
> @@ -305,7 +305,7 @@ static void defer_map(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>      raise_softirq(SCHEDULE_SOFTIRQ);
>  }
>  
> -static int modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
> +int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only)
>  {
>      struct vpci_header *header = &pdev->vpci->header;
>      struct pci_dev *tmp;
> @@ -546,7 +546,7 @@ static void cf_check cmd_write(
>           * memory decoding bit has not been changed, so leave everything as-is,
>           * hoping the guest will realize and try again.
>           */
> -        modify_bars(pdev, cmd, false);
> +        vpci_modify_bars(pdev, cmd, false);
>      else
>          pci_conf_write16(pdev->sbdf, reg, cmd);
>  }
> @@ -611,9 +611,9 @@ static void cf_check bar_write(
>      pci_conf_write32(pdev->sbdf, reg, val);
>  }
>  
> -static void cf_check guest_mem_bar_write(const struct pci_dev *pdev,
> -                                         unsigned int reg, uint32_t val,
> -                                         void *data)
> +void cf_check vpci_guest_mem_bar_write(const struct pci_dev *pdev,
> +                                       unsigned int reg, uint32_t val,
> +                                       void *data)
>  {
>      struct vpci_bar *bar = data;
>      bool hi = false;
> @@ -653,8 +653,8 @@ static void cf_check guest_mem_bar_write(const struct pci_dev *pdev,
>      bar->guest_addr = guest_addr;
>  }
>  
> -static uint32_t cf_check guest_mem_bar_read(const struct pci_dev *pdev,
> -                                            unsigned int reg, void *data)
> +uint32_t cf_check vpci_guest_mem_bar_read(const struct pci_dev *pdev,
> +                                          unsigned int reg, void *data)
>  {
>      const struct vpci_bar *bar = data;
>      uint32_t reg_val;
> @@ -714,13 +714,15 @@ static void cf_check rom_write(
>       * Pass PCI_COMMAND_MEMORY or 0 to signal a map/unmap request, note that
>       * this fabricated command is never going to be written to the register.
>       */
> -    else if ( modify_bars(pdev, new_enabled ? PCI_COMMAND_MEMORY : 0, true) )
> +    else if ( vpci_modify_bars(pdev,
> +                               new_enabled ? PCI_COMMAND_MEMORY : 0,
> +                               true) )
>          /*
>           * No memory has been added or removed from the p2m (because the actual
>           * p2m changes are deferred in defer_map) and the ROM enable bit has
>           * not been changed, so leave everything as-is, hoping the guest will
>           * realize and try again. It's important to not update rom->addr in the
> -         * unmap case if modify_bars has failed, or future attempts would
> +         * unmap case if vpci_modify_bars has failed, or future attempts would
>           * attempt to unmap the wrong address.
>           */
>          return;
> @@ -800,8 +802,8 @@ int vpci_init_header(struct pci_dev *pdev)
>      /*
>       * For DomUs, clear PCI_COMMAND_{MASTER,MEMORY,IO} and other
>       * DomU-controllable bits in PCI_COMMAND. Devices assigned to DomUs will
> -     * start with memory decoding disabled, and modify_bars() will not be called
> -     * at the end of this function.
> +     * start with memory decoding disabled, and vpci_modify_bars() will not be
> +     * called at the end of this function.
>       */
>      if ( !is_hwdom )
>          cmd &= ~(PCI_COMMAND_VGA_PALETTE | PCI_COMMAND_INVALIDATE |
> @@ -824,8 +826,9 @@ int vpci_init_header(struct pci_dev *pdev)
>              bars[i].type = VPCI_BAR_MEM64_HI;
>              rc = vpci_add_register(pdev->vpci,
>                                     is_hwdom ? vpci_hw_read32
> -                                            : guest_mem_bar_read,
> -                                   is_hwdom ? bar_write : guest_mem_bar_write,
> +                                            : vpci_guest_mem_bar_read,
> +                                   is_hwdom ? bar_write
> +                                            : vpci_guest_mem_bar_write,
>                                     reg, 4, &bars[i]);
>              if ( rc )
>                  goto fail;
> @@ -883,8 +886,9 @@ int vpci_init_header(struct pci_dev *pdev)
>          bars[i].prefetchable = val & PCI_BASE_ADDRESS_MEM_PREFETCH;
>  
>          rc = vpci_add_register(pdev->vpci,
> -                               is_hwdom ? vpci_hw_read32 : guest_mem_bar_read,
> -                               is_hwdom ? bar_write : guest_mem_bar_write,
> +                               is_hwdom ? vpci_hw_read32
> +                                        : vpci_guest_mem_bar_read,
> +                               is_hwdom ? bar_write : vpci_guest_mem_bar_write,
>                                 reg, 4, &bars[i]);
>          if ( rc )
>              goto fail;
> @@ -926,7 +930,7 @@ int vpci_init_header(struct pci_dev *pdev)
>              goto fail;
>      }
>  
> -    return (cmd & PCI_COMMAND_MEMORY) ? modify_bars(pdev, cmd, false) : 0;
> +    return (cmd & PCI_COMMAND_MEMORY) ? vpci_modify_bars(pdev, cmd, false) : 0;
>  
>   fail:
>      pci_conf_write16(pdev->sbdf, PCI_COMMAND, cmd);
> diff --git a/xen/drivers/vpci/private.h b/xen/drivers/vpci/private.h
> index 2907f6b40f..f012fd160d 100644
> --- a/xen/drivers/vpci/private.h
> +++ b/xen/drivers/vpci/private.h
> @@ -138,6 +138,15 @@ static inline size_t vmsix_table_size(const struct vpci *vpci, unsigned int nr)
>                                                         8), 8);
>  }
>  
> +/* Map/unmap the BARs of a vPCI device. */
> +int vpci_modify_bars(const struct pci_dev *pdev, uint16_t cmd, bool rom_only);
> +
> +void cf_check vpci_guest_mem_bar_write(const struct pci_dev *pdev,
> +                                       unsigned int reg, uint32_t val,
> +                                       void *data);
> +
> +uint32_t cf_check vpci_guest_mem_bar_read(const struct pci_dev *pdev,
> +                                          unsigned int reg, void *data);
>  #endif /* __XEN__ */
>  
>  #endif /* VPCI_PRIVATE_H */
> -- 
> 2.56.1
> 

