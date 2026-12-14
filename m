Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85EC606A31D
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 10:52:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=e3HzH6yQ
Received: from list by lists.xenproject.org with outflank-mailman.1529827.1712643 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3fY-0001ts-T2; Mon, 14 Dec 2026 10:52:36 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529827.1712643; Mon, 14 Dec 2026 10:52:36 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd3fY-0001tl-PM; Mon, 14 Dec 2026 10:52:36 +0000
Received: by outflank-mailman (input) for mailman id 1529827;
 Mon, 14 Dec 2026 10:52:35 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2742eb5e5000a182@swg.vates.tech>)
 id 1xd3fW-0001td-UE
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 10:52:35 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd3fV-00GxNX-QY
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:52:33 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2742eb5e5000a182@swg.vates.tech>)
 id 6b1fca6a-e002-0a2a0a5209dd-0a2a450ca4b8-24
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:52:33 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a2742eb5e5000a182@swg.vates.tech>)
 id 6b1fca71-f479-0a2a450c0019-b9ff1c23b689-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 11:52:33 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a2742eb5e5000a182.006 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 10:52:28 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id E46EA81EE2;
 Mon, 14 Dec 2026 11:52:26 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=AI8hTKSHb/CrfNRh2KB9y/+A9RWnHLbUqhmWwZdm5t8=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=e3HzH6yQge//E4A9sjdKnAYJxcrf+KBBLUrdubf4FSbJ1M4BaHP5n8oat4wMyu4XYns29TVtv
 6IB02zUUAPyurxYIbleT/3do5Q3WIeaVeMTQqJv/p4+SQdBhJoQ9ESaHlp6SpSnHHGx8e5SvWMh
 8o1yprT2I6SXH2kIkAKZ3/CoHe9/wbssiLzfykiMaoe2ddZ7HJ9KxrIp7U8O3mRZZbpJkfx6gs+
 hhU3cighzTCExLGRLMoGeAqZDqgF3zuNbr9QJQg3yy8hLPWuzDB3aIGqQf0D18PMPMwqyIqRxC+
 b+RF4jj0U1BL0msZjhgP4Uf2Z8tRtOjFdiINi7m21Twg==
X-Zone-Loop: 236033a1d232ebcbdf99708a82f2903ed11b4dbdc3a6
x-campaign-type: default
x-transaction-id: b1c95fbf-acef-47ec-a262-0730a0b73d9f
x-swg-uid: 01-8ef31ed8-1ea7-4dbe-8bd8-823a7884ba1f
X-Mailer: Sweego
Message-ID:
 <1797245548.8631fc262581453bbf619ec5b2062170.1a2742eb5e5000a182@vates.tech>
x-swg-bid: 1797245548.8631fc262581453bbf619ec5b2062170.1a2742eb5e5000a182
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
In-Reply-To: <44bd9736-eb45-42ae-a69d-8dbdc88cf142@gmail.com>
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <246887fb9762b1897dd81504f891fce84bef5f16.1794562488.git.oleksii.kurochko@gmail.com>
 <1796659282.8631fc262581453bbf619ec5b2062170.1a2513d02440001970@vates.tech>
 <44bd9736-eb45-42ae-a69d-8dbdc88cf142@gmail.com>
