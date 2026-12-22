Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EF02606AB8A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 14:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=SR9vgxxS
Received: from list by lists.xenproject.org with outflank-mailman.1545212.1720323 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg15h-00039h-6I; Tue, 22 Dec 2026 14:43:49 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545212.1720323; Tue, 22 Dec 2026 14:43:49 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg15h-00039a-2w; Tue, 22 Dec 2026 14:43:49 +0000
Received: by outflank-mailman (input) for mailman id 1545212;
 Tue, 22 Dec 2026 14:43:48 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg15g-00039Q-05
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 14:43:48 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg15f-004BnO-Cv
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:43:47 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8c99-2eae-0a2a0a5409dd-0a2a45088194-32
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:43:47 +0100
Received: from [74.6.131.123] (helo=sonic311-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a8ca2-f659-0a2a45080019-4a06837b9339-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 15:43:47 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic311.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 14:43:46 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID b3fbf9f216ea8a95fd222e7de0e40344; 
 Tue, 22 Dec 2026 14:43:40 +0000 (UTC)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; dkim=pass header.s=a2048 header.d=aol.com header.i="@aol.com" header.h="Date:Subject:From:To:Cc:References:In-Reply-To:Content-Type"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aol.com; s=a2048;
 t=1797950626; bh=I7nZ5S1VgdRV+S55QP3KQXQQgnM0YGfd+KnIFhZ3g4c=;
 h=Date:Subject:From:To:Cc:References:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=SR9vgxxS8ipA9+Xn5a5OTD7nWcAIXQ1QyxFmzRU07hcIVjAo6g27Zv5OYt4ZrJajgt9aPzGpTsx
 Rar/GDIDHFDVfPajP3RfT3RWOJSLa/cjPfEtJJSOvg2lzYwf2nJaIcqFNyk4kR0DNkcQKyayRFm3v
 Gnj2Ywse4c+iE83RWS9zw0hN+4kMu8D2ydZuyTB5OLKazcJONEqaPEIn+C2jIrnOx3tFxdaHew3ms
 hsQIhHLLbPxlQrVKEeLAMqRQYluYUwEIMymeE9PEAdt2Xia63VZ8XQsFiRie3OFwVAEo91kgmRfGb
 H7BU/T4vYkhWyWJHXYvnk18vMoL76uJiDYkw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797950626; bh=Wx/1xf7FA+lcrM5KA8nBhqzNR3Pi59vZXOX4OqF27+I=;
 h=X-Sonic-MF:Date:Subject:From:To:From:Subject; b=tccY8Bk3Fi1Ftd93gB4VOJ5ZiYa
 39xmPIQ+dTVqTgyK6Jq2ukmffW+RkzaJTyL1PAc/vMUwKlsTovz6Kr64518NcjRrKxaBjZqcGipli
 OdA/ko3I4we19Xnl3uIq8uW9dDWijQ70ac0oZoUyjechbgzzv1skSkyJNblSMoA8rcMzf4eYIHf+j
 TYGRbjoKfAMl9jtGCeB2aubQmwqJFGxJM+vwYj3oedE0Gnzr9OdeY/t9uh3Re0SnHXG1rVuLb8evJ
 3JQ4DPAW0+t/minTa51wBZ5YPofKvBH6AQKW7O7Bn6JLILkOliVVFJfnbKPs3cSp1wgjTlwtNHmRp
 eoYmJgA==
X-YMail-OSG: MPGS2BcVM1ntSTU8JgNyonfBdIATa3VvYtfla32FzRmHFh2iyEyZDTSywzVB4La
 cG_wFLp4DQxsqGg1pvW4w713H0a1TowT7Yrqp294TEMgijVxr9Hu2LhN3A8nIk_0SK3MsquIw7_l
 GsverGq3tf5KF54MQH7WKkxR9os8WMbRajc._y4XhRK6FAV2citRzp62d2OpaxbirXeqjQyHDx2l
 94y3BSdsAq.WHttzCgFeL_nr_PI0deP.BZU6kMYgV03NmNHm3aoK3kVy7ePb9Rkpwyy7Ld1MaRkn
 jYzAkdCkjtgkP1cgbi44TT41qFzlOIRzaFHwEIQOa0U8HH8ab7Ck7jvbNflYaFE4szj3Vr.G7N0e
 pwz1MmQyEFV5syO.BWRFOzBBn8eEjzf.Ngr65Q4K5FEFZhHVm4RT5kKbcl7fNrRK7yZ4ktn.mcwC
 ao53az8tNfNQsc.IW9vXBk2A4ok4ImYHfV8cd9mAvxrW8VhlknHnULPcL1klYP_FHvqKPwHpqiew
 iNNMRQzCrPn5VeDYNkffIMCLBiy8r9IROoGX6RWadGZKplPv12UW8VcALKDlhpqMbr0MFCB86cDV
 Pcdo1j3Wni_oyJCdHWVPvpMxJerznM8tiU23zILWXN6ZvtbFSb4sCoLrEXs_AVW1NY_Y5tAHN_GK
 7MiS_WikjUeRsEdXgUGCa3kASXwdZjNakb68RNqZduwIuD7n05qpd9uGDWNjFFc6vLzuFLXt_Qrp
 kDaOfBh0GoFEyCTgA5c4ETG3wjn7vk8eu9ykS1RE3WwqKk0JL8alWoRu4gJJ3nwf22CtfyHe2Bmf
 qJvHbe7eY7ehIpx9XFkGKe4a4KcKyAhWz64X45OwrPpGiffBNhTV1M6JA_A1yzuz1xgBtRvmjn4G
 7dzC3meRuNJEqiHYv21ByuNNvRY4EYZT3f2VJLiMK0UICA7ZbZ55_NqMBky7Ju22zZXwesXwI73F
 f8FzjhBGIMjYD.VVnkt3Rv0mD7MTDPGucd8qLBWTAkugFMYyO3cnAJQhb8v09lTE.jK_LtApO3z1
 G5D4kJHEX5bQ9AJ1VvF.nwxnI7dHRYWr5_Dpm.v_ahUoTMfdtAus169tqzCj2ndp6p.qohnfVCuZ
 XwIR74mSM0YRlUsuqtagGx2myAvgK3YLEp90J1HwVBWr7EvsQQAq9T2iDqFV2wzV5keLRXleLBYg
 52RbM4Tn.XZzP490O9Gb_xOLwo48_KIzMui5sfQkoIBRmHsV5uaaO0RBfi2FyBAiVuZ0_RrpxhJt
 0S4c06LaWfbvLnynffWKj4j6HQ_51JO1yulY8fKkNZncUDR.4FYBW.E3PTmAXuXp1LgVfDcvwlXE
 DX47G_1CpMPt0gtog73Guq3uCjPGJtEYkpNuyqeGo6k5oHuqOPATlS3cgktbuMxLYMOuFIl8yBWN
 kZpUScC_oi.IOS3wPBNhl.WjiRLEkGALPl8jEzO4pMzkJWMuhAfuQUEzzJ5sEgyta_ioZNgsDJmp
 LGVN..3u_w3gxSTTv9uZ1_IpWS6gR.F9c693xWBZRDXUZp2zl6.pC_UUwImG2eYjXLYjjuygQGPT
 j7NA5Gd7_SGc4nJVWLQ1ErURj2c51S1WNXVL_MlwAeoMBsJt_ugmci5SdLCkHliEZ.ts52Yp3kQ7
 VjMO801zkYDpL_lmmAKfCxdjh3P2C_ebjnP.JzZj7L2L3qEjTWVKMHjKDA6eEnzqk38Wifmqt37B
 rgD3KuypBhJZj4ZD4JQDr7brZInhWYurc5_APasck8LR8Bmk_E8A8wZKCfvj2FhTi7nap_4J2gPp
 KIocTtFbrJR2Tprkl5JNlHa41bRsekowkdY5rJT8U2ArBfZz6jqYdsOwClrqk6PlezG6B.aowj53
 Y4kjt.VmVnam5rVMwRrLnRQO2569P3Wb_2NvRHbFHKn5myAwEeEdsdNWqSgjYzla50gNUejKbPYs
 Cn4ZH5bncdxwzNfaZwPRAelN2ZD6j4zeLGUpVaaWxd4yo4I_KRStO5JqI9GrJoHnFbIONWFepieZ
 TnXcXW6C5pdIJXc57zSiFeO_.KyzXXqeu_IHycHADrxrK7KnNiPC_QhdnC1s_jJ_CRdiauIO_H9c
 3kGyR_DKGmatY2SeWcUjXvtLAS1p1qKkMDooX2_sbAZCUzBwVwKrajelrcoyS0.jNN2pe2neEfJE
 gn3nhRGaJ37jUcIcT1L5laSdkXJSKF.SScvp.ubIb4yCQsV2uut.DtlQAQFiUS.8.iUH4_d6PiJf
 pi6h.zFK2ebNKm29zZ873HfY7V.4O281iTuaRtZ5oJt5UIhLNECj1baFuQGR0SPrYrw--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 4e11aabb-adca-48d7-a124-d5452589ee92
Message-ID: <1e5ca17f-e18c-4848-a402-de548d15ea86@aol.com>
Date: Tue, 22 Dec 2026 15:43:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH 1/2] x86: cope with XSAVE{OPT,C,S} init optimization
From: Jan Beulich <jbeulich@aol.com>
To: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>
Cc: Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>,
 Teddy Astie <teddy.astie@vates.tech>
