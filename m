Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 008DC606A69A
	for <xen-devel@archiver.kernel.org>; Thu, 31 Dec 2026 08:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=munzvTZY
Received: from list by lists.xenproject.org with outflank-mailman.1553403.1724815 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBqb-0001j7-7j; Thu, 31 Dec 2026 08:49:21 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1553403.1724815; Thu, 31 Dec 2026 08:49:21 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xjBqb-0001j0-4Y; Thu, 31 Dec 2026 08:49:21 +0000
Received: by outflank-mailman (input) for mailman id 1553403;
 Thu, 31 Dec 2026 08:49:19 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xjBqZ-0001ir-Ls
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 08:49:19 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xjBqZ-00BV7H-2t
 for xen-devel@lists.xenproject.org; Thu, 31 Dec 2026 09:49:19 +0100
Received: from [10.42.69.11] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b3616a3-e002-0a2a0a5209dd-0a2a450bc2e2-42
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:49:18 +0100
Received: from [74.6.132.40] (helo=sonic306-1.consmr.mail.bf2.yahoo.com)
 by tlsNG-42698a.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b36170d-c87a-0a2a450b0019-4a068428a593-3
 for <xen-devel@lists.xenproject.org>; Thu, 31 Dec 2026 09:49:18 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Thu, 31 Dec 2026 08:49:17 +0000
Received: by hermes--production-ir2-7c4859dc89-l8wgb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID d82f679c484f7b4c7faee21904850dc6; 
 Thu, 31 Dec 2026 08:49:15 +0000 (UTC)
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
 t=1798706957; bh=qcIDmoZ7yYD9KriHETYc8cTaKsAI6DJcbW6/qFlnELw=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=munzvTZYvYjss3ITM7N+EJySodWQuozg+/Wu77tun7NBn+FUwbP0j85b/EcbiVNAvs6FHw4bknO
 wRNeYfxvc/KkENBe1ZKgT/saMJJE16fgNnh2OfhaD7eztQX5LicMm14+qlUwb0Rg4+a241l8kk6a6
 IXLQkcVygyYR7D0G+D3zuMajEpNaTUKHhSMGSqAFmkXJzkItos5fIeky3AobzxWoshVCHXtO77WFg
 TZJARLGj8JIXoHtQVrX4Pm+/PlNDEyjJxOWgJJEF+f3HqhUkm/g8+41P7EmeJL5bdFf18fe6H2ERt
 yX1skF0fNalnUPNsjnqf3KJbb9+x+yWHraig==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798706957; bh=o2Cmo3/2pWZpFwrNZT8gHUb/5bqjy1wW8NA5KAfviSo=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=kS6pY/aSvRB6vfjsgbbzH03UXGF
 RZCgkyeb3GXG0peJYPGWpCwzJzjp0kfZ8Dg8a3cdEQKzXi1v1h36U9qTQ0Ow5XvV+d0lrA77GN09g
 DGhwtHpJYrxCkhq26EK7pghZgIyodWj5cJroVoHVuVgCrzD6qwNOyptSZSD0GnhZuHGWQff+7DlET
 RgUn8Jthk57SkZL8TELgYoFh97QoM5KVfVsbvxUd/NPENgIW+hlresly8DkTKQWqjKQVbzK5h9y8z
 IdbvMJhRODMtO9rtASUs2QYsQt8P8oGlLi3YyoJoKowAfORYU6h0Cao1q0clbkLvW4KOQU9U0y0ks
 ZLzzjvw==
