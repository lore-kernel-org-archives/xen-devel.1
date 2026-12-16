Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C201606A31F
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=f2ghokwg
Received: from list by lists.xenproject.org with outflank-mailman.1533891.1715507 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdjxh-00039v-85; Wed, 16 Dec 2026 08:02:09 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1533891.1715507; Wed, 16 Dec 2026 08:02:09 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdjxh-00039n-5B; Wed, 16 Dec 2026 08:02:09 +0000
Received: by outflank-mailman (input) for mailman id 1533891;
 Wed, 16 Dec 2026 08:02:08 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdjxg-00039e-0I
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 08:02:08 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdjxf-0090c0-CT
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 09:02:07 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b224578-bab6-0a2a0a5309dd-0a2a4505c27a-40
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:02:06 +0100
Received: from [74.6.128.82] (helo=sonic312-20.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b22457d-4cb1-0a2a45050019-4a068052af03-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 09:02:06 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 08:02:05 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 0f29dd4935c4efd5601cc8b3c2d6c365; 
 Wed, 16 Dec 2026 08:02:02 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797408125; bh=5ecxSu0mIs/Hh3dzLM/8/gf+IV27n8wuQPd4DBRo1jA=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=f2ghokwgPX7mkVmg1+Zs+7XJFWOtpJkBACEIM6vUis8GcKeLkwwowpd81Q0q+y5dcJ1zfKqSZ7M
 ZkTb9a0VkdDJWQEfG1+wmx9SSqNx8o6v2L46eaJNYfh126HzbjNtt6AIywgLMY9Xzn3gsh5f1dDwQ
 fQqjzsLyFPFGYL3GwycDiTtccjSwszezc7m4IVVezKgZ7U6VnJXjs40Rxl4jCWmo/FI2WYrV3M3rd
 P3gtPOsxNXxYj1+DjxU4eIXq3FD/qEpYzDQyK+/NSLm5hV89VWyiWO5hklOZTGUvquRjpowd18NJV
 p8Oqhn4AlTgKOGrkXz9x1q7jD4kyTnUuiuZw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797408125; bh=ozBJChgAdNMWcpEYrmiY7a9JiyPAnnHj1tKU+UsP+j2=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=rwAvTH9ztSw44rSN2sLCMQHAfLX
 gW9vQB02ArEJMTESPFsqLPsS4xd9gSCaqxIMDo8GWxWOOp4OFHldU7XLIPj87Gf9D7Vfo0NC8xwPo
 kncnJwa3l88UWRsGf4PJkYx0MQ/NrdEa2bge7z2O0ULwiABcFVRRShfjN8Uxmj0xHbBGPqpwOLkCY
 A6R6GbGYcX4fWiF7J8QrrTFWl8hPhBja+WAACA8D5bmoF2YAWrH0i/uuYItU4iHND3NvyXkibr8z8
 bhsWEEqjc8oJnJDojSzM2dJ+njtPOCv6whz0bz2rfMr84kUbf58iqDPgHpnvaEOiImLUg5D4aQloq
 5ALEWSg==
X-YMail-OSG: AO4CK7sVM1mdt1.PmLS5uA37vcLWIRYD5kh3zYirZlavEAnL8jH6kN5Fc7OkwFY
 0ZG1xrMJ04jwWyCWXmk1JUTSC9Dr8l4ypLCxt84NM37m9Hqq_hAPHeCj2StblIJHXtTKHDf7aL3W
 dbv3gaous8Ckcjk7kp5qqKgKIGkYNCPVFlAtJMujzCdzp4RRKLyIkneuJJR.nnEwzA9aNsj2aF0c
 UFn8PuHcs_YSHaWd0_RFkKUNLnbpbi7lA.9y1bBs7g_n2RL5UqIv2Fte.arXcR_sdCcn.MZkMP7o
 n84QJQSV42II2x62Y.TI7tQvyNPebYhpjLV.RFhLPRScnx9Nu8et4vYRPVxKbNpD6Ph09teDMjcA
 Ylmm50zSgafarTUjfovElrvtvXhevx3wFuIqJ5fepnEE3MOwaFwig97VuMDbbIz402.bCkpXwpuw
 .ZFtwQ2mIfyFdUA_TyTxEjNn7N4k4wdP2ghDfwuZy9ePnM4bUYPIJKNypBq80XMinVtxLsdPQo3H
 F8Fb2haOGw54nazF8.1QjYkOYAYT66XBDM.pAurYANIrEMdfo9ClOLuyOtX_OAR0kvFqT_jPQnx6
 5T7kmGrrZUjWvLnKq6OZrcSw_brnSfVrpcojuO_R4Fiotj0d.nDI_9S0AdFUuo9oUbA8P7wO.IET
 7KPW7e4qTum0Z8nIx_VxRJRLU41slvmur1Qti2Iz70QyBtoxU5Ap4dKVISwto6tgBsMCyE7hYy3C
 sujVFYhTS6yrRkdPE3XYhKGvRdwXpnUn6g5IulYHuPKQLJH9J0Ug4RNVWj4zMEeiFGRGvr_WxjsN
 nCG2Qm9daUtrIYdE1a.MI7ahOVX6zovVq0BixvuYmYHa53V9lHySGsk.d0JYIC6YX9ndRr046oWL
 qM3rL7ekVlRtogN2Rxh6imlVFf47jgOvDHG0ImgLJ.P2hpGvWkEHFzfl6OHDx63j3V58adfAyP_U
 bepSfBWob6zBzEkkV0IOb5DM2BN_AoheW16TmNlgRgDwJkhMVKgqG5MMvRmK8nkldPqvQ80Xo.SU
 vIwwL8vxdf2rZrtdvUNcJxA49IKOvJQchCoCtAv0._GEYXd1aRSCpoPoT3WNWVvCwjxZl6fQWp0I
 gL9Zh5I3Wy9v9I7BPopZQMcCK3sO8mkAcLeELCXiZk.pqyZ8Tua2GgsNQjGmhyCM6SMV1gQMMhL.
 NCYB67yivGDueb3sBtESWvQv9JaGrtLmrBlnHBay1CUVvcjvOsDBGC32SetWu13FO_CRcJ__KaHF
 05.TQXnXKvIut5ZsIZUFlP5imWVj8yXaPRTHftlEi8PHK_IYubw4G.KyAYK0UIZVeAM_Ihu6lfvc
 QiYM28CAFQWP38lYKJ3pvO8I2CJ2FYu6BuKpbs822tJxJ9YHdl7GQGnFHBhD3mxhV_m.vebGi2Th
 xQRzkOLnH4mNqif2et_z24HIGr8CCNcmShzv2Q2rx6e6yIBo3qmQv0s3Pp3SMa7wTKB6S7jc6daO
 Yp2H2GvWFxQy_3ii5_a_XMWTbSIqp5iY7zt8wOoQw1M4kdQ_liCxUhW.vr4OnGURq0qqpZXrhFoh
 T6x1A3PTowCURwJ7RDqK39DmhwaPZ8eDKxnGLUY2SJXDO76UDVmjp8pisoan7Ghw395E8FuBGHlX
 76sSN4eCgt16Lr6dmvzNCoKWGsn4eimY1Smc7jxzN2iEEx7iYYGdsRRV82.Q79FteGkHtl0N7.BP
 C9Omd0njVd7xp15zrOhmVE7pvt06lsbjOx8HFcfF5k6BMwAh3A3pgiJ2UYOjeG1iNL.KF7OTbIjW
 oT0e2dQwiEiXWItN0hcztwA8tV3ZUlEJjv2n7bcFrgXtzw78iKiN5bytypJNKdmhR1u3zxea1d8h
 x1YB83HR8sOiP30calkYpFgZ33hKNujTcTEL3KpS_tLkT0OSxpiLE2Q_98M9lj0HdG0gcRdYTrqB
 YJMVpyGUPM4QAoz7bipIWitQHKOsQyHrorCAqiDBsACKcOpjo0kYsTFUvnudTLrosFp3mL89RrQ8
 o.qBr4N6Jt_sYxb2a8BggczyG0vhJOD6PvmxY.NXeoUqixZXydptruyPlCMEGbMYTK.4UovBH2V6
 byW2Pjs000DaxJQk6zrsWpuIaWccn1yizBd0hRzXSkBCFLC4GSUK03Le27KtVyVj1bunq2YWqE1E
 IDwvbT6QSAsBL3WfsoCFWABkw9YvdFM3yk.ZshN6U9tf3prUfqVRphYMNIMNUM9ef_CAK1deUuzA
 _gcEKnLq_33HaN6t0yK2xcKTW4HUv0qTMgeQ6Wrsr1n4bHtuOtXsfJzfyMO8y0a4qBDM-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 0680e041-2d47-4390-859c-ac9be79601b9
Message-ID: <e5aa0e14-bc83-4fb8-81fa-2938dcf74ea5@aol.com>
Date: Wed, 16 Dec 2026 09:02:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v7 1/2] xen/memory: add
 XENMEM_remove_from_physmap_batch
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: haseeb.ashraf@siemens.com, sstabellini@kernel.org, julien@xen.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, jbeulich@suse.com,
 roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com,
 xen-devel@lists.xenproject.org
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <97423e5278c6418e7759ddf7f111808c12db5f8c.1797310505.git.haseeb.ashraf@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1797408126-F6AB72A1-9F5EFFA0/0/0
X-purgate-type: clean
X-purgate-size: 7638
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 15.12.2026 13:11, Haseeb Ashraf wrote:
> --- a/xen/common/compat/memory.c
> +++ b/xen/common/compat/memory.c
> @@ -344,6 +344,10 @@ int compat_memory_op(unsigned int cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>              break;
>          }
>  
> +        case XENMEM_remove_from_physmap_batch:
> +            /* Not available to 32-bit guests. */
> +            return -EOPNOTSUPP;
> +
>          case XENMEM_access_op:
>              if ( copy_from_guest(&cmp.mao, arg, 1) )
>                  return -EFAULT;

