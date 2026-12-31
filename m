Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E409606A31F
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:23:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=aDrxBcW7
Received: from list by lists.xenproject.org with outflank-mailman.1553378.1724774 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBRR-00055z-MF; Thu, 31 Dec 2026 08:23:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553378.1724774; Thu, 31 Dec 2026 08:23:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBRR-00055r-Hr; Thu, 31 Dec 2026 08:23:21 +0000
Received: by outflank-mailman (input) for mailman id 1553378;
 Thu, 31 Dec 2026 08:23:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBRP-00055k-Lo
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:23:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBRO-00589c-RN
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:23:18 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3610eb-e002-0a2a0a5209dd-0a2a4508de0c-4
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:23:18 +0100
Received: from [74.6.130.123] (helo=sonic316-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3610f5-f659-0a2a45080019-4a06827bb421-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:23:18 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic316.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:23:17 +0000
Received: by hermes--production-ir2-7c4859dc89-lptdq (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 17ac572570eada1063777f1411459cfc; 
 Thu, 31 Dec 2026 08:23:14 +0000 (UTC)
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
 t=1798705397; bh=0P1ne42ntJUyItXOIY7Y38rBg0jXIg6M2kBVqHX2SCk=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=aDrxBcW771STws9Mg+DSRyi35+01V6Vy3LsJyrlV6fGyvui9bHPDwFr5odg3as6EekJ20FifOUZ
 +PU+blV9Bs2+Cp8O11RAIsDIfxQuI12TjhvYtj3neB0eZWiDEXAGlxyuwjbleP35CyxI4a2WM6Xej
 K5yzIEDdbKt9GOVRf3JXlH3Qcz7pyOZ8Ct7+93b0RynkS3cCITAmqDx3y8KdlzRo60cjkX39w3Y0m
 8eYXmNyPKGdTWNjyBVwdAFjDFEBZgdMvzCeUKBqcswHrazqrTln0zQgfH9c+ne2VduJPd3+MDuvWw
 zNI8HWswXwB3rpnnKCWKnErMa+AYI8eJ+dHA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798705397; bh=itpUd1w57hJ6/z5KbLTCELav2zEfO3QiTeas3xJzY3y=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=exUjc4UXFT34+cSctBrPEUJMG4z
 Jz8ZaFhAgnudbPctpQPlwscxbwaUCS4X3P+BtRuCOHLeXybybv8daLcxtaJhYRZ9/sdMPhh+PnOiR
 XFO0YSf1iVtkMcbhDffgh18Oo2/QnEX6nbxguZ8jmwyWN5DF+GGOs5zv9QKQLvknZHpBbkIvVjUe/
 FIHLCL+lU9Tt+oSNzW2DR5HsU8Eag2gT93XwNsbIugs/ScPpA4itWD5WQBdv88S6nFNaq6Fe99upq
 J0XpKG6XdYQ7/xY09glTJSkzeRgxJoCpmyqcg420wxB4/n7gJyxVQcabVapev/E9lMHeP0a6jlYO4
 J6qB2DA==
X-YMail-OSG: cIPid5sVM1m61oN7pu3S5Fy8wDfOuhShrFYkDJAJTRFNc5Y1IYFndrVkRG_iV5d
 lyBeEHTzwVLN75GduG6AHMBAiywjk7EURdsstyajbkfilNIq8__Ci_Gyq68XRSGvEu5cQmJMZoPP
 Nv73EYIhf8r.LQveucjW9RIlVfas.svnk68Wb1AngX_rAVOzFYDrn8ma2FduyX7kFxxoQyhiboqy
 jQ.OnM9Afmx2bBpEjTi5qwG4tJdClkMxHN_Yp9OiV3Btf_aKVdRZEXBDU67Xwv.e87.03GjAnW.K
 wchKpj3mrA6V.3gZAr4aplkt4auDUY8jPjBSlu9JU.Zsx6.4Ml53Qljy.p_SXG2L9avhRWE3V.UK
 qbFjAUK5hWgv.mjGBBqYWtE2A1aTZH_Yei_V9gQNXXwUOGcRGVz7FyxJE_eEEWKSs7rqyDjQhYS6
 oQPfbWyjI5uYphpN4ITDBX7nA1pH8yQN3yDia1NK7_HeCfHJzkymCqKAdjugqUpkCKk0Dv7qwX6c
 Or9F2z6he1ImBTUEMuLqFvuL4YymiYG5Y9GmfIEDwzoq9MA3BlXiTN9.0wZ1q5xt_p5HVnYrMDtI
 iu_kJFD7Ca5C6H8wdJjNT1XneVxwG1YyPsSob3Zs.PVyWuqS7Ha7rxovBPtCAxOIqTjrMXfqjFRe
 u6bkrK2JzgxQ_.VDvdkVsSh24uQ71OdRb4KfRPCVI8b2lsBvWEf_OR5CMLYmyqJG5dbcT2exhZbW
 m0PHnK1SV3JYbYEUeCVn8nlGWhvJ.ZooSyciX6otq9pjvKMvjkKr8_lFZFtymL56r4tuYOA0nTae
 _jNkEiuriBG5y.gViQSjTUtBJ6M0XHjSA4qR80FVfAmu1OSXf3KRA9I5ztnrHFyx8GLCPlK5neHo
 qwz4ZD8S7R_NwWihAw5U3pwroq8iu4rDvWTcSIBa5ls6QhgA4zjbIErYrcX278mEWJmohk06G35j
 3Y4UDCQSgWpNit.se91wPulC6o4DScW7B2G90nuOkH3Q.O0bA8lJPktVmVMeXPEcbxU6tcDXvfPW
 EOrg23YkOu1UrlZxjyGKcwLZSwhrxDG95TrTs57N6siv2ujbOxMQTqgmBaMp9C_51zUo5f0pVLtc
 W__R_QLHgSd8T9Qy0aNR2hdlneDuudFKPWi3M77_8rhmkGre6G7suwZC6YTLQqWwx4lK7zr_sRX5
 Y_.Rzv7RqRLgyPnqJkMWLPwIJ7xQuup8aknG5s.yLrGlOVmE.0lnXN14LpovUY5HRqRzqQRib1bI
 ThmS6iT52U4IjMxiOdZ6.r4m2CSgit3LzBr7ChtPgoLsGP3rwA1WLQ6NRzWZzDv9DvhcVFHEGpxq
 7ltR5G8ev8tHsGCtxgWCxB_AzYpn8xLgKs5F1aEetF4p14obgTj_VM.f8WudA9Qbrnpc7lCuE1Ei
 Kx1jE8LYFgGdFglNdeR_3X.oH2C2vpemF3O1bWpBAY5oRDWKe_H5PZeyVz8_xpsuz4BiJANsStEa
 HJlCkC6TTzN2RsZ5Aam2ytkFcT7Whe3lIMlQg8Z8krjA88XYomjNQKtz1jyUpPvcyvOhAf3.JiBg
 qM999_ShMBMhz1uMUuCZ_cIi.9LFEtKv3IorRVpYp.Y6wYLFmitih0R9fofuYZCJ5SL4cF0DtHsw
 5YyEAnWRXM0DI8cY4dvK7Qp_hXx2q9uXr9XYqed9ZjjMot9GAhO80h9vYRYaFHo5lbobVc.9tKe5
 3usjbz13m3IWMasB1i4ovMiYR.RGp.mZWBd1tg78CZxEi7celcyaxCzCkoELIXt2vCuOzRETm9gf
 lLZugpDyVX30dAMF1l8Zz_PdF2eNMJQONwPiW4Rgu2AOu3hdsXoLvgcF0A5ScGf3cxbKTOEYV3CF
 .P6FAkfmKzYHECSMT9LVljUb4iKNRGIflMi0iMPEmI0kdgFn.VTOZ4Q_Tkt9fF5RGqk_nYqnr4EZ
 UWbX2.SN7jtnioBQs5_VSzqzUmIgAcYCxFvSTgGRwjDZZszm1m7uM0UVsrXDdSbKRLjc9OVtUaeo
 2VfNTJs5f_mDfdzMes8uUqPJpgpPcASDM5yN_NQfv1duZkI5O90dJ4IIIM7RHTavbjcqKjqItWfR
 5xfKxSJdWQ_1PKxF5OQdaZ.uAdaFw3PD0OkHPP0Ro_MKw3Z1dlimPcrRVOlDj.5tMD4gdm81Z5Wn
 2VoJ83IwUmYXL8S7Pa3zNhDoLTlILRhE4tYPEO3Ncl.8TeRG2obFybL_A6NnC9Y0cS5pWM0f_9yL
 0vtZWEAWO_j.ZeA8S_02ekir5tByFon.6UL5PzSSa0wMGIBPo6HbDb3z0f6Fc
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 4f210b50-73f6-4117-aacc-9a1bf2e912f5
Message-ID: <79b25fbe-e327-4bda-b1bc-21b204584e17@aol.com>
Date: Thu, 31 Dec 2026 09:23:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/39] [RISC-V] virtual interrupt controller
 (vAPLIC/vIMSIC) support
To: Oleksii Kurochko <oleksii.kurochko@gmail.com>
Cc: Alistair Francis <alistair.francis@wdc.com>,
 Baptiste Le Duc <baptiste.le-duc@vates.tech>,
 Connor Davis <connojdavis@gmail.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1798106449.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <cover.1798106449.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1798705398-DFED287B-82531726/0/0
X-purgate-type: clean
X-purgate-size: 1423
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.12.2026 17:12, Oleksii Kurochko wrote:
> This series adds the initial virtual interrupt controller (vINTC) support
> for RISC-V guests in Xen, based on the Advanced Interrupt Architecture
> (AIA): a virtual APLIC (vAPLIC) in MSI mode backed by a virtual IMSIC
> (vIMSIC) using hardware guest interrupt files.
> 
> Rather than emulating APLIC in direct-delivery mode (which requires
> trap-and-emulate for every interrupt and is costly), the series targets
> IMSIC from the start. AIA lets a hart implement several "guest interrupt
> files" (up to GEILEN), so external interrupts can be delivered to a vCPU
> directly by hardware via the VGEIN field of hstatus, without a hypervisor
> round-trip. Xen only has to emulate the APLIC MMIO programming interface
> and route the guest's intent onto the physical MSI topology; interrupt
> delivery itself stays in hardware. Interrupts of devices emulated by Xen
> itself (virtual sources) are supported as well: vAPLIC keeps their state
> and Xen injects their MSIs into the vCPU's guest interrupt file.
> 
> The series depends on "xen/riscv: default riscv,num-guest-ids to
> riscv,num-ids" [1], sent separately.
Btw, if there are fully-acked patches which can go in despite earlier ones
or the one mentioned above not having gone in yet, you will want to mention
that explicitly. It would be nice if the v6 re-submission could be shrunk
some.

Jan