X-YMail-OSG: AX3f9TEVM1liB24ToqCrLOvd9nJOPdYtMt_Em_BTLruvjyZs9nnO3TjDpp1T6i1
 oYHePRcwDpfx0Br20f5VyZd2FjYLA.buiiFB7lUy0WAwjei6V.H2rG6xrTa9M7LtXgspF.UIuefk
 yzYf6U.Fh_EvnGwT5f9SlkAOTHDWE4Ft9aGbRlnC.7OV_6yfit0EGDu.eO2Rd.aSrFwJ5KUqkgKS
 SkIKKhm3vElqVAVBHi2NeZLiyAMfolX8KZH1gGPnAZUQCSqP9totD.Px6WmCLi4ds9FNuWYna6Z0
 8ZuCYqTHpwfPkTuYUYNAbvI.O375CeV3VbKQweI8ut8Z9WlLw7O4Fw5FoUZ.bPnDJ0p39C9Nza10
 3EUb37240rPaWEc0smMGR00gJgy4goQV00g_SYqHv0ZDzIIeIXPLN_7KJLU5P4UQQefaCLDewQJZ
 44X2Jsp2pt3S37omRPpFDvkHoQEABvLxTXFF0xKj88SYRfRZ9bgXX2k1q_LuTlAlIBa.zA8yH4Hc
 2YYY5XQfIZzoOJIMApoq1wrjPbRafBB_akerGapDAPs6zxY1P_aUAEhjzTNfUiV8UgoahlZyvIJF
 vwXua7QcbU9BGTFbZqlsHBAbQW9tuJ8Dw0NpOR59PHtxJazYK1m5TN7IJ_qDSZr86wdnf9s_jYos
 S4XJnCgIveQ9pGOUq31yJafe0VWJ0u.uxw3OFMh0XQZ6nhNM9t4izg7jh_9voYjgFtJ8Z.jOyaos
 RL0t0OokI4NTofGCa3mZitwR5joSyF7NcGsi1piQiW7aPAWqaFLaHxiq9MtRCJ34k3NR95bVb7eH
 tY86p5uzFCs5m8pl0U3uNhEaHovN4FPAw2GeaUhC3zMBd0DfH6BwyJXDzjBqDfquqP8YjeaEVu7A
 Xm1..NWgob8fnxCjNu_R2P871vB0QXfL_Kikn9a2BtwT366GIWCHDM3xt.Zh3NoXwI24MZM6RVI3
 IYkXXtdhjWHOLtCZZFHqoLGJzzFQ7VO.rqp.11mKE.nwb.fbwvWWNim0mQ5SdJk_j8W85hRBCt6B
 zFQA4dcnWm3c_ZmX3xMrjjVaoV0ZbbQOVD_Ulv8WbbFQt7aGx6ChNF_rw7O9LsceuhUIpAo8z1UN
 optMygIIY4EAZ_PIjw6d2BnB0CT6f2T2xpYxPqCbNpXfDMWGKWSg2_OV83TchcLm3YxARTj7N7G0
 jvJJov_PRJkTv2TySpKxFIs2QNXo_K7ECdClhDHwp0.PwX8HFNNb99tn5jNWV9OwrebSLrFZc4KA
 oDO_YFRhu48tTxM2nfbjr4UHJNrTznQpaaY1gUcRDtSgwRC1SxkkNXhPmIrLn_vOrghIaPbIgPqK
 kGC3qJeBd4vlO8aRi42WzJgXuo1_YuVTUvSkEB5byL.47rOZuQOdQbQxAK5gwupnlcA5gupCa6sG
 Tf7_QTtubxzsIwVb_BfEuSkltYNWCJa3QJokIHAI_k3iNCd47U4DMXbSRPHuRLRnZDqosqB3_T3i
 X1mVW5ryy7m0V1DL2tq_bRpBs4RDh5PNl1AwAv8_AmUy9KMK7eFQIV0xgWLtMGlSrsQEhXuJ2fNW
 TZwqfU9CguOgC.YcPITMTt1uh9SNvh162L4XLMSu8h24x4XkjWJD_fY.pRcQ7s7hzEBrc1fmzLHY
 n9yJu9NoroxOuuUj_xImphMAJsocXsiwG1Do5pXKwIL7_kDp80ivPLLX82emjxjWy4DsxJy34Ngs
 537OrtrnN2c4uXdSBalsWA0WZA9ADpVPq.u8Z_QMkWPaIncX4SyBTRCvhVMqbACQQr3YAKf.aJeo
 jwiRwjRpJ_oKxLHniSV4ECZYaHk3HeyBOSSHsTVu2exniBlg6bK.rARvgeZKqq2KFD9T.wSO_KTM
 Q01EqMATAmZey4cPw7.sacagMmD1k5ZkRkmQSKZq.QSG1B4AMPNl9zYm1PppVLvZj1_AayYYGiaa
 YuclPVGtFolgKZ8_lDObnoTlSDh0vNuDNMDCi4XcOk6Tbup8x8cMW_0uapLP.KkXkxbqzo3VU0B0
 KX0H_Tpsx31VE5YWMHmVXRixYU_HfZ84lCvvXPfhziN4qA6jTV27Lk1nfonQNlhZs0JCYGSyRCwR
 CXVTubChnbV2mni.XVkcEK2ymEstUFaSw7qK6FUFUdO.0w2cxBEGlkglAP4Y.HZiRV3m0QiV7f23
 5JYPlrHc4ww3CZ4fMR.ukw9M2Ax6Y64cmubnRD6SDaOitTd5CweY0wg3m5WXvVPnIzIw6JvEpU8O
 dXuQYXqJDPXjnVMskmyDLqSnjPY30FCGIHB1P_zWTrI9Zw29DnbKZkvh5eZJUIFg-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 8356a442-d11d-4464-a8ae-b1d0e7a28bdd