Date: Mon, 14 Dec 2026 11:52:21 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245541; l=4198;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=7MO5c5keqPBzsgtjcTPZv5BesGcm0jfj7YlELnkK4Wc=;
 b=0ulT2TDUZXv7woLQVOX8FVM58ao6hfSfwsfzCskcS+L2jzIzKnZjYSbgnW0IDS+KY6KrbhT21
 FMeRrkD7DxvB0efqE8RicrahxCa033EAiAMnOVxoOlOSgFvA1fy8KV9
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797245547140
X-purgate-ID: tlsNG-d25034/1797245553-00CCBA5B-B3E98C37/0/0
X-purgate-type: clean
X-purgate-size: 4198
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-11 17:03:27+01:00, Oleksii Kurochko wrote:
> [ ... 31 lines skipped ... ]
> Agreed, I'll reorder the commit message along these lines.
> 
> > 
> > Btw, why don't we also reset the h/w source when an IRQ is released?
> 
> Because we don't have real release cases what probably isn't the best 
> option to leave as ->shutdown() of aplic_guest_irq_type is
> a stub that hits BUG_ON("unimplemented"), so releasing such an IRQ, as
> domain destruction does, brings the host down. And a ->shutdown() doing
> nothing would leave the h/w source as the guest left it: active,
> possibly enabled, and with target[] still naming the guest interrupt
> file of one of the former owner's vCPUs. Once that file is given to a
> vCPU of another domain, an interrupt still raised by the line would be
> delivered there. Making the source inactive on release closes that, and
> it also clears ie and ip, which are read-only zero for an inactive
> source. I'll add a separate patch in v5 which makes ->shutdown() of
> aplic_guest_irq_type do that:
> 
> ok@fedora:/run/media/ok/blue_disk/work/xen$ git show e89f4a04140c
> commit e89f4a04140c5a04cd0438cc507b6c18b84c4822
> Author: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Date:   Fri Dec 11 16:49:16 2026 +0100
> 
>      xen/riscv: leave the h/w source of an IRQ released by a guest inactive
> 
>      When the last action of an IRQ routed to a guest goes away,
>      release_guest_irq() calls ->shutdown() of aplic_guest_irq_type. That is
>      a stub hitting BUG_ON("unimplemented"), so destroying a domain an IRQ
>      is routed to brings the host down.
> 
>      A ->shutdown() doing nothing wouldn't be right either: the h/w source
>      would stay as the guest has configured it, active, possibly enabled,
>      and with target[] naming the guest interrupt file of one of the guest's
>      vCPUs. Once that file is given to a vCPU of another domain, an
>      interrupt still signalled on the line would be delivered to it.
> 
>      Implement ->shutdown() by putting the h/w source into Inactive, its
>      reset state, by IRQ_TYPE_NONE, as intc_route_irq_to_guest() does when
>      the IRQ is routed. An inactive source sends no MSI, and its enable and
>      pending bits are read-only zero. desc->arch.type stays as it is.
> 
>      Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
>      ---
>      Changes in v5:
>       - New patch.
>      ---
> 
> diff --git a/xen/arch/riscv/aplic.c b/xen/arch/riscv/aplic.c
> index 3b90f0a4fba7..ca2e1c424af8 100644
> --- a/xen/arch/riscv/aplic.c
> +++ b/xen/arch/riscv/aplic.c
> @@ -464,9 +464,18 @@ static unsigned int cf_check 
> aplic_guest_irq_startup(struct irq_desc *desc)
>   }
> 
>   /*
> - * Shared by ->shutdown(), ->enable(), ->disable() and ->end(), which have
> - * no state.
> + * Put the h/w source back into its reset state, Inactive, so that 
> nothing of
> + * the guest's configuration of it is left for whoever gets the IRQ 
> next: an
> + * active source could still send MSIs to the guest interrupt file target[]
> + * names, which may by then belong to a vCPU of another domain. An inactive
> + * source has its enable and pending bits read-only zero.
>    */
> +static void cf_check aplic_guest_irq_shutdown(struct irq_desc *desc)
> +{
> +    aplic_set_irq_type(desc, IRQ_TYPE_NONE);
> +}
> +
> +/* Shared by ->enable(), ->disable() and ->end(), which have no state. */
>   static void cf_check aplic_guest_irq_stub(struct irq_desc *desc)
>   {
>       BUG_ON("unimplemented");
> @@ -481,7 +490,7 @@ static void cf_check 
> aplic_guest_set_irq_affinity(struct irq_desc *desc,
>   static const hw_irq_controller aplic_guest_irq_type = {
>       .typename     = "aplic-guest",
>       .startup      = aplic_guest_irq_startup,
> -    .shutdown     = aplic_guest_irq_stub,
> +    .shutdown     = aplic_guest_irq_shutdown,
>       .enable       = aplic_guest_irq_stub,
>       .disable      = aplic_guest_irq_stub,
>       .end          = aplic_guest_irq_stub,
> 
> Does it look okay to you?
Yeah, really better thanks.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

