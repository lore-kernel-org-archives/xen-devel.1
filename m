Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E93C606A31D
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 12:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=otuno+M1
Received: from list by lists.xenproject.org with outflank-mailman.1534238.1715724 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnwb-00010q-KZ; Wed, 16 Dec 2026 12:17:17 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534238.1715724; Wed, 16 Dec 2026 12:17:17 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdnwb-00010j-HP; Wed, 16 Dec 2026 12:17:17 +0000
Received: by outflank-mailman (input) for mailman id 1534238;
 Wed, 16 Dec 2026 12:17:16 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xdnwa-0000zY-C0
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 12:17:16 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdnwZ-002T4N-Gt
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 13:17:15 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b228143-8faa-0a2a0a5109dd-0a2a4508a260-34
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:17:15 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b22814a-f659-0a2a45080019-4a068329ae61-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 13:17:15 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Wed, 16 Dec 2026 12:17:14 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 4041b26dcec64b6c3b0b3fe18f4ba02d; 
 Wed, 16 Dec 2026 12:17:10 +0000 (UTC)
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
 t=1797423434; bh=1LqT3hwjc5TvWhK6efw3eov8RjUwywf/6aAsuWDM0MY=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=otuno+M1fYFaKAcqAxkaIr3uFL7Z05IMmy1jV/GmYOxiwa21N83JYKeJqUT7pEMfcmfDmputzoU
 YJgOxVhMId3FW+UipCzYxlpstu8OjFqDrbUBLTmYyBR7xsb/i6XJFhq1Iz4yr7vgYdnAr5LZ8X6QT
 RIkTqIS8TGS/nC7QOVXST24wmGhxa5WnV+1J8aFg1xHd+pkANnsODIrYXEWXoNTyzhWpB+hlOkYv0
 AM9/Qp+9jvM9pz7Q7isolhvrET4ZG08Mh7L29chWHgvS4O5zoN/VNdiNtSb7B1DdsmX+WQhZLHAKU
 IDP4S6tYzCDUvMo9gT/nFJychT9bm3pVwLrA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797423434; bh=xuphgupgEGAZrXm0SvSqZIG0vc9k2kkFoeMaZjV22DZ=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DNHfTm4Tj73iSfCIN6NjDwACdL8
 1R156S8MAtV7LbIDRt0+6b/KzhK9WHnqHUgG1VitPvTKGXllON1WBZ7nqp8YrWrcmMUxgZSNMLXCg
 wRt0JCZYUwWVhBGO639QEnpEUeSk80d+MnA5hV6okwqR1NjkkwJLg/Cf00MPSDsgSyl6+gbYn7Nud
 UtcOIuT6Y7uFQiDwrKMtgif0HvYvXWCZrZ4bhi3AouByxTHz23DyaC2k1601qymCkpLlkIHU7Nuin
 YeN3MPOWOzXT4OA4SnqCvesbbfY7wlNF3778QDBy2Bna4p5oDD8gT+BsnKQwzUpOqRaY8/IvfXheZ
 LMTqp+w==
