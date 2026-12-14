Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E08606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSMGwesJ
Received: from list by lists.xenproject.org with outflank-mailman.1529486.1712313 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczbI-0006mz-Su; Mon, 14 Dec 2026 06:31:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529486.1712313; Mon, 14 Dec 2026 06:31:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xczbI-0006ms-PF; Mon, 14 Dec 2026 06:31:56 +0000
Received: by outflank-mailman (input) for mailman id 1529486;
 Mon, 14 Dec 2026 06:31:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xczbH-0006mm-Gk
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:31:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xczbG-00D8Xm-OH
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:31:54 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f8d55-2eae-0a2a0a5409dd-0a2a450886dc-6
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:31:54 +0100
Received: from [209.85.208.169] (helo=mail-lj1-f169.google.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f8d5a-f659-0a2a45080019-d155d0a9d469-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:31:54 +0100
Received: by mail-lj1-f169.google.com with SMTP id
 38308e7fff4ca-3afdc36f3abso27265771fa.0
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 22:31:54 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797229914; cv=none;
        d=google.com; s=arc-20260327;
        b=kguTPvthwBh5toBrply8L7aXHLieu5o6zCWo1dVKAe2dhbhXh2blly97Pwh76a9veN
         ECv27SoJN0nUH9MlgqyD7iba8eacmwkUc9uo/nGWZjvTwhSDhJkdzcbl7ijI6ZcJe/q1
         bfrJTu0fuMMmFZff9NMc8jgszMjDpLg13xDLqMJPWfyjslXU9CA0Zifs8HIAbI+ANDML
         Au4cqbrwRo1aaM0tcYsBx59ldu0rGEOgyniGnXNdKbCxiYgHgljCtD6nXvbfJzfYKcKX
         ADQm4zvCJVVZAOC2j224pmgXXhlEJDgsyINUYoSRiFQFXCEniaoAMrbQ9ymTfPv0jGIC
         z3lg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s1atNLQRN5mlW07A6MSb3/s/241S+MZ7b27TinQLRRY=;
        fh=ygdkZ+u3RZOUqvtD3LXUVICOJiL56BYa7avZ7HnCtxQ=;
        b=FHYJSw/rDABdOHgnAXf2PczVegC9iHiJQKpw7xQ+qeR7zIZirxIy/Pw99t+1YCQkMV
         nUe2KKUuIOAAIbopl6bwnt5pa9YwxYVI0uszkyWzWPO+t8kXn4Kaj6kBx2ObrY47FkIu
         yyFzZAJMS4PqGJTIdqF2BsgsnKe7e3Py7SI0yBgUJnFJrGsdYPP9nGTQX10sAPR6ZgrF
         cuTKmzKfT74I97K9dTWdDy0d5j6FYqCCiGVv+LsiRsEPYhyziLH7tSC1LwRmZepyQFgm
         ehvNoxyu0zCWdJbXGAlZqXqf2QRIYaRdM4xIlsvIno7Np3/RKK4SU8GWeJ5oThzBAVMB
         e/cQ==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229914; x=1797834714; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s1atNLQRN5mlW07A6MSb3/s/241S+MZ7b27TinQLRRY=;
        b=fSMGwesJK/E+XpvkqAe6kTpgiQhWidqPFleKjh8cbiCAxA+UJpqfLPOFTCKpGUZa9S
         fjnFjI1S+yR4PQv+ZI9pG6YhzNYGS4qY5cAAfYv5tBYEE3cHegtxgGzJEZnccwC8FPmJ
         tT2iJLNcW/QLb5Mc0R9g/7kg9tIlhejXqrAKCxOLrLVU3EVDScZkJFIWiQQNvncD5utg
         ToW97aX9cWpJ0h1EVovriA6b7TylomOJ7M3nhcAWCYis+ZpC6xPZnnfVRxO7pB+Gb9Dw
         AC0RCDQmLaRTesKj8IYB7k/TSOaJtunSfP4+VHVdqqdsMlyndB9MzmlKPBw+riOZQznP
         8Idg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229914; x=1797834714;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1atNLQRN5mlW07A6MSb3/s/241S+MZ7b27TinQLRRY=;
        b=JyrU80z5OuZ4KOANRgPvJXGG2oaJQ70UQIa/liAqb5qDyUd1l8VcvqQs64uAfq+BeD
         pPenSL/XJMgeC7iFgzCyfaKV7T7MW/6owXKNO004fpL3Rqs1SBeosi1MeF+rA5MhDL1j
         Hwb008yRvGhmZm4m7Da9/waKpUIdih4AVNlWeacDZUPTeQAMRyNqZtugOQCGVEYgw6nH
         CM20shJGot4s/bBNPYT7Q5rV7mAAbZn6Rer5c0C2Mp/WZKA2V3ITryhnBusoP52J0Cs+
         bkRsX68opZozB2dpVXwOIQq0NKNadqK66nrg3WDKh3sIFCAytO396ytALgAebgXHThQu
         0FJw==
X-Gm-Message-State: AB4q+uHsN6QRrc4lveedYvwHFoiUub7dGMo+5AU6JjD2d+kGZUk/6spZ
	dPW02eBfM06Cfxi8sPv9N7kNGpnLo+0lgI9M2w8YzuiCSq1mDD7kobXDC5lKLm1hBnVWzKN6EWf
	kT3oQwQ8RBhTqmiuzb7uTx49cboYUA/he0RMNroI=
X-Gm-Gg: AZFdTZdm2I3PvZMP+pbll7bdEHnkgpBfyTSKCnkobZEmmXmVcfngUNb1j1CI8OwlapD
	XvplJbQB7TrdnbZ3glpKut0E4PpIj3mmjW8c8o6WzWoN71JOaL6WgSj54T3elc+w1NFX0zCOPWE
	U8pbpVteH+gbVgqY+9M2phdU52ZCdttEBcHADq6Ox31bwwj8lHvWIDYfSjmtZUz7qfnv95ng/rh
	526NPmgnF9AtJRSnarXXAJ15lZDT6WM87ebk0qczgr9cWUZ4fpihb6GJOznnWnP8BUu0rWUNpY9
	zNF2v++dDHAgVaz9z/Cca81AIIAPHD6JeL9Qu3K2zIG+cum0h0iCWL4NIp3xWJSSuFLJh+78SLq
	3VOmbZM2sIOz1FxnBZ0EtLKRNkYJI1KyqRs8NqhxvbMaTlZ+XKdkbz8/zSQ==
X-Received: by 2002:a05:6512:3507:b0:5c3:98ac:32aa with SMTP id
 2adb3069b0e04-5c5181759a6mr1276571e87.0.1797229913695; Sun, 13 Dec 2026
 22:31:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <a7b09076eefc9c15044b1ad656f2dfa504ce4e5b.1793726692.git.milan_djokic@epam.com>
In-Reply-To: <a7b09076eefc9c15044b1ad656f2dfa504ce4e5b.1793726692.git.milan_djokic@epam.com>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 08:31:42 +0200
X-Gm-Features: Aa3M54rwsfPC1YihnMJq5sD7dt202sS02JUnexokGcw8jLSq7qod9XnD37tZFQE
Message-ID: <CAGeoDV-hSMHjh-Gi5uWFAAvu-M=oaKjD81DEfueu3SpPGgqyEQ@mail.gmail.com>
Subject: Re: [PATCH v5 10/22] xen/arm: vsmmuv3: Add support for command CMD_CFGI_STE
To: Milan Djokic <milan_djokic@epam.com>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, Julien Grall <julien@xen.org>, 
	Bertrand Marquis <bertrand.marquis@arm.com>, Michal Orzel <michal.orzel@amd.com>, 
	Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-c1860d/1797229914-CD34D87B-CA306696/0/0
X-purgate-type: clean
X-purgate-size: 3394
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 3, 2026 at 8:04=E2=80=AFPM Milan Djokic <milan_djokic@epam.com>=
 wrote:
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> CMD_CFGI_STE is used to invalidate/validate the STE. Emulated vSMMUv3
> driver in XEN will read the STE from the guest memory space and capture
> the Stage-1 configuration required to support nested translation.
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> ---
>  xen/drivers/passthrough/arm/vsmmu-v3.c | 173 +++++++++++++++++++++++++
>  1 file changed, 173 insertions(+)
>
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthr=
ough/arm/vsmmu-v3.c
> index 780f36bf2a..5e12d5c587 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -79,6 +79,21 @@
>
>  /* Helper Macros */
>  #define smmu_cmd_get_command(x)     FIELD_GET(CMDQ_0_OP, x)
> +#define smmu_cmd_get_sid(x)         FIELD_GET(CMDQ_CFGI_0_SID, x)
> +#define smmu_get_ste_s1cdmax(x)     FIELD_GET(STRTAB_STE_0_S1CDMAX, x)
> +#define smmu_get_ste_s1fmt(x)       FIELD_GET(STRTAB_STE_0_S1FMT, x)
> +#define smmu_get_ste_s1stalld(x)    FIELD_GET(STRTAB_STE_1_S1STALLD, x)
> +#define smmu_get_ste_s1ctxptr(x)    FIELD_PREP(STRTAB_STE_0_S1CTXPTR_MAS=
K, \
> +                                    FIELD_GET(STRTAB_STE_0_S1CTXPTR_MASK=
, x))
> +
> +/* stage-1 translation configuration */
> +struct arm_vsmmu_s1_trans_cfg {
> +    paddr_t s1ctxptr;
> +    uint8_t s1fmt;
> +    uint8_t s1cdmax;
> +    bool    bypassed;             /* translation is bypassed */
> +    bool    aborted;              /* translation is aborted */
> +};
>
>  /* virtual smmu queue */
>  struct arm_vsmmu_queue {
> @@ -166,6 +181,163 @@ static void dump_smmu_command(uint64_t *command)
>      gprintk(XENLOG_ERR, "cmd 0x%02llx: %016"PRIx64" %016"PRIx64"\n",
>               smmu_cmd_get_command(command[0]), command[0], command[1]);
>  }
> +
> +static int arm_vsmmu_find_ste(struct virt_smmu *smmu, uint32_t sid,
> +                              uint64_t *ste)
> +{
> +    paddr_t addr, strtab_base;
> +    struct domain *d =3D smmu->d;
> +    uint32_t log2size;
> +    int strtab_size_shift;
> +    int ret;
> +
> +    spin_lock(&smmu->strtab_cfg_lock);
> +    log2size =3D MIN(FIELD_GET(STRTAB_BASE_CFG_LOG2SIZE, smmu->strtab_ba=
se_cfg),
> +                SMMU_IDR1_SIDSIZE);
> +    spin_unlock(&smmu->strtab_cfg_lock);
> +
> +    if ( sid >=3D (1U << log2size) )
> +        return -EINVAL;
> +
> +    spin_lock(&smmu->strtab_cfg_lock);
> +    if ( FIELD_GET(STRTAB_BASE_CFG_FMT, smmu->strtab_base_cfg) =3D=3D
> +         STRTAB_BASE_CFG_FMT_2LVL )
> +    {
> +        int idx, max_l2_ste, span;
> +        paddr_t l1ptr, l2ptr;
> +        uint64_t l1std;
> +        uint8_t sid_split =3D FIELD_GET(STRTAB_BASE_CFG_SPLIT,
> +                              smmu->strtab_base_cfg);
> +
> +        /*
> +        * Reserved SPLIT values behave as 6 according to the architectur=
e.
> +        */
> +        if ( sid_split !=3D 0x6 && sid_split !=3D 0x8 && sid_split !=3D =
0xA )
> +        {
> +            sid_split =3D 0x6;
> +        }

nit: Please drop the braces around this single statement,
     as in the SID check above.

Acked-by: Mykola Kvach <mykola_kvach@epam.com>

Best regards,
Mykola

