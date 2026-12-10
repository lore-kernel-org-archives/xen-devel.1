Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB72F606A31D
	for <xen-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:58:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=dQHRxWq7
Received: from list by lists.xenproject.org with outflank-mailman.1521643.1709206 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbefA-0004WH-MA; Thu, 10 Dec 2026 13:58:24 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1521643.1709206; Thu, 10 Dec 2026 13:58:24 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbefA-0004WA-JF; Thu, 10 Dec 2026 13:58:24 +0000
Received: by outflank-mailman (input) for mailman id 1521643;
 Thu, 10 Dec 2026 13:58:23 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@swg.vates.tech>)
 id 1xbef9-0004W4-4h
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 13:58:23 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbef8-003jFt-HG
 for xen-devel@lists.xenproject.org; Thu, 10 Dec 2026 14:58:22 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@swg.vates.tech>)
 id 6b1aaff7-bab6-0a2a0a5309dd-0a2a4509c2e0-28
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:58:22 +0100
Received: from [185.255.28.18] (helo=prod-mta-13.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@swg.vates.tech>)
 id 6b1aaffe-be1a-0a2a45090019-b9ff1c12af05-3
 for <xen-devel@lists.xenproject.org>; Thu, 10 Dec 2026 14:58:22 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2603f67060002bdb.001 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 10 Dec 2026 13:58:17 +0000
Received: from [192.168.1.61] (142.220.66.37.rev.sfr.net [37.66.220.142])
 (Authenticated sender: ngoc-tu.dinh@vates.tech)
 by mail2.vates.fr (Postfix) with ESMTPSA id AA9AA834BC;
 Thu, 10 Dec 2026 14:58:16 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=JHNHweuaL/eIJUWLqdIhMrdWfPK8hk2Jf5Z2aFIZjz0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:in-reply-to:references:feedback-id;
 b=dQHRxWq70HTcGvARHQfDQAVKWgQCAJDAQZ0fvSW2Q8Mub9UCHGStvwy2/m2ONJHhnlZcvj4iR
 FJ7ZIhSPHmu6f6G1ai/keALPDPXksoROIiLnuzbYsfrdM+TXQKvWctCfm2dOh+de8DjZcYppJC0
 nPxF3nWgvkVwYN1YUC62HxYDJ0nxHfs6zb1hcJxt1qMCyKGtGv8C5ih44KbUdAHV+lXrLqmtNz0
 fUkYgsDuEHgX7Haq8x89zECKhrqwdVicbKwBkCuLMLe3h0kbzgqGf8OLOIpOqkV5HqFVf6x4eJz
 EoWjBzmKWYuIXUMKTB+HM8nj9ib7Ewzg7zSForu9qpkw==
X-Zone-Loop: f72774baab581b4a7b6ee0b73f410e0efd3ad575f673
x-campaign-type: default
x-transaction-id: a2b97eb3-7b0a-49e8-9adf-3a59884edc0e
x-swg-uid: 01-e8204959-3d25-4da5-b8b3-2079122a5be6
X-Mailer: Sweego
Message-ID:
 <1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb@vates.tech>
x-swg-bid: 1796911097.8631fc262581453bbf619ec5b2062170.1a2603f67060002bdb
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Date: Thu, 10 Dec 2026 14:58:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 2/2] tools/libs/guest: Keep HVM guest TSC counting
 during live migration
Content-Language: en-US
To: Teddy Astie <teddy.astie@vates.tech>, xen-devel@lists.xenproject.org
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Juergen Gross <jgross@suse.com>
References: <1796910455.8631fc262581453bbf619ec5b2062170.1a2603599cc0002bdb@vates.tech>
 <1796910562.8631fc262581453bbf619ec5b2062170.1a260373d0e0002bdb@vates.tech>
