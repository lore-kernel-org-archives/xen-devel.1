Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA877606A31D
	for <xen-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x1G5SlKQ
Received: from list by lists.xenproject.org with outflank-mailman.1518513.1707249 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawkw-0006mx-D3; Tue, 08 Dec 2026 15:05:26 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1518513.1707249; Tue, 08 Dec 2026 15:05:26 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xawkw-0006mq-9h; Tue, 08 Dec 2026 15:05:26 +0000
Received: by outflank-mailman (input) for mailman id 1518513;
 Tue, 08 Dec 2026 15:05:24 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <olekstysh@gmail.com>) id 1xawku-0006mk-JN
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 15:05:24 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xawkt-00Cc9u-RJ
 for xen-devel@lists.xenproject.org; Tue, 08 Dec 2026 16:05:23 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b181cb0-8faa-0a2a0a5109dd-0a2a4504ad48-12
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:05:23 +0100
Received: from [209.85.208.173] (helo=mail-lj1-f173.google.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <olekstysh@gmail.com>)
 id 6b181cb3-b57f-0a2a45040019-d155d0adac36-3
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 16:05:23 +0100
Received: by mail-lj1-f173.google.com with SMTP id
 38308e7fff4ca-3b0310a1be0so16514791fa.0
 for <xen-devel@lists.xenproject.org>; Tue, 08 Dec 2026 07:05:23 -0800 (PST)
Received: from [192.168.0.114] ([91.123.154.221])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b02c232b8csm14211711fa.5.2026.12.08.07.05.21
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 07:05:21 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:In-Reply-To:From:Content-Language:References:Cc:To:Subject:User-Agent:MIME-Version:Date:Message-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796742323; x=1797347123; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xyEQgTb+Z2zrkizpa/qZJUlKXZanm7Sig1j+l8fwX5s=;
        b=x1G5SlKQqD5KFetlDCUZryqUSZNXJcfjMrQT28ef9AqMl7ZzlfxPs+NOcPFzj5tR1z
         TI04COpj3i5Wly70qrMRIL+WBxJc2B7yLjDP2xueYqGQHAMXVi3uDFvdELJdhJLU5IxG
         ObcrfMocDCtVAuAhRpOMajAczujUPHZT9voJgzTVeI/nROVSg0WAw2AN6ReEBTd719xb
         YPCmWo9eO8StI4kQSEgM5VPShOeEiEE3jeybWNzBX36klsNXtv2e8cWVNoXDaMKa0XFu
         0vU4uYq8N64rRZ2UzGryR949IMxH5CA6FrHp4aqW2Gtnz5nUXOe/4rFv2v5X9kyEsk/+
         Z6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742323; x=1797347123;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyEQgTb+Z2zrkizpa/qZJUlKXZanm7Sig1j+l8fwX5s=;
        b=JSR7Y5O1x3GlATRRhUrOoNqqOEsaj9RQZqrOw5FsNk/6QiY8jGCtCCaIxQpOKF0lCi
         hu0DNpOpdQgwDA3rmea4Z9yemtr85LXkv/blu7JwU5kyU8eFLd4JkIKQB96I5DqLfgAW
         l5nCud54VPWUfxd11KJbMYIYiQ1CjrtN2FbmjJAdapq8mGMgfji/XlMEPYb6mBbpDgMi
         8malmgRxNM1qmhRgAR5FHLuYJCzLphdC+lsWN5AJxqPOyw0usgWy6THrUu/PDIniuEDK
         AxPkxupji2l6frOHBICmx5qksdqjX5rkA82C4Hcweynu/G6mCgv2hI7EtXcymmsPL0eB
         lz0w==
X-Forwarded-Encrypted: i=1; AL+hErGpIOMulXEQghRMYwrOg4ADB7yRpqa8BEvV/McMM/RLcqR1DDWjJAnxG1XEPoK8Bs9DOvytulxIwng=@lists.xenproject.org
X-Gm-Message-State: AB4q+uHtnfwx4hVKWOoXbqU62AeZuo9GqPHkoSnrHHcxkeUAj4ZxW2SB
	3blAxXQVtULNcf0Ki6oOZexg0SuYmg4tfEZxpSwLu9prMVk4H92KNgZvflBjRQ==
