Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3751606A31A
	for <xen-devel@archiver.kernel.org>; Mon, 21 Dec 2026 07:49:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=dM3OYhn+
Received: from list by lists.xenproject.org with outflank-mailman.1543673.1718959 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfY8l-0004ka-6d; Mon, 21 Dec 2026 07:49:03 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1543673.1718959; Mon, 21 Dec 2026 07:49:03 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfY8l-0004jP-44; Mon, 21 Dec 2026 07:49:03 +0000
Received: by outflank-mailman (input) for mailman id 1543673;
 Mon, 21 Dec 2026 07:49:01 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfY8j-0004jI-N7
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 07:49:01 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfY8i-004RZx-1Z
 for xen-devel@lists.xenproject.org; Mon, 21 Dec 2026 08:49:00 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28d9df-bab6-0a2a0a5309dd-0a2a450aa578-26
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 08:48:59 +0100
Received: from [74.6.128.84] (helo=sonic312-22.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b28d9ea-f2d2-0a2a450a0019-4a0680549cb1-3
 for <xen-devel@lists.xenproject.org>; Mon, 21 Dec 2026 08:48:59 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic312.consmr.mail.bf2.yahoo.com with HTTP; Mon, 21 Dec 2026 07:48:58 +0000
Received: by hermes--production-ir2-7c4859dc89-fxzr8 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID a1c79bc9d6b70b9651536ce987439470; 
 Mon, 21 Dec 2026 07:48:57 +0000 (UTC)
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
 t=1797839338; bh=KkqysE8IRwXr5NNlDsANd5sorrXRrBHb07Xhlr+VNrQ=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=dM3OYhn+xY1WQoySPjq4t/qobvfv9X9Vn7Jrm9Pts4aI5CkitG+oLlEWJQ1aTdGc8jaNvQv3Of9
 d2XgcrgLyGh9Sqxj210Z0MZLW3pYnAC1rxDZIdzGr4vqQ5OP+UGPp5ZS6f1z0HdjjOHDUVPTgIsvn
 ZyfHiC3SlzDyQ8G4am2OcKbW7YYC4SjG01qqOWTf2RoeXPXOWKC2cJHHAdB9ZyGfgQhd0EP8KpODt
 DJnmAonA7y3OiEMh1PQwf2rd0lUyZnR0yVslZ+od3FdLTrTfXgajBrVAhhrrQ7kw1adC0adLC56M8
 /VV5xFQNCr9mluntKCDZknwIetsRnNL9ameQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797839338; bh=CkBtR+zNMQ3HMKZYI29IqeFWL0h3m+UKf362vJzGh7s=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=uSw+kWEorcuXWs6qfWJDRdEDIqS
 wyy1Xf0eGQB/JtFQfBOypoOLLNMoqHUpqq9LQn6CI+nzLr7QEdF9Z4IabRXtZy8TDLLdyhuzSkHpA
 ZeWjgGBhCLtD9J0TwbaX3UmfqNwk/2ppcQBpVjndrOYwZO4at2aE+hneNZ/bU63/DcduUUPSwLkQl
 1O8h9xIeMfA6jRNhtCOgHvwWA+bFfmC3ZkPOK7/+UI9JvaSvWdBVU+3iDS3fnTET7uNVn9mQQppXu
 23/wbLAlKMdqO9rvHPK7qXEhKs9UBoJcBfOggrl1dT0JuSnTUix7BzQbxETpLatwOQIS1+001EbE7
 XOWPwZA==
X-YMail-OSG: 2k9R6vgVM1nBFJZHc8vPUlyWbcORABaa2TyXYL63QYOmR_Z7o6hrmGfsYib.WaG
 OCXPxH_LQEKwap3vmpNmtwlSVxkQila_2dmNL0nV27bemhBUMOOiBbTsDs3PO4bBY90t5d9lva3q
 quAKaAc_SGdcQ4c3cGbgfTrFjy9pS5G9GnrTNMjJ5H8.aHyaPvm8pWt2hMGQCQ3HEFE6sfLvthnn
 a6S6I.oD_HHiAYsMMmGeyCKFzZqOXeHNtrsYdHaULAJ_mFGX8j5F9RExMf2AU2tYYy3tOBQ25uKg
 v.qzDQ1bjVmefUyaunJ_WULOdis72r8KiC4MbX5n_5UQFcIWRNZR1PAPiynN8XY5u7ZT95rprGCB
 JGC2ZcI828V0vI6pCV78moMM426B7IuUtuNOMv0LlU_AW57trXupFqLoz37R0J9ogfIVLbaWjkZs
 F2fkICxwpBRxyozV_h6qDsMbzcIvxXbETptVEcGLQzc8chKbrXQcshqzBBa4ZqKVYOY0.7xeRyjT
 WIMQpMi9mMWYuAdbJ8Lm8MqpSRUmMCwhKwk4BMltJ0OjdxcQFfBquKg7FwNA.5dL0Thdb6kaa09Z
 joH8Y2VVAbblS_.pkcO5F8uu6SbU_IewPgW2Wwi.84wWWiNyvDLrdKS7yujaE78VPxdSqxX2Vmi7
 odjr.2c4hHVPxhutspr70GEHMXa.7wSWHo6doD.e3zwHnIAYNHNyYIYsKnHhxb5h5q51g8FldVre
 wJvWLmxFQC1oeT_mK8NRStz5w.MhSRirfJ.6LYebHZa6uAldEe9DiEkXeWnqUqcSFAK6_v_b_OoV
 L1wQNlYni5ucXvg5QYxUj0YAeZX.xlF2iJg32cpdPK4BGegt1_i0o9yEUyW7Fa2zUYiH3H9rNLxM
 FsdszzYt7dSZes3Sav2W4UxuvQXcR9Jkb8oKzHrLhj8hivSimHUYBDQSfqdMJoUmIps3u1YLGlfW
 ptkB9OT8GrGrDRH5W0uhVB1vGn5iKJ8fEX4CyTpyh.HD3gdRhj9kl2sTmPlrFCLu4Gffd4F3K5X.
 pZBrohUC8YpIzpOC9Z8m._PQBzmAjuptGAs4AT3.svC9CucdEKpOSnHcks7Nl9fFKhbcAHYzlx.Y
 UkyBkc.jah6.mf1HIgBJ1MeV2W.NyeRoM7.b3ltKL9Lj_aEb3.01Vl8DBI_Yo9A.MUTvfhzyyk3y
 koeM3OPNGRBozoaSd2g.3ZPh8MipSvzASwM1OhDc7vJejiCrFVz4ISMoQz_Rap7dAVMIZh3wn0m9
 2SD5EyHcEY3UWFCPqbw39tWzcYFhXpPZpCspzDdiu.kdoWgzV73b57xTp2oQ0vNfJQLNWZWr9WrR
 UTTH53olCjij3O9VfGmcHkh2IPN62CxSFSzQJX4kNBQfDQEF0CBer3YU2l9DxQYfwotJOE2hMYjV
 Q_l0qR0wpeeJKCONvCOssfAU874PomYgF2SHr_aXM.iNWa4Ha9RlkMQ51z1sxbNt.hURm2Xq6Kc2
 AVYsGVEt9rIx..sjZ_m0kj7Ilauy_7ogt46bdcWf9H_Jjxry7HFDLHxFcMV7JjDfNi4lrLkTuD.u
 CcSs_yBEmkdMKjz75YlAQk6rfxPae_eaGRQLweNdh_nLj5nL5OdW2up.w7HhNP7_uLvhzUEmoEcs
 QrRMYirXTEZxjuUU1sprYG9Ma8xg.UXnladgk1x2vURQjQ1sTeYYqeJQtgEUgNsv6p6rddcb_u5M
 Qxa55sTNPlNG3im5U528tNWLASPyJcFc4zsEv2nbYlF1eRoTgKLZhhHTQu.UavxaXIh_og9vj2dM
 nsOiEqqSJF.I1l2YKq8oK1FsPtbRU3vzp2_SFJA35n9hB_26Lly8mTPk1zy7SLoKgCQYblQIbQ.6
 0HplLEtrLQ1Eeb1pempooDXk58Jp0TvaG7Ippqanz1xs.IzOHqJkvCBgaJxRKMOipvlaIeughk4V
 kYmMNCbfEstfBlY1ppZNAMNmZrLntR8bv0hH3asFsAZGx2Vz.CUMvP9TvYGvTMmOgeCoKhvg17Jn
 HvKssreJfwIe0pdbv_Ld_gYPlNEv2jv54S.XRXpCR80GWwpNsE_c3le9_i72TBN2ngEbbHcE02Ac
 9VnKe8tEdDHndTMk8s6jU934XgyTVZ29v0IahvjOtqTJXYk2lyAdOSHfnDFEuxySK9UWWf6WBIUY
 gshGnfS92dpW4zu5YPUgXJa.RqxmV2HFztXcgnp4XD1AXzj1095q7P6NKpEFy.9.RdG5vGkhxxPk
 eCcK8e.Tzly2wrqwEXHHuVtOk.1tDGZdnwVo4PEOvLUgbIX51ClA-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: c2983ab3-c4d4-4fb1-84a8-361c460374d4
Message-ID: <f2b3bcd1-0dbe-4994-b85a-e21c9ef7dab1@aol.com>
Date: Mon, 21 Dec 2026 08:48:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/13] x86/gdbsx: don't blindly assume vCPU 0 exists
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger@xenproject.org>
Cc: "xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Teddy Astie <teddy.astie@vates.tech>,
 Elena Ufimtseva <elena.ufimtseva@oracle.com>
