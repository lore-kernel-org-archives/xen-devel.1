Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A74606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 06:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B/PKGZAm
Received: from list by lists.xenproject.org with outflank-mailman.1529446.1712277 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcz7x-0000pb-Uh; Mon, 14 Dec 2026 06:01:37 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529446.1712277; Mon, 14 Dec 2026 06:01:37 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xcz7x-0000pU-RZ; Mon, 14 Dec 2026 06:01:37 +0000
Received: by outflank-mailman (input) for mailman id 1529446;
 Mon, 14 Dec 2026 06:01:36 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <xakep.amatop@gmail.com>) id 1xcz7w-0000pM-Bg
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 06:01:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xcz7v-00BzWx-Od
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 07:01:35 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f8630-2eae-0a2a0a5409dd-0a2a4502e292-18
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:01:35 +0100
Received: from [209.85.208.175] (helo=mail-lj1-f175.google.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <xakep.amatop@gmail.com>)
 id 6b1f863f-4900-0a2a45020019-d155d0afdcb9-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 07:01:35 +0100
Received: by mail-lj1-f175.google.com with SMTP id
 38308e7fff4ca-3b02ef6d489so30136661fa.0
 for <xen-devel@lists.xenproject.org>; Sun, 13 Dec 2026 22:01:35 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="Content-Transfer-Encoding:Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:MIME-Version"
ARC-Seal: i=1; a=rsa-sha256; t=1797228095; cv=none;
        d=google.com; s=arc-20260327;
        b=Ewef3xDXB6iqhz0QiFfyOOZpw0dhMUJgsAcAcBBm7kKCOhOuiGWbh78ucPAoyYL0Bw
         TM+rKlZBjco/mw5BAo8omIgM7hHFXPXxkjDUWRUyJLDZDlYMnAknGhDX5JUvUZsViQmR
         9/pEwL6yU5MABsu/sbKIlJJJ1V1ARv4skPN24sAq/86GNqGpIeWM919dkaO8GXG/67s5
         u2St85XcHjpIHZh9VoUUzWFmBo2wNhSqgUFE7jLWTUbAASzpJOh8Rs0fSUzInmmdv42O
         VidiQ8aGrwD4la6KdG3sQ9SP5xWnekV7nDaxCrqxl+r8pK1i+5ntdjW5gyFdH5PFhDe4
         R/Yw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1w+JVzGy4jQ/acGMAYzW9Lxb2IDfY9qY6EfJmS1mly4=;
        fh=UyumE7oHCNmqTxkmpGSfgckhFC+Th+Z61Bbjubwtg10=;
        b=ToDtrGULaLT+zCzr+DJepl/GIGs17GKGbY7n6iD+nSb9MzrVyxeTgWDfX/83QLVXWY
         WVnfgptBUAE2qEyhf+QCQV8TUqCBYo3COEEpGeLvOeXI81WhD5Br/amvfw0zorV+9cUk
         XUfdMv8WxTy3YMH2HfL2xh7Q02qKh48jseEu+tIVzd1GzU23i2BHy2xEMjsEaKQEOrrH
         6Hs2ju9JFIxOhRKCzlCPgfqypL0aQQkqytg6rgSrFUrzMDSqWlxF26udoaIHSCS7l8Id
         uC4jA5ihjzXUiwm/kXh8pJaVNkXX0v3uKWfmZ9KUofilUWtwXzR+rvloiGr0OGb9VoLF
         I58g==;
        darn=lists.xenproject.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797228095; x=1797832895; darn=lists.xenproject.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1w+JVzGy4jQ/acGMAYzW9Lxb2IDfY9qY6EfJmS1mly4=;
        b=B/PKGZAmLMamBmVsKycI0scrLRuG+iqnGn+QyhMQa3Y0gegnZl1mACOFZVDveONZY0
         0lP2TR+RmsBGU7D0QOyJwDYMzIcWHPbcFxIOnB6MVbIZCL9iNMiT07KsjTZHPTyRUOlR
         mn3jrZ3L+V3omOE3RhFdDBh8N8WtwV46uLVh53MfqxtPmKAm4SpG7j1SPnqGqItVNlWO
         r3nT6rL48db7AdyW+GZMHL7BUba0sfa/xMPdwjza58iDTs8++wBKruKS3KOamit+qB9a
         WVqon3DqIVuiN7YtzSlcVfAaanjnoy+L87ub0t3L19aw81fqrlmlhnAtWLG9dBlCVdno
         uodQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797228095; x=1797832895;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w+JVzGy4jQ/acGMAYzW9Lxb2IDfY9qY6EfJmS1mly4=;
        b=vRxOb1USOt6+9f1Z42y7s3s3v8DNWNYG1tpeF1gLdnDYVZNt1NuZ+7NxtpyDaw5Abt
         IXalbeqVYKoPaNxbCAug45Y1ysRMBbiz1khoNeMel6dFCPzbsbjFTdDQI/ef/q0aXLKU
         bQVNA37KDvqT8fKXjAvCHfkYeYrv4SKrl2GlFTqP4ljyGYXIlnBghqIN5RFkxfpakxpC
         pglQNVg7uRoq05SGZ0RgdF9oajpuXiCfUz0yPac1qvZ/veO0FU4GYgaMCNZFffcu1JY6
         uuMAwjSQxoabFYJf4j4KuybLAXtNs9PurvuSPHN+VDNnz2Y2pCCtnOpArYDC/2RMfB7X
         Revg==