X-Gm-Gg: AZFdTZeFnLWtQL5j0zWzHSn6TMxdBKx2Hnr9soWbZwWOfxTjSlVOT08dUnXDkQ3JXc6
	USO5Ee48HFuhyvp88z8J9l2kJqeBUIYSPdX6nyA6bOYxJHBl7NirRy7D1MSg0UG3smwxxDSEJsP
	SJ08BinZ3nKxDG6NZVZU6k7w6q8XsX2fwvIsWga2mBWSzXzlhj7bF6Gl+qTEeGJIKca8jy7qD7+
	yq3we10X81I/Qk4B4mV9k+cJhIklldQaiya9OFZcddO5POVesqVt8fVDOV1t3wLDHBxpHFkBVIe
	xQMNUkZ3WwKNjwUxHsaelFpxK2J4NvdEa9WXx/wiTHP9ioogFn+r4m5fscMUzqL+WC8qaIJOZA8
	7FtzFJGHYGKLg3UQuh33Sl9Ac+njyAO63lck/N6Kt2AMjrj++Vaazsdn17ZMc7m5j7REPj1+UU1
	h9KILco9ppHb1xAN5kqY7yqSafs12S6SjbBy+eB0uZk7WYt4OJNDQ43bYqPpoFIxt4deArz43Pr
	112hfYaZuqzcnA7M1xBP8ktEl//s1klJqG8PjBRKo0rg8TzWQsAuJwVIIkWw8c/0kZ7EUEAwYSc
	7p4gDzyJJ3a+DGGWVuqtp0xwbQBep9H9
X-Received: by 2002:a05:651c:3250:b0:3b0:2b32:1c89 with SMTP id 38308e7fff4ca-3b02b32217dmr15189921fa.0.1796742322563;
        Tue, 08 Dec 2026 07:05:22 -0800 (PST)
Message-ID: <b28015bd-ae2e-4f7c-a563-d90a7f65c4fc@gmail.com>
Date: Tue, 8 Dec 2026 17:05:20 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] arm/pci-designware: Make config space iATU index
 configurable
To: Mykyta Poturai <Mykyta_Poturai@epam.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Jan Beulich <jbeulich@suse.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 "stewart.hildebrand | Guest" <stewart.hildebrand@amd.com>
References: <20261208-pci-dw-cfg-atu-v2-1-03bbfa729b25@epam.com>
Content-Language: ru
From: Oleksandr Tyshchenko <olekstysh@gmail.com>
In-Reply-To: <20261208-pci-dw-cfg-atu-v2-1-03bbfa729b25@epam.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-purgate-ID: tlsNG-ebf023/1796742323-530CDB50-07CE86D0/0/0
X-purgate-type: clean
X-purgate-size: 5582
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



08.12.2026 15:17, Mykyta Poturai пишет:

Hello Mykyta

