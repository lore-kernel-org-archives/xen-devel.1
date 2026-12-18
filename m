Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6114D606A31D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 02:52:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X4fs5OD6
Received: from list by lists.xenproject.org with outflank-mailman.1539127.1717735 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeO4r-0007By-3f; Fri, 18 Dec 2026 02:52:13 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539127.1717735; Fri, 18 Dec 2026 02:52:13 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeO4r-0007Br-0A; Fri, 18 Dec 2026 02:52:13 +0000
Received: by outflank-mailman (input) for mailman id 1539127;
 Fri, 18 Dec 2026 02:52:11 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xeO4p-0007Bj-OK
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 02:52:11 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeO4p-009Nlt-12
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 03:52:11 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b249eba-8faa-0a2a0a5109dd-0a2a4507d9e2-46
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:52:10 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b249fd9-b4ea-0a2a45070019-ac6904fee116-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 03:52:10 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 196AE602BA;
 Fri, 18 Dec 2026 02:52:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC091F000D9;
 Fri, 18 Dec 2026 02:52:07 +0000 (UTC)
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
	s=k20260515; t=1797562328;
	bh=118eBze6HV2+7RPlPrAXO7muHJ9fzMcRbOm+nRfG23g=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=X4fs5OD67Bi51QVngDKxtubv3F0b52Uj7Q+AS1JswP/BpoIroKAKIwcJeJ0JxkHB8
	 bCP3Eqv34v88dXiJT2m0eWyQY/9siRna54EL039NOcW/hgeY9Tc5iyXUapmqcjsuoc
	 obX2koUKnNJSMgJzWowBTI9UAZ9tEf+4OA3tmqcYx3afgg+78H6NijWKm+nnvHabaH
	 bTFY5jz8hb829WSbmboBbNvXDt/8RYK8A5YGEdXAdRQL+iSOA66LTfVkU7xmC/i8Su
	 k6KxV38+fddhccnIRc3rygqWK3FKQqgZRW4vGL6WdSh8L6rGBA0nwjWLilC+D6qbp+
	 DMjukEtZMKSJw==
Date: Thu, 17 Dec 2026 18:52:07 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Mykyta Poturai <Mykyta_Poturai@epam.com>
cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, 
    "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Jason Andryuk <jason.andryuk@amd.com>
Subject: Re: [PATCH v6 5/5] vpci: add SR-IOV support for DomUs
In-Reply-To: <aef34ac4593a09353d18305bf61b8a0100d9441a.1797418803.git.mykyta_poturai@epam.com>
Message-ID: <c116668e-3a59-1e9f-4876-e173dec0ee00@kernel.org>
References: <cover.1797418803.git.mykyta_poturai@epam.com> <aef34ac4593a09353d18305bf61b8a0100d9441a.1797418803.git.mykyta_poturai@epam.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-ef75cf/1797562330-A6EDEAE4-EF81ECDD/0/0
X-purgate-type: clean
X-purgate-size: 5188
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026, Mykyta Poturai wrote:
> From: Stewart Hildebrand <stewart.hildebrand@amd.com>
> 
> Emulate guest BAR register values based on PF BAR values for VFs.
> This allows creating a guest view of the normal BAR registers and emulates
> the size and properties as it is done during PCI device enumeration by
> the guest.
> 
> Expose VID/DID to the guest.
> 
> Note, that VFs ROM BAR is read-only and is all zeros, but VF may provide
> access to the PFs ROM via emulation and is not implemented.

The code doesn't do this: for a VF, vpci_init_header() returns before
it registers the DomU ROM handler, and this patch doesn't add one. So a
DomU reads 0xffffffff from the VF's ROM BAR and sees a 2K ROM that
doesn't exist. Please add:
        
        rc = vpci_add_register(vf_pdev->vpci, vpci_read_val, NULL,
                               PCI_ROM_ADDRESS, 4, _p(0));

after the BAR loop.            



