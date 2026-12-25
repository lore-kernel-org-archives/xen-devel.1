Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14909606A31A
	for <xen-devel@archiver.kernel.org>; Fri, 25 Dec 2026 00:54:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=izDa05kC
Received: from list by lists.xenproject.org with outflank-mailman.1549072.1722824 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgtZL-0001rp-JO; Fri, 25 Dec 2026 00:54:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1549072.1722824; Fri, 25 Dec 2026 00:54:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgtZL-0001ri-G5; Fri, 25 Dec 2026 00:54:03 +0000
Received: by outflank-mailman (input) for mailman id 1549072;
 Fri, 25 Dec 2026 00:54:02 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <gabi.qs.mail@gmail.com>) id 1xgtZK-0001rc-Mj
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 00:54:02 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgtZJ-006TFD-VM
 for xen-devel@lists.xenproject.org; Fri, 25 Dec 2026 01:54:01 +0100
Received: from [10.42.69.7] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2dbe62-8faa-0a2a0a5109dd-0a2a4507b80a-14
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 01:54:01 +0100
Received: from [209.85.128.48] (helo=mail-wm1-f48.google.com)
 by tlsNG-ef75cf.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <gabi.qs.mail@gmail.com>)
 id 6b2dbea9-b4ea-0a2a45070019-d1558030a85f-3
 for <xen-devel@lists.xenproject.org>; Fri, 25 Dec 2026 01:54:01 +0100
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bcb9d0f8c0so23749395e9.0
 for <xen-devel@lists.xenproject.org>; Thu, 24 Dec 2026 16:54:01 -0800 (PST)
