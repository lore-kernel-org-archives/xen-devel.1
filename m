Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9692B606A32D
	for <xen-devel@archiver.kernel.org>; Wed,  9 Dec 2026 15:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=gsoFFQS7
Received: from list by lists.xenproject.org with outflank-mailman.1519586.1707909 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJA5-0003GW-Ab; Wed, 09 Dec 2026 15:00:53 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1519586.1707909; Wed, 09 Dec 2026 15:00:53 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xbJA5-0003GP-7i; Wed, 09 Dec 2026 15:00:53 +0000
Received: by outflank-mailman (input) for mailman id 1519586;
 Wed, 09 Dec 2026 15:00:52 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@swg.vates.tech>)
 id 1xbJA3-0003GJ-9Z
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 15:00:52 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xbJA2-00HTcm-Ds
 for xen-devel@lists.xenproject.org; Wed, 09 Dec 2026 16:00:50 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@swg.vates.tech>)
 id 6b196d1f-bab6-0a2a0a5309dd-0a2a4503aee2-22
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:00:50 +0100
Received: from [185.255.28.34] (helo=prod-mta-13-01.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@swg.vates.tech>)
 id 6b196d21-fae8-0a2a45030019-b9ff1c22b507-3
 for <xen-devel@lists.xenproject.org>; Wed, 09 Dec 2026 16:00:50 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a25b5242c600079ba.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Wed, 09 Dec 2026 15:00:47 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 5D8A7834AF;
 Wed,  9 Dec 2026 16:00:46 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=c02Jm0vE+EKnQgGi+8Nc8TJgL8UYOQHwbLl14fvsJK0=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=gsoFFQS7Aud/AJQ3y9xiGCyyZF6GMd5GdCsSn1cdywKvJpR3HQqK2JD9XKPNwj1PHzqCo3/eI
 hktavjnGDT4DxG+6TkT+Z+LYvKZGaGWSoeViQAuE0nb4EBYn93RUPR9SrlipzCAoy+ht7Njljmy
 mMARZJ8fvwkuvHtPzSDhnpD98PekvpCMZjnp8MKVUntjwtd+lcNBymYttte0O7VdoZ34d/cWdyM
 wEAt0Vb4iB32FaM48PIQ2Xwfi5+kBU3TWSjwN3shia2FQ7GfUTVVSjvdKB2U/Ji/OjlGBE67YEP
 2trKTyxw2CcjiGuBy9tHN0xstFScCKqUF5Nm3k6Fq01g==
X-Zone-Loop: 08a03599b137c3453ceb369b03f467d0df78434c3005
x-campaign-type: default
x-transaction-id: aaabe0d1-2317-4991-b3ab-b020b0c7364b
x-swg-uid: 01-f8e1c124-98b7-40b1-903e-3c5f08eef36a
X-Mailer: Sweego
Message-ID:
 <1796828447.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba@vates.tech>
x-swg-bid: 1796828447.8631fc262581453bbf619ec5b2062170.1a25b5242c600079ba
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 15/42] xen/riscv: add guest page fault handling stub
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: xen-devel@lists.xenproject.org, 
 Romain Caritey <Romain.Caritey@microchip.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Andrew Cooper <andrew.cooper3@citrix.com>, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Jan Beulich <jbeulich@suse.com>, 
 Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>, 
 Stefano Stabellini <sstabellini@kernel.org>
In-Reply-To: <7bbd0bce42dcbff08ec4bb12c3831ae498196bfd.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <7bbd0bce42dcbff08ec4bb12c3831ae498196bfd.1794562488.git.oleksii.kurochko@gmail.com>
Date: Wed, 09 Dec 2026 16:00:38 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796828441; l=2290;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=2tCdfjJyPm6V+g89KZC80TotRKWxjEXtVerMPtPw0Ds=;
 b=n5PHmzm7z5N+YVjHTmF22cga1CdqJ847uy4KqnAnwzmwZM5u+KY+DV42Kl7foKWOhaHnao4Yk
 as2UeaZRKL1BhLcGucaLTni490VNBEKagl0PVQC71q3F3Jh62a4wqUR
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796828446585
X-purgate-ID: tlsNG-33051d/1796828450-6D6D64E9-D1472F48/0/0
X-purgate-type: clean
X-purgate-size: 2290
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> [ ... 148 lines skipped ... ]
> +/*
> + * Is @htinst one of the special pseudoinstruction values, reported for a guest
> + * page fault taken on an implicit memory access done for VS-stage address
> + * translation?
> + *
> + * It is enough to check only bits[1:0] as according to the spec:
> + *
> + * The value is one of the special pseudoinstructions defined later, all of
> + * which have bits 1:0 equal to 00.
> + */
Nit: the second paragraph is copied from the spec, so "defined later"
refers to a later section of the spec, not to anything in this file,
and reads as dangling here. It also doesn't say why checking bits 1:0
is enough. What about:

/*
 * Check whether @htinst holds a pseudoinstruction, which is reported when the
 * guest page fault was taken on an implicit access for VS-stage address
 * translation.
 *
 * Checking bits 1:0 is enough: per the spec, a transformed instruction or a
 * custom value has bit 0 set, while every pseudoinstruction has bits 1:0 equal
 * to 00. Zero means no information and is not a pseudoinstruction.
 */

> [ ... 121 lines skipped ... ]
> + out:
> +    if ( rc )
> +        domain_crash(current->domain,
> +                     "unable to handle guest page fault (cause=%#lx) at gpa %#"PRIpaddr"\n",
> +                     cause, gf.gpa);

I assume emulate_load()/emulate_store() will call do_mmio(), which
dispatches to the appropriate MMIO handler. In that case, what about a
guest doing a single-byte access to the vAPLIC, or touching a hole in
it? do_mmio() returns -EIO and, with the current code, we crash the
domain. Don't we want to inject an access fault for -EIO too, as Arm
does for IO_ABORT? Something like:

    if ( rc == -EIO )
    {
        inject_access_fault(&gf);
        return;
    }

> [ ... 31 lines skipped ... ]
> diff --git a/xen/arch/riscv/traps.c b/xen/arch/riscv/traps.c
> index efeba0a9ce..db8873d1e4 100644
> --- a/xen/arch/riscv/traps.c
> +++ b/xen/arch/riscv/traps.c
> @@ -14,6 +14,7 @@
>  
>  #include <asm/extable.h>
>  #include <asm/cpufeature.h>
> +#include <asm/emulate.h>

Nit: <asm/extable.h>, already upstream, isn't in alphabetical order
either; maybe you could fix it here too.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

