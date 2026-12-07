Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4017D606A32D
	for <xen-devel@archiver.kernel.org>; Mon,  7 Dec 2026 16:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=cXTuOEyT
Received: from list by lists.xenproject.org with outflank-mailman.1517650.1706455 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xab9b-0005T9-SP; Mon, 07 Dec 2026 16:01:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1517650.1706455; Mon, 07 Dec 2026 16:01:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xab9b-0005Sy-Ng; Mon, 07 Dec 2026 16:01:27 +0000
Received: by outflank-mailman (input) for mailman id 1517650;
 Mon, 07 Dec 2026 16:01:26 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@swg.vates.tech>)
 id 1xab9Z-0005So-JI
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 16:01:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xab9Y-009Ugo-Kk
 for xen-devel@lists.xenproject.org; Mon, 07 Dec 2026 17:01:24 +0100
Received: from [10.42.69.3] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@swg.vates.tech>)
 id 6b16d84d-2eae-0a2a0a5409dd-0a2a4503eae0-22
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 17:01:24 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-33051d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@swg.vates.tech>)
 id 6b16d854-fae8-0a2a45030019-b9ff1c239ca3-3
 for <xen-devel@lists.xenproject.org>; Mon, 07 Dec 2026 17:01:24 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2513d02440001970.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 07 Dec 2026 16:01:22 +0000
Received: from [100.68.94.6] (areims-651-1-80-194.w90-18.abo.wanadoo.fr
 [90.18.187.194]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id AA5A98355A;
 Mon,  7 Dec 2026 17:01:21 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=LFA9LSaC3VVA7p3gG6HmUzqK0miGLFqQHTTBQhDHuNE=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=cXTuOEyTSZ0+c5EKevm40i1krQ/HQ/eXna4QI3AeZYO853gAI6hXfNWDZ+ObukAqiME8Kx471
 7qFE18v1IVzWEH8guZRVjX0NPWir2anRVG2PGK8mjwcs1YhPPJfNt4JdzdWHVjxscnXpxuMunps
 0UFPU/9tXSynaPxVYPXLV5olYi21r0i1VYADsy/EauUO2HrDgS0cCzbc7wxYHYqMniZj8+y1hBX
 SEp/iWZgi2VPUpVYwksv+Q1nqd2qK9g+EJWIpqz3P9klCAc/2ITc29lLOY1lccmQJIo/K+bC8ZO
 YpVq4HagB8I9iIPvyojsTe3bC9N3X0DDeNs8bJm4jK7A==
X-Zone-Loop: fe696b01134badc477e878294a3cfa49f69a4b5b3685
x-campaign-type: default
x-transaction-id: 077ee41c-7c10-4c2e-8ed3-e744842ac95f
x-swg-uid: 01-48b594b6-677e-41da-9894-79762182bbd4
X-Mailer: Sweego
Message-ID:
 <1796659282.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@vates.tech>
x-swg-bid: 1796659282.8631fc262581453bbf619ec5b2062170.1a2513d02440001970
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 10/42] xen/riscv: leave the h/w source of an IRQ
 routed to a guest inactive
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
In-Reply-To: <246887fb9762b1897dd81504f891fce84bef5f16.1794562488.git.oleksii.kurochko@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <246887fb9762b1897dd81504f891fce84bef5f16.1794562488.git.oleksii.kurochko@gmail.com>
Date: Mon, 07 Dec 2026 17:01:12 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659276; l=2430;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=Da+W8R3T/QBWKrCG7sGucK4DnTklKziaI6spjuTLzWs=;
 b=0ntJIM1lQXRExDd6BEvjf+w/sZhgH+ipRvNLJNYBz3tvZk5Ulk0JkSZV5MIpSBGV0/9FJ4daE
 MfJq/lLiaBzAMBUKFT29f2lRD0WVOq09tAln7qkTMI8E3Dh7TG/szmT
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1796659281978
X-purgate-ID: tlsNG-33051d/1796659284-776F34E9-EF6DC3A5/0/0
X-purgate-type: clean
X-purgate-size: 2430
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> intc_route_irq_to_guest() has set the h/w IRQ to the trigger type given
> by the host DT. A guest configures its h/w sources itself, though:
> vAPLIC passes the guest's writes to their sourcecfg[] through to the h/w
> registers. So whatever Xen writes there at routing time gets
> overwritten, and until then a source the guest hasn't configured yet
> isn't in its reset state, Inactive.
> 
> Put the h/w source into Inactive instead, by IRQ_TYPE_NONE. That also
> covers an IRQ an earlier domain has left configured, as nothing resets
> the h/w source when the IRQ is released. desc->arch.type stays as it is,
> and the guest learns the trigger type from its DT as before.
> 
Nit: the reasoning is all there, but I think it would be easier to follow
in the order things happen to the source. Something like:

    When Xen routes an IRQ to a guest, intc_route_irq_to_guest() sets
    its h/w source to the trigger type given by the host DT. Yet, until
    the guest configures the source, it should be in its reset state,
    Inactive, so that no unexpected interrupt is raised. Actually, it
    could happen because nothing resets the h/w source when an IRQ is
    released, so it can still hold the stale state an earlier domain
    left. The guest then configures the source itself, as vAPLIC passes
    the guest's writes to sourcecfg[] through to the h/w, overwriting
    what Xen wrote at routing time.

    Put the h/w source into Inactive at routing time instead, by
    IRQ_TYPE_NONE. desc->arch.type stays as it is, and the guest learns
    the trigger type from its DT as before.


Btw, why don't we also reset the h/w source when an IRQ is released?

> [ ... 24 lines skipped ... ]
> @@ -95,7 +95,7 @@ int intc_route_irq_to_guest(const struct domain *d, unsigned int virq,
>      desc->handler = intc_hw_ops->guest_irq_type;
>      desc->status |= IRQ_GUEST;
>  
> -    intc_set_irq_type(desc, desc->arch.type);
> +    intc_set_irq_type(desc, IRQ_TYPE_NONE);

Nit: just a small remark, this goes to aplic_set_irq_type() which does a h/w
write with APLIC_SOURCECFG_SM_INACTIVE into a aplic's sourcecfg
register. Therefore, as mentionned earlier, target[] becomes UNSPECIFIED
so the we should write target[] again when guest will try to configure the APLIC.
(see my comment on patch 9 about vaplic's sourcecfg[] write).

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

