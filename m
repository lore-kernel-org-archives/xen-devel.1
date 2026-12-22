Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9563C606A33D
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 15:04:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Z44GA0LC
Received: from list by lists.xenproject.org with outflank-mailman.1545231.1720340 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1PK-00070m-24; Tue, 22 Dec 2026 15:04:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545231.1720340; Tue, 22 Dec 2026 15:04:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xg1PJ-00070f-Us; Tue, 22 Dec 2026 15:04:05 +0000
Received: by outflank-mailman (input) for mailman id 1545231;
 Tue, 22 Dec 2026 15:04:05 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xg1PJ-00070Z-3E
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 15:04:05 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xg1PI-009ROJ-8r
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 16:04:04 +0100
Received: from [10.42.69.6] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a9161-8faa-0a2a0a5109dd-0a2a4506c768-10
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:04:03 +0100
Received: from [74.6.132.41] (helo=sonic306-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-16d1c6.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a9162-195a-0a2a45060019-4a068429956d-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 16:04:03 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic306.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 15:04:01 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 92ead5665cf0a4ae6c5ca276ad9ac0a3; 
 Tue, 22 Dec 2026 15:03:58 +0000 (UTC)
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
 t=1797951841; bh=ps4+IN5AU36aRp0VoCci62vMgD62NupRzcIbdkDzzl4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Z44GA0LC+sjwV1262dK5hbBcq3WFNGWpMkjKRUUw5ZyFkf1ewzLah70dbTXqTk07XUA312z4HBg
 esk9p737SEJKEzol7h4ro/Xezn2DRMnjrSCkP2AkpmvXFlbN/1fsO/GmO5dvleETLo6L9oWnMh3ge
 7mBBKr9c20rSLiNTZaKomehPZaDvlB5MBH9bPr+5vDsLqzBAf72aga9YsA/XKWBncgaFpZDaqNtuL
 p8nKkiS72IKf2S+Uj4d3hsa5IQJy+Hk9MQT7wsOzSQL2lgJO5DkchHSPIF9bzlJDtv/3d275DFEcS
 aMTxk8dWCc8u1Oah67Xnb7XgYglK+NBwU9bg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797951841; bh=L11j3ghO0tRc5JUd6bfM+yUcCmxB/26ihhVmv6F1xY/=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Bwqupn01TswkEzvHC1OUuP/98bD
 fo35m6uekAZ/3UBYUaIhV1nyrrQtRHAyrPxYjsT76jR5S9U02Lvb/LIlB8tCRorGB3z3QPn1flvUS
 PffXO4Em0HmdYkFms6gJCFElpFNp0rFzQO8/6b3/k6jfRwZhpK8P5yZaOxvq/iSwGnGlZ0A22FBGi
 AFAoBzw6Bz5xZDCNaLxUWfiwY8LtE4O++UoJvzX7e9upvS0MIDJCn7bjqb+B9A5Qqus0lM2DRa7hD
 8jM1sRz1VBmoFtCzhcp/mnlGD32sy+rCPFeeI3zCSqIgxPhmsypvLj3t84RC0HiO00n/EZjgIYH5v
 hHarfOw==
X-YMail-OSG: hecIHQoVM1lPFiqP8Ej.ipttyXR58jGXeNkaRoVInGfgvmpOOrqKLmei7YHxZnZ
 wZzpVEnv2_T419OKJQXXvYU2boMPryeb8Jip1Hfa7RWk7M6oegQJzu_cFzaUgFWqgGw9N6rWwhWo
 PDdXDvDwnzkYeIPbtydrILtBvjgvMPZeBbyFj3qBRZ8MTQVGzZXOihfoWV7_uU2KIg_uEG0f9Kny
 SWLUatL5jyltpTgVyOw2O0aIjTZG4Q0tDppthNbW.zPFil_XGDUjfuMw_LivAdIQx59QEkYz.TyY
 IH97IichC5JEXA8k1IAJLo7Xin1V_kGOVjYUl6.U5OrI0kuA1E83IaoS7C0dCOldjzbUHTqNyjmt
 u0GwSYcZDmHXSZJzQW63gP6scaFEeAzfCWCDHUB7kbJs7JpBIhS4l6qsh7CPnPm7UOLdPfddm0mq
 iDdC7TT_o0cBeC4iEAJnQk2jAWypXiZ59QlaRpJCusDSuTLyxc661is19kDBjflz7BwjfDgfsGqG
 I84QnP3rZoFv2evtlxg1yY5pkNKqywj7DkST18fhPNvX2TKaCtz_hfqDmLUdDfQvi2Lv4TqKcqLv
 aSxqxhCIfOqSQHBPXtQjGdJqviy9L0CE4Fn6X09d66bQ45tSb2A0q9Ni2JnSvAopO8w63SSl0i6s
 JT_Dy1jjCsEqtk3EgMd.1BQUVZ_NFlAkCY_h_JgQqIs.nC93v3JIEllGGEiiqeM7S9arbzp308KD
 KcmnQYXqU9qsFKKlVCtpR2L4clc7Yj0EncRILQ3oro6Oaw_ysM0K7n5nVXXoTquyKiU.MAmAoYMS
 mMhifvm5Cy3oAb9VCFDTTJqF6fop.Hwh6rHpCCwYX48OWeyie3Uf2S1nZ_E46Sr5DuwX9JUUCd2L
 f098S0yCDHO1dO0wv6r_OyqNCm6PP8Y1XMrWZ2WTetHOs1kcZpeSqvym4itZsQp3EOePQE_jXa8q
 Ob7udqHivDEv_pVk6CoCGkeT5Dk2bAzXJuLlIInLqEmYQzNNSQ2yLyzwF5sfEdkbSC1FLxdibqGH
 TuRorW29Cdkpy9iTiy92VGicX7b10Fo2ZqY8Ih1AWHXvKDnN5T7J7e.wAfUs3gfVWWxzSUzirLZu
 LToGI1pDS2Bmn6WWly.RKMJutslhSwhEsgyGnvc_fgXwdEz.wJC_BlQ5aSp2uX1PidOf9iaYDHHB
 SutBGDD.aTQ3q663vW4rbpJvg4LPq_rOiDwSZm1gVF4FDpgePxZ2DpzTnn6cLTQSjh0A2ITz_rxp
 0FGcTRBS0ihZeHP12l1Jqri8wG1amg74.Lhg2iOIRgmO6D6uTUeWu0LLvzTJ4pPkN1NIPvxPnOHB
 o1kNrd07Uj2rDOx9yQ3mSNP7.3zDdV1FrBDtW1JEXhXE2Bv5d4ID7sTFnodfIHpcPvSjAm9NuViF
 AS8ERfMl4FAlhHtpEBt7KNhouVKT9QX761SG8riwEWqNk9MFh.UM_7ntk96Hu3I2O9Z5GYO9NlHP
 m.xs5H9FMbS4lS3Fhhv5JItlpHLPd3q57jOgNUIY6W4L0ObdXnAdW21V0eMuWh0EbMLJjkSOHOvu
 Lc_OxK4CJylFtWBr2Vkw08hylPY8RBe6tXBnhrbAQDUHrDSOBXImFd76UPgGzTMJlmP3H7E0qi9J
 3hcAj1dFNxb91M22qSpol9zhcQXj9Hqqr_Xk0__iKkwUD6hMhXSq55sMyT9Vgb5d8lQtWDFlNxWF
 qYkycZ12oKC8saHvZwluHCjEqHKec1u5SaBIgvqog.yMcnY.GjsDq46cGsO_zjPsSUXdoGSOjnqg
 IqGOvhVSBF3r9sS9S857hvOV4XQRkpOQva5.PgtQtkVxGR9PvH.ZsjwNOEFUwgFdsm3d06buai6e
 YKFM2Q_4IO8ILZlr5AkAZJ_FCqu5FWou.6iith6YuKtKgbDDYMFc2pkwo7eRHDOdnIhScXdlEq0d
 IqUm7Mjso3tHmHmr5llHNCd_iHgbTAaOBZtX_mFmDjL0U_jFXnYT1LJjgcD17LqtKyqIt1kOOH8v
 ng7GaiVGg7PNBz2KPNYw_ftoxEc46cWeU9Uu7V4bOEKthy7sP.KfDofecJgioBkWBHsRcHKuobJC
 RHUENsVSOmhvmz4Fa57rZeo6q13afBkuaraLgBKxgxIJ_cJP2t0ebGhIumFF4dJK0qkn8TMmDVF5
 3befegFO_6XYxnzLIpC.foyDYqtDEQVcBZGehLKuqI.6tDF5JcWy9_rLUp9RjXbDPcZ7q5l7oz0Y
 eimA6ci5KWtLbSXTOrchP6oJg9dS.mo9NheUrFb6jiAaav3Ro9c5_D2dh1EF6pHrBbQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a58b25c9-a06b-4c16-868a-38553951b7f1
Message-ID: <55df99b9-75c2-4c5d-8988-f71c9b740dec@aol.com>
Date: Tue, 22 Dec 2026 16:03:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 29/42] xen/riscv: wake up a descheduled vCPU on a guest
 external interrupt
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
 <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <bc6e8e3c575a23b8e13f55b8f83bf3f8904b0833.1794562488.git.oleksii.kurochko@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-16d1c6/1797951843-F647377B-B49DA460/0/0