Message-ID: <2f3684ce-22d5-465b-83d3-29e38b7abe24@aol.com>
Date: Thu, 31 Dec 2026 09:49:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 13/39] xen/riscv: implement trap redirection to a guest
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
 <7554d953c51acf24b405678f4d38f401cf8c06f5.1798106449.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <7554d953c51acf24b405678f4d38f401cf8c06f5.1798106449.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-42698a/1798706958-F597664D-5ABF8914/0/0
X-purgate-type: clean
X-purgate-size: 2028
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 24.12.2026 17:12, Oleksii Kurochko wrote:
> Two kinds of traps can't or shouldn't be handled by the hypervisor and
> have to be reflected to the guest's own S-mode trap handler instead:
> - Traps Xen takes on the guest's behalf, such as those taken by the
>   hlv/hlvx sequences Xen uses to access guest memory.
> - Access faults handle_guest_page_fault() injects for a guest-page
>   fault that can never become an emulated access.
> 
> Implement trap_redirect(), until now a BUG_ON() placeholder, for that
> purpose. It makes the trap appear to the guest as if it had been taken
> directly in VS-mode: the trap information is transferred to the guest's
> virtual supervisor CSRs and the vCPU is resumed at its exception vector in
> supervisor mode, following the trap entry rules of the RISC-V privileged
> specification.
> 
> The implementation is based on kvm_riscv_vcpu_trap_redirect() from Linux,
> with a few deviations:
>  - The function reads and writes physical VS-mode CSRs, so it is only
>    meaningful for the currently running vCPU. Instead of taking a
>    struct vcpu argument, it always operates on current.
>  - The MODE field of vstvec is masked off explicitly when computing the
>    exception target PC (exceptions always vector to BASE), rather than
>    relying on the hardwired zero bit of sepc to drop it on VM entry.
>  - Assertions document the preconditions: the trap must have been taken
>    from virtualized mode (hstatus.SPV set), and only synchronous
>    exceptions may be redirected - interrupts must be injected via hvip
>    instead, so that the hardware performs VS-mode trap entry itself,
>    respecting vsstatus.SIE and vectored vstvec dispatch.
> 
> STVEC_MODE_DIRECT and STVEC_MODE_VECTORED are unused for now and are
> added only for completeness alongside STVEC_MODE_MASK.
> 
> Signed-off-by: Oleksii Kurochko <oleksii.kurochko@gmail.com>
> Reviewed-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Acked-by: Jan Beulich <jan@xenproject.org>