> Note this only removes one of the gaps on the way to vPCI DomU support;
> VFs are not usable in DomUs until the rest of it is upstream. The DomU
> testing behind this patch used out-of-tree vPCI DomU patches.
> 
> Signed-off-by: Stewart Hildebrand <stewart.hildebrand@amd.com>
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> Reviewed-by: Jason Andryuk <jason.andryuk@amd.com>
> ---
> v5->v6:
> * no changes
> 
> v4->v5:
> * collect RB
> * use _p() for the constant register values
> * load sriov_pos after the vf_init_bars() error check
> * drop the class/revision handler, as it isn't SR-IOV specific
> 
> v3->v4:
> * emulate VID/DID again
> * add a note to commit message
> 
> v2->v3:
> * don't emulate VID/DID registers
> * replace ifdef with IS_ENABLED
> 
> v1->v2:
> * remove VF register handlers covered by init_header
> * set guest addr unconditionally
> ---
>  xen/drivers/vpci/sriov.c | 58 ++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 56 insertions(+), 2 deletions(-)
> 
> diff --git a/xen/drivers/vpci/sriov.c b/xen/drivers/vpci/sriov.c
> index f07c86e3ec..3a8656b368 100644
> --- a/xen/drivers/vpci/sriov.c
> +++ b/xen/drivers/vpci/sriov.c
> @@ -76,6 +76,7 @@ int vpci_vf_init_header(struct pci_dev *vf_pdev)
>      const struct pci_dev *pf_pdev;
>      int rc = 0;
>      uint16_t ctrl;
> +    unsigned int sriov_pos;
>  
>      ASSERT(rw_is_write_locked(&vf_pdev->domain->pci_lock));
>      ASSERT(vf_pdev->info.is_virtfn);
> @@ -87,8 +88,61 @@ int vpci_vf_init_header(struct pci_dev *vf_pdev)
>      if ( rc )
>          return rc;
>  
> -    ctrl = pci_conf_read16(pf_pdev->sbdf,
> -                           pf_pdev->vpci->sriov->pos + PCI_SRIOV_CTRL);
> +    sriov_pos = pf_pdev->vpci->sriov->pos;
> +    ctrl = pci_conf_read16(pf_pdev->sbdf, sriov_pos + PCI_SRIOV_CTRL);
> +
> +    if ( IS_ENABLED(CONFIG_HAS_VPCI_GUEST_SUPPORT) &&
> +         pf_pdev->domain != vf_pdev->domain )
> +    {
> +        struct vpci_bar *bars = vf_pdev->vpci->header.bars;
> +        /*
> +         * A VF's Vendor and Device ID registers read as 0xffff. The guest has
> +         * no PF to synthesise them from, so take the vendor from the PF and
> +         * the device from its SR-IOV capability.
> +         */
> +        uint16_t vid = pci_conf_read16(pf_pdev->sbdf, PCI_VENDOR_ID);
> +        uint16_t did = pci_conf_read16(pf_pdev->sbdf,
> +                                       sriov_pos + PCI_SRIOV_VF_DID);
> +
> +        rc = vpci_add_register(vf_pdev->vpci, vpci_read_val, NULL,
> +                               PCI_VENDOR_ID, 2, _p(vid));
> +        if ( rc )
> +            return rc;
> +
> +        rc = vpci_add_register(vf_pdev->vpci, vpci_read_val, NULL,
> +                               PCI_DEVICE_ID, 2, _p(did));
> +        if ( rc )
> +            return rc;
> +
> +        /* Hardcode multi-function device bit to 0 */
> +        rc = vpci_add_register(vf_pdev->vpci, vpci_read_val, NULL,
> +                               PCI_HEADER_TYPE, 1, _p(PCI_HEADER_TYPE_NORMAL));
> +        if ( rc )
> +            return rc;
> +
> +        for ( unsigned int i = 0; i < PCI_SRIOV_NUM_BARS; i++ )
> +        {
> +            switch ( pf_pdev->vpci->sriov->vf_bars[i].type )

You can use bars[i].type


> +            {
> +            case VPCI_BAR_MEM32:
> +            case VPCI_BAR_MEM64_LO:
> +            case VPCI_BAR_MEM64_HI:
> +                rc = vpci_add_register(vf_pdev->vpci, vpci_guest_mem_bar_read,
> +                                       vpci_guest_mem_bar_write,
> +                                       PCI_BASE_ADDRESS_0 + i * 4, 4, &bars[i]);
> +                if ( rc )
> +                    return rc;
> +                break;
> +
> +            default:
> +                rc = vpci_add_register(vf_pdev->vpci, vpci_read_val, NULL,
> +                                       PCI_BASE_ADDRESS_0 + i * 4, 4, _p(0));
> +                if ( rc )
> +                    return rc;
> +                break;
> +            }
> +        }
> +    }
>  
>      if ( (pf_pdev->domain == vf_pdev->domain) && (ctrl & PCI_SRIOV_CTRL_MSE) )
>      {
> -- 
> 2.56.1
> 

