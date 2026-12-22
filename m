Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C786606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 08:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=OZg8MEMB
Received: from list by lists.xenproject.org with outflank-mailman.1544864.1719997 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvNw-0003eX-2O; Tue, 22 Dec 2026 08:38:16 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1544864.1719997; Tue, 22 Dec 2026 08:38:16 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfvNv-0003eQ-Vl; Tue, 22 Dec 2026 08:38:15 +0000
Received: by outflank-mailman (input) for mailman id 1544864;
 Tue, 22 Dec 2026 08:38:14 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfvNu-0003eK-AG
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 08:38:14 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfvNt-00BuHL-FV
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 09:38:13 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a36de-e002-0a2a0a5209dd-0a2a450aac06-30
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:38:12 +0100
Received: from [74.6.129.41] (helo=sonic301-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a36f3-f2d2-0a2a450a0019-4a0681299e6b-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 09:38:12 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic301.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 08:38:11 +0000
Received: by hermes--production-ir2-7c4859dc89-cgshs (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 0f071c2751ce47dba7d6c01c467c83ae; 
 Tue, 22 Dec 2026 08:38:05 +0000 (UTC)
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
 t=1797928691; bh=k12D7w6qB+ylZKXzcBWmmo/Po2URvU1YVp61RxiMu00=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=OZg8MEMBNvA00d+yqhhprevdB2rgL+a/lwv4TSNH1xVNgM24asPFrShVYaQQ1HqZFhJefxDywTF
 UFNZpZckla4NuKtdaS0rJtmpTJaUQQ0Bsr/Mpj+s6YNaq+Glqg5LbB5D47gmmPNPwiPSpYZNBui2z
 N3ZQiXmu18+qptXI/PayzHxkTD5tYV+D+Qw40vzhIY6WhiMTQAqQyaueOzvHb0kgRtZtbjACOKv5V
 rY1fbkrA/wVpTXfV8lJ+7WVEdhq2ZSNIV34/kFmI0Rr7msXqPCtKfp9feISdbGvFfLhtxKJa/LSZL
 UWqV4KBm+s2XOyu0hAAaId9EHDuUJvZAyEEQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797928691; bh=ebIi5w79tiJlO2dkYUMb5X2yIPREElyMVCIzGYXXIE0=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=sZG2cQkK4aOeGJSKxlT0KfEfiFM
 pZrnajKaxJthS4MyXG1rf8owW5XnqcpaZ06vJDDr+JTjH6P4A6Kc42ug/LZU3rKBHhmf4ErbgLngu
 BxqvfXMat+aIt7IyXLTnyjS4x9W7JbaBcabE5w8DCbbwlPuDsNSKlR44OzF4ZL+bmyJxr7Ua1Ri3k
 ZpZfwpXx7RmJ/g3wD3d1UVP+6oO1BRZQU40Jm3tcPrOwrQkXymiwPxHO/pydufAFElnvEWIUwFfQ0
 9qfD1mVEjGtNcnI8YIGANFl7tVZTakqwxoZqaW+Wm5DsFkuI7uA1c098mkfnGcglUu0S8sUto39gB
 +8fcyHg==
X-YMail-OSG: eAM9GFEVM1nnptd.n0XBBiYaCCQhKOX_6C.2WSfhOyfMvO5pyGGMKhLiUuHdFsK
 Ti5zNgg0IDtvKgmOa4xEpZUyzXhz5WEsg2nwU0JlqojKovrcqc_3O9qsR_Vgz.uJd8iNtEHuAd9R
 cSNRoNAewH6fKs2WbYCK15B72Cpo_Wiqa7t7EmS_0osPluG31qeEKmbEcXlPIerb_bf0RuHLX_kS
 ZCyVGPEQJSUzZc7gU8ZjwbxMDJ4S0CRSvPKx3poF4aqenabDL80w1t3bZyGDzJR1pHTcLy3sS7S9
 5jmwbrIimO68S1jb_9_DHCWKjB_gS0KsgGgb7BH9wp.lmMDiCVXtYsrDRv.wkCf1H3YlU5MLzhBx
 iuj_gm4SJ2IIotamQ0YSFBfMJfcthAp8gAMHipy6qE7l3HeXTiFwJOpL90BhsmOpe9I51DOm.1DH
 nEucGlT1JBCf_.z9Lt3on3EsxMoDqSNceU8Wi269u0A6FJKsCMg.LwKfuijXZmjO_KtGCL1QpKwG
 PT4_WFV4tJgZEKk.olIq5Fhn0tNSbhUhxahOeKC_Yh0rH3mD05exrMlulV_JWoNWg7XPpNqpmsqP
 5JUeK2CZn1M_D0v3PvueXFodkcRVz4wNNwFeF2JwoO2WDsphVhjNh9s8VFwqxSSk0fvbQRsjsIfd
 05tpl62QUOIo2LAqccfEYmqkMX63QFlA3cEEJr1jSwH3oJl7LHeay7D_9lMydRgVxq5dqEP6cmPy
 1Ribge0oWa8ixK.cBs79U5V9jQNxV4rpyoWZHCRDGseedGL6pcbOhSEutQP74FgF_IfYHjVl8zDG
 AhRgpepd7K8JFXQ6YbeMAJtNYRIIfNwqZJPWdlHzqNXpCTbG_yoelKIyeBcnsxWTnxMTmk2olSq5
 11cy1NpPCbzn4tDiJwC8mOnhFFbQsbQWDtOjT4Za5wVi9S47A_V1q5GK.J4gXbtEAqPdPXZVdZep
 6rCVmI.TsGb9R3tSDFH62yDvBKA36Y79TgG8svVPiOHeJlQWtOVJRF1MXcrHJVB2gb_KKmuWUGXJ
 spFogszKxUrSNWFKiaa_EZ35oB1dROmoGoL.xLUGf0klxqByE3ckA9BItqHeYkvm4sLhwC.U9d5z
 OQRDPnUaREUIhq84Wyzj2oNl9DdumRkxXtwV1HOebz4VHe5iS.AnYk4IGMolozCWzofZhnyCU9QU
 HmkBfhtsXPdLxKEUXzlEfuftwAGpPwHFPLm4sr8yqhvM0qbg1nw5kluL9IbqAUyfSMlHb6GFkYuB
 tVyNTss_6XNbvfOX9UDlYI6bAHdDZTqhpTduZpZXO5j0AYY1SEoyiVNBMPrOBA1z.xDHNfD9mkCJ
 yOsS9RX1r5HEczbE5SPsSrYXdWS0oWZBq4qtDE3tf92oaCHUCINqKnlslxXmP7mxWR8PlCApjXjW
 0ouezKpUWOR3bLBN47RADNqCmdAAeCeCn0XU_fo6EIpDpXtS8h1VTtuxLY65k5za40F.6iQui618
 F7.RzkkCb81N6PjBRbM0N1NTemay4Zn4fPRN_H4Wl3gAfQbMKkbpXl_f7HIGT.CHM.h59lISMGvY
 LuenasTfGVm.yFmALt.cErVs8lBawGKPdP.REH9PGwfWj7ZzKP0vZH4Jkvf7rIOjZBKfzqVcAjET
 uFzwligIeJIL0gKcvEU6f7HVqKR2N9vFAOM7mcCADxoJrsDa0MiVZyj7XcqKwPc3YFfdOVN.R.eW
 oFU47pdOaUPjhEpo9WmtbgUL7Sa7EM5K0P2rFDpqOe.nR4AQLeq.4vL7zKQkT9087ur4syfZ8xJN
 O.twRKfUFj_ttuZU__l8598zVTYbgNw7MT1tPnjH8lUmHmYhKWoK8mgFRy4niNp4Pjdjr3kPxeS2
 VLQRMeU6XdO6v6L5dKTAz1mpkazvHWGbZUNQcE2TnTiCBOna8vW_._pY7rfWJT1KWBUh5dyAfYjx
 _v2s_Mibai71pt6j_JRa1hAfsG7VnbD4fjWcnDi.FhGCYzdVMYH3LellAaqzPerJi0vJwzuO_tT_
 79wEJ5_871UPMfHtz7XV.npsQpc5YLZbEDnp.N6ZUEQuJsUQ.snBbUA9tZXyJp2ffjx1jFGPQOJx
 _9d4aFOIGjshNsywis3zEvERTV4dDwXFgxzjOJqynMfvDi3WeXIFdF.E91rXxKA2clSTuxzk3_Y_
 8liAZw1NdOzd8Rz9xSZ8Vh_3gzvZLcPLkTRMsOpQDdEgD8HkRQSnMOomc5Rg8uw5h3d1.5zMuSlp
 lQSkkDLRf8xg..KkJ8qYBeJG.fS5hOE_FS2XvpYxAS8XMHJm6Eab7Gdz_EENB
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 2428aea0-d004-422a-830f-7ffee45b9fbb
Message-ID: <897063b4-4e22-4c9f-8d6c-5282ec3c4cbb@aol.com>
Date: Tue, 22 Dec 2026 09:38:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] xen/domctl: require a completed shutdown before
 resuming a domain
To: Mykola Kvach <Mykola_Kvach@epam.com>
Cc: Stefano Stabellini <sstabellini@kernel.org>, Julien Grall
 <julien@xen.org>, Bertrand Marquis <bertrand.marquis@arm.com>,
 "michal.orzel | Guest" <michal.orzel@amd.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
References: <20261220224315.388719-1-mykola_kvach@epam.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261220224315.388719-1-mykola_kvach@epam.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1797928692-4A9D9CFC-18822BC6/0/0
X-purgate-type: clean
X-purgate-size: 420
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 20.12.2026 23:43, Mykola Kvach wrote:
> --- a/xen/arch/arm/suspend.c
> +++ b/xen/arch/arm/suspend.c
> @@ -181,7 +181,7 @@ static void system_suspend(void *data)
>      else
>          printk(XENLOG_INFO "Xen resumed\n");
>  
> -    domain_resume(d);
> +    BUG_ON(domain_resume(d));
>  }

I think this pattern would better be avoided: While it works,

    ASSERT(!domain_resume(d));

wouldn't.

Jan

