Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E74A3606A31A
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 14:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=IS+x6TbP
Received: from list by lists.xenproject.org with outflank-mailman.1546668.1721738 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgNVJ-00028t-9U; Wed, 23 Dec 2026 14:39:45 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546668.1721738; Wed, 23 Dec 2026 14:39:45 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgNVJ-00028m-6k; Wed, 23 Dec 2026 14:39:45 +0000
Received: by outflank-mailman (input) for mailman id 1546668;
 Wed, 23 Dec 2026 14:39:44 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgNVI-00028g-G3
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 14:39:44 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgNVH-00Gb5D-Rz
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 15:39:43 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bdce3-2eae-0a2a0a5409dd-0a2a450be28e-48
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:39:43 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2bdd2e-c87a-0a2a450b0019-4a0686298d85-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 15:39:42 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 14:39:41 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 6fe2b51784ba788905d5e3d2e90679cf; 
 Wed, 23 Dec 2026 14:39:39 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:To:Cc:From:Subject:Content-Type:References"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1798036781; bh=1ba5dtqLaO4+A6k+xAlxLc3pYF0iic53ztqq5bqMQ84=;
 h=Date:To:Cc:From:Subject:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=IS+x6TbPJj8dVFSPkeZiqCo1kYxjoTkwDeM1nnAyw4qDeJKR/sJh+oH6vqJDT5mCipD+Fa32wsw
 t2JIzKDiDZKbRYBtVeFjWcwrSUot3tkP49d7fq0XLHpcKYqE7ELwDU+XYuyPyJtRU9XxekL/fAJOP
 sCjutntvz0a6cHvNOnpEfCvaq495E2h/1Ca/x7emrcgwfXQ0CuPNEILQLi5YUtYlAfPf8BkhqNPJk
 TN2gbtwoVKZyhl4eNwzlh5TBodWawqyAHLyNiKtVYdqN9GfNkZ07BVdvogbajyF6wrRVdepgG3woE
 wa3Vtn8AWSSwN0jOSPuNN5nvo3UcAFN1teJg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798036781; bh=E5xd0ulxk7Nr5F/ropLwd0OCX5SnnHBBVXoHDfdOYGF=;
 h=X-Sonic-MF:Date:To:From:Subject:From:Subject; b=Ugwm/Z6LFLg9QSIS+9lj7aSmRgA
 6Zvhlze4vF4I/2586ynW6M7ucIhinnN7wuDLci+wpDFPGwCzLKuTPgVYgYgnVPVj9WjrqlQPcfuIV
 jyjouAYdUK1jvnfB2A2s/zzKhChVXe9D44FE0+iUO+/gXiZnwA99QFLv5o1c9ccbRSf/gHOoi14mT
 j32MKBc/bH35Wfb+NKU/Twga2csMLl2vXw/GsIw5UJuN2f0ISTifqwN9NwaQyzAkKD9hbBMytMyuh
 WPLtO1cKsF+7CWH22L0A4B45syQ9QJZSyQLRPQYPsOzU6DWv9kxj+iwchmoZhF8KgSRS7zantMzys
 kGHl5IA==
