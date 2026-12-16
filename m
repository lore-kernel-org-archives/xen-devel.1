Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B23606A327
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=AyueUFsk
Received: from list by lists.xenproject.org with outflank-mailman.1534094.1715633 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmDm-0001Dk-47; Wed, 16 Dec 2026 10:26:54 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534094.1715633; Wed, 16 Dec 2026 10:26:54 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdmDm-0001Dd-0j; Wed, 16 Dec 2026 10:26:54 +0000
Received: by outflank-mailman (input) for mailman id 1534094;
 Wed, 16 Dec 2026 10:26:52 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e63f14500072f0@swg.vates.tech>)
 id 1xdmDk-0001DX-Uf
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 10:26:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdmDj-00E0H1-Sf
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 11:26:51 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e63f14500072f0@swg.vates.tech>)
 id 6b226763-e002-0a2a0a5209dd-0a2a4507e3ae-42
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:26:51 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a27e63f14500072f0@swg.vates.tech>)
 id 6b22676b-b4ea-0a2a45070019-b9ff1c23a3df-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 11:26:51 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a27e63f14500072f0.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 16 Dec 2026 10:26:48 +0000
Received: from [100.68.94.6] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id B43849201DA;
 Wed, 16 Dec 2026 10:26:47 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=selector1 header.d=vates.tech header.i="@vates.tech" header.h="From:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References:Feedback-ID"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=Sz9EZ7LBuNx7/OAYYclun6EeTcmmNoKUYAX8QnAgFUQ=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=AyueUFskatdCyxzCz0Ssb8vzWlBnYA8OBq5wa78sweNKTRF3iov72Ihz3Yo/f0wNb/5qquq8l
 OzL5/wHC3MNTYCyw8Mk2kT564x3nNYQg26ChI5LP4ZFcGbXYyjbyCYBT//D+yh4vYtt84rKegpk
 dIwGLRjmekI+8FHE56iKsDitGt68lJWNQiSyP9yEt5q488M++UxoW8bq5uOS6do9dvdhEUiEhk3
 2Hb4ioz+dpgc5lw7VxM7QQvvGya9xG5ZLo8NaLZdAvqlvmMk6dCAfLms2gbMEp/+1w3Lz+/eltm
 61Ks/PfbGxbGnVctmUSn+NTNoCjZ7Q7P6oU59jMYX6Wg==
X-Zone-Loop: 5a6aef3a37217c42e2a221c2de0e24fd9ff525e161c9
x-campaign-type: default
x-transaction-id: 04d38228-f952-4a68-87ee-a2fa28fc01eb
x-swg-uid: 01-e27537f5-d648-4c42-bf2c-dee397cb65db
X-Mailer: Sweego
Message-ID:
 <1797416808.8631fc262581453bbf619ec5b2062170.1a27e63f14500072f0@vates.tech>
x-swg-bid: 1797416808.8631fc262581453bbf619ec5b2062170.1a27e63f14500072f0
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 27/42] xen/riscv: introduce
 vaplic_reconfigure_target()
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <67b1878c-c5c1-4f8a-b80d-95f71d59bdb2@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <568802d1085d3c0afe047d9a4b14a7d632557dd4.1794562488.git.oleksii.kurochko@gmail.com>
 <1797265515.8631fc262581453bbf619ec5b2062170.1a2755f63cd000a182@vates.tech>
 <67b1878c-c5c1-4f8a-b80d-95f71d59bdb2@gmail.com>
Date: Wed, 16 Dec 2026 11:26:42 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797416802; l=3060;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=08Ttp3YKFBN6I03xPtDmGEbkL+51PZC3VCv+X8G0As8=;
 b=0to9D5btygdj7FarXdch0VLgDZktFBSio5s6k/WuWNj4kUz8Ygny3hFIX9eT6E/YW7G6te7iG
 BCzcVMBYeVFDXq/vX2nVk2IcmkjiA5aOX0mSjReUsp0YPDGsa4KhnQ3
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797416807957
X-purgate-ID: tlsNG-ef75cf/1797416811-A6EDEAE4-8E8B5BBC/0/0
X-purgate-type: clean
X-purgate-size: 3060
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 12:50:29+01:00, Oleksii Kurochko wrote:
> On 12/14/26 5:25 PM, Baptiste Le Duc wrote:
> 
> >> [ ... 81 lines skipped ... ]
> > 
> > Nit: I found this hard to follow, especially with the word "publishes"
> > isn't defined anywhere. What about:
> > 
> >   * The caller has to hold vsfile_lock so that guest_file_id and
> >   * vsfile_cpu are read as a consistent pair. The lock doesn't keep the
> >   * result fresh because value built just before a migration updates the
> >   * pair still targets the old file. Therefore, The migration code must
> >   * call vaplic_reconfigure_target() after updating the pair, to rewrite
> >   * every source targeting the vCPU.
> 
> In v5 the part about the lock has moved to a paragraph of its own above 
> (as a result of addressing one of the comment to one of prev. patch), so 
> I'll take your wording for the rest:
> 
>    * v->processor can't be used instead: during a migration it names the new
> - * pCPU before the interrupt file is moved there. A value may still be 
> built
> - * from the old file just before a migration publishes the new one, so
> - * whoever publishes a new file has to call vaplic_reconfigure_target()
> - * afterwards, to rewrite every source targeting the vCPU.
> + * pCPU before the interrupt file is moved there. The lock doesn't keep the
> + * result up to date, though: a value built just before a migration updates
> + * the pair still targets the old file. The migration code therefore has to
> + * call vaplic_reconfigure_target() once it has updated the pair, to 
> rewrite
> + * every source targeting the vCPU.
>    */
Perfect.
> 
> >> [ ... 43 lines skipped ... ]
> > 
> > hart_idx comes from a guest-written target[], might be better to use array_index_nospec(), as
> > vaplic_target_write() does.
> 
> Good point. The write path already refuses an out-of-range hart index, 
> so this is defence in depth, but I'll use domain_vcpu() here, as
> vaplic_hw_target_write() does: it does both the range check and
> array_index_nospec() so it will look like:
> 
> @@ -264,13 +264,13 @@ static struct vcpu 
> *vaplic_target_decode_vcpu(const struct domain *d,
>        * hasn't programmed yet, which would otherwise decode as 
> targeting vCPU0
>        * (hart index 0) and have its h/w TARGET register needlessly 
> rewritten
>        * on every vCPU0 migration.
> -     * The hart index range check is only a guard: the write path 
> refuses to
> -     * record values with an out-of-range hart index.
> +     * The range check of domain_vcpu() is only a guard: the write path 
> refuses
> +     * to record values with an out-of-range hart index.
>        */
> -    if ( !(target & APLIC_TARGET_EIID) || hart_idx >= d->max_vcpus )
> +    if ( !(target & APLIC_TARGET_EIID) )
>           return NULL;
> 
> -    return d->vcpu[hart_idx];
> +    return domain_vcpu(d, hart_idx);
>   }
> 
> Does it still fit your expectations?
Yes perfect, thanks.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