Is this change really needed? We'll get back the same error when we invoke
do_memory_op(), won't we? IOW I think merely adding another case label next
to the ones handling XENMEM_current_reservation etc would do here (for now).

> --- a/xen/common/memory.c
> +++ b/xen/common/memory.c
> @@ -1160,6 +1160,92 @@ static int xenmem_add_to_physmap_batch(struct domain *d,
>      return 0;
>  }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +/*
> + * Number of entries processed under one p2m write lock.
> + * Entries are staged in per hypercall buffers because the guest handles
> + * cannot be accessed with the p2m lock held: the target may be the caller.
> + * The buffers stay within PAGE_SIZE so that they come from the xmalloc pool:
> + * a vmalloc area is unmapped, and flushed from the TLBs, when it is freed.
> + */
> +#define XENMEM_RFPB_CHUNK 256U
> +
> +static int xenmem_remove_from_physmap_batch(
> +    struct domain *d, const struct xen_remove_from_physmap_batch *xrfpb,
> +    unsigned int extent)
> +{
> +    struct page_info **pages = NULL;
> +    xen_pfn_t *gpfns = NULL;
> +    int *errs = NULL;
> +    unsigned int chunk;
> +    int rc = 0;
> +
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*pages) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*gpfns) > PAGE_SIZE);
> +    BUILD_BUG_ON(XENMEM_RFPB_CHUNK * sizeof(*errs) > PAGE_SIZE);
> +
> +    if ( unlikely(xrfpb->size < extent) )
> +        return -EILSEQ;
> +
> +    if ( unlikely(xrfpb->size == extent) )
> +        return extent ? -EILSEQ : 0;
> +
> +    if ( !guest_handle_subrange_okay(xrfpb->gpfns, extent, xrfpb->size - 1) ||
> +         !guest_handle_subrange_okay(xrfpb->errs, extent, xrfpb->size - 1) )
> +        return -EFAULT;
> +
> +    chunk = min_t(unsigned int, xrfpb->size - extent, XENMEM_RFPB_CHUNK);
> +
> +    pages = xvmalloc_array(struct page_info *, chunk);
> +    gpfns = xvmalloc_array(xen_pfn_t, chunk);
> +    errs = xvmalloc_array(int, chunk);
> +    if ( !pages || !gpfns || !errs )
> +    {
> +        rc = -ENOMEM;
> +        goto out;
> +    }