X-Forwarded-Encrypted: i=1; AL+hErEFmF8UdCXjcMR/qe9sVL/wWDP6u9G1/Hb6tQ9c0swoUbHUGlYMU23AL82Woftk3S4GT2MfCAdgxI0=@lists.xenproject.org
X-Gm-Message-State: AB4q+uGifmqoTdvocwKST9HIw2koE6rypeHWd1G4ZZ1qBdraNA733Vfu
	NPvue4W/BGrJHokZ/ZScTpfRb8FiFU3IjUQtx8jINhGMBSlGtZCLLGxTU5RcGzfnnqoAjVMQxnU
	jtOM8R6h17B/D3DcwFLLhKGA1ng7p8tU=
X-Gm-Gg: AZFdTZf/nzxe0aH1Ou+uohHdvTG50zMOFoLN2SKbyskhX2tJ0mRSZAJd6qlV74gq45u
	rpqSXFAgKMHe+6bR9cJsfbuFswgA5puv1nOT51JUiVuv/uSYD/tbkGRMGho+t0NH7UFV+6XqinQ
	Q4zCny2DiC1gvGviuK7taQJKudKQ5H4EKXQGHh4B8sfjQWYNE/y+Pjwve03qJtnhe3aj9uvUwbF
	CUqpFpwvIwFjjTwwEB3Ccaq4TutURiWFGGak3K1FAZADZv3MfIQx2bWxJSWRMlbOuE2GFDy9YkE
	9Z3/tm69L6wvBldAsaxmTfZNq4qnVRW4BtXSqVnD01viUoed4xeICB0HhGO/d2VaC9xR0+pa0B4
	lpG1Vbt7/G8w2kc/LIIKnF7Mrz6gbbwhY4hlD
X-Received: by 2002:a2e:b8c2:0:b0:3b0:4980:a11b with SMTP id
 38308e7fff4ca-3b4c3309890mr11446231fa.28.1797228094850; Sun, 13 Dec 2026
 22:01:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1793726692.git.milan_djokic@epam.com> <0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.1793726692.git.milan_djokic@epam.com>
 <4c199306-a372-b083-c998-875f40805885@kernel.org>
In-Reply-To: <4c199306-a372-b083-c998-875f40805885@kernel.org>
From: Mykola Kvach <xakep.amatop@gmail.com>
Date: Mon, 14 Dec 2026 08:01:23 +0200
X-Gm-Features: Aa3M54rcBPYYfs80P8P8s7WyPgdZ4f5UC_zN34WCUm1oNx2xNewlEf2iYE6cLHA
Message-ID: <CAGeoDV8VLKVZbz77i9E3jAiX_Cg6OaeQQ00eCxNQ-EOKCZqAXw@mail.gmail.com>
Subject: Re: [PATCH v5 09/22] xen/arm: vsmmuv3: Add support for cmdqueue handling
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Milan Djokic <milan_djokic@epam.com>, 
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>, Rahul Singh <rahul.singh@arm.com>, 
	Julien Grall <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>, 
	Michal Orzel <michal.orzel@amd.com>, Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-purgate-ID: tlsNG-720697/1797228095-F2D906C6-0D0D72DE/0/0