X-YMail-OSG: e0cFSgUVM1nr0HYNxglpLtDvpVcsrJG7dT5d.rWiyMS07GYaa2KrFsdD4KZ86ty
 XZq58HLFpzJUwvCyrfF1Yi4bYMr2XnUBq2JL1s0I4syMkmkaZBB1m_S6drRThs1OGV05gIJ8mioB
 w6zIPhCZYHGY0apeS1opqtLoFYYAOdddcZtVLFFE.tx1cKSHKIAl09IZ4utdMaN7qIsdLeBXatPu
 iuJ8zI.nMMPPzP3PfQm6NQS_4.yhlKKk4Asy_IUp7CKgEllF3e_6xfAtFgKyMW5En4M9YOU0TDzn
 N80xpp3W3F.pyzMTNpIMAYpEn_6FsQz6qrtsjpC392YgfNUIzIZOXgA4D5vgaO1bVJeD8_MzS0yu
 KYIltsySiqXpk6JxCU3QMYHeLRCMKHfDLX53etpYe3cS5.bvaU5AGGSi_OytNHVwY03TSblsZpxG
 wsJIE0LYyx1Ke8nN0pM_9AKYUqFtL3J9MWOHXx4IyD3jPjein5LjG9WC0KHV.H0iRBziYwNBn9C1
 zfRHjsbPeulWPLLGtEUw9GL1cpeWdZ8kCEzXB4sq7EHL4OXHyuM6gkmoxN3Mk9KZCBTnrfYqcQS0
 jg56BY3wdr8lo0vlYXBpIaDadkGFMWtTsVML4afMhRfffJcdnn2lNAYoPeqxY6a2i4trYbkvgW13
 mBYOAZhJUP7tW5ZvB6aB0lvbCqupjUlZDecWOmmjvsUPeXyHFeFxOqoZbnNu_c82uqCH3WZ4ORGM
 7zCXtlqaDE06nx83R4IP_5D3_m4RECdnNMDDZCe7B95jsI8RSBF0r5JIs59a_ivY1P7BKfzqNdBh
 UxQOhtuwli8RUkqv8BpOxSFJ_lEJZIGDFSYsgq4okBfdXvZEdR17OrrYb6IDUwfnbT5edJ..zr5o
 GYb0iGanyglBY4UcOad8H75qiyVFPd0mcd_x48KNDgk6WAFUsgJFKe9CrcFeUXkCVPyumO_kIT7s
 sYDVXYIrqr8EPQjU6VtbiDFDFxiIQhOBwOzMCJtlvkinUSwhl.s5Ng3HwndotyRPIk9PVdNL16pn
 IeelJhGjUc_TjvNnA0n_XuhtbSzj7HyoU5qP7Nfc4wNtx3ADwGJ3T.2YHmiDgvUGeXaUUBlVg305
 kqUT86v9SibvwYCCOuFbDzxTLKj9l6FlGVfMn3W_iVyW1GNpl.wqcKEW2Fv4AakvoXxoK9_iopsc
 3I5gq0kt7Av7Q4TXWC6Bqx3CphGe0whCDPmUIND6PJzxYIj6b.qdT7W5OVAxIF8.011FO1TQdaPU
 c59JijgdXcmV2_aR5PuRuPjlo4Xt3anJEKk1e42JZTqhXNHmtF92FPE9N3sAxlQYX4dES3H9Q0bf
 FoRV2zl9cOy.2J5fXvz3yVmk.xiq64IIMuAjeLk1j41SQvD6_j8hPzt_LuF1HoLbqL15Gi33iivk
 bmmSAPqmChF9D1YVcrS8uF.SwP1fZTdmGzQp50jtia6GZc_Mep7r2OLX7b677i39.AjNVc9gUugj
 h3RFKutloq2lGyDZe8OksWYj5pAAe.TaWs1k.qx.vaWvK9muq5RmkZEKsL7vHTUPXRL2N6pDWxeB
 Ez_wokhJBInB2U4JAHrBCCMRCKLUn4GGWIeP7RoGNW3kirgoNwc3N2OPVSUHr6bvrIF2NvuCLGr3
 msXJxgFlWo9s3QAdqh0dHNt2uSllNOtOeD4ejyhCCk5SxNqhUNZKAzvQkOWS2LESJ0Qvc_Av1ABn
 T7NC0LUvtL3gUlxwpfxp1aXs19Jna_NcFwJW4ysv3jQOeQvfa.SChfj5Ilri.JNzlnTPuRUONLwi
 TGfTD6EmJUXHXkRPXoWh7RU_QiVuB67S1X52_ZgyN3LtpdK3JULO7_urr4jd.UCLEQ4y.PHlfxYs
 ISpaL0CJcSQGa89ctf0XY.Sc6xKpmhUagDP0dBJVsf3rESUhkrPcugiWW2087j4ApFQMT4Gcskbl
 uRy1.e_m2zdNpimBmmp0VJ0uWofEpacvV0rSVTs4ZtOfl1mi06Ewz9aGUYk0RY8sMYODlnLmMQ4c
 WjLpE2YxQxH.SuZYfbVhKRGra2bcOcXx6KON4L.pGv5J6APs2Qi9kzTXe5LShaTBhoVDDLK0r471
 _iqFYWIrM4b62NMAQ_XLOAb.7FB0UYg0_e6wNfBwYsnb41zglvOiPHkeAickdinckI3oos3Ywddu
 7hSIskFbEpe3k3Qks8afvUwx2xSBrH8vXJwtVgFqRGN3zU34eV9TaP_DgnDgpojZDL1em8nh1vrr
 iwtnDJGfCTJwaXj_rpggEi5EasVeB64hUyjUFtjHfNZ4ueeBuLBhI6zyhx9TICyHGNYY-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: fefd500a-ca2b-4fe0-a6cb-1f28fc9e15a2
Message-ID: <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8@aol.com>
Date: Wed, 23 Dec 2026 15:39:38 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
From: Jan Beulich <jbeulich@aol.com>
Subject: [PATCH] x86emul: PAUSE vs REX.B
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
References: <0e7066d1-ad82-4abd-a2ae-e5c69fa7c3e8.ref@aol.com>
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1798036783-F497E64D-AF9E0E92/0/0
X-purgate-type: clean
X-purgate-size: 1528
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Intel the F3 prefix uniformly alters the meaning of opcode 90, like it
does for other major opcodes where F3/F2 alter meaning. AMD hardware,
otoh, considers this a normal XCHG when REX.B is set.

While there also style-adjust the other involved fall-through.

Reported-by: Teddy Astie <teddy.astie@vates.tech>
Signed-off-by: Jan Beulich <jan@xenproject.org>
---
As (for the time being) I don't have access to AMD hardware anymore, I
can't check whether an operand size override also squashes the PAUSE-ness
of the (major) opcode.

I further wouldn't exclude that originally, when PAUSE was still somewhat
new (and nowadays' common secondary purpose of F3/F2 also wasn't quite as
common yet), Intel hardware may also have behaved like AMD one
(reportedly) does (which would explain present behavior of the emulator).
Hence no Fixes: tag for now.

--- a/xen/arch/x86/x86_emulate/x86_emulate.c
+++ b/xen/arch/x86/x86_emulate/x86_emulate.c
@@ -2019,12 +2019,14 @@ x86_emulate(
             goto done;
         break;
 
-    case 0x90: /* nop / xchg %%r8,%%rax */
     case X86EMUL_OPC_F3(0, 0x90): /* pause / xchg %%r8,%%rax */
+        if ( !_amd_like(cp) )
+            break; /* pause */
+        fallthrough;
+    case 0x90: /* nop / xchg %%r8,%%rax */
         if ( !(rex_prefix & REX_B) )
             break; /* nop / pause */
-        /* fall through */
-
+        fallthrough;
     case 0x91 ... 0x97: /* xchg reg,%%rax */
         dst.type = OP_REG;
         dst.bytes = op_bytes;

