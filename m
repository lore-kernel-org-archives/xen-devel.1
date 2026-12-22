Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8228D606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 21:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqeRZyRO
Received: from list by lists.xenproject.org with outflank-mailman.1545527.1720527 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7hM-00027U-5r; Tue, 22 Dec 2026 21:47:08 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545527.1720527; Tue, 22 Dec 2026 21:47:08 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg7hM-00027N-38; Tue, 22 Dec 2026 21:47:08 +0000
Received: by outflank-mailman (input) for mailman id 1545527;
 Tue, 22 Dec 2026 21:47:06 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <sstabellini@kernel.org>) id 1xg7hK-00027H-Bh
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 21:47:06 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg7hI-0008vi-Up
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 22:47:04 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aefbe-e002-0a2a0a5209dd-0a2a45089a3e-24
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:47:04 +0100
Received: from [172.105.4.254] (helo=tor.source.kernel.org)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <sstabellini@kernel.org>)
 id 6b2aefd7-f659-0a2a45080019-ac6904fe8452-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 22:47:04 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id E5F7F609D1;
 Tue, 22 Dec 2026 21:47:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2710E1F000DA;
 Tue, 22 Dec 2026 21:47:00 +0000 (UTC)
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
	s=k20260515; t=1797976022;
	bh=rO2QviKZHhSNJC6cux3egafOWeuHVn4xkXcq8z19gtY=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=DqeRZyROLF9vBI/Z8kh2/sIJzACJRmH55cYKAoS7PsaTLwdhRJGXqc1JhHiDyAjwd
	 zUvnMaeseKRr+I/WHN1DSzXD1r3d7p+JofADCxLRHm5tvqZhLJq/kK3seYIZUHzO6p
	 6dTaodf37/6feXnPFNVKvHoh9MKz6DgWlRuo1LnJIudEpxvIawtwV1229N7hkDWamx
	 XecVGaq01+w7OF08Sf2tY41hMEB2MLCUbsllsZawWK4QTtwG0Ifjr17Mw0B8QeYPoU
	 5IaMt9aUdnGxzftYuYcTu9E4SPA/rDF9FSPXO7UnznTH4FYQlPwzBU3pmfSDNraLw0
	 pNZXm/5JXHM8Q==
Date: Tue, 22 Dec 2026 13:46:58 -0800 (PST)
From: Stefano Stabellini <sstabellini@kernel.org>
To: Cristian Andrei <cristian.andrei1423@gmail.com>
cc: xen-devel@lists.xenproject.org, 
    Oleksii Kurochko <oleksii.kurochko@gmail.com>, 
    Community Manager <community.manager@xenproject.org>, 
    Andrew Cooper <andrew.cooper3@citrix.com>, 
    Anthony PERARD <anthony.perard@vates.tech>, 
    Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, 
    Julien Grall <julien@xen.org>, 
    =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
    Stefano Stabellini <sstabellini@kernel.org>, 
    Alistair Francis <alistair.francis@wdc.com>, 
    Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
    Connor Davis <connojdavis@gmail.com>, Denis Mukhin <dmukhin@ford.com>
Subject: Re: [PATCH v3] xen/riscv: support riscv,isa-extensions devicetree
 property