I'm surprised Stefano didn't comment on this: It is my understanding that for
certification purposes a goal is to avoid such runtime allocations. Here we
gain a whopping three.

> +    while ( xrfpb->size > extent )
> +    {
> +        unsigned int n = min_t(unsigned int, xrfpb->size - extent, chunk);
> +
> +        if ( __copy_from_guest_offset(gpfns, xrfpb->gpfns, extent, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        /*
> +         * The pages are looked up, their mappings removed and the TLBs
> +         * invalidated with the p2m locked, see the helper.
> +         */
> +        guest_physmap_remove_page_batch(d, gpfns, pages, errs, n);
> +
> +        if ( __copy_to_guest_offset(xrfpb->errs, extent, errs, n) )
> +        {
> +            rc = -EFAULT;
> +            goto out;
> +        }
> +
> +        extent += n;
> +
> +        /* Ask for a continuation if there is more work to do. */
> +        if ( xrfpb->size > extent && hypercall_preempt_check() )
> +        {
> +            rc = extent;
> +            goto out;
> +        }
> +    }

So pages[] is allocated here just for guest_physmap_remove_page_batch();
I can't spot any actual use right here. That certainly feels a little odd.
It further looks as if guest_physmap_remove_page_batch() could do without,
by re-using the gpfns[] slots accordingly. One less runtime allocation
then.

> @@ -1800,6 +1886,50 @@ long do_memory_op(unsigned long cmd, XEN_GUEST_HANDLE_PARAM(void) arg)
>          break;
>      }
>  
> +#ifdef CONFIG_HAS_PHYSMAP_REMOVE_BATCH
> +    case XENMEM_remove_from_physmap_batch:
> +    {
> +        struct xen_remove_from_physmap_batch xrfpb;
> +
> +        BUILD_BUG_ON((typeof(xrfpb.size))-1 >
> +                     (UINT_MAX >> MEMOP_EXTENT_SHIFT));
> +
> +        /* Check for malicious or buggy input. */
> +        if ( start_extent != (typeof(xrfpb.size))start_extent )
> +            return -EDOM;
> +
> +        if ( copy_from_guest(&xrfpb, arg, 1) )
> +            return -EFAULT;
> +
> +        if ( xrfpb.pad )
> +            return -EINVAL;
> +
> +        d = rcu_lock_domain_by_any_id(xrfpb.domid);
> +        if ( !d )
> +            return -ESRCH;
> +
> +        rc = paging_mode_translate(d)
> +             ? xsm_remove_from_physmap(XSM_TARGET, curr_d, d)
> +             : -EACCES;
> +        if ( !rc )
> +            rc = xenmem_remove_from_physmap_batch(d, &xrfpb, start_extent);
> +        else
> +            ASSERT(rc < 0);
> +
> +        rcu_unlock_domain(d);
> +
> +        if ( rc > 0 )
> +            rc = hypercall_create_continuation(
> +                    __HYPERVISOR_memory_op, "lh",
> +                    op | (rc << MEMOP_EXTENT_SHIFT), arg);
> +
> +        return rc;
> +    }
> +#else
> +    case XENMEM_remove_from_physmap_batch:

Why would the case label need repeating? Just put it outside of the
#ifdef. Furthermore, can this perhaps better use IS_ENABLED(), to have
the code at least parsed on all architectures?

> --- a/xen/include/public/memory.h
> +++ b/xen/include/public/memory.h
> @@ -302,6 +302,50 @@ struct xen_remove_from_physmap {
>  typedef struct xen_remove_from_physmap xen_remove_from_physmap_t;
>  DEFINE_XEN_GUEST_HANDLE(xen_remove_from_physmap_t);
>  
> +/*
> + * A batched version of XENMEM_remove_from_physmap: remove several pages from
> + * the guest physical address space of a domain with a single hypercall.
> + * Each entry gets the result XENMEM_remove_from_physmap would have returned.
> + *
> + * The entries are processed in order, a chunk at a time. A chunk is processed
> + * with the p2m of the domain locked, so each entry removes the mapping that
> + * is present at its GPFN when the entry is processed. The interface carries
> + * GPFNs only, it does not check that a mapping is the one the caller saw
> + * earlier, and the chunks are not processed atomically with respect to other
> + * changes of the p2m.
> + *
> + * The return value is 0 if the list was processed, and then errs[] holds the
> + * per entry results, or a negative error. -EOPNOTSUPP is returned where the
> + * operation is not implemented, and callers can fall back to
> + * XENMEM_remove_from_physmap. A hypervisor that predates the operation
> + * returns -ENOSYS, so callers should handle both.
> + * Processing is not transactional: a negative return may follow completed
> + * removals, including a chunk whose result copy failed.
> + *
> + * arg == addr of xen_remove_from_physmap_batch_t.
> + */
> +#define XENMEM_remove_from_physmap_batch 29
> +struct xen_remove_from_physmap_batch {
> +    /* IN */
> +    /* Which domain to change the mapping for. */
> +    domid_t domid;
> +
> +    /* Number of pages to unmap. */
> +    uint16_t size;

"size" as a name here doesn't really fit what the comment says the argument
represents.

Jan