X-purgate-type: clean
X-purgate-size: 3432
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13.11.2026 16:48, Oleksii Kurochko wrote:
> @@ -387,6 +388,71 @@ static int __init imsic_parse_node(const struct dt_device_node *node,
>      return 0;
>  }
>  
> +void cf_check imsic_ctxt_switch_from(struct vcpu *p)
> +{
> +    struct vimsic_state *imsic_state = p->arch.vimsic_state;
> +    unsigned long flags;
> +
> +    /*
> +     * A vCPU using the s/w IMSIC VS-file (guest_file_id == 0) has no h/w
> +     * VS-file bound to a physical CPU, so there is nothing to observe.
> +     */
> +    if ( !vcpu_guest_file_id(p) )
> +        return;
> +
> +    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
> +
> +    /*
> +     * The file may still belong to another pCPU. Its bit in this pCPU's
> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
> +     */
> +    if ( imsic_state->vsfile_cpu != smp_processor_id() )
> +    {
> +        read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
> +        return;
> +    }
> +
> +    /*
> +     * Start to observe the VS-file from HS-mode. HGEIP reports a
> +     * pending-and-enabled interrupt of the VS-file whether the vCPU runs or
> +     * not, but once it is switched out hstatus.VGEIN no longer selects the
> +     * file, so the interrupt isn't delivered to VS-mode. Setting the file's
> +     * bit in HGEIE turns it into an SGEI instead, which lets Xen wake the
> +     * vCPU up.
> +     *
> +     * An MSI is recorded in the VS-file's eip[] array until the guest claims
> +     * it, and HGEIP isn't latched but reflects whether the file currently
> +     * has a pending-and-enabled interrupt. Hence an interrupt which arrived
> +     * before this point raises an SGEI as soon as the bit is set in HGEIE;
> +     * nothing is lost in between.
> +     */
> +    csr_set(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
> +
> +    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
> +}

I think this is a good example where having just one unlock (on a common
return path) would be less fragile (towards future changes). Just like ...

> +void cf_check imsic_ctxt_switch_to(struct vcpu *n)
> +{
> +    struct vimsic_state *imsic_state = n->arch.vimsic_state;
> +    unsigned long flags;
> +
> +    /* A s/w VS-file is never observed through HGEIP. */
> +    if ( !vcpu_guest_file_id(n) )
> +        return;
> +
> +    /*
> +     * The vCPU is about to run, so hstatus.VGEIN delivers the VS-file's
> +     * interrupts to it directly and there is nothing left for Xen to observe.
> +     *
> +     * The file may still belong to another pCPU. Its bit in this pCPU's
> +     * HGEIE would name a file of this pCPU, so leave HGEIE alone.
> +     */
> +    read_lock_irqsave(&imsic_state->vsfile_lock, flags);
> +    if ( imsic_state->vsfile_cpu == smp_processor_id() )
> +        csr_clear(CSR_HGEIE, BIT(imsic_state->guest_file_id, UL));
> +    read_unlock_irqrestore(&imsic_state->vsfile_lock, flags);
> +}

... you have it here.

> --- a/xen/arch/riscv/include/asm/domain.h
> +++ b/xen/arch/riscv/include/asm/domain.h
> @@ -68,6 +68,7 @@ struct arch_vcpu {
>      register_t hstateen0;
>      uint64_t   htimedelta;
>      register_t hvip;
> +    register_t hie;

Looking at how this new field is used: Only vcpu_csr_init() ever modifies
it. csrs_ctxt_switch_to() only ever writes the value established there.
Why is the field needed then?

Jan