References: <1ea6d02b-8fba-4b1e-969c-033d6a7be233@suse.com>
 <0031aac4-59f4-499c-9e6e-32e894d0c6d8@suse.com> <ayVkf1srZ2bHB_MU@Mac.lan>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <ayVkf1srZ2bHB_MU@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1797839339-512C8CFC-D253446A/0/0
X-purgate-type: clean
X-purgate-size: 2747
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18.12.2026 17:51, Roger Pau Monné wrote:
> On Thu, Nov 26, 2026 at 02:35:45PM +0100, Jan Beulich wrote:
>> For the PV case, pass domain_vcpu()'s result into the low-level function,
>> and refuse the lookup there when pgd3val wasn't provided and the vCPU
>> doesn't exist. Additionally also check whether CR3 was ever set.
>>
>> For the HVM case, simply use domain_vcpu() in the low-level helper and
>> bail if the result is NULL.
>>
>> Fixes: 61f2a440299c ("gdbsx: a gdbserver stub for xen")
>> Reported-by: Roger Pau Monné <roger.pau@amd.com>
>> Signed-off-by: Jan Beulich <jbeulich@suse.com>
>>
>> --- a/xen/arch/x86/gdbsx.c
>> +++ b/xen/arch/x86/gdbsx.c
>> @@ -30,11 +30,15 @@ typedef unsigned char dbgbyte_t;
>>  static mfn_t
>>  dbg_hvm_va2mfn(dbgva_t vaddr, struct domain *dp, int toaddr, gfn_t *gfn)
>>  {
>> +    struct vcpu *v = domain_vcpu(dp, 0);
>>      mfn_t mfn;
>>      uint32_t pfec = PFEC_page_present;
>>      p2m_type_t gfntype;
>>  
>> -    *gfn = _gfn(paging_gva_to_gfn(dp->vcpu[0], vaddr, &pfec));
>> +    if ( !v )
>> +        return INVALID_MFN;
>> +
>> +    *gfn = _gfn(paging_gva_to_gfn(v, vaddr, &pfec));
>>      if ( gfn_eq(*gfn, INVALID_GFN) )
>>          return INVALID_MFN;
>>  
>> @@ -65,17 +69,21 @@ dbg_hvm_va2mfn(dbgva_t vaddr, struct dom
>>   * Returns: mfn for the given (pv guest) vaddr 
>>   */
>>  static mfn_t
>> -dbg_pv_va2mfn(dbgva_t vaddr, struct domain *dp, uint64_t pgd3val)
>> +dbg_pv_va2mfn(dbgva_t vaddr, const struct vcpu *v, uint64_t pgd3val)
>>  {
>>      l4_pgentry_t l4e, *l4t;
>>      l3_pgentry_t l3e, *l3t;
>>      l2_pgentry_t l2e, *l2t;
>>      l1_pgentry_t l1e, *l1t;
>> -    unsigned long cr3 = (pgd3val ? pgd3val : dp->vcpu[0]->arch.cr3);
>> -    mfn_t mfn = maddr_to_mfn(cr3_pa(cr3));
>> +    mfn_t mfn;
>>  
>>      if ( pgd3val == 0 )
>>      {
>> +        if ( !v || !v->arch.cr3 )
>> +            return INVALID_MFN;
>> +
>> +        mfn = maddr_to_mfn(cr3_pa(v->arch.cr3));
> 
> You read cr3 twice here, and the vCPU is not paused.  Might be worth
> storing in a local variable?

Hmm, the rest of the page tables may change as well while we do this
lookup. Also, once non-zero I don't think the field can ever become zero
again. So the only unhelpful (but still largely benign, considering this
is debugger code) thing which can happen is the 2nd read to be moved
ahead of the first one, and the field becoming non-zero in between.
(Merely introducing a local variable also wouldn't help, its setting
then would need to use ACCESS_ONCE() as well. I can do that, sure, yet
as said, I don't think it'll buy us very much.)

> Otherwise:
> 
> Reviewed-by: Roger Pau Monné <roger.pau@amd.com>
Thanks.

Jan