Received: from localhost ([91.117.19.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efe6eb15bbsm31130555f8f.42.2026.12.24.16.54.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 16:54:00 -0800 (PST)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=20260707 header.d=gmail.com header.i="@gmail.com" header.h="In-Reply-To:References:To:From:Subject:Cc:Message-Id:Date:Content-Type:Content-Transfer-Encoding:Mime-Version"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798160041; x=1798764841; darn=lists.xenproject.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lVhwa7NFdelYLX0dWws2wVR5fMqfnm5IcVdhPV1nYlo=;
        b=izDa05kCyPgckm81J4QoGwVmBkp9+/yOCNz2iSyhDaYgoI7v8exDa6cVefOl3+YbJw
         DyLwg2x4H0EuWEqH3DN63qDgpEih5TueZEt+L/4OJJwh0dPKw9qf+7ez+hcM8/1AIHCa
         JZYLcKdvGJKUqlF3AZNJCnNbXs0/iU+oUTH6Ds2neAh7clfxPWCWoCMNdOa8OAjk8ctj
         XOgWzK2QabKz6OYXZy6XbzLcY8Yd5CZON8sIBIabNjYL+xaQhime88YIYdgV/CiCBfYr
         lx/W62ypx0Auw9QQMZ8XCD4KcR8ciFH6/UgVE6uzxg1PvqiQqT7A6x85gt+shGRGsARU
         xUMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798160041; x=1798764841;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lVhwa7NFdelYLX0dWws2wVR5fMqfnm5IcVdhPV1nYlo=;
        b=JTg17aV10hUcQ4UKFZiCtwtLeuNjEMiQkBbGX3js+ZUXuIslnTONXhfZoAY8SB8wDK
         Pk+ScRBjdDonCWGzgVOUOFXM18xcmwpI4205C134jYfDdHcRldqfnFba+kYu2jU2VksT
         VgF6wkvXskJT4d4G4Remxsdo39tzN4ym9AWZOhPhk4gPysKuPBf3yXtm4vI6WReJITCy
         Goc4M/YDqJG4Z9Hd7Y5hbNKUdSabkL5hGOLhD7r08GDQIqnj6F530YrMSBRFIMMsCoKt
         UREfO9F70lE3+TNE0JjARVNZb9vkKdOBqz3IgwTl4MsmnBTFNcOg/t6j0PMwdL51ImWs
         xrKQ==
X-Forwarded-Encrypted: i=1; AL+hErEvtZFjgRxxGux8cGb3v1RDh+os5ZgfBR951Ce2nV5uY9XIjFzGTlSfKe42aAv8dPFAFSh/qHH5fHY=@lists.xenproject.org
X-Gm-Message-State: AB4q+uEsEYJGp0PbKGtZ+99+SVMJxUGvwCxu0JFDZaJdgq54E82poRke
	6mQys4u4X1FVuBogV6u9U/tpK1Re7ei6+E6XuNdlTRo8d419/s0LPxDV
X-Gm-Gg: AZFdTZcnhaSCWJY0LGHCSx6H0NFt6t1VpeeXQH0xgKqTbQTHxDUkOseya1xdWvC86As
	oopbZO1WL4WudpZgYBDP51raC62rvOARnFeGWq9F9RMdZW9RZrSrHnKg18cFtFZAnjWH48zHt1b
	rmu/XH083xIFDls/xyC0OjbivGQwjRaR3VIgjKmUlA9vMGAvWAiTbwLfvzd9NhXSykDMyY+eWaT
	uW4rl7CDyfikISoZDvvbHKxjoyJlRGonAZfQSuUvK2n78awNajrsWudvYQCE1vSsa0h770ggOGm
	/nzRAQMqYBQAk7t53mRxi0/G16Hn8ayBa7T0OIKCOEqypRyyAb7PWUUWRL0MrTN5L8I3S8zLPOh
	Uv4bnhPEX+k9Sg0GEm4qUy1JxZ8wfIKnXYYpjvlvaciwJpXj/mTAJeJMjCN+K/pO2X/F+MoHKHn
	5o1Sec4Kq2UM5yvExTy4pcOKstvlZtDmvTFuzKrplHEZYek1FOYME6UO1WGY2kfNghFXPR6KQl6
	jA9FF15AaQg7S5rh9+hSEzP5/nGwfnstX0qbG302t6zFIhiEB+dvf34W1IZ4FNnrpYHw8qlTd4q
	3jlcybJiRwQHT1bYP/9yv12hzx+2HC6REQD3I+O0Rsa6TtU5NQ==
X-Received: by 2002:a05:6000:2211:b0:4ef:e7b2:e045 with SMTP id ffacd0b85a97d-4eff73681dbmr20531145f8f.0.1798160041164;
        Thu, 24 Dec 2026 16:54:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 25 Dec 2026 01:53:55 +0100
Message-Id: <DNTEJ8E5RKKO.1E0AAFDWAB8AZ@gmail.com>
Cc: "Stefano Stabellini" <sstabellini@kernel.org>, "Julien Grall"
 <julien@xen.org>, "Bertrand Marquis" <bertrand.marquis@arm.com>, "Michal
 Orzel" <michal.orzel@amd.com>, "Volodymyr Babchuk"
 <Volodymyr_Babchuk@epam.com>, "Leonid Komarianskyi"
 <leonid_komarianskyi@epam.com>, "Daisuke Nishimura"
 <nishimura@valinux.co.jp>
Subject: Re: [PATCH 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
From: =?utf-8?q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>
To: "Deepak Das" <deepakdas.linux@gmail.com>,
 <xen-devel@lists.xenproject.org>
X-Mailer: aerc 0.22.1
References: <20261224210611.146084-1-deepakdas.linux@gmail.com>
 <20261224210611.146084-3-deepakdas.linux@gmail.com>
In-Reply-To: <20261224210611.146084-3-deepakdas.linux@gmail.com>
X-purgate-ID: tlsNG-ef75cf/1798160041-A5EC6AE4-78291D22/0/0
X-purgate-type: clean
X-purgate-size: 1815
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Deepak,

On Thu Dec 24, 2026 at 10:06 PM CET, Deepak Das wrote:
[...]
> +    spin_lock_irqsave(&v->arch.vgic.lock, flags);
> +    irq_to_pending(v, ppi)->desc =3D desc;
> +    v->arch.vgic.hw_ppi_active |=3D 1U << ppi;
> +    spin_unlock_irqrestore(&v->arch.vgic.lock, flags);

From reading the code, I think the PPI can get stuck active here. desc
is NULL until the first PPI. If the guest has the vIRQ enabled and sets it
pending through ISPENDR before that, the LR has no HW bit. If the PPI then
fires while that LR is still pending, gic_update_one_lr() only clears QUEUE=
D
and the LR stays without the HW bit. The guest's EOI does not deactivate
the PPI, but vgic_sync_hw_ppis() clears hw_ppi_active, so nobody does.
Other vPMU vCPUs on that pCPU, also from other domains, then get no PMU
interrupt.

Could you store the physical PPI number once at vCPU creation, instead of t=
he
desc on each injection? Then the desc can be looked up on the current
pCPU, which also avoids the problem below. I do that for the virtual
timer in the new vGIC, which I'm working on. In vgic_vcpu_early_init():

  if ( i =3D=3D virt_ppi )
  {
      irq->hw =3D true;
      irq->hwintid =3D timer_get_irq(TIMER_VIRT_PPI);
  }

[...]
> +static void gic_set_hw_ppi_active(const struct pending_irq *p, bool acti=
ve)
> +{
> +    struct irq_desc *desc =3D irq_to_desc(p->desc->irq);
[...]

This uses the desc of the current pCPU, but p->desc is still the one of
the pCPU that took the PPI. After a migration, set_active_state() sets
_IRQ_INPROGRESS in the new desc, and gic_update_one_lr() clears it in
the old one after the EOI. If the PPI does not fire again on the new
pCPU, release_irq() in patch 3 can wait for that bit forever when the pCPU
goes offline.

Best regards,
Gabriel