From: Tu Dinh <ngoc-tu.dinh@vates.tech>
In-Reply-To: <1796910562.8631fc262581453bbf619ec5b2062170.1a260373d0e0002bdb@vates.tech>
X-BM-Disclaimer: Yes
Content-Type: multipart/alternative; boundary="-=Part.54f.f734f5e3ea4cc96b.1a2603f63c8.759e2f314472ca23=-"
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796911096777
X-purgate-ID: tlsNG-bad1c0/1796911102-3B0DD034-30929927/0/0
X-purgate-type: clean
X-purgate-size: 15194
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_MUA_MOZILLA,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

---=Part.54f.f734f5e3ea4cc96b.1a2603f63c8.759e2f314472ca23=-
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 10/12/2026 14:52, Teddy Astie wrote:
> On live migration, emit an X86_TSC_INFO_V2 record right after the
> HVM_CONTEXT record, timestamping (CLOCK_REALTIME) the guest TSC values
> sampled by Xen in the context=2E
>=20
> On restore, right before loading the HVM context, advance the TSC of eve=
ry
> vCPU found in it by the wallclock time elapsed since that snapshot=2E  A=
s Xen
> loads the guest TSC relative to a host TSC sample taken in
> XEN_DOMCTL_sethvmcontext, and keeps it running alongside the host TSC fr=
om
> then on (even while the domain is still paused), the guest observes a TS=
C
> which kept counting during the migration downtime=2E
>=20

This simply breaks whenever the recipient's time is behind the sender=2E

> Adjusting the per-vCPU values rather than setting a single one preserves=
 any
> skew the guest may have introduced between its vCPUs (e=2Eg=2E by writin=
g
> MSR_TSC or MSR_TSC_ADJUST)=2E
>=20
> If the receiver's wallclock is behind the snapshot, or the record doesn'=
t
> match the context, warn and keep the previous behaviour=2E
>=20
> The record isn't emitted when saving to a file, as the restore may then
> happen arbitrarily later=2E
>=20

Wouldn't this imply that VMs with virtual ITSC cannot be suspended=20
(and/or vice versa) without breaking the invariance property?

> Signed-off-by: Teddy Astie <teddy=2Eastie@vates=2Etech>
> ---
>   tools/libs/guest/xg_sr_common=2Eh          |   4 +
>   tools/libs/guest/xg_sr_common_x86=2Ec      |  37 +++++++
>   tools/libs/guest/xg_sr_common_x86=2Eh      |  14 +++
>   tools/libs/guest/xg_sr_restore_x86_hvm=2Ec | 121 +++++++++++++++++++++=
++
>   tools/libs/guest/xg_sr_save_x86_hvm=2Ec    |  77 +++++++++++++++
>   5 files changed, 253 insertions(+)
>=20
> diff --git a/tools/libs/guest/xg_sr_common=2Eh b/tools/libs/guest/xg_sr_=
common=2Eh
> index c07c6db59e=2E=2E8a24205279 100644
> --- a/tools/libs/guest/xg_sr_common=2Eh
> +++ b/tools/libs/guest/xg_sr_common=2Eh
> @@ -392,6 +392,10 @@ struct xc_sr_context
>                       {
>                           /* HVM context blob=2E */
>                           struct xc_sr_blob context;
> +
> +                        /* X86_TSC_INFO_V2 describing the context, if a=
ny=2E */
> +                        bool has_tsc_info;
> +                        struct xc_sr_rec_x86_tsc_info_v2 tsc_info;
>                       } restore;
>                   };
>               } hvm;
> diff --git a/tools/libs/guest/xg_sr_common_x86=2Ec b/tools/libs/guest/xg=
_sr_common_x86=2Ec
> index 563b4f0168=2E=2Ebb3dab29ac 100644
> --- a/tools/libs/guest/xg_sr_common_x86=2Ec
> +++ b/tools/libs/guest/xg_sr_common_x86=2Ec
> @@ -42,6 +42,43 @@ int handle_x86_tsc_info(struct xc_sr_context *ctx, st=
ruct xc_sr_record *rec)
>       return 0;
>   }
>  =20
> +struct hvm_save_descriptor *hvm_context_next(void *ctx, size_t size,
> +                                             struct hvm_save_descriptor=
 *desc)