References: <5e89411e-8f37-4fd6-b7c6-e1195e39c587@aol.com>
Content-Language: en-US
In-Reply-To: <5e89411e-8f37-4fd6-b7c6-e1195e39c587@aol.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1797950627-CEF5F87B-E7AA0C5C/0/0
X-purgate-type: clean
X-purgate-size: 2288
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The init optimization may leave components unwritten, clearing the
respective .xstate_bv bit instead. Therefore accessing fields of the
FPU state cannot be done unconditionally not only in hvmemul_get_fpu(),
...

Fixes: a8fcd80c8f02 ("x86emul: correct handling of FPU insns faulting on memory write")
Reported-by: Teddy Astie <teddy.astie@vates.tech>

... but also in xrstor() (even with xstate_set_init() now gone) and ...

Reported-by: Roger Pau Monné <roger.pau@amd.com>
Fixes: d2a95f1c3ef9 ("x86/AMD: Fix handling of x87 exception pointers on Fam17h hardware")

... hvmemul_put_fpu().

Note that xsave() can be left alone: If FIP wasn't written, we bail out
early. If FIP was written, we can assume the other fields were, too.

Fixes: 0711b59b858a ("x86emul: correct FPU code/data pointers and opcode handling")
Signed-off-by: Jan Beulich <jan@xenproject.org>

