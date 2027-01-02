Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9DBE606A31F
	for <xen-devel@archiver.kernel.org>; Sat,  2 Jan 2027 12:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=TtFCz9ue
Received: from list by lists.xenproject.org with outflank-mailman.1555094.1725235 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjyNw-0007PH-Bq; Sat, 02 Jan 2027 12:39:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1555094.1725235; Sat, 02 Jan 2027 12:39:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjyNw-0007PA-9F; Sat, 02 Jan 2027 12:39:00 +0000
Received: by outflank-mailman (input) for mailman id 1555094;
 Sat, 02 Jan 2027 12:38:58 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <Markus.Elfring@web.de>) id 1xjyNu-0007Ox-Hd
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 12:38:58 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjyNt-006SVk-NN
 for xen-devel@lists.xenproject.org; Sat, 02 Jan 2027 13:38:57 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <Markus.Elfring@web.de>)
 id 6b38ef6f-e002-0a2a0a5209dd-0a2a4505a1c6-28
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 13:38:57 +0100
Received: from [212.227.17.11] (helo=mout.web.de)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <Markus.Elfring@web.de>)
 id 6b38efe1-6ecc-0a2a45050019-d4e3110ba8c3-3
 for <xen-devel@lists.xenproject.org>; Sat, 02 Jan 2027 13:38:57 +0100
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MW9vU-1xmcru3keg-00YteN; Sat, 02
 Jan 2027 13:38:37 +0100
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=s29768273 header.d=web.de header.i="markus.elfring@web.de" header.h="X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding"
DKIM2-Signature:  i=1; m=1; t=1798893537;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PHhlbi1kZXZlbEBsaXN0cy54ZW5wcm9qZWN0Lm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:tDqzELQLcNqjkv0+DT9DoSXNd0oi
   7ruiM6Rzo7OE8rqFcPESiZMAMvWb/LjkmfXUEtYGgaeLYCakZ+/hqCYBK5nGFIm/1TWQLL0j9Y/
   4ajbQQcjxTcDfJu8FIMl9AJ8VvNjHhSC35RMhECvA6CHxi89DE4JOAl4CCTJDvVCkBpfWkLQpX3
   LIsvzyO9wbgNbWyGfP1k5OqnXCuhnnM0Dk8gR+hYwIgCg+/UIQbd/v93Fagludf4L6J6vvTlzx1
   8mjCLbHEcBS3ZsYzy3d2QnwiEgSPtW+tsb69IA937PTDKDZX7W6UqVOAwsODrWDOrBS3OjbESt5
   kUYe4EePsDqcZA==;
Message-Instance:  m=1;
 h=sha256:
   2zkBKNyhikymu+MzotbvZoK40atqQEbQGenQhWX8n8o=:
   i0PsJRvtnHsO8ZEwBZ5NzgIWbQtW5KjMtJbuEtmu8BQ=,
  sha512:
   Al7D0Ha27/ev46o0wzoKu6yufsIPcSlYBlqi36u5V6l9Zmv82Eat7IYXeX66QuSkjGZ3f1XiX7TzXBn5/J61Ag==:
   EBSFjVCFmOfgAN/KzVwRFLZ4WuT+OE5Rhkh/JB8jb7q7UIzNS8E5nXTSYLonCMCghHWr5u+lcBq0xqrhN5aL3Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798893517; x=1799498317; i=markus.elfring@web.de;
	bh=Vp44QPkWGheuhuuhgoYBfJUg676ksx9w+c57ehaYpko=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=TtFCz9ue/G32wJm5j8IHUzsS/ahIEsGBWWXWBl8ceNxNs9QkLJytMMB211mNJ99c
	 czOb6MudeYxpv11XdY0DoG/kZqanvq7CamXPWWTW/JTM06HQgoto5qGnu4Gqn994b
	 4IXbtJ3OXGiq019IdiQB07t/RarXcH/M3e6y6qcAxv4IatlrDf46c5vnIrEoNjSAq
	 2Dik88M3MuqNJZOSMTbPMnJmqL5k8kywpZAd9a6K3SRySRTX8v/BV9qdkklyXJTyG
	 ViHUVFNSj9M3r12YjREeim/MB2Wl2ZJZBvs+M5MH0sqgXw1j1E95f3zTb+Tm/15yS
	 bC/PNaThMUlVEwbL5Q==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Message-ID: <7cb2f8e6-7163-4fe4-8663-72e3625b20ae@web.de>
Date: Sat, 2 Jan 2027 13:38:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Deepak Das <deepakdas.linux@gmail.com>, xen-devel@lists.xenproject.org
Cc: LKML <linux-kernel@vger.kernel.org>,
 Bertrand Marquis <bertrand.marquis@arm.com>,
 Daisuke Nishimura <nishimura@valinux.co.jp>,
 =?UTF-8?Q?Gabriel_Quint=C3=A1ns_Souto?= <gabi.qs.mail@gmail.com>,
 Julien Grall <julien@xen.org>,
 Leonid Komarianskyi <leonid_komarianskyi@epam.com>,
 Michal Orzel <michal.orzel@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
References: <20270102115433.1018827-3-deepakdas.linux@gmail.com>
Subject: Re: [PATCH v3 2/6] xen/arm: vgic: Add hardware-mapped virtual PPIs
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20270102115433.1018827-3-deepakdas.linux@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ADCaARZ9tYOa7QnfqEtt/UlfnOXdPBquEg5IMyo7q/rZTIbeFHT
 /wRONzXGtMrgnEZ9rDaAsZj6N29x7Sf3bkTesAx2BYc4XAd6KaLAB0hwIPJgV6+K54mqlp4
 DzavTstP3J9UZIo5euyg89IhNo4hOpyRPxRrkEz4BtxJgSrUi6pFIhPk14ppvKfs0F4DTMR
 gkVEz75DAZD7WOiJEbWSg==
UI-OutboundReport: notjunk:1;M01:P0:UbqJE58TrzM=;SQ9e0hsuRV1cnFCI0Pi4RlgpcXe
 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
 t1BK8aVOck8u5B+o5ecojRO3
X-purgate-ID: tlsNG-c201ff/1798893537-085560FD-4D9ECF02/0/0
X-purgate-type: clean
X-purgate-size: 616
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

=E2=80=A6
> +++ b/xen/arch/arm/gic-vgic.c
=E2=80=A6
> +void vgic_init_hw_ppi(struct irq_desc *desc)
> +{
> +    unsigned long flags;
> +
> +    ASSERT(desc->irq >=3D NR_GIC_SGI && desc->irq < NR_LOCAL_IRQS);
> +
> +    spin_lock_irqsave(&desc->lock, flags);
> +    desc->handler =3D gic_hw_ops->gic_guest_irq_type;
> +    spin_unlock_irqrestore(&desc->lock, flags);
> +}
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(spinl=
ock_irqsave)(&desc->lock);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus

