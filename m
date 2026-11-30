Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF29606A31C
	for <xen-devel@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jii1aT+J
Received: from list by lists.xenproject.org with outflank-mailman.1507523.1700542 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXytt-0000mw-8O; Mon, 30 Nov 2026 10:46:25 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1507523.1700542; Mon, 30 Nov 2026 10:46:25 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xXytt-0000mp-5Z; Mon, 30 Nov 2026 10:46:25 +0000
Received: by outflank-mailman (input) for mailman id 1507523;
 Mon, 30 Nov 2026 10:46:23 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xXytr-0000mj-Lf
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 10:46:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xXytq-009o6N-CS
 for xen-devel@lists.xenproject.org; Mon, 30 Nov 2026 11:46:22 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0d53ec-2eae-0a2a0a5409dd-0a2a450c98ba-38
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 11:46:22 +0100
Received: from [209.85.208.177] (helo=mail-lj1-f177.google.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b0d53fd-f479-0a2a450c0019-d155d0b1dd3b-3
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 11:46:22 +0100
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3ae0d0b9db2so95688311fa.1
 for <xen-devel@lists.xenproject.org>; Mon, 30 Nov 2026 02:46:22 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1796035581; cv=none;
        d=google.com; s=arc-20260327;
        b=HmbBTdN8QFtfB5ufrvwyVlj1epsfkyMv1RiByPdXRAVLC9qKnESC3kDqKeNyokdRzH
         lAS8Ln40Xr4Q9FWKNQG+n0c4+gq6xL0U65e+CEFwosBdW7PUsHwHASbMiTBxECT4k/q0
         MSigGbRcLR6pwcCAth+EFMNrxAbFA7jgevfX1Dt/n7IuGmUTxv3T1FmG5LYBI8hBCIqa
         gqJGV8XlhNdDCWqSp71VwSKkhnBbc7YuSZLcVf6CPbrclUlv8EMjY2fUN6lN+Dee7FO/
         sq5TfZ+ppx62+OpL6GuEGc+VhtBGfUrKHDukIRAnu8Z2jKO+r4489DDBi6wFVp5M3kyr
         ngCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gXwZSpgMz+JaDzcyZIg7h+NFTWxkRme7N04jWnFKZFs=;
        fh=sRTfS8wgTG6/yBcFpKQWIirUK58cKMrsnt8hyPuC6zw=;
        b=R6E9ilJds3wDKFWhFxv9sO8YuTmHV+C0BBBdLwmg/M/2VUIHA0FsI96ERs4CFHyHT0
         F0PSGakDiygw1Mu5KvBeW+HqeNoOKU3n1MmelIv052gKKxn8pu5fnz7DRUCqf7En/a5X
         3e2Bqjrf+YTS5Y4tnI3QOU3HXDzWs2zSWXx+0jDILBFp1oFw+uVmn26pVvaZN1ZTxFM7
         FGDzDOyu7QtD+z+IC9KitHXu7Q2CQYbTAmtFGAda0ZC3Z05Y9YJEO2rBrTvL/E8IVuwn
         IoGlbDraJ+W3YfNmIrxtuzipD8x5k93z4sg5lxmaOhS1yWqkyWGs7Tv8E1DYq1/gAJ2/
         nRow==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035581; x=1796640381; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gXwZSpgMz+JaDzcyZIg7h+NFTWxkRme7N04jWnFKZFs=;
        b=jii1aT+JJaOQVp2CbNNYI13o1hi7NsVNpliEAYo48BIzH7nZFEQhrePUlxRlyWCDoK
         lPmU/CWuTQdY2r5ILaHpknfFkV4XbY81k8dRVx4INoMyh1BkvjwP4exZX/I0Mqfln2Rm
         w+EOlYX+R0+ec+q+SXdB5tQu9j7dEAXp3BlIkjusFzWGFYjrsv9IjDQSlAS9AAO6+aVG
         8AjMFCjdC5t0t1ZlFPeRlHraxnK73XDLRBcy3vGQ8QLB3aYJuHG84toScKVCg2cLp1gL
         NDqf4+bAGG0ssDyDEbsvp0D3BpqgUnwRm5Q05AP/WcDccfmLSTSh7kDW0T0vlvAwj+H4
         F+Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035581; x=1796640381;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gXwZSpgMz+JaDzcyZIg7h+NFTWxkRme7N04jWnFKZFs=;
        b=EOHAY7AH8gieTds8dBb+yN2fF2/li3SFDMp09gCLcbK3Pysw61EQ4XTqULbnkGiDzX
         FEv5ePSJcI7kkkPCkve2OJOqpKVPGKnGd6hChRy0lSQTEqUmXxzTPpkA9WnQm7z48yIf
         9s4h42LRerKfsX18vkZy4jr7l+HRgiZohdraJiWXU9SI7jf/hG3lKFK/X2UUbTdnMYlU
         uJedsIL26uJzhGmu+8+00W/ajIGC0/poXG8I2hs8VbtWiaJQ/o7r1IDZhgkDjiTPWIAy
         0b4KNC8vVZiahOYQp7BK+5HBEmT6M1UY7+mZpsnaOwZr1a/DB+US7s2toGVLoc0dCpC3
         gdrg==
X-Forwarded-Encrypted: i=1; AL+hErEUfxrvYE/pcYVND2sHRPPZqJry1qcquTmSHmInBTpzwXOP0HdmxVkimqCuznMuWkWZ1q4WDMmRFjU=@lists.xenproject.org
X-Gm-Message-State: APuU4Z8J1yyuULKUcX4lmV6yCxPd/hd/l8XeWDVfwqpc6axz0dKZ7zTg
	R1iRE/mDfnIteR1DhthwboDrb10tUgxr7cYw/YHF+7ecMOWOS/J/jZmwt42dqqlMfqQxKcrBXuh
	AVCK/EuLahqkOkaKvQeti4jw3deS6Jt0=
X-Gm-Gg: AZFdTZcK4WC0Rd+yielM+OGIpfrOq1kH/oA2VuzcrkpGDzEbRvCkMB7nR+8WMKJsOSm
	OuRZfcvsHBojABxl7e1WKJP7xncvO/Kr5sLJNeLkx2clfRmLhNP6MjOZyjbJRBgu5W5h1u0jWnB
	mYI0iO2TEyRpXp+UT3aQnlpgBqVVfXZOF5fNaJg+yJJMnScy30nzjOALE2eMC8/2zIKlmoYzu+v
	szJKypPTDKFDV/mjspB8QLHi7A4jNXEleEqKzY3SyDenoiZ9FiSDy1nmcRO4lZllZp49eNZPXC/
	J891v5SAGEnICeEvdaEFR3jZgrGlJejykMsJFxtz6y0c5qs4jGeqEkUgKcUQz5hrmmLVYev0HGO
	xknusowwGbJggCSu9Y8/EZnKzGGCsXwE26g==
X-Received: by 2002:a05:651c:a149:b0:3ac:e4fe:49c with SMTP id
 38308e7fff4ca-3ae7fa65ademr99892751fa.21.1796035581188; Mon, 30 Nov 2026
 02:46:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <29e61dc16bff44403131d87a85c0050248d87309.1794829488.git.mykola_kvach@epam.com>
 <69C4106C-8D52-4AB1-9046-EFFAF0D6A120@arm.com>
In-Reply-To: <69C4106C-8D52-4AB1-9046-EFFAF0D6A120@arm.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 30 Nov 2026 12:46:10 +0200
X-Gm-Features: Aa3M54ogU9MHeo-UTUdZhxz_IC_AUbjqvDjFRlTmtqGz3vHH_GHqIYDoIhV4hVs
Message-ID: <CAGeoDV-2S4fCF7rjcANC5XekXU=-=rzxrQoppQv4F-HvJRa1Eg@mail.gmail.com>
Subject: Re: [PATCH v2] arm/smmuv3: clean stream tables for non-coherent hardware
To: Bertrand Marquis <Bertrand.Marquis@arm.com>
Cc: Mykola Kvach <mykola_kvach@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <Rahul.Singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-d25034/1796035582-50321A5B-6ED93858/0/0
X-purgate-type: clean
X-purgate-size: 6037
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bertrand,

On Tue, Nov 24, 2026 at 7:43=E2=80=AFPM Bertrand Marquis
<Bertrand.Marquis@arm.com> wrote:
>
> Hi Mykola,
>
> On 16 Nov 2026, at 11:47, Mykola Kvach <mykola_kvach@epam.com> wrote:
>
> Xen's dmam_alloc_coherent() returns cacheable memory. A non-coherent
> SMMU cannot see writes that remain in the CPU cache.
>
> On Orange Pi 5 (RK3588S), NVMe initialization failed with C_BAD_STREAMID
> for SID 0x4100 while the CPU saw a populated L1 descriptor.
>
> Clean new stream tables before use. Clean updated STE data in
> arm_smmu_sync_ste_for_sid() before issuing CFGI_STE and CMD_SYNC.
> Keep both sync points around the dst[0] update.
>
> Clean the L2 table before writing its L1 pointer, then clean the pointer.
> Skip these cache operations on coherent SMMUs.
>
> See Arm IHI 0070G.b, sections 3.15 and 3.21.3.1.
>
> Fixes: 452ddbe3592b ("xen/arm: smmuv3: Add support for SMMUv3 driver")
> Assisted-by: Codex:GPT-6.1
> Signed-off-by: Mykola Kvach <mykola_kvach@epam.com>
> ---
> Changes in v2:
> - Rename arm_smmu_clean_strtab() to arm_smmu_clean_dcache().
> - Pass the STE pointer and clean size to arm_smmu_sync_ste_for_sid().
>  Clean the given range there before CFGI_STE and CMD_SYNC. Keep the
>  original clean ranges, both sync points around dst[0], and the
>  explicit cleaning during table initialisation.
> ---
> xen/drivers/passthrough/arm/smmu-v3.c | 27 +++++++++++++++++++++++----
> 1 file changed, 23 insertions(+), 4 deletions(-)
>
> diff --git a/xen/drivers/passthrough/arm/smmu-v3.c b/xen/drivers/passthro=
ugh/arm/smmu-v3.c
> index 232df2421c..945a18a7a1 100644
> --- a/xen/drivers/passthrough/arm/smmu-v3.c
> +++ b/xen/drivers/passthrough/arm/smmu-v3.c
> @@ -637,6 +637,14 @@ static int arm_smmu_cmdq_issue_sync(struct arm_smmu_=
device *smmu)
> }
>
> /* Stream table manipulation functions */
> +static void arm_smmu_clean_dcache(struct arm_smmu_device *smmu,
> + const void *ptr, size_t size)
> +{
> + /* Xen's dmam_alloc_coherent() returns cacheable memory. */
> + if (!(smmu->features & ARM_SMMU_FEAT_COHERENCY))
> + (void)clean_dcache_va_range(ptr, size);
> +}
> +
> static void
> arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm_smmu_strtab_l1_desc=
 *desc)
