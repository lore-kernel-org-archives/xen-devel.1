Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C5A9606A697
	for <xen-devel@archiver.kernel.org>; Mon, 14 Dec 2026 11:20:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=Hh+7NUpm
Received: from list by lists.xenproject.org with outflank-mailman.1529879.1712669 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd46O-00078k-F4; Mon, 14 Dec 2026 11:20:20 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1529879.1712669; Mon, 14 Dec 2026 11:20:20 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xd46O-00078d-CH; Mon, 14 Dec 2026 11:20:20 +0000
Received: by outflank-mailman (input) for mailman id 1529879;
 Mon, 14 Dec 2026 11:20:19 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274482a42000a182@swg.vates.tech>)
 id 1xd46N-00078I-Bn
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 11:20:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xd46M-002MMz-OP
 for xen-devel@lists.xenproject.org; Mon, 14 Dec 2026 12:20:18 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1) (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274482a42000a182@swg.vates.tech>)
 id 6b1fd0f1-8faa-0a2a0a5109dd-0a2a4509d4d8-4
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:20:18 +0100
Received: from [185.255.28.35] (helo=prod-mta-13-02.swg-srv.net)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from
 <prod-mta-13.8631fc262581453bbf619ec5b2062170.1a274482a42000a182@swg.vates.tech>)
 id 6b1fd0f2-be1a-0a2a45090019-b9ff1c23910b-3
 for <xen-devel@lists.xenproject.org>; Mon, 14 Dec 2026 12:20:18 +0100
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-02.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id
 1a274482a42000a182.008 for <xen-devel@lists.xenproject.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Mon, 14 Dec 2026 11:20:16 +0000
Received: from [192.168.1.37] (lfbn-lyo-1-344-32.w2-7.abo.wanadoo.fr
 [2.7.177.32]) (Authenticated sender: baptiste.le-duc)
 by mail2.vates.fr (Postfix) with ESMTPSA id 59189818B7;
 Mon, 14 Dec 2026 12:20:15 +0100 (CET)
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
 q=dns/txt; s=selector1; bh=FxqDjxCpLkqSXxrKHpmuosgpbmvQIOU/RS1YpfHuORw=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:in-reply-to:references:feedback-id;
 b=Hh+7NUpmBFPaHsFGw3bI3GEgOsIHOpMmBdw2KZ2Hox9AuuKz+sBogwQvdsDnN77gB6SvuGXLw
 +HewXiPhwE4Olfaks/SHSbmRcfUS44dCHD1qnafm6dPcco3AiE1QfGuUNqOe1Mba3+JEA9/cTAC
 uoTvbGIcntwQ6gfsgl0ui+q22YJ77XStXrSGDSDFz3xDyZ30Wq9lwMzvbWXjTpX/Pqltr85jqAb
 2kDjiUzLvxdwjuJ3AtVJOEInQmgjErxGV6z5IzDKj674lsFUS7DtyYiZ99J2jZd1wUFxFBsB0bq
 aDmultZ1aOCMb/imOyVvAfT6WqXWA1BYWOJJIjC9pm2g==
X-Zone-Loop: b4a1e92cdc05f24321c685dd82d43448827c49eba694
x-campaign-type: default
x-transaction-id: 67df155e-b206-4eba-9e83-563f29509d74
x-swg-uid: 01-f31f4015-7201-4b5c-a888-5e988656b627
X-Mailer: Sweego
Message-ID:
 <1797247216.8631fc262581453bbf619ec5b2062170.1a274482a42000a182@vates.tech>
x-swg-bid: 1797247216.8631fc262581453bbf619ec5b2062170.1a274482a42000a182
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 1/2] xen/riscv: implement udelay()
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
To: Jan Beulich <jbeulich@suse.com>
Cc: Anandu Padinhare <Anandu.Padinhare@electrifex.com>, 
 Alistair Francis <alistair.francis@wdc.com>, 
 Baptiste Le Duc <baptiste.le-duc@vates.tech>, 
 Connor Davis <connojdavis@gmail.com>, 
 Oleksii Kurochko <oleksii.kurochko@gmail.com>, andrew.cooper3@citrix.com, 
 Anthony PERARD <anthony.perard@vates.tech>, 
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>, 
 =?utf-8?q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
In-Reply-To: <8c6fa918-e27f-4c1f-9814-3d8824c4b67a@suse.com>
References: <MA0PR01MB92178019BB1BF6D05BB8C812FD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <MA0PR01MB9217A323B64DED3F56CCE22CFD502@MA0PR01MB9217.INDPRD01.PROD.OUTLOOK.COM>
 <8c6fa918-e27f-4c1f-9814-3d8824c4b67a@suse.com>
Date: Mon, 14 Dec 2026 12:20:09 +0100
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247210; l=1748;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=zGkyzWXL+e3iUkammEOcatFTQ4+MjTjsR0rpc6xAOEk=;
 b=mgFZ3VL3xUV9Oe/d3diF/ZIEkQaLUzX0dtzRwr3vMJAmVIsT9bbQupKkJIIjKQRwMRCAVTVrO
 Ok47A1txpVWCJUYTGZbVs6n10e1sEwMzEOh3KvD9UiNOVPCkN8oDcLV
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797247215567
X-purgate-ID: tlsNG-bad1c0/1797247218-FD26A034-F0D71693/0/0
X-purgate-type: clean
X-purgate-size: 1748
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-14 11:05 +0100, Jan Beulich wrote:
> On 14.12.2026 07:14, Anandu Padinhare wrote:
> > udelay() is still a stub that hits BUG_ON(), so mdelay() can't be used
> > on RISC-V, for example to honour the delay in machine_restart().
> > 
> > Implement udelay() by busy-waiting on the time CSR, as Linux's RISC-V
> > __delay() does. Convert the delay to timer ticks once, dividing cpu_khz
> > by 1000 first, as x86 does, to avoid overflow in the multiplication.
> 
> This only reduces the risk. Big enough usecs will still cause overflow.
> Furthermore, ...
> 
> > @@ -29,6 +31,21 @@ s_time_t get_s_time(void)
> >      return ticks_to_ns(ticks);
> >  }
> >  
> > +void udelay(unsigned long usecs)
> > +{
> > +    cycles_t ticks, start;
> > +
> > +    if ( !cpu_khz )
> > +        return;
> > +
> > +    ticks = usecs * DIV_ROUND_UP(cpu_khz, 1000);
> 
> ... the multiplication is going to be a 32-bit one on RV32. Either operand
> wants casting to cycles_t to force 64-bit multiplication there.

Sorry, I missed the RV32 case. Agreed, a cast to cycles_t is needed
there.

>
> > +    start = get_cycles();
> > +
> > +    do {
> > +        cpu_relax();
> > +    } while ( get_cycles() - start < ticks );
> > +}
> 
> Overall I'm also not quite convinced of the early return path: The same
> (unhelpful) effect will result without that if(), and then the function
> would be in line with Arm's and x86'es.

My only point was to avoid spending a few cycles in cpu_relax() for
nothing, but that is negligible, and only possible before the timer is
initialised. Being in line with Arm and x86 is the better argument, so
I agree the early return can go.

-- 
Baptiste Le Duc <baptiste.le-duc@vates.tech>

