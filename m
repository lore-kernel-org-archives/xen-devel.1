Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970C3606A338
	for <xen-devel@archiver.kernel.org>; Thu, 17 Dec 2026 14:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=USnk+Ehb
Received: from list by lists.xenproject.org with outflank-mailman.1537392.1716963 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCKN-0007fw-Sk; Thu, 17 Dec 2026 14:19:27 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1537392.1716963; Thu, 17 Dec 2026 14:19:27 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeCKN-0007fo-Pp; Thu, 17 Dec 2026 14:19:27 +0000
Received: by outflank-mailman (input) for mailman id 1537392;
 Thu, 17 Dec 2026 14:19:26 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xeCKM-0007ep-FH
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 14:19:26 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeCKL-00ENZf-SB
 for xen-devel@lists.xenproject.org; Thu, 17 Dec 2026 15:19:25 +0100
Received: from [10.42.69.12] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b23ef67-2eae-0a2a0a5409dd-0a2a450cb940-12
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:19:24 +0100
Received: from [74.6.133.123] (helo=sonic313-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-d25034.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b23ef6b-f479-0a2a450c0019-4a06857b9c19-3
 for <xen-devel@lists.xenproject.org>; Thu, 17 Dec 2026 15:19:24 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic313.consmr.mail.bf2.yahoo.com with HTTP; Thu, 17 Dec 2026 14:19:22 +0000
Received: by hermes--production-ir2-7c4859dc89-4mhg8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 65b915efe396196445588fa150e8e8ab; 
 Thu, 17 Dec 2026 14:19:17 +0000 (UTC)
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
 t=1797517162; bh=ru0DVXml2RuBiRxhJMSWYjP8d34fzm0oLVOomDfJJD8=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=USnk+EhbiKbyOoHCbOtRDP/HsqDp6rDlOKvVN91PDOWmNhTjSxEIRL4kOD6f6Matj9PBiYrPY5Z
 S09aOS5mPH6r6PaM5K86EMaMLNfEhVbfS1PY3tIm3H+N1OC6xqTbOxPcg2raSHAMmClNyZ2ZtcCkV
 xY0wMNULT2AfZfh0FQSgHnCykyhxMLtsLS8+0R0LxTDzv6VpZfl+7iwLL6lA9gw4GkvmZ/MCg2ezN
 NuN5WlOpDnFS0tO9gwAIUMEW0puowS0NvzjzxpATsq8N+co46R+oK08C+BasrNNuwd573MkAjxxow
 8WnlFhHuWD6me8Oeu7Y4M/2WUmyBNaZ/wyIw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797517162; bh=7Jgy3n0bUcb4W7EP5NLOv+6jty9c1620umLS4FP+TNe=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AFE+lv0wrxuUq3aoPDybjSPhJp8
 2S2J20iJYiHnjVFK2dWKT8wSjPpay4aUm/EGbUAQqrI0krs8gnaw94YVIfzxaikFKB5wX04fHzH9G
 Q3zDAlNHxFHgc5GyNhX+dHy7RY5q/M3y0HlAl6euNw/02HUY82Iifpa6jNPidT6WH9DbGRSkX80Us
 WNAYLlsG3gUmTZQdZW7AHLc1kSQiXck3ib8Bx1SOek58jK+VjiHaAI/ofGxfx0UmCSyu+ZJFRGh1L
 zp3raIo2igzqclWU85K3jK+aCFOHJo4yDQIpscwr1xP78s5DQBZlKsWB7NK//vgPU33ISkcVo+01b
 iifgRQA==
X-YMail-OSG: Nmv_ickVM1k.Sm2J77FsFylobmhchGXk0phC9qIuXM2QSPFP09CrWuPb3ie90QA
 2SQ9J.EkcKCCpx_Kr0K5e1sXStrhshI7UvvQpD30Slp3aep.DWo9NB2xyeKTZcp4eRoSdy4XTuOC
 XB47MZLk7y6eyDmak3b5xYc9K.GhW4yd7rxs8Xhpw6ITlAu.FpwhcgQLBiWE0C8dvd2FaY.g1lam
 IjxGSN0mIQ7tcHPlu7e3v4qto7IBmbumTi2Q0LNX_a94clToAvFfUKfG4PnAMjGQ7xmV6F8N7wTa
 a9dJ2yZ1WIQ.Bb_kYfli7biX3qlD1yOPQV.vlFNs2_w_5FhwtwP3cn1kF4rLYCGn5br7.Jyn2TrA
 RT4IelOvu1ReDw278CltfWrUbTUVacBX1KV.5qRZxXXZ6afnesVtBKMl27NhWaK6tXGcmYD0OlWl
 CC2VzR853EHaR.uibUlOn7d5aDKZT5zBlFaPszVBT.IzN_rhxMCVXm4BZ1.vmEpq3A32y6DWmt1N
 PTWwDi4npCpg8etWGnTgnFK01_SXuWb4NxdcYmsdujs1lXs0Rk8grSv4Uh2zNQyg79sM9w5op8tU
 .qXoWG7HxgjNdZY0FLrl5U1i48K2NwoB68PnrR45o6AhoMZq5gwepbVlhMi43a7jBUfps0IBkLyW
 6_2xlaApOQpYDj5H1XRG4hJS9cCKNImOMkXAkNLOabB_Pcc8q8HSLgatKELfWcUKboAop2cMmcbU
 z4GTVjkCwfhpHAK5ih1W9xf.3S09cPRRKMLyXVd5084M.90OE2aXvem_qRZ321BsHgI_2047W49G
 kbf_0CK5ZhahRinSy.FziwNjvScXE7Zx8SQNTcDFpNaUOFh9vdNWez7ocia4ZVsAIpGGpudAVgcy
 O.kUlBKOR.QTSz9nG6ib1yG00gJCPJeDvRgTq1btaID_Szayehm9nf8bL563w_NwlI6CLOQMXdXj
 jrqPbwVAXb9etDUm68JskTfm4nHS9CcNzEyCU7PkTORwxBuKe9f4Gp46gdrI0.NmF7x.gl.1kzaZ
 DEVNBPOxBSLj3TubvxNXCpT6V3AlMZBCKZApa6NUjoFe.pFsEudS_e3uXacCQu24.KMbZeey_TQw
 YI5kc6EpRuOkGl6HWBmb0M3ux_Iv3WPU3YalzWjrHWjmoiJTKdDQoAJIUsLSTKOeJcN0eCVrBUKt
 S1DEzzZN6d4cSu7_4kT0UuiJx64QMAxFLE6HTXuDrG7WdDEPzWu0hiNQpYZUW4ywdCIkwm4w8sM2
 Zm0lka4wHAZAYrTjevZQBEH0vH3CTVCRuOsMj6KWTvkNFwAdoT56Tt1nEaUeyOw4nRnyTFytKiZh
 uxlqmz35.Gm7j_L7LF1PWH5AtwM9d4HMV2rhbvYsVBqZjLChfJI353xbjkimyGi1pv6sYuTDeICo
 6isRUIvwW6XVhn20TJ4odan283EE8q_deTZukxtCYzJgnLx.In2kB0FIkzYofPDR3wNxqlrPWLnY
 584ZUeLz5SMpxBwS2u3uCbxzOI5UjRocbM12d1OuY0OcqS.heD.x9t8THqmofsXymH0K4WjvFa8c
 Boz.JhQ93NIWsTbaV4GNTkxCPAoozazpHnF8GMATn3biCQ2BTavlKgciOXjFhjAK.8NmMR0.V7vv
 iriwRpP3yqTLVrZhVfgrgzhRxjJA1k57rRO8PS8Zyumo7gn6xfO.AYsHhJ1domFMAxB7BLPTyP4.
 iJz4L0rLb0bofNQf6JjVoyHAmrk0vnOt9iy55BU97O9nTEkcjYxrfQRNOwNdAFgPsuriOguA41Gf
 YAjIQAPrmeswvssxjh7yodDYCM7u8HBkMj.YrTw43NDGF6XO_teb.YQt7HMLTYIwrAZ1.lKgA8VJ
 xUZxTfUsnMSMYYPWS4HTkZIqWmuXGGlHpxl6u7AkmCgQm22zblgJRZGmbMNd50F0j3RsuEbE8Cz3
 ZvRbjQC0fJt7IrUZhHPR.ihqdEMSU2SfbpbtKwYUY1d3T6OZQPIOJUk..2IIBzoxqbo2yFlsrILy
 slh9u7OM1u4nHLSVLejPmibKNwwJ2RE039Ut8GeUIYyFweFwIdsO309dS3J2HEtXJLKTj_ZgDhYk
 DLYdhOL5Yrk9IVkz6j3bnlqVDM7rHCU7Ay9l7XdxqVX.t1erTuRYby17jwSEeU_uClbDePO0Xw.P
 vXl1NpAc.OtoBKJnDaZIFAdy0VtPqcgs.ThovBLYfRI617pATowyDkJjKlNnRDy9L2j2wXB.i_Ce
 2CgnBej93ozuhKRbibit1F.JAl9jc_m9ju73J2.xMV58GOIqAmDNI
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 33ce97a5-5267-4089-acd5-3948e82b287e
Message-ID: <4a410eda-9996-4c6d-bf4e-ad90bf930728@aol.com>
Date: Thu, 17 Dec 2026 15:19:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 01/12] x86/fpu: Correct FTW initial state
To: Teddy Astie <teddy.astie@vates.tech>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 xen-devel@lists.xenproject.org
References: <1797511883.8631fc262581453bbf619ec5b2062170.1a2840eab4a000b29b@vates.tech>
 <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <1797511959.8631fc262581453bbf619ec5b2062170.1a2840fd317000b29b@vates.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d25034/1797517164-774D7A5B-AE7F8302/0/0
