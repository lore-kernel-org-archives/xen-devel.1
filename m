Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7267606A338
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:18:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=BUpzbP7k
Received: from list by lists.xenproject.org with outflank-mailman.1546322.1721272 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgITf-0007HR-TK; Wed, 23 Dec 2026 09:17:43 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546322.1721272; Wed, 23 Dec 2026 09:17:43 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgITf-0007HK-QB; Wed, 23 Dec 2026 09:17:43 +0000
Received: by outflank-mailman (input) for mailman id 1546322;
 Wed, 23 Dec 2026 09:17:42 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgITe-0007Gz-2x
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:17:42 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgITd-00AIEp-GD
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:17:41 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b91b4-bab6-0a2a0a5309dd-0a2a450c8bea-0
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:17:40 +0100
Received: from [74.6.134.40] (helo=sonic307-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b91b3-f479-0a2a450c0019-4a0686288939-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 10:17:40 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 09:17:39 +0000
Received: by hermes--production-ir2-7c4859dc89-4b66q (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID c6cf38ac444d0ea7b8d0e7479aa5b2c4; 
 Wed, 23 Dec 2026 09:17:38 +0000 (UTC)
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
 t=1798017459; bh=ljiug/8/xvxM+mDx8sIDOlHVA+KRq2klkSr7wjPneAI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BUpzbP7kc9qmip7bzKnFHKXSLuZWGfTZlwU1mi+8utKGrDDHniAUpSND96nbmTIdmwxaqbr8CjI
 t1yKk5fSaZFpv2n1ETfN1PsWN8op1mwmhsm6W29L4TCjxb06rI/8c0mn25Mi81HQ97i9ZfFXRPeEG
 5DswNcNX1neCTJnT8damuPVD+zsmBQMbSItHJfw6cdT+T87r9njLWPzHHVOYm2fNkA8QpWlLHRB8o
 5NfLqaUViq53QeV89szTMIGTo9Po6uiEQBCngLtdyDKxe/7vX6AGuopCHKAJqT2VPShzNMhWO8ofP
 Pz8SdcoGWeoPHWJ21LQ2RVusZNRv9uEsj9wA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798017459; bh=U3i8vht5O9s4H7e3wbzhbCvpaq7d4ap1t9ZBqE3pkdc=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Pr8mePJZn9VL2s4T1W1FKKOMzW5
 LaONLk5aJwLBb2vQa7w2bH4rqP8Gg1wzaiHufF3SFMi1uvs1dEE3wxIi16ECVqT8LhJeFYUjNnoxa
 zj82QvSpA2DDDYWcEwXTUXTHvfiUgFUfqmqW4oGFvVC1vCwZ07oOfvTB1L1EMI1TXxUDRFE8wTYWy
 3L82D2iPimAt3wotlZQIsP3sYvU93h7kLNmKZVcrRJt9WPMHE2X8jWtmyOyCYXME+qxOCgbjbuzWp
 crMH5tXazSNUt8ryu8da+3zd1ar8Eb91v+mvbjX6ZAt3gp202lSUaWHkbwiuq2eDdup/p/rsSyjff
 GFp0O0A==
X-YMail-OSG: JHhEPcIVM1m3G7ffxbkc50VbVJpYl18e350_hQZE4SLSDmW0tbu2nt2Gyf3a_aI
 nz_YATBE25s_omv0WsV6wxmAS82zOdzvZoFU0KzIlzbK6J2L0tM9AsU9Mf1NNu3v0emZsi9txKS8
 orYzBEHx.efbR6cDg45zeWaP9YdZHRvUu4CJ_5BuA1Dn.zujCxw49qx58bGb8O9ZCqrJ4mkCIl6q
 5JaMLmKrouw89dANDqBzr_tVbiLjoa.VTwa2cougGkD79h2mLSFM37BXdNpMHHTUldztmx2USoT0
 ypFfKMOCvSMznHnYzfihLk.ZmZrqmIBnbVgJ7sWe3uzPlvPgrUxbZY0.WJzvzPWdSNSCAdnq25vE
 JEGT5iUUuBWaFglW.2h6MBh9gDb5urmbM9WiXOcNmZOq2z9kUxh8zGX0B.0wcQSmr80Yb7APPfaY
 WMycC1JjYFbkCh0P66Ne9_mN89D3fnFRrElI_FLZmahaWFdQpvnKG0pjFMmEMPdQTDi5QdDxSB7E
 q_hmIDMTf296zBWoBlUx0ShWYoEQBKQD1unXnClUHpcpN18zayt8Ba1f0WzsaZQcHuKrgQ9675fG
 eyaWMoiUqRvel5WKcE20Da5WoTLOZ8jfhB7nF5kb9pCPe8UNK7SHcUFpSYplMpSRmT6y0bq4Kiqe
 7woY34C10876qEcXlwWx0I7FA1INxxwKZG0kndXTljtcj.ATTq6ezi6IqpMllQQIjVogJs12BMP4
 euqtrUO2zBkDI7rDDChNNgydXPA1OfxcGWKeHFTw3ljee5z3Pu34GzqtIpBqaXIqeu85UAvUCl3n
 tKP8.kSpztn9pN1cIdFzt62J6Tfj39VsfsuTbkGkFjzcnSaPpQ7.vZGoidZ5i7Tud7Ps3oOVKL9M
 m8TqlhlvEmIpcPY7G4ic.PqpoS6ieazNYUtt6dqtEC_tZ7_X3uJlBUMEtnfN1Cvx8OCyiQHjmw.s
 45bMKZFp2ZuLep3g061xbiksuEfXglbJ23BaM6uS4hWVKI2QAd1.6KSX6aW8tgazel_2yRuOMILb
 83Dm6NJHvGdvsYkRqNe_ap86lq.7WTXf_HA526ziqYlwZaztBjKXhZwnyBsPPNtmPmjnmy6dD7cO
 kLjM8szY502jVrl6xF_XocQYBPHHB.VkznjnwjeoGts9f8JUBQwdeO4QOfmKw7CGYoKZxSLl0J3D
 G12XYUGtvrYCsxwBR9szwHtgMulBkbxlCSDPqKE9hhUqo7qfjD2sI4SQqRuSRRScRA2zOhBKN9Ih
 nE0XFvawP90yVh7eT76dKs.MIjTemstvSORbNakpG6gEr.2kPJl81Bw2iVZ7jcuzJwPmTu1uHlVk
 kZt9mornm81NCdSsrr1D_nvO5Jbs8SO6QevLz_WtHIcBrIZanMqyfChyvmRG65FJpgLreZm.h1.W
 Xy26GM3iF1m0CDH7Sh14Div5ZOrWsOCcBTbaYeBrIWxWrEppxATWHbxzhq14u1Z3.pi8MVflLLZ3
 oZ9b9IFJzzpxSEbddxxOqPNVhcfsQDji1psJcx9xdvZan_tVQJTMoFhwBQPYT2quUQ5UDeiqxWUw
 YJ4VL3cItRxe9i3QIy5q8ozSt9BBbG9bt9v0RUtxQ6Ux_wv4rmFL5WWAmk.MLNJ9Z7_D7ooYToTQ
 K6.ohcqv6WkdDlMxrboiJqbjOtV82Ted8gETboU7hB94PwmzeddSzkIq5UGdXvPVSExDL6TGIhaI
 nw9P1L4qG72nrwCMDdo99SUJirxhLhUiCPw_gOvGbShpG634g1ml6AbyjX0F04zVKuOQv.ce.UJC
 3U_WUGYtfH6jtqtCfx6VlOeIO5rHA4OevrxT08Z1PM54rRQA.6OEcG0sdFVwvI0vcyKieOo7rBLf
 wAZX8b8Aqq.Vczf.matYmuQHPFf4z7IJYM1YmgzsJaIjGAIZeU7HA6SXlhEGxGCJaFqrWBvjOX5Q
 V4eSEPu_unX8tip5o4swAKxlWgEPXZxDlx46zHuoB1S1LWFiOjLTcB.QZQFwdQcz.B_ejxBeoglp
 5pT0Qi6nb7SCV15hhPXPWN0uCgAySUwoRmjSS.DMS.VOfTYxfCTb5KjuTO8u5cfaMe6m1DRCaSPu
 DwB7w5aDiKTxT7mHSrzipA38.DKhhbW84G2bkMYxkBYC6YV8XxplcILv2LGGnK1tlMBZTXv2ZXGx
 y9llyvDQtutp.ItEyrqLAx186Bov4oAxdB_gPeh6vkyjcijCikqstIQxAg3PopCDbjXJBEBmjH4K
 dMrjliuqNcMu5E1dzLVQfaiCGe586eK_P7ijFCaoT1O4eu..OOYJVqYwEfmT26xE-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 30a4b8f3-c6be-4b88-adc8-cf71a3969abd
Message-ID: <863053c1-3af3-43a6-b5c0-d503883d1646@aol.com>
Date: Wed, 23 Dec 2026 10:17:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 32/42] xen/riscv: remap interrupts to new IMSIC VS-file
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Romain Caritey <Romain.Caritey@microchip.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1794562488.git.oleksii.kurochko@gmail.com>
 <cd42546d29e683f0aa0cab44f0ec5622f48075c0.1794562488.git.oleksii.kurochko@gmail.com>
 <83b0f5ab-8a74-46a0-96af-bac2232a93df@aol.com>
 <a6d450f6-0195-4f12-aee7-ad332a4a0511@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <a6d450f6-0195-4f12-aee7-ad332a4a0511@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1798017460-51D34A5B-DF01B2AC/0/0
X-purgate-type: clean
X-purgate-size: 1950
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 09:54, Oleksii Kurochko wrote:
> 
> 
> On 12/22/26 4:13 PM, Jan Beulich wrote:
>> On 13.11.2026 16:48, Oleksii Kurochko wrote:
>>> @@ -1101,9 +1188,17 @@ static bool imsic_vsfile_needs_move(const struct vcpu *v)
>>>   void imsic_migrate_vcpu(struct vcpu *v)
>>>   {
>>>       ASSERT(v == current);
>>> +    ASSERT(!local_irq_is_enabled());
>>>         if ( !imsic_vsfile_needs_move(v) )
>>>           return;
>>>   -    BUG_ON("unimplemented");
>>> +    /*
>>> +     * The move maps the new file into the guest's G-stage, which takes the
>>> +     * p2m lock, and sends IPIs to the pCPU owning the old file: both need
>>> +     * IRQs enabled.
>>> +     */
>>> +    local_irq_enable();
>>> +    imsic_vsfile_move(v);
>>> +    local_irq_disable();
>>>   }
>>
>> The comment explains why IRQs need enabling, but neither it nor the description
>> (afaict) make clear why that's safe to do: The caller may expect interrupts to
>> be continuously disabled.
> 
> I will extend the comment to:
> 
>      /*
>       * The move maps the new file into the guest's G-stage, which takes the
>       * p2m lock, and sends IPIs to the pCPU owning the old file: both need
> -     * IRQs enabled.
> +     * IRQs enabled. That is safe, as they are disabled here only because
> +     * traps from the guest are taken so.

Raises the question then why IRQs need to be disabled upon entry to / exit
from this function. Where possible (and safe) we ought to aim at having
IRQs enabled, to keep IRQ latency down.

Jan

> An interrupt taken meanwhile can't
> +     * change the hstatus, sepc and sstatus which @curr enters the guest with,
> +     * as they are restored from its saved registers, nor deschedule @curr, as
> +     * softirqs aren't processed from interrupt context.
>       */
> 
> ~ Oleksii