> Xen programs outbound iATU window 1 for child bus config space
> accesses, following the pre-5.11 Linux layout. Since Linux commit
> 9f9e59a48095 ("PCI: dwc: Support multiple ATU memory regions") the
> hardware domain uses window 0 for config space and windows 1 and up
> for MEM ranges, so every config access from Xen overwrites the first
> MEM window.
> 
> Use window 0 by default to match current Linux, and add the
> "pci-dw-legacy-cfg-atu" boolean option to go back to window 1 for
> hardware domain kernels older than 5.11.
> 
> Signed-off-by: Mykyta Poturai <mykyta_poturai@epam.com>
> ---
> v1->v2
> * replace the integer "pci-dw-cfg-atu" option with the boolean
>    "pci-dw-legacy-cfg-atu"
> ---
>   docs/misc/xen-command-line.pandoc | 10 ++++++++++
>   xen/arch/arm/pci/pci-designware.c | 16 +++++++++++++---
>   xen/arch/arm/pci/pci-designware.h |  1 +
>   3 files changed, 24 insertions(+), 3 deletions(-)
> 
> diff --git a/docs/misc/xen-command-line.pandoc b/docs/misc/xen-command-line.pandoc
> index a6f08463d1..f14a989fe8 100644
> --- a/docs/misc/xen-command-line.pandoc
> +++ b/docs/misc/xen-command-line.pandoc
> @@ -2077,6 +2077,16 @@ behavior.**
>     In its negative form, allows to suppress certain quirk workarounds, in case
>     they cause issues.
>   
> +### pci-dw-legacy-cfg-atu (arm)
> +> `= <boolean>`
> +
> +> Default: `false`
> +
> +Use outbound iATU window 1 instead of window 0 for config space accesses by
> +Xen on DesignWare PCIe host bridges.  The window must not clash with the
> +windows programmed by the hardware domain.  Linux 5.11 and later use window 0
> +for config space, older versions use window 1 and need this option.
> +
>   ### pci-phantom
>   > `=[<seg>:]<bus>:<device>,<stride>`
>   
> diff --git a/xen/arch/arm/pci/pci-designware.c b/xen/arch/arm/pci/pci-designware.c
> index 902da19e8c..26ceb5ebeb 100644
> --- a/xen/arch/arm/pci/pci-designware.c
> +++ b/xen/arch/arm/pci/pci-designware.c
> @@ -8,6 +8,7 @@
>    */
>   
>   #include <xen/delay.h>
> +#include <xen/param.h>
>   #include <asm/io.h>
>   
>   #include "pci-designware.h"
> @@ -27,6 +28,15 @@
>    */
>   #define lower_32_bits(n) ((uint32_t)((n) & 0xffffffffU))
>   
> +/* Linux >= 5.11 uses outbound window 0 for config space, older ones use 1. */
> +static bool __ro_after_init legacy_cfg_atu;
> +boolean_param("pci-dw-legacy-cfg-atu", legacy_cfg_atu);
> +
> +static unsigned int cfg_atu_index(void)
> +{
> +    return legacy_cfg_atu ? PCIE_ATU_REGION_INDEX1 : PCIE_ATU_REGION_INDEX0;
> +}
> +
>   static int dw_pcie_read(void __iomem *addr, unsigned int len, uint32_t *val)
>   {
>       if ( !IS_ALIGNED((uintptr_t)addr, len) )
> @@ -282,7 +292,7 @@ void __iomem *dw_pcie_child_map_bus(struct pci_host_bridge *bridge,
>                PCIE_ATU_FUNC(PCI_FUNC(sbdf.devfn));
>   
>       /* FIXME: Parent is the root bus, so use PCIE_ATU_TYPE_CFG0. */
> -    ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> +    ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
>                                       PCIE_ATU_TYPE_CFG0,
>                                       bridge->child_cfg->phys_addr, busdev,
>                                       bridge->child_cfg->size);
> @@ -313,7 +323,7 @@ int dw_pcie_child_config_read(struct pci_host_bridge *bridge, pci_sbdf_t sbdf,
>   
>       ret = pci_generic_config_read(bridge, sbdf, reg, len, value);
>       if ( !ret && (priv->num_viewport <= 2) )
> -        ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> +        ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
>                                           PCIE_ATU_TYPE_IO,
>                                           bridge->child_cfg->phys_addr, 0,
>                                           bridge->child_cfg->size);
> @@ -329,7 +339,7 @@ int dw_pcie_child_config_write(struct pci_host_bridge *bridge, pci_sbdf_t sbdf,
>   
>       ret = pci_generic_config_write(bridge, sbdf, reg, len, value);
>       if ( !ret && (priv->num_viewport <= 2) )
> -        ret = dw_pcie_prog_outbound_atu(bridge, PCIE_ATU_REGION_INDEX1,
> +        ret = dw_pcie_prog_outbound_atu(bridge, cfg_atu_index(),
>                                           PCIE_ATU_TYPE_IO,
>                                           bridge->child_cfg->phys_addr, 0,
>                                           bridge->child_cfg->size);

It looks good to me. All three uses of window 1 are converted 
consistently and legacy option is expained clearly in the commit message 
and doc.

The default moves from window 1 to window 0. Setups with a hardware 
domain kernel older than 5.11 will break unless they add 
pci-dw-legacy-cfg-atu, please consider adding CHANGELOG.md entry.

Reviewed-by: Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>


> diff --git a/xen/arch/arm/pci/pci-designware.h b/xen/arch/arm/pci/pci-designware.h
> index bd93dab6f2..f9849d13dc 100644
> --- a/xen/arch/arm/pci/pci-designware.h
> +++ b/xen/arch/arm/pci/pci-designware.h
> @@ -25,6 +25,7 @@
>   #define PCIE_ATU_UPPER_TARGET           0x91C
>   #define PCIE_ATU_UPPER_LIMIT            0x924
>   
> +#define PCIE_ATU_REGION_INDEX0  0x0
>   #define PCIE_ATU_REGION_INDEX1  0x1
>   #define PCIE_ATU_TYPE_IO        0x2
>   #define PCIE_ATU_TYPE_CFG0      0x4
> 
> ---
> base-commit: abc47aca98fa87e9fdebd0e9f7fbbbaa482056fb
> change-id: 20261202-pci-dw-cfg-atu-0117d18b4630