X-YMail-OSG: LRuyIXEVM1nIlEtpgovs26dB4EIRlEFiqmvfwJ7cI.uABocgExz2c7iTYojAwLk
 TZoZZKg3p6x8lSJXpTqjD.s.2lyCfixXpxqzQOenb8sjFwi02_.OZgtK6Dnsumna60Pk_x0Ejcwa
 Wr_xsbzTaRaHlt0YxyfPBrA4jWqOpexqMAdfFwNkVZAPfJMGIKlzUY2Nu9tT_N3lyoHsRPDgNlz5
 LrmIFE85rkX.UngdQ6._LTwyDH0oWkxgBvK15im39HdJPdH5BjwR9uENbAU.v5BYv1ZcT9Vu8WOp
 sSu_g.VKhIhqkaNYIgqZ4PrQa5b7MzUlkfsnoJ99sLU9h6lE.ghV6vMaQYXFGwm2slBq5ajxq53j
 jreLuWCCxq421cJork2ogWKZ10BS4jgeevI1hNYohqEQKXtNwkGRVUUALOiaaP11dPvtrr_IdouE
 urrZRGi0ECR4DFSvDZAbdrUyL7uAJxZsJ0kqq9SffFGumqxwwm_qAsw.3f3ckKkcSv.vlpUxo8kV
 NKAhuJ.7tNtDuGjE9uEha6mHtCfkgXxq8InpYjnO8shgYHljRi8GTG0X82yP5EoqPQB4OWz9SCre
 dx4uqJ5uhG1.7Y1mibDvTTIwNcveC5aGMo3aQ26Dwqh2bYZWbxFvHtQLVNuhES.cPdzP4EFfHb3P
 rZUB4ktmFmICYV2Z_xGnhxvogD_XURxpIIxfgN_ZTa7LzqSpvSXamQAppXUaf8LY3f9awecG4mxJ
 l47o2qEcyLCWQVlQGsoa7odz8WI.vqVZYXZy7jmOTGK5qMIz.JlxqgLZpESfbtZ9QWgX4XL.RZQ0
 ecP0ldNIx8PR6cRPsThd8fOg950JvpXWg0IU6kJuYEUKtoZCsx0V6YFbAfxkOENY4dluxfGaTNQf
 nii0GKmsB0_EjH.NEFLlJtMm8_Yo6p5zCTXe3OOz5g_o9WgJMN2ADF1CVMhvADvz1S21CF805cz4
 qJqRoj97dR.w_7BcaOwFsvjYRTIkBGXlEuRVW7nMWQMATISHajD.gXYkSGGAJ6cUrQuOtPrNKKR5
 2JPTBWPuhygEH_De831DcfqtKKbu9dDvzheXsQCVF8qT4a.sHIwD1YgHBQQ5wLYfoS07QFwNh1Mx
 S93RmnFV4jIU7ja4NecW5DTepBtG78a_sYmLcqCBcfXnoOpIRJpTVG.K7p8pzoMO0HBzV1bv9NRW
 92vapY6rVHaIhek1JEhOz06Epz8cis.VCtaokuqX79QwwHBV3t4uFkzvdCEPSZ89kdelGb5I_s4I
 E4Lk.mkeuolqUtp.8NNF83pKWNP0Sjc8MAWRpW3TUPZtzHuy7xriKQ6tdysIIu2CRFohf8sOgzCt
 CP6WImtjvHjl8UQ7QYsQKrHM_W7oZBC7dd2Zal0hGfUsc2c_GUctf__u2kvO2D8e.ZDb2gYCNkWz
 CzrbPISnqRXhJuUVcxMR9cjNfldCqSf9TOgiLYNGeM6CP9Q9U1NFDEP4mHZsCkk0TTsueDJIOjeB
 cmFvjMOi8PB4hjntvfd5jmec5IAYDCOsyHPnGpcA9pdzLm9vzi8Zb7Fbq4wMav7UPOmpF9jeMnA8
 zF7fGE0IUeKtHLBjw_o9OxFwLWIhz06_XuhqG2VZUqKEqUVeBINzu8PKNSzdjwWH814Lt9vUDq1w
 Q_D7xot4H3SyOrbeE8QYBZkiFkJ9JfhEz2dxyCVCvjWaDwZeu3P2ty_LrCkRJglmU3pFHG7HGVCM
 eHpkhFzLVjyEIpgOraORM0uPnHk6UOf4mfvLLjU7p85Xh0qVNBRiKuT_sSjeI0ZzAGoGnfx4ZWQh
 iF4ziDTH5sHVBk03sJ6NcJ7y_TNLseAL5Bcb31IB8E4TcjMIp9k4TVezVU0T_5JLpGURAJ4mSFlQ
 3R8IDunimadi98C8O5yMy9OxLkqvigEYOmtyl8XqfwfAOmRzbL7bvsEfLrhcATmgMfZbCyHAGkri
 octJIcion.0AaBvgPMo9JWa30vRZQdOKeJBroNu18KP4xr4JBaootioxmfugEBvZkqPw86uryOCJ
 FbuYHMYIPmY9jJh7hS6v7QB7qJ7NKtSXXQH2tPrZ4q3KNWwvgy9Ahl0hTgU8rOtwLOYQiE5P9neI
 R4gBHr.CfuOLd6a7EAhP2TgXm0H2VFHYT4A97iqfCdtU6LNBY0Waqe8wq4vC.JERCMs5N0tOBydp
 hymUj11R4BBquqSo7JG3h4f3S.JX2msWqApjfxz6FxXpZNR96M8epmzM_foX_xWMW4Aeh8mk6vED
 6nEkS0JynvAbA64EQPO9a9rDfg5PlR_7OoFJIjCudeExGKnruz2i_
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 7bcf6a4c-e47f-48c5-9bf2-ebad6256f3d1
Message-ID: <810fed4a-b791-49f7-a749-7ac3a8e2cf00@aol.com>
Date: Wed, 16 Dec 2026 13:17:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/5] xen/sched: let domain take a reference of its cpupool
To: Juergen Gross <jgross@suse.com>
Cc: Dario Faggioli <dfaggioli@suse.com>, George Dunlap <gwd@xenproject.org>,
 xen-devel@lists.xenproject.org
References: <20261208095100.2551476-1-jgross@suse.com>
 <20261208095100.2551476-3-jgross@suse.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261208095100.2551476-3-jgross@suse.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1797423435-CD94A87B-1BAFE66C/0/0
X-purgate-type: clean
X-purgate-size: 1368
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 08.12.2026 10:50, Juergen Gross wrote:
> @@ -390,19 +395,23 @@ static int cpupool_destroy(struct cpupool *c)
>  static int cpupool_move_domain_locked(struct domain *d, struct cpupool *c)
>  {
>      int ret;
> +    struct cpupool *old_c = d->cpupool;
>  
> -    if ( unlikely(d->cpupool == c) )
> +    if ( unlikely(old_c == c) )
>          return 0;

While benign with this check in place, ...

> -    d->cpupool->n_dom--;
>      ret = sched_move_domain(d, c);
> -    if ( ret )
> -        d->cpupool->n_dom++;
> -    else
> +    if ( !ret )
> +    {
> +        old_c->n_dom--;
> +        cpupool_put(old_c);
> +        cpupool_get(c);

... pattern-wise I think it would be better to have the get before the
put.

> @@ -678,13 +688,15 @@ void cpupool_rm_domain(struct domain *d)
>  {
>      unsigned int cpupool_id;
>      int n_dom;
> +    struct cpupool *c = d->cpupool;
>  
> -    if ( d->cpupool == NULL )
> +    if ( c == NULL )
>          return;
>      spin_lock(&cpupool_lock);
> -    cpupool_id = d->cpupool->cpupool_id;
> -    d->cpupool->n_dom--;
> -    n_dom = d->cpupool->n_dom;
> +    cpupool_id = c->cpupool_id;
> +    c->n_dom--;
> +    n_dom = c->n_dom;
> +    cpupool_put(c);
>      d->cpupool = NULL;
Better clear the pointer before the put? And perhaps set c to NULL after
the put as well?

Jan