> +{
> +    size_t off =3D 0;
> +
> +    if ( desc )
> +        off =3D (void *)desc - ctx + sizeof(*desc) + desc->length;
> +
> +    if ( off + sizeof(*desc) > size )
> +        return NULL;
> +
> +    desc =3D ctx + off;
> +    if ( desc->typecode =3D=3D HVM_SAVE_CODE(END) ||
> +         desc->length > size - off - sizeof(*desc) )
> +        return NULL;
> +
> +    return desc;
> +}
> +
> +bool hvm_context_first_tsc(void *ctx, size_t size, uint64_t *tsc)
> +{
> +    struct hvm_save_descriptor *desc =3D NULL;
> +
> +    while ( (desc =3D hvm_context_next(ctx, size, desc)) )
> +    {
> +        if ( desc->typecode !=3D HVM_SAVE_CODE(CPU) ||
> +             desc->length !=3D HVM_SAVE_LENGTH(CPU) )
> +            continue;
> +
> +        memcpy(tsc, (void *)(desc + 1) + offsetof(struct hvm_hw_cpu, ts=
c),
> +               sizeof(*tsc));
> +        return true;
> +    }
> +
> +    return false;
> +}
> +
>   int write_x86_cpu_policy_records(struct xc_sr_context *ctx)
>   {
>       xc_interface *xch =3D ctx->xch;
> diff --git a/tools/libs/guest/xg_sr_common_x86=2Eh b/tools/libs/guest/xg=
_sr_common_x86=2Eh
> index b55758c96d=2E=2E377d0cb963 100644
> --- a/tools/libs/guest/xg_sr_common_x86=2Eh
> +++ b/tools/libs/guest/xg_sr_common_x86=2Eh
> @@ -14,6 +14,20 @@ int write_x86_tsc_info(struct xc_sr_context *ctx);
>    */
>   int handle_x86_tsc_info(struct xc_sr_context *ctx, struct xc_sr_record=
 *rec);
>  =20
> +/*
> + * Iterates over the records of an HVM context blob=2E  Returns the des=
criptor
> + * following @desc (or the first one if @desc is NULL), or NULL when re=
aching
> + * the END record, or if the blob is malformed=2E
> + */
> +struct hvm_save_descriptor *hvm_context_next(void *ctx, size_t size,
> +                                             struct hvm_save_descriptor=
 *desc);
> +
> +/*
> + * Returns the TSC of the first VCPU present in an HVM context blob, or=
 false
> + * if there is none=2E
> + */
> +bool hvm_context_first_tsc(void *ctx, size_t size, uint64_t *tsc);
> +
>   /*
>    * Obtains a domains CPU Policy from Xen, and writes X86_{CPUID,MSR}_P=
OLICY
>    * records into the stream=2E
> diff --git a/tools/libs/guest/xg_sr_restore_x86_hvm=2Ec b/tools/libs/gue=
st/xg_sr_restore_x86_hvm=2Ec
> index a5d1511fde=2E=2Eac2999b8ac 100644
> --- a/tools/libs/guest/xg_sr_restore_x86_hvm=2Ec
> +++ b/tools/libs/guest/xg_sr_restore_x86_hvm=2Ec
> @@ -1,8 +1,12 @@
>   #include <assert=2Eh>
> +#include <time=2Eh>
>   #include <arpa/inet=2Eh>
>  =20
>   #include "xg_sr_common_x86=2Eh"
>  =20
> +#define WARN(_f, _a=2E=2E=2E) \
> +        xc_report(xch, xch->error_handler, XTL_WARN, 0, _f, ## _a)
> +
>   /*
>    * Process an HVM_CONTEXT record from the stream=2E
>    */
> @@ -15,9 +19,121 @@ static int handle_hvm_context(struct xc_sr_context *=
ctx,
>       if ( rc )
>           ERROR("Unable to allocate %u bytes for hvm context", rec->leng=
th);
>  =20
> +    /* Any previous X86_TSC_INFO_V2 doesn't describe this context=2E */
> +    ctx->x86=2Ehvm=2Erestore=2Ehas_tsc_info =3D false;
> +
>       return rc;
>   }
>  =20
> +/*
> + * Process an X86_TSC_INFO_V2 record from the stream=2E  It is stashed =
and used
> + * to adjust the guest TSC when the HVM context is loaded=2E
> + */
> +static int handle_x86_tsc_info_v2(struct xc_sr_context *ctx,
> +                                  struct xc_sr_record *rec)
> +{
> +    xc_interface *xch =3D ctx->xch;
> +    struct xc_sr_rec_x86_tsc_info_v2 *info =3D rec->data;
> +
> +    if ( rec->length !=3D sizeof(*info) )
> +    {
> +        ERROR("X86_TSC_INFO_V2 record wrong size: length %u, expected %=
zu",
> +              rec->length, sizeof(*info));
> +        return -1;
> +    }
> +
> +    if ( info->tv_nsec >=3D 1000000000U )
> +    {
> +        ERROR("X86_TSC_INFO_V2 record invalid tv_nsec %u", info->tv_nse=
c);
> +        return -1;
> +    }
> +
> +    ctx->x86=2Ehvm=2Erestore=2Etsc_info =3D *info;
> +    ctx->x86=2Ehvm=2Erestore=2Ehas_tsc_info =3D true;
> +
> +    return 0;
> +}
> +
> +/*
> + * Advance the TSC of all VCPUs in the HVM context by the time elapsed =
since
> + * the context was taken on the sending side, so that the guest TSC kee=
ps
> + * counting during the migration rather than being paused=2E
> + *
> + * Xen loads the guest TSC relative to a host TSC sample taken when the
> + * context is set, so this needs to happen immediately before that=2E  =
Once
> + * loaded, the guest TSC runs alongside the host one, regardless of the
> + * domain being paused=2E
> + */
> +static void adjust_hvm_context_tsc(struct xc_sr_context *ctx)
> +{
> +    xc_interface *xch =3D ctx->xch;
> +    const struct xc_sr_rec_x86_tsc_info_v2 *info =3D
> +        &ctx->x86=2Ehvm=2Erestore=2Etsc_info;
> +    void *hvm_ctx =3D ctx->x86=2Ehvm=2Erestore=2Econtext=2Eptr;
> +    size_t size =3D ctx->x86=2Ehvm=2Erestore=2Econtext=2Esize;
> +    struct hvm_save_descriptor *desc =3D NULL;
> +    struct timespec now;
> +    uint64_t delta_sec, delta_nsec, delta_tsc, tsc;
> +    unsigned int nr =3D 0;
> +
> +    if ( !ctx->x86=2Ehvm=2Erestore=2Ehas_tsc_info )
> +        return;
> +
> +    if ( !hvm_context_first_tsc(hvm_ctx, size, &tsc) ||
> +         tsc !=3D info->tsc_value )
> +    {
> +        WARN("X86_TSC_INFO_V2 doesn't match HVM context, not adjusting =
TSC");
> +        return;
> +    }
> +
> +    if ( clock_gettime(CLOCK_REALTIME, &now) )
> +    {
> +        WARN("Unable to get current time (%d =3D %s), not adjusting TSC=
",
> +             errno, xc_strerror(xch, errno));
> +        return;
> +    }
> +
> +    if ( now=2Etv_sec < info->tv_sec ||
> +         (now=2Etv_sec =3D=3D info->tv_sec && now=2Etv_nsec < info->tv_=
nsec) )
> +    {
> +        WARN("Incoherent migration timestamp: snapshot %"PRIu64"=2E%09u=
, "
> +             "now %lld=2E%09ld, not adjusting TSC",
> +             info->tv_sec, info->tv_nsec,
> +             (long long)now=2Etv_sec, now=2Etv_nsec);
> +        return;
> +    }
> +
> +    delta_sec =3D now=2Etv_sec - info->tv_sec;
> +    if ( now=2Etv_nsec >=3D info->tv_nsec )
> +        delta_nsec =3D now=2Etv_nsec - info->tv_nsec;
> +    else
> +    {
> +        delta_sec--;
> +        delta_nsec =3D 1000000000U + now=2Etv_nsec - info->tv_nsec;
> +    }
> +
> +    delta_tsc =3D delta_sec * info->tsc_khz * 1000 +
> +                delta_nsec * info->tsc_khz / 1000000;
> +
> +    while ( (desc =3D hvm_context_next(hvm_ctx, size, desc)) )
> +    {
> +        void *ptsc =3D (void *)(desc + 1) + offsetof(struct hvm_hw_cpu,=
 tsc);
> +
> +        if ( desc->typecode !=3D HVM_SAVE_CODE(CPU) ||
> +             desc->length !=3D HVM_SAVE_LENGTH(CPU) )
> +            continue;
> +
> +        memcpy(&tsc, ptsc, sizeof(tsc));
> +        tsc +=3D delta_tsc;
> +        memcpy(ptsc, &tsc, sizeof(tsc));
> +        nr++;
> +    }
> +
> +    DPRINTF("Advanced TSC of %u vCPUs by %"PRIu64" ticks (%"PRIu64"=2E%=
09"PRIu64
> +            "s at %u kHz)", nr, delta_tsc, delta_sec, delta_nsec,
> +            info->tsc_khz);
> +}
> +
>   /*
>    * Process an HVM_PARAMS record from the stream=2E
>    */
> @@ -181,6 +297,9 @@ static int x86_hvm_process_record(struct xc_sr_conte=
xt *ctx,
>       case REC_TYPE_HVM_PARAMS:
>           return handle_hvm_params(ctx, rec);
>  =20
> +    case REC_TYPE_X86_TSC_INFO_V2:
> +        return handle_x86_tsc_info_v2(ctx, rec);
> +
>       case REC_TYPE_X86_CPUID_POLICY:
>           return handle_x86_cpuid_policy(ctx, rec);
>  =20
> @@ -216,6 +335,8 @@ static int x86_hvm_stream_complete(struct xc_sr_cont=
ext *ctx)
>           return rc;
>       }
>  =20
> +    adjust_hvm_context_tsc(ctx);
> +
>       rc =3D xc_domain_hvm_setcontext(xch, ctx->domid,
>                                     ctx->x86=2Ehvm=2Erestore=2Econtext=
=2Eptr,
>                                     ctx->x86=2Ehvm=2Erestore=2Econtext=
=2Esize);
> diff --git a/tools/libs/guest/xg_sr_save_x86_hvm=2Ec b/tools/libs/guest/=
xg_sr_save_x86_hvm=2Ec
> index 1634a7bc43=2E=2E1b4a5e1372 100644
> --- a/tools/libs/guest/xg_sr_save_x86_hvm=2Ec
> +++ b/tools/libs/guest/xg_sr_save_x86_hvm=2Ec
> @@ -1,9 +1,62 @@
>   #include <assert=2Eh>
> +#include <time=2Eh>
>  =20
>   #include "xg_sr_common_x86=2Eh"
>  =20
>   #include <xen/hvm/params=2Eh>
>  =20
> +/*
> + * Write an X86_TSC_INFO_V2 record describing the HVM context @hvm_ctx,=
 which
> + * was obtained at wallclock time @ts=2E
> + */
> +static int write_x86_tsc_info_v2(struct xc_sr_context *ctx, void *hvm_c=
tx,
> +                                 size_t size, const struct timespec *ts=
)
> +{
> +    xc_interface *xch =3D ctx->xch;
> +    struct xc_sr_rec_x86_tsc_info_v2 info =3D {
> +        =2Etv_sec =3D ts->tv_sec,
> +        =2Etv_nsec =3D ts->tv_nsec,
> +    };
> +    struct xc_sr_record rec =3D {
> +        =2Etype =3D REC_TYPE_X86_TSC_INFO_V2,
> +        =2Elength =3D sizeof(info),
> +        =2Edata =3D &info,
> +    };
> +    struct hvm_save_descriptor *desc =3D NULL;
> +
> +    /* No online VCPU, nothing to describe=2E */
> +    if ( !hvm_context_first_tsc(hvm_ctx, size, &info=2Etsc_value) )
> +        return 0;
> +
> +    while ( (desc =3D hvm_context_next(hvm_ctx, size, desc)) )
> +    {
> +        struct hvm_save_header *hdr =3D (void *)(desc + 1);
> +
> +        if ( desc->typecode =3D=3D HVM_SAVE_CODE(HEADER) &&
> +             desc->length =3D=3D HVM_SAVE_LENGTH(HEADER) )
> +        {
> +            info=2Etsc_khz =3D hdr->gtsc_khz;
> +            break;
> +        }
> +    }
> +
> +    /* Guest TSC frequency isn't tracked by Xen, it runs at the host on=
e=2E */
> +    if ( !info=2Etsc_khz )
> +    {
> +        xc_physinfo_t physinfo;
> +
> +        if ( xc_physinfo(xch, &physinfo) )
> +        {
> +            PERROR("Unable to obtain host TSC frequency");
> +            return -1;
> +        }
> +
> +        info=2Etsc_khz =3D physinfo=2Ecpu_khz;
> +    }
> +
> +    return write_record(ctx, &rec);
> +}
> +
>   /*
>    * Query for the HVM context and write an HVM_CONTEXT record into the =
stream=2E
>    */
> @@ -14,6 +67,7 @@ static int write_hvm_context(struct xc_sr_context *ctx=
)
>       struct xc_sr_record hvm_rec =3D {
>           =2Etype =3D REC_TYPE_HVM_CONTEXT,
>       };
> +    struct timespec ts;
>  =20
>       hvm_buf_size =3D xc_domain_hvm_getcontext(xch, ctx->domid, 0, 0);
>       if ( hvm_buf_size < 0 )
> @@ -40,6 +94,17 @@ static int write_hvm_context(struct xc_sr_context *ct=
x)
>           goto out;
>       }
>  =20
> +    /*
> +     * The guest TSC values in the context have been sampled by Xen dur=
ing
> +     * the hypercall, timestamp them as close as possible=2E
> +     */
> +    if ( clock_gettime(CLOCK_REALTIME, &ts) )
> +    {
> +        PERROR("Unable to get current time");
> +        rc =3D -1;
> +        goto out;
> +    }
> +
>       hvm_rec=2Elength =3D hvm_buf_size;
>       rc =3D write_record(ctx, &hvm_rec);
>       if ( rc < 0 )
> @@ -48,6 +113,18 @@ static int write_hvm_context(struct xc_sr_context *c=
tx)
>           goto out;
>       }
>  =20
> +    /*
> +     * Only let the guest TSC account for the time spent in the migrati=
on for
> +     * live migrations=2E  When saving to a file, the restore may happe=
n much
> +     * later, and keep the TSC paused while the guest isn't running=2E
> +     */
> +    if ( ctx->save=2Elive )
> +    {
> +        rc =3D write_x86_tsc_info_v2(ctx, hvm_rec=2Edata, hvm_buf_size,=
 &ts);
> +        if ( rc )
> +            goto out;
> +    }
> +
>    out:
>       free(hvm_rec=2Edata);
>       return rc;



-- 
Ngoc Tu Dinh | Vates XCP-ng Developer

XCP-ng & Xen Orchestra - Vates =
solutions

web: https://vates=2Etech
---=Part.54f.f734f5e3ea4cc96b.1a2603f63c8.759e2f314472ca23=---