X-purgate-type: clean
X-purgate-size: 1640
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 13:52, Teddy Astie wrote:
> (F)XSAVE doesn't use the same FTW format as the "full" one. It
> uses a "abridged" form which is shorter and has a different format.
> In particular, "full" FTW initial state is 0xFFFF, but

Unfinished sentence?

> The intent of 639de2aafa43 is to prefer using the initial state
> rather than the #RESET one. However, the currently used FTW value
> (0xFF) isn't the intended initial state one (which is 0x00).
> 
> Introduce FXSAVE_FTW_INIT as the (F)XSAVE initial state value for
> FTW to be used in xstate_alloc_save_area() as initial state.

Why "(F)XSAVE"? FXSAVE/FXRSTOR don't have a concept of "initial state", do
they?

> --- a/xen/arch/x86/include/asm/xstate.h
> +++ b/xen/arch/x86/include/asm/xstate.h
> @@ -14,6 +14,7 @@
>  
>  #define FCW_DEFAULT               0x037f
>  #define FCW_RESET                 0x0040
> +#define FXSAVE_FTW_INIT           0x00 /* Abridged Tag Word: all registers empty */
>  #define FXSAVE_FTW_RESET          0xFF /* Abridged Tag Word format */
>  #define MXCSR_DEFAULT             0x1f80
>  
> @@ -55,6 +56,11 @@ struct __attribute__((aligned (64))) xsave_struct
>          struct {
>              uint16_t fcw;
>              uint16_t fsw;
> +            /*
> +             * (F)XSAVE idea of FTW (also named "Abridged FTW" or "fempty")
> +             * which uses a different format to "full" FTW.
> +             * Each bit indicate whether a FPU register is "empty" (1) or not.

Empty is indicated by the bit being clear, not set (as the "(1)" suggests).
(Also nit: "indicates" and, aiui, "an FPU register".)

Jan