--- a/xen/arch/x86/hvm/emulate.c
+++ b/xen/arch/x86/hvm/emulate.c
@@ -2530,7 +2530,9 @@ static int cf_check hvmemul_get_fpu(
          * has already been updated).
          */
         vcpu_save_fpu(curr);
-        if ( (fpu_ctxt->fcw & 0x3f) != 0x3f )
+        if ( (!cpu_has_xsave ||
+              (xsave_area->xsave_hdr.xstate_bv & X86_XCR0_X87)) &&
+             (fpu_ctxt->fcw & 0x3f) != 0x3f )
         {
             uint16_t fcw;
 
@@ -2570,6 +2572,13 @@ static void cf_check hvmemul_put_fpu(
          */
         vcpu_save_fpu(curr);
 
+        if ( cpu_has_xsave &&
+             !(xsave_area->xsave_hdr.xstate_bv & X86_XCR0_X87) )
+        {
+            VCPU_UNMAP_XSAVE_AREA(curr, xsave_area);
+            return;
+        }
+
         if ( boot_cpu_has(X86_FEATURE_FDP_EXCP_ONLY) &&
              !(fpu_ctxt->fsw & ~fpu_ctxt->fcw & 0x003f) )
             dval = false;
--- a/xen/arch/x86/xstate.c
+++ b/xen/arch/x86/xstate.c
@@ -394,6 +394,7 @@ void xrstor(struct vcpu *v, uint64_t mas
      * data block as a safe address because it should be in L1.
      */
     if ( cpu_bug_fpu_ptrs &&
+         (mask & ptr->xsave_hdr.xstate_bv & X86_XCR0_X87) &&
          !(ptr->fpu_sse.fsw & ~ptr->fpu_sse.fcw & 0x003f) )
         asm volatile ( "fnclex\n\t"        /* clear exceptions */
                        "ffree %%st(7)\n\t" /* clear stack tag */