> {
> @@ -649,7 +657,8 @@ arm_smmu_write_strtab_l1_desc(__le64 *dst, struct arm=
_smmu_strtab_l1_desc *desc)
> write_atomic(dst, cpu_to_le64(val));
> }
>
> -static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 =
sid)
> +static void arm_smmu_sync_ste_for_sid(struct arm_smmu_device *smmu, u32 =
sid,
> +      const __le64 *dst, size_t size)
> {
> struct arm_smmu_cmdq_ent cmd =3D {
> .opcode =3D CMDQ_OP_CFGI_STE,
> @@ -659,6 +668,7 @@ static void arm_smmu_sync_ste_for_sid(struct arm_smmu=
_device *smmu, u32 sid)
> },
> };
>
> + arm_smmu_clean_dcache(smmu, dst, size);
> arm_smmu_cmdq_issue_cmd(smmu, &cmd);
> arm_smmu_cmdq_issue_sync(smmu);
> }
> @@ -736,7 +746,8 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu=
_master *master, u32 sid,
> * the STE regardless of whether the old value was live.
> */
> if (smmu)
> - arm_smmu_sync_ste_for_sid(smmu, sid);
> + arm_smmu_sync_ste_for_sid(smmu, sid, dst,
> +  STRTAB_STE_DWORDS << 3);
> return;
> }
>
> @@ -762,9 +773,9 @@ static void arm_smmu_write_strtab_ent(struct arm_smmu=
_master *master, u32 sid,
> dst[1] |=3D cpu_to_le64(FIELD_PREP(STRTAB_STE_1_EATS,
> STRTAB_STE_1_EATS_TRANS));
>
> - arm_smmu_sync_ste_for_sid(smmu, sid);
> + arm_smmu_sync_ste_for_sid(smmu, sid, dst, STRTAB_STE_DWORDS << 3);
> write_atomic(&dst[0], cpu_to_le64(val));
> - arm_smmu_sync_ste_for_sid(smmu, sid);
> + arm_smmu_sync_ste_for_sid(smmu, sid, dst, sizeof(*dst));
>
> /* It's likely that we'll want to use the new STE soon */
> if (!(smmu->options & ARM_SMMU_OPT_SKIP_PREFETCH))
> @@ -805,7 +816,10 @@ static int arm_smmu_init_l2_strtab(struct arm_smmu_d=
evice *smmu, u32 sid)
> }
>
> arm_smmu_init_bypass_stes(desc->l2ptr, 1 << STRTAB_SPLIT);
> + /* Clean the L2 table before writing the L1 pointer. */
> + arm_smmu_clean_dcache(smmu, desc->l2ptr, size);
> arm_smmu_write_strtab_l1_desc(strtab, desc);
> + arm_smmu_clean_dcache(smmu, strtab, STRTAB_L1_DESC_DWORDS << 3);
>
>
> I think there is a case we need to handle here. arm_smmu_add_device()
> reaches this path after the SMMU is enabled.
>
> - The SMMU may already have cached the inactive L1 descriptor.
> - The CPU cache clean makes the updated descriptor visible in memory.
> - The later leaf CFGI_STE can leave the inactive L1 descriptor cached,
>   so DMA can still fail with C_BAD_STREAMID.
>
> IHI 0070 section 5.1 requires a non-leaf invalidation when an inactive
> L1 descriptor becomes active. We should issue a non-leaf CFGI_STE
> followed by CMD_SYNC after publishing the updated descriptor.
>
> There is a corresponding fix proposed for Linux [1].
>
> I realise this issue predates the patch. Would you mind handling it
> in the next version, or would you prefer to do it in a follow-up?

Thanks for the review and the link. I had seen the 2019 Linux kdump
patch [1], which also used Leaf=3D0. Linux later took a different
approach for kdump. I missed the November patch when I sent v2.

While I was working on the Xen patch in October, Codex pointed out
the same issue and suggested using Leaf=3D0. I already had a local fix
before I pushed the Xen patch and before the November Linux patch
was posted.

I tested both fixes together on the Orange Pi 5. I also tested with
the cache-clean patch alone and did not see C_BAD_STREAMID in that
test. I agree that the SMMU can still cache an inactive L1
descriptor, so I'll send the L1 invalidation as a separate patch.

Thanks,
Mykola

[1] https://lkml.iu.edu/1903.2/01201.html

>
> The rest of the patch looks good to me with the changes you agreed
> with Oleksandr.
>
> Cheers,
> Bertrand
>
> [1] https://lore.kernel.org/all/20261110-smmu-l1std-cfgi-v2-1-dabcae9a593=
c@cs.columbia.edu/
>
>