X-purgate-type: clean
X-purgate-size: 6552
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	UNPARSEABLE_RELAY autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Stefano, Milan,

On Sat, Dec 12, 2026 at 4:47=E2=80=AFAM Stefano Stabellini
<sstabellini@kernel.org> wrote:
>
> On Tue, 3 Nov 2026, Milan Djokic wrote:
> > From: Rahul Singh <rahul.singh@arm.com>
> >
> > Add support for virtual cmdqueue handling for guests
> >
> > Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> > Signed-off-by: Milan Djokic <milan_djokic@epam.com>
>
> arm_vsmmu_handle_cmds() should handle at most VSMMU_CMDQ_BUDGET (256)
> commands per call and leaves the rest in the queue. Otherwise one write
> to CMDQ_PROD could run up to 2^19 commands inside Xen. Reads of
> CMDQ_CONS should call arm_vsmmu_handle_cmds() too so that the queued
> commands still make progress. See below.
>
> ---
>
> xen/arm: vsmmuv3: Add support for cmdqueue handling
>
> From: Rahul Singh <rahul.singh@arm.com>
>
> Add support for virtual cmdqueue handling for guests
>
> Signed-off-by: Rahul Singh <rahul.singh@arm.com>
> Signed-off-by: Milan Djokic <milan_djokic@epam.com>
> [stefano: handle at most VSMMU_CMDQ_BUDGET commands per trap and
>  continue on CMDQ_CONS reads, so a guest cannot keep a pCPU in Xen
>  for a whole command queue]
> Signed-off-by: Stefano Stabellini <stefano.stabellini@amd.com>
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
> Link: https://lore.kernel.org/r/0488c1435bfadbbf95e0f17f3a2a62ea26d1aa85.=
1793726692.git.milan_djokic@epam.com
> ---
>  xen/drivers/passthrough/arm/vsmmu-v3.c | 136 +++++++++++++++++++++++++
>  1 file changed, 136 insertions(+)
>
> diff --git a/xen/drivers/passthrough/arm/vsmmu-v3.c b/xen/drivers/passthr=
ough/arm/vsmmu-v3.c
> index e471b3c44e68..d0ad8eebc711 100644
> --- a/xen/drivers/passthrough/arm/vsmmu-v3.c
> +++ b/xen/drivers/passthrough/arm/vsmmu-v3.c
> @@ -8,6 +8,7 @@
>   * This needs to be fully handled in the future.
>   */
>
> +#include <xen/guest_access.h>
>  #include <xen/param.h>
>  #include <xen/sched.h>
>  #include <xen/domain-layout.h>
> @@ -57,6 +58,56 @@
>  #define SMMU_EVTQS          19
>  #define DWORDS_BYTES        8
>
> +/*
> + * SMMUv3 command definitions
> + * Some commands are fully handled by the emulation layer, while others =
are
> + * currently treated as architectural no-ops because the required behavi=
or
> + * is either implicitly guaranteed by Xen or not yet modeled explicitly.
> + *
> + * Emulation handled commands:
> + *
> + * - CMD_CFGI_STE
> + * - CMD_TLBI_NH_ASID
> + * - CMD_TLBI_NSNH_ALL
> + * - CMD_TLBI_NH_VA
> + *
> + * No-op/Implicitly handled commands:
> + *
> + * - CMD_SYNC
> + * - CMD_PREFETCH_CFG
> + * - CMD_CFGI_CD
> + * - CMD_CFGI_CD_ALL
> + * - CMD_CFGI_ALL
> + *
> + * TODO: Remaining architecture-defined commands are not supported (erro=
r
> + * produced), due to lack of support in SMMUv3 driver / emulation layer
> + * TODO: Range / per-device invalidation not supported atm
> + */
> +#define CMDQ_OP_PREFETCH_CFG    0x1
> +#define CMDQ_OP_CFGI_STE        0x3
> +#define CMDQ_OP_CFGI_ALL        0x4
> +#define CMDQ_OP_CFGI_CD         0x5
> +#define CMDQ_OP_CFGI_CD_ALL     0x6
> +#define CMDQ_OP_TLBI_NH_ASID    0x11
> +#define CMDQ_OP_TLBI_NH_VA      0x12
> +#define CMDQ_OP_TLBI_NSNH_ALL   0x30
> +#define CMDQ_OP_CMD_SYNC        0x46
> +
> +/*
> + * Commands handled per trap. The rest stay queued and are handled on th=
e
> + * next CMDQ_PROD write or CMDQ_CONS read, which a guest waiting for its
> + * commands to complete keeps doing.
> + */
> +#define VSMMU_CMDQ_BUDGET   256
> +
> +/* Queue Handling */
> +#define Q_BASE(q)       ((q)->q_base & Q_BASE_ADDR_MASK)
> +#define Q_CONS_ENT(q)   (Q_BASE(q) + Q_IDX(q, (q)->cons) * (q)->ent_size=
)
> +#define Q_PROD_ENT(q)   (Q_BASE(q) + Q_IDX(q, (q)->prod) * (q)->ent_size=
)
> +
> +/* Helper Macros */
> +#define smmu_cmd_get_command(x)     FIELD_GET(CMDQ_0_OP, x)
> +
>  /* virtual smmu queue */
>  struct arm_vsmmu_queue {
>      uint64_t    q_base; /* base register */
> @@ -123,6 +174,84 @@ static inline bool smmu_get_evtq_enabled(struct virt=
_smmu *smmu)
>      spin_unlock(&smmu->cr0_lock);
>
>      return enabled;
> +};
> +
> +/* Queue manipulation functions */
> +static bool queue_empty(struct arm_vsmmu_queue *q)
> +{
> +    return Q_IDX(q, q->prod) =3D=3D Q_IDX(q, q->cons) &&
> +           Q_WRP(q, q->prod) =3D=3D Q_WRP(q, q->cons);
> +}
> +
> +static void queue_inc_cons(struct arm_vsmmu_queue *q)
> +{
> +    uint32_t cons =3D (Q_WRP(q, q->cons) | Q_IDX(q, q->cons)) + 1;
> +    q->cons =3D Q_OVF(q->cons) | Q_WRP(q, cons) | Q_IDX(q, cons);
> +}
> +
> +static void dump_smmu_command(uint64_t *command)
> +{
> +    gprintk(XENLOG_ERR, "cmd 0x%02llx: %016"PRIx64" %016"PRIx64"\n",
> +             smmu_cmd_get_command(command[0]), command[0], command[1]);
> +}
> +static int arm_vsmmu_handle_cmds(struct virt_smmu *smmu)
> +{
> +    struct arm_vsmmu_queue *q =3D &smmu->cmdq;
> +    struct domain *d =3D smmu->d;
> +    uint64_t command[CMDQ_ENT_DWORDS];
> +    paddr_t addr;
> +    unsigned int budget =3D VSMMU_CMDQ_BUDGET;
> +    int ret =3D 0;
> +
> +    if ( !smmu_get_cmdq_enabled(smmu) )
> +        return 0;

What if the guest fills the command queue before enabling it?

Should we also call arm_vsmmu_handle_cmds() when CMDQEN
changes from 0 to 1?

See Arm IHI 0070 G.b, section 6.3.9.3.

> +
> +    while ( !queue_empty(q) && budget-- )
> +    {
> +        int ret;

Could you please remove this declaration?
It shadows the outer ret and violates MISRA C Rule 5.3.

> +
> +        addr =3D Q_CONS_ENT(q);
> +        ret =3D access_guest_memory_by_gpa(d, addr, command,
> +                                         sizeof(command), false);
> +        if ( ret ) {
> +            queue_inc_cons(q);
> +            return ret;
> +        }
> +
> +        switch ( smmu_cmd_get_command(command[0]) )
> +        {
> +        case CMDQ_OP_CFGI_STE:
> +            break;
> +        case CMDQ_OP_PREFETCH_CFG:
> +        case CMDQ_OP_CFGI_CD:

I see that CD runtime updates are listed as unsupported
in the design document.

However, even with S1CDMax=3D0, the physical SMMU can cache
the CD.

What happens if the guest updates the CD without changing
its address, for example, when changing the ASID or TTBR?

In this case, the STE may stay unchanged and the guest
may only issue CMD_CFGI_CD followed by CMD_SYNC.

How do we invalidate the cached CD in this case?

See Arm IHI 0070 G.b, sections 4.3.3 and 4.3.7.

Best regards,
Mykola