In-Reply-To: <20261222102626.28654-1-cristian.andrei1423@gmail.com>
Message-ID: <77d1dd15-1a01-b675-e0c8-27e2696839b6@kernel.org>
References: <20261222102626.28654-1-cristian.andrei1423@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
X-purgate-ID: tlsNG-c1860d/1797976024-CE54487B-0454855E/0/0
X-purgate-type: clean
X-purgate-size: 27400
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 22 Dec 2026, Cristian Andrei wrote:
> Xen only parses the riscv,isa devicetree property, which Linux has
> deprecated in favour of riscv,isa-base plus riscv,isa-extensions [1].
> Xen panics if no CPU node has riscv,isa, so a devicetree using only
> the new properties cannot boot Xen.
> 
> Use riscv,isa-extensions when the CPU node has a valid pair:
> riscv,isa-extensions and riscv,isa-base must both be present,
> and riscv,isa-base must match the base ISA Xen is built for
> ("rv64i" or "rv32i"). Otherwise, fall back to the legacy riscv,isa,
> with a warning if the pair is present but invalid. Add a shared helper,
> riscv_isa_ext_probe(), so that cpufeature.c and smpboot.c agree on
> which property a CPU uses.
> 
> Currently, a CPU with neither property is skipped with a message.
> Make this an error instead, as a skipped CPU is left out of the ISA
> intersection and Xen could then use extensions that CPU lacks.
> 
> CPU nodes for which dt_get_cpuid_from_node() fails, i.e. without a
> valid reg property, are still skipped: without a hart ID, Xen can
> never start that hart and it never runs Xen code, so leaving it out of
> the ISA intersection is harmless. The exception is the boot hart,
> which is already running Xen; that case isn't detected yet. Add a
> comment explaining this and a debug message when such a node is
> skipped.
> 
> Add a per-CPU fallback so that any mix of new and legacy CPUs works.
> This deviates from Linux, which skips CPUs without riscv,isa-extensions
> and could assume extensions those CPUs lack.
> 
> Track the first CPU with a flag instead of testing whether the
> intersection is empty: with riscv,isa-extensions a CPU's set can be
> empty, which would make a later CPU look like the first one. This
> can't happen with the legacy riscv,isa, where 'i' is always set.
> 
> dt_processor_hartid(), used during interrupt-controller setup, also
> only reads riscv,isa. Make it use the new property too, with the same
> legacy fallback.
> 
> [1] Linux commit aeb71e42caae ("dt-bindings: riscv: deprecate riscv,isa")
> 
> Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Signed-off-by: Cristian Andrei <cristian.andrei1423@gmail.com>
> ---
> 
> Changes in v3:
> - Fall back to riscv,isa instead of panicking when the
> riscv,isa-extensions/riscv,isa-base pair is invalid, in both
> cpufeature.c and smpboot.c.
> - Print the probe's messages with XENLOG_WARNING instead of
> XENLOG_ERR, as now Xen continues.
> - Mark riscv_isa_ext_probe() and dt_processor_hartid() __init.
> - Replace the switch with an if, as only two outcomes are left.
> - Use the node name in the panic messages, and reword them and the
> smpboot.c message for the fallback.
> - Update the commit message, the comment above riscv_isa_ext_probe()
> and booting.txt for the fallback.
> 
> Tested on QEMU (virt, aia=aplic-imsic, -cpu rv64,svpbmt=on), debug
> build:
> - QEMU's own DT, 1 and 2 CPUs: boots
> - only riscv,isa-extensions, 1 and 2 CPUs: boots
> - only the legacy riscv,isa, 2 CPUs: boots
> - mixed (CPU 0 new, CPU 1 legacy), 2 CPUs: boots
> - CPU 1 with only one of riscv,isa-extensions and riscv,isa-base,
>   plus riscv,isa (each way): boots, with a warning, using riscv,isa
> - CPU 1 with riscv,isa-base "rv32i" and no riscv,isa: panics, as
>   expected
> - CPU 1 with only riscv,isa-extensions and no riscv,isa: panics, as
>   expected
> - CPU 1 with only riscv,isa-base and no riscv,isa, or without reg:
>   cannot be tested in QEMU, as OpenSBI stops before Xen starts
> 
>  CHANGELOG.md                            |   3 +
>  docs/misc/riscv/booting.txt             |   4 +-
>  xen/arch/riscv/cpufeature.c             | 150 +++++++++++++++---------
>  xen/arch/riscv/include/asm/cpufeature.h |   2 +
>  xen/arch/riscv/smpboot.c                |  22 +++-
>  5 files changed, 121 insertions(+), 60 deletions(-)
> 
> diff --git a/CHANGELOG.md b/CHANGELOG.md
> index f4798d13c5..70799649d5 100644
> --- a/CHANGELOG.md
> +++ b/CHANGELOG.md
> @@ -27,6 +27,9 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
>  ### Added
>   - On Arm:
>     - R-Car Gen5 PCI host controller support.
> + - On RISC-V:
> +   - Support for riscv,isa-extensions devicetree cpu property, alongside
> +     the legacy riscv,isa.
>  
>  ### Removed
>   - On Arm:
> diff --git a/docs/misc/riscv/booting.txt b/docs/misc/riscv/booting.txt
> index 14212ed62f..2aa63f618f 100644
> --- a/docs/misc/riscv/booting.txt
> +++ b/docs/misc/riscv/booting.txt
> @@ -2,7 +2,9 @@ System requirements
>  ===================
>  
>  The following extensions are required by Xen. Xen panics at boot if any of
> -them is missing from the riscv,isa property of the CPU nodes:
> +them is missing from the riscv,isa or riscv,isa-extensions property of the
> +CPU nodes, with the riscv,isa-extensions and riscv,isa-base pair taking
> +precedence over the legacy riscv,isa when the pair is valid:
>  - I, M, A, Zicsr, Zifencei:
>    Base ISA Xen is compiled for.
>  - C:
> diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
> index 32a464d572..3ebc9242cb 100644
> --- a/xen/arch/riscv/cpufeature.c
> +++ b/xen/arch/riscv/cpufeature.c
> @@ -42,10 +42,11 @@ struct riscv_isa_ext_data {
>   *
>   * These flags express Xen's policy, not the ISA's rules: extensions which
>   * are architecturally tied to one XLEN (Zilsd on RV32, say) need no special
> - * treatment here, as they can only ever appear in the "riscv,isa" of a host
> - * of that XLEN, and guest_isa is masked against the host ISA bitmap anyway.
> - * They are only of use for extensions Xen chooses not to expose to guests of
> - * a given width despite the hardware implementing them.
> + * treatment here, as they can only ever appear in the "riscv,isa" or
> + * "riscv,isa-extensions" of a host of that XLEN, and guest_isa is masked
> + * against the host ISA bitmap anyway. They are only of use for extensions
> + * Xen chooses not to expose to guests of a given width despite the hardware
> + * implementing them.
>   */
>  #define RISCV_ISA_EXT_GUEST_NONE 0
>  #define RISCV_ISA_EXT_GUEST_RV32 (1U << 0)
> @@ -455,10 +456,47 @@ static int __init riscv_isa_parse_string(const char *isa,
>      return -EINVAL;
>  }
>  
> -static void __init riscv_fill_hwcap_from_isa_string(void)
> +/*
> + * Checks the state of the riscv,isa-extensions / riscv,isa-base properties
> + * in the DT.
> + * 0: use riscv,isa-extensions;
> + * -ENOENT: new binding absent, use legacy riscv,isa;
> + * -EINVAL: if only one of the pair is present or if riscv,isa-base doesn't
> + *          match the build, should fall back to riscv,isa
> + */
> +int __init riscv_isa_ext_probe(const struct dt_device_node *cpu)
> +{
> +    const char *base;
> +    const char *expected_base = IS_ENABLED(CONFIG_RISCV_64) ? "rv64i" : "rv32i";
> +    bool isa_ext_exists = dt_property_read_bool(cpu, "riscv,isa-extensions");
> +    bool isa_base_exists = !dt_property_read_string(cpu, "riscv,isa-base",
> +                                                    &base);
> +
> +    if ( !isa_ext_exists && !isa_base_exists )
> +        return -ENOENT;
> +
> +    if ( !isa_ext_exists || !isa_base_exists )
> +    {
> +        printk(XENLOG_WARNING "%s: need both riscv,isa-extensions and riscv,isa-base\n",
> +               dt_node_full_name(cpu));
> +        return -EINVAL;
> +    }
> +
> +    if ( strcmp(base, expected_base) )
> +    {
> +        printk(XENLOG_WARNING "%s: riscv,isa-base \"%s\" doesn't match %s\n",
> +               dt_node_full_name(cpu), base, expected_base);
> +        return -EINVAL;
> +    }
> +
> +    return 0;
> +}
> +
> +static void __init riscv_fill_hwcap_from_dt(void)
>  {
>      const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
>      const struct dt_device_node *cpu;
> +    bool first_cpu = true;
>  
>      if ( !cpus )
>      {
> @@ -471,6 +509,7 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
>          DECLARE_BITMAP(this_isa, RISCV_ISA_EXT_MAX);
>          const char *isa;
>          unsigned long cpuid;
> +        int ret;
>  
>          bitmap_zero(this_isa, RISCV_ISA_EXT_MAX);
>  
> @@ -480,58 +519,60 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
>          if ( !dt_device_is_available(cpu) )
>              continue;
>  
> +        /*
> +         * Without a valid reg property there is no hart ID, so Xen can never
> +         * start this hart and it never runs Xen code. Leaving it out of the
> +         * ISA intersection is therefore harmless. The exception is the boot
> +         * hart, which is already running Xen. That case isn't detected yet.
> +         */
>          if ( dt_get_cpuid_from_node(cpu, &cpuid) < 0 )
> -            continue;
> -
> -        if ( dt_property_read_string(cpu, "riscv,isa", &isa) )
>          {
> -            printk("Unable to find \"riscv,isa\" devicetree entry "
> -                   "for DT's cpu%ld node\n", cpuid);
> +            printk(XENLOG_DEBUG "%s: no hart ID, skipping this CPU node\n",
> +                   dt_node_full_name(cpu));
>              continue;
>          }
>  
> -        for ( unsigned int i = 0; (isa[i] != '\0'); i++ )
> -            if ( !isdigit(isa[i]) && (isa[i] != '_') && !islower(isa[i]) )
> -                panic("According to DT binding riscv,isa must be lowercase\n");
> +        ret = riscv_isa_ext_probe(cpu);
>  
> -        if ( riscv_isa_parse_string(isa, this_isa) )
> -            panic("Check riscv,isa in dts file\n");
> -
> -        if ( bitmap_empty(riscv_isa, RISCV_ISA_EXT_MAX) )
> -            bitmap_copy(riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
> +        /* Try riscv,isa-extensions, fall back to the deprecated riscv,isa */
> +        if ( ret == 0 )
> +        {
> +            for ( unsigned int i = 0; i < ARRAY_SIZE(riscv_isa_ext); i++ )
> +                if ( dt_property_match_string(cpu, "riscv,isa-extensions",
> +                                              riscv_isa_ext[i].name) >= 0 )
> +                    __set_bit(riscv_isa_ext[i].id, this_isa);
> +        }

riscv_isa_parse_string() takes "b" to mean Zba, Zbb and Zbs, but this
path ignores "b". A CPU node that lists "b" and not "zbb" then panics,
as Zbb is required. Please set the three bits here too when "b" is
listed.


>          else
> -            bitmap_and(riscv_isa, riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
> -    }
> -}
> -
> -static bool __init has_isa_extensions_property(void)
> -{
> -    const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
> -    const struct dt_device_node *cpu;
> -
> -    if ( !cpus )
> -    {
> -        printk("Missing /cpus node in the device tree?\n");
> -        return false;
> -    }
> -
> -    dt_for_each_child_node(cpus, cpu)
> -    {
> -        const char *isa;
> +        {
> +            if ( ret == -EINVAL )
> +                printk(XENLOG_WARNING "%s: invalid riscv,isa-base/riscv,isa-extensions, falling back to riscv,isa\n",
> +                       dt_node_full_name(cpu));

riscv_isa_ext_probe() has already warned with the reason, so this is a
second warning for the same node. I'd drop it.

Also with a few minor style adjustments, see below.

---
xen/riscv: support riscv,isa-extensions devicetree property

From: Cristian Andrei <cristian.andrei1423@gmail.com>

Xen only parses the riscv,isa devicetree property, which Linux has
deprecated in favour of riscv,isa-base plus riscv,isa-extensions [1].
Xen panics if no CPU node has riscv,isa, so a devicetree using only
the new properties cannot boot Xen.

Use riscv,isa-extensions when the CPU node has a valid pair:
riscv,isa-extensions and riscv,isa-base must both be present,
and riscv,isa-base must match the base ISA Xen is built for
("rv64i" or "rv32i"). Otherwise, fall back to the legacy riscv,isa,
with a warning if the pair is present but invalid. Add a shared helper,
riscv_isa_ext_probe(), so that cpufeature.c and smpboot.c agree on
which property a CPU uses.

Currently, a CPU with neither property is skipped with a message.
Make this an error instead, as a skipped CPU is left out of the ISA
intersection and Xen could then use extensions that CPU lacks.

CPU nodes for which dt_get_cpuid_from_node() fails, i.e. without a
valid reg property, are still skipped: without a hart ID, Xen can
never start that hart and it never runs Xen code, so leaving it out of
the ISA intersection is harmless. The exception is the boot hart,
which is already running Xen; that case isn't detected yet. Add a
comment explaining this and a debug message when such a node is
skipped.

Add a per-CPU fallback so that any mix of new and legacy CPUs works.
This deviates from Linux, which skips CPUs without riscv,isa-extensions
and could assume extensions those CPUs lack.

Track the first CPU with a flag instead of testing whether the
intersection is empty: with riscv,isa-extensions a CPU's set can be
empty, which would make a later CPU look like the first one. This
can't happen with the legacy riscv,isa, where 'i' is always set.

has_isa_extensions_property() only chose the text of the panic for an
empty ISA intersection. It is no longer needed and is removed.

dt_processor_hartid(), used during interrupt-controller setup, also
only reads riscv,isa. Make it use the new property too, with the same
legacy fallback. riscv_isa_ext_probe() is __init, so mark
dt_processor_hartid() __init as well; its only caller,
imsic_get_parent_hartid(), is __init too.

[1] Linux commit aeb71e42caae ("dt-bindings: riscv: deprecate riscv,isa")

Suggested-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Signed-off-by: Cristian Andrei <cristian.andrei1423@gmail.com>
[stefano: treat "b" in riscv,isa-extensions as Zba, Zbb and Zbs;
 style and warnings improvement]
Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
---
 CHANGELOG.md                            |   3 +
 docs/misc/riscv/booting.txt             |   4 +-
 xen/arch/riscv/cpufeature.c             | 158 +++++++++++++++---------
 xen/arch/riscv/include/asm/cpufeature.h |   2 +
 xen/arch/riscv/smpboot.c                |  24 +++-
 5 files changed, 130 insertions(+), 61 deletions(-)

diff --git a/CHANGELOG.md b/CHANGELOG.md
index f4798d13c50c..70799649d518 100644
--- a/CHANGELOG.md
+++ b/CHANGELOG.md
@@ -27,6 +27,9 @@ The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
 ### Added
  - On Arm:
    - R-Car Gen5 PCI host controller support.
+ - On RISC-V:
+   - Support for riscv,isa-extensions devicetree cpu property, alongside
+     the legacy riscv,isa.
 
 ### Removed
  - On Arm:
diff --git a/docs/misc/riscv/booting.txt b/docs/misc/riscv/booting.txt
index 14212ed62f99..2aa63f618fab 100644
--- a/docs/misc/riscv/booting.txt
+++ b/docs/misc/riscv/booting.txt
@@ -2,7 +2,9 @@ System requirements
 ===================
 
 The following extensions are required by Xen. Xen panics at boot if any of
-them is missing from the riscv,isa property of the CPU nodes:
+them is missing from the riscv,isa or riscv,isa-extensions property of the
+CPU nodes, with the riscv,isa-extensions and riscv,isa-base pair taking
+precedence over the legacy riscv,isa when the pair is valid:
 - I, M, A, Zicsr, Zifencei:
   Base ISA Xen is compiled for.
 - C:
diff --git a/xen/arch/riscv/cpufeature.c b/xen/arch/riscv/cpufeature.c
index 32a464d5723a..661e9208c65f 100644
--- a/xen/arch/riscv/cpufeature.c
+++ b/xen/arch/riscv/cpufeature.c
@@ -42,10 +42,11 @@ struct riscv_isa_ext_data {
  *
  * These flags express Xen's policy, not the ISA's rules: extensions which
  * are architecturally tied to one XLEN (Zilsd on RV32, say) need no special
- * treatment here, as they can only ever appear in the "riscv,isa" of a host
- * of that XLEN, and guest_isa is masked against the host ISA bitmap anyway.
- * They are only of use for extensions Xen chooses not to expose to guests of
- * a given width despite the hardware implementing them.
+ * treatment here, as they can only ever appear in the "riscv,isa" or
+ * "riscv,isa-extensions" of a host of that XLEN, and guest_isa is masked
+ * against the host ISA bitmap anyway. They are only of use for extensions
+ * Xen chooses not to expose to guests of a given width despite the hardware
+ * implementing them.
  */
 #define RISCV_ISA_EXT_GUEST_NONE 0
 #define RISCV_ISA_EXT_GUEST_RV32 (1U << 0)
@@ -455,10 +456,50 @@ static int __init riscv_isa_parse_string(const char *isa,
     return -EINVAL;
 }
 
-static void __init riscv_fill_hwcap_from_isa_string(void)
+/*
+ * Checks the state of the riscv,isa-extensions / riscv,isa-base properties
+ * in the DT.
+ * 0: use riscv,isa-extensions;
+ * -ENOENT: new binding absent, use legacy riscv,isa;
+ * -EINVAL: only one of the pair is present or riscv,isa-base doesn't match
+ *          the build; a warning has been printed, fall back to riscv,isa.
+ */
+int __init riscv_isa_ext_probe(const struct dt_device_node *cpu)
+{
+    const char *base;
+    const char *expected_base = IS_ENABLED(CONFIG_RISCV_64) ? "rv64i"
+                                                            : "rv32i";
+    bool isa_ext_exists = dt_property_read_bool(cpu, "riscv,isa-extensions");
+    bool isa_base_exists = !dt_property_read_string(cpu, "riscv,isa-base",
+                                                    &base);
+
+    if ( !isa_ext_exists && !isa_base_exists )
+        return -ENOENT;
+
+    if ( !isa_ext_exists || !isa_base_exists )
+    {
+        printk(XENLOG_WARNING
+               "%s: incomplete riscv,isa-base/-extensions, using riscv,isa\n",
+               dt_node_full_name(cpu));
+        return -EINVAL;
+    }
+
+    if ( strcmp(base, expected_base) )
+    {
+        printk(XENLOG_WARNING
+               "%s: riscv,isa-base \"%s\" isn't %s, using riscv,isa\n",
+               dt_node_full_name(cpu), base, expected_base);
+        return -EINVAL;
+    }
+
+    return 0;
+}
+
+static void __init riscv_fill_hwcap_from_dt(void)
 {
     const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
     const struct dt_device_node *cpu;
+    bool first_cpu = true;
 
     if ( !cpus )
     {
@@ -471,6 +512,7 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
         DECLARE_BITMAP(this_isa, RISCV_ISA_EXT_MAX);
         const char *isa;
         unsigned long cpuid;
+        int ret;
 
         bitmap_zero(this_isa, RISCV_ISA_EXT_MAX);
 
@@ -480,60 +522,67 @@ static void __init riscv_fill_hwcap_from_isa_string(void)
         if ( !dt_device_is_available(cpu) )
             continue;
 
+        /*
+         * Without a valid reg property there is no hart ID, so Xen can never
+         * start this hart and it never runs Xen code. Leaving it out of the
+         * ISA intersection is therefore harmless. The exception is the boot
+         * hart, which is already running Xen. That case isn't detected yet.
+         */
         if ( dt_get_cpuid_from_node(cpu, &cpuid) < 0 )
+        {
+            printk(XENLOG_DEBUG "%s: no hart ID, skipping this CPU node\n",
+                   dt_node_full_name(cpu));
             continue;
+        }
 
-        if ( dt_property_read_string(cpu, "riscv,isa", &isa) )
+        ret = riscv_isa_ext_probe(cpu);
+
+        /* Try riscv,isa-extensions, fall back to the deprecated riscv,isa */
+        if ( ret == 0 )
         {
-            printk("Unable to find \"riscv,isa\" devicetree entry "
-                   "for DT's cpu%ld node\n", cpuid);
-            continue;
+            for ( unsigned int i = 0; i < ARRAY_SIZE(riscv_isa_ext); i++ )
+                if ( dt_property_match_string(cpu, "riscv,isa-extensions",
+                                              riscv_isa_ext[i].name) >= 0 )
+                    __set_bit(riscv_isa_ext[i].id, this_isa);
+
+            /* As in riscv_isa_parse_string(), B implies Zba, Zbb and Zbs. */
+            if ( dt_property_match_string(cpu, "riscv,isa-extensions",
+                                          "b") >= 0 )
+            {
+                __set_bit(RISCV_ISA_EXT_zba, this_isa);
+                __set_bit(RISCV_ISA_EXT_zbb, this_isa);
+                __set_bit(RISCV_ISA_EXT_zbs, this_isa);
+            }
         }
+        else
+        {
+            if ( dt_property_read_string(cpu, "riscv,isa", &isa) )
+                panic("%s: no valid \"riscv,isa-base\" or \"riscv,isa-extensions\" and no \"riscv,isa\"\n",
+                      dt_node_full_name(cpu));
 
-        for ( unsigned int i = 0; (isa[i] != '\0'); i++ )
-            if ( !isdigit(isa[i]) && (isa[i] != '_') && !islower(isa[i]) )
-                panic("According to DT binding riscv,isa must be lowercase\n");
+            for ( unsigned int i = 0; isa[i] != '\0'; i++ )
+                if ( !isdigit(isa[i]) && (isa[i] != '_') && !islower(isa[i]) )
+                    panic("According to DT binding riscv,isa must be lowercase\n");
 
-        if ( riscv_isa_parse_string(isa, this_isa) )
-            panic("Check riscv,isa in dts file\n");
+            if ( riscv_isa_parse_string(isa, this_isa) )
+                panic("%s: riscv,isa failed to parse \"%s\"\n",
+                      dt_node_full_name(cpu), isa);
+        }
 
-        if ( bitmap_empty(riscv_isa, RISCV_ISA_EXT_MAX) )
+        /*
+         * The intersection may legitimately become empty, so don't use
+         * bitmap_empty(riscv_isa) to detect the first CPU.
+         */
+        if ( first_cpu )
+        {
             bitmap_copy(riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
+            first_cpu = false;
+        }
         else
             bitmap_and(riscv_isa, riscv_isa, this_isa, RISCV_ISA_EXT_MAX);
     }
 }
 
-static bool __init has_isa_extensions_property(void)
-{
-    const struct dt_device_node *cpus = dt_find_node_by_path("/cpus");
-    const struct dt_device_node *cpu;
-
-    if ( !cpus )
-    {
-        printk("Missing /cpus node in the device tree?\n");
-        return false;
-    }
-
-    dt_for_each_child_node(cpus, cpu)
-    {
-        const char *isa;
-
-        if ( !dt_device_type_is_equal(cpu, "cpu") )
-            continue;
-
-        if ( !dt_device_is_available(cpu) )
-            continue;
-
-        if ( dt_property_read_string(cpu, "riscv,isa-extensions", &isa) )
-            continue;
-
-        return true;
-    }
-
-    return false;
-}
-
 bool riscv_isa_extension_available(const unsigned long *isa_bitmap,
                                    enum riscv_isa_ext_id id)
 {
@@ -690,16 +739,10 @@ void __init riscv_fill_hwcap(void)
     bool all_extns_available = true;
     unsigned long tmp;
 
-    riscv_fill_hwcap_from_isa_string();
+    riscv_fill_hwcap_from_dt();
 
     if ( bitmap_empty(riscv_isa, RISCV_ISA_EXT_MAX) )
-    {
-        const char *failure_msg = has_isa_extensions_property() ?
-                                  "\"riscv,isa-extension\" isn't supported" :
-                                  "\"riscv,isa\" parsing failed";
-
-        panic("HW capabilities parsing failed: %s\n", failure_msg);
-    }
+        panic("HW cap: no usable CPU node found or ISA intersection is empty\n");
 
     if ( csr_read_safe(CSR_STIMECMP, &tmp) )
     {
@@ -707,9 +750,10 @@ void __init riscv_fill_hwcap(void)
                 "SSTC detected; supported for Xen use, but not for guests\n");
 
         /*
-         * As there is no any guarantee that SSTC will be added to riscv,isa
-         * property by OpenSBI(it doesn't add it now) or whatever ran before
-         * Xen, it is needed to set this bit manually.
+         * As there is no guarantee that SSTC will be added to
+         * riscv,isa or riscv,isa-extensions property by OpenSBI
+         * (it doesn't add it now) or whatever ran before Xen,
+         * it is needed to set this bit manually.
          *
          * Guest isolation is maintained by not setting ENVCFG_STCE in henvcfg.
          */
@@ -752,7 +796,7 @@ void __init riscv_fill_hwcap(void)
         __set_bit(hw_update ? RISCV_ISA_EXT_svadu : RISCV_ISA_EXT_svade,
                   riscv_isa);
         printk(XENLOG_WARNING
-               "Svade/Svadu missing from \"riscv,isa\" - probed as %s\n",
+               "Svade/Svadu missing from \"riscv,isa\" or \"riscv,isa-extensions\" - probed as %s\n",
                hw_update ? "svadu" : "svade");
     }
 
diff --git a/xen/arch/riscv/include/asm/cpufeature.h b/xen/arch/riscv/include/asm/cpufeature.h
index d42189e8ebe7..bafb43068b79 100644
--- a/xen/arch/riscv/include/asm/cpufeature.h
+++ b/xen/arch/riscv/include/asm/cpufeature.h
@@ -47,6 +47,7 @@ enum riscv_isa_ext_id {
 };
 
 struct domain;
+struct dt_device_node;
 
 void riscv_fill_hwcap(void);
 void init_guest_isa(struct domain *d);
@@ -54,6 +55,7 @@ const char *get_guest_isa_str(void);
 
 bool riscv_isa_extension_available(const unsigned long *isa_bitmap,
                                    enum riscv_isa_ext_id id);
+int riscv_isa_ext_probe(const struct dt_device_node *cpu);
 
 #endif /* __ASSEMBLER__ */
 
diff --git a/xen/arch/riscv/smpboot.c b/xen/arch/riscv/smpboot.c
index 3b8bf98e207c..2bad3a2e5b8a 100644
--- a/xen/arch/riscv/smpboot.c
+++ b/xen/arch/riscv/smpboot.c
@@ -6,6 +6,7 @@
 #include <xen/sections.h>
 #include <xen/types.h>
 
+#include <asm/cpufeature.h>
 #include <asm/current.h>
 
 cpumask_t __read_mostly cpu_online_map;
@@ -52,8 +53,8 @@ static unsigned long dt_get_hartid(const struct dt_device_node *cpun)
  * Returns the hartid of the given device tree node, or -ENODEV if the node
  * isn't an enabled and valid RISC-V hart node.
  */
-int dt_processor_hartid(const struct dt_device_node *node,
-                        unsigned long *hartid)
+int __init dt_processor_hartid(const struct dt_device_node *node,
+                               unsigned long *hartid)
 {
     const char *isa;
     int ret;
@@ -77,9 +78,26 @@ int dt_processor_hartid(const struct dt_device_node *node,
         return -ENODEV;
     }
 
+    ret = riscv_isa_ext_probe(node);
+    if ( ret == 0 )
+    {
+        if ( dt_property_match_string(node, "riscv,isa-extensions", "i") < 0 ||
+             dt_property_match_string(node, "riscv,isa-extensions", "m") < 0 ||
+             dt_property_match_string(node, "riscv,isa-extensions", "a") < 0 )
+        {
+            printk(XENLOG_ERR "CPU with hartid=%#lx does not support ima\n",
+                   *hartid);
+            return -ENODEV;
+        }
+
+        return 0;
+    }
+
+    /* Fall back to legacy riscv,isa property */
     if ( (ret = dt_property_read_string(node, "riscv,isa", &isa)) )
     {
-        printk("CPU with hartid=%#lx has no \"riscv,isa\" property\n", *hartid);
+        printk(XENLOG_ERR "CPU with hartid=%#lx has no usable riscv,isa-extensions/riscv,isa-base or riscv,isa\n",
+               *hartid);
         return ret;
     }
 
-- 
2.47.3

