Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9363C606A32D
	for <xen-devel@archiver.kernel.org>; Fri, 18 Dec 2026 09:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=gojU8spx
Received: from list by lists.xenproject.org with outflank-mailman.1539737.1717841 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUKo-00082d-S3; Fri, 18 Dec 2026 09:33:06 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1539737.1717841; Fri, 18 Dec 2026 09:33:06 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xeUKo-00082W-On; Fri, 18 Dec 2026 09:33:06 +0000
Received: by outflank-mailman (input) for mailman id 1539737;
 Fri, 18 Dec 2026 09:33:04 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xeUKm-00082Q-MN
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 09:33:04 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xeUKl-009Gd0-WC
 for xen-devel@lists.xenproject.org; Fri, 18 Dec 2026 10:33:04 +0100
Received: from [10.42.69.4] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b24fdce-8faa-0a2a0a5109dd-0a2a45048e0a-4
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:33:03 +0100
Received: from [74.6.129.83] (helo=sonic317-28.consmr.mail.bf2.yahoo.com)
 by tlsNG-ebf023.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b24fdce-b57f-0a2a45040019-4a06815388e3-3
 for <xen-devel@lists.xenproject.org>; Fri, 18 Dec 2026 10:33:03 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic317.consmr.mail.bf2.yahoo.com with HTTP; Fri, 18 Dec 2026 09:33:02 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID c5cf9d6cb855197bf48da07d4c95b276; 
 Fri, 18 Dec 2026 09:32:56 +0000 (UTC)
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
 t=1797586382; bh=nyiH0FTdv2xw0l2vgY+gGOVd5D0NkEdHcwOW4apcaV4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=gojU8spxywZ6PIXLywltLBptnzpek3SSCxQpyrdPfk2PyZVB861MmLo9hjSIBDI31fE6ARxJ1ca
 tKTbyTMUhlJ9eMQvwkK2F7NkXe1SHYgvrC/2meVhoTmK1JlufZkrnvBd1pw+RayB087b88z7O4WYr
 Io1e2EWjtBLFDHyUVc/nizndterz2kbOZQSV0Sd9/BtGIUDT1y3OfeUA7VjRqKleM+vgRNSX9hOvr
 urEn6CYZlRzdEEW+zfiUH2FLTayiB9PnhdkuIVZRjpETvRDGSkw5CR6AS93+sejUgl9SdcZniwnNd
 IOqQHwpOddZzXumOzFMlKlGRFDrAgGJIqnLw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797586382; bh=CHpKeBUKRHA5D/8jP7sj5x0R2XyDiEuTXiqdi1hGT3U=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=akWbLtaxZuUwkiH+b76bTX/lXjJ
 eILrZ+rX98fgJMM3hiPEE1huC9iGslWvItiUXil2Cqu0i69WeohQ2d4Bx9hg6S+kmHJTsxYKXn/7s
 Ua2gDtpnOBpG1Z30hItqa0hsqja5zrLojAn4D/WNxu48uq7+z/hQxyhtPafgrjkRvzzR+eIgSNui7
 xOy9ymqiQWwsOoA9AtHGhXEilZ2w9eRHyR5Gb5TkQnW4QP0EfJAxfR/AX4ZWroRcDFL0nZDK9H8sZ
 khBwIO1WWmkK6u+nqrsF1uuiyDkOPSJu80fdDGfveAmXp6OR7qKo3aNkceQUNQi4ck1yUlU25QRaF
 1gqyV9Q==
X-YMail-OSG: 2Lgr3hYVM1lKmXJvv7eXypEVzJ.34_e0wSBombr7D3bfUZhe02Kxbqq8PuLPL_k
 jQsLJyJTV.pvMOiAqbsMjgj.fmVnn87Ss9AAt5F2yLs3f9YYSOVAHKc_jjWIetlhkga_taDjY9yG
 oOQcignWGq2LLc1h4rqiW5tNpR5SHstoGVDA_1RbHDA4rc_ly3vbRrgJRg9tZVutC6y2N_C1yavo
 2WEhliGd50vHbAW9N8CL50qQcymA1knCAwU7y5THJMZ6gJ9fWnYRfSA6ZMdhvoiX0J5uPkmWYt8z
 7vU9TDD.sa8qcM8wzs0I2Ioy5OeXV0Bch8fkaspboxpB5VQN8vVcejMmhpqZycR5jgrPD7fslZrF
 Vipm9QAtkpPxOyj0nZNfn2PUaFH_aLbYdiYOHq13N941HhozqsAT0H2VT850N16pH7Zw9t6TnjwC
 Ft6_tW8Y7nEw_sfXz.jqi0nbYjCbMZdvPe2D2L.zKGqLZ8EGOsVWCTK0scfIGE96weZSyGGlRxGV
 WQpbMmG3YtMrW08N5hEOxUwQLKztlGVOLGpoigRj7UWG5O5LRD3QrCP5s8s9tkPinj1OILpPRF.p
 JqU63rYEMR7_VdbA5GxgOnyyFoCwUGSCQn021Hf3az5qrWzh8RXvn539OUjTGTwITuJE1f.E1veB
 z1lhr2Z5CjRzgXiFKBdmX6eSE4FAnw3i4aHKlTGVHMtdgUeTCz8aGkKVpRawE_MMuhZgQ_.eyq2_
 FT73gYZGy_HCXDEetfYfmfdxt0B3R3cAwzCvm6WLmbndatyo7jABw_4O5Y7OxAJZcEI_BbHPn.5x
 9fn.R3bKJraeimNZje0OvXq8J.LVvDCencpw_36HMEwkTQS.ptjxOsO6L.RuOKB1ESD62XmlM8x3
 QhUU5zWNbPPvJr0euwY1yU54kl0XCPqRmOeawHDBTYp_Nzr1VPxFYnvRuPMvL9Lvh_DvooFn9I51
 qrAHBLHy31J5C97PhxpQUnzcXoZWCh8btA.2uq53eD0y_jEdTOB9NclbO6u5Ht1HygS1.aSOCfRA
 lLdlWdlyDIP7hfFuLgtm2gzdaFub3vYgaAUcRwHYr1qCVcpY_bJwIyPVkvTWuZ9R2sICtCZ857rn
 aMftepl7wUp6JpGQEfj9luHe3DzbK_H6DtWXdajWzAv56c84IPfHtPQxUuWhPQd8UWJ9BycgvBDV
 XekXarxlXSu59YPLzova7frqlTdqIbocxOTn6VEgr67sJu0hVPTdqPd4wRXPRjSM0Fw2GgLen.w1
 VVxQumMjBzP5QVy2H7Ul8K1sQxzToQ89ch1rsSiTjBoqQBa86CRYSZLC_L5y.srcm8Ns2M0bFMNN
 U_WX0clCHSMWkxqE4Mlz3ugkoM.19LoMITvoOG.Aa1uzW2TzOYhMo2YUOSxr.ISbh9_PNTq27Gty
 .Itr5T65yEFyHt7cjqc0cYq4M.x0rCBA55qzhA9TM3WZhXSDw4q_5d5Qh.PP4hDXHf1qywOP4GYT
 u9MdnntBS0duSwkwUUkK0O69NsdFB1tBZyyQ5YZijf3MxIgqtcr9XrP1Bi67GmzT2FnMZFPt8Vov
 fbDlLoap_rUTTjauJnWAh09.wpTf2Lk5mvKznfydsWqv87Yp16Wyp_ZKn.DCpI4Q5UNBcWrHYFPv
 SXYnXplFtTAcnd8cCwHfb1LlAGDg3O92OkTA5hA5IgsQdq4CGjVz_FjzLVsuAPUIzo9bPAZMGD1U
 TfFKqQLiYmTMm97FTQ2Iur5stPp.WHIR7T5EMo_pcWC4MuAxfa3wXUntiXTBS581x.mn.cBH27qJ
 5wcHsu5x_lCE6RXPR23iKMec8_aw0FcyVH5hgWHnz.qxgEVhuTMzIRQGtsUinptwqK03Q8HPe5YM
 i3pinIrTJrA.BgcnjSXos6XqLqvtEL562A.JGHuCspXa84rOzh9XhRutK7ogkK1qlj.POhTBDbMR
 7LZ0qTb0_9s2oRqqBJL89yhoRkmSLgot_A4PeOOxo8ch4bxMFSO4HEIhs6fip9pmxUxTGnko2L69
 1pd6O5MofjvraZ_aCaK_.IBoKDrASECplKrgGIVayH312lRAY0CEcGFMgjR4CmjtSY1pO7alAHNO
 XTexueHhz8IwiwKET2Y9wCl39XZQfjMmf3u2QhRoGYZOMpYyXp01MG1xPqxH7XrrQbGFM.0uD9xN
 WmGTLgn51ol0PPPmZAATU6X_fAsLKRAb6gTnhVxmrTu1ZPWUzoguZSNRumG9nyaV8tRPXgUsEsUI
 qC2LX_tn2rgNuKMo0MuV4sT.gUPO7_lzc.fMzlzm6ASNvAbGroIdUJ7dbFTGIfQ--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 5f0868ba-ba8f-4822-a059-4a37eda0d634
Message-ID: <8091ae24-39c7-4ccd-906e-6ff0ca6afe26@aol.com>
Date: Fri, 18 Dec 2026 10:32:54 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v8 3/3] xen/memory: bulk-copy add_to_physmap batch
 entries
To: Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: haseeb.ashraf@siemens.com, sstabellini@kernel.org, julien@xen.org,
 bertrand.marquis@arm.com, michal.orzel@amd.com, Volodymyr_Babchuk@epam.com,
 andrew.cooper3@citrix.com, anthony.perard@vates.tech, roger@xenproject.org,
 oleksii.kurochko@gmail.com, community.manager@xenproject.org,
 dpsmith@apertussolutions.com, xen-devel@lists.xenproject.org
References: <cover.1797310505.git.haseeb.ashraf@siemens.com>
 <20261217075036.173978-1-haseebashraf091@gmail.com>
 <20261217075036.173978-4-haseebashraf091@gmail.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <20261217075036.173978-4-haseebashraf091@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-ebf023/1797586383-C0EDEB50-494B8743/0/0
X-purgate-type: clean
X-purgate-size: 2131
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17.12.2026 08:50, Haseeb Ashraf wrote:
> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> xenmem_add_to_physmap_batch() copies two inputs and one result for every
> entry. Copy a chunk at a time instead: stage the chunk inputs, process
> its entries in order, then copy the results back in bulk.
> 
> The XENMEM_ATPB_CHUNK option controls the chunk size from 1 to 128. It
> defaults to one, where the guest copies, processing and preemption
> checks retain their original order. At 128 entries, the buffers use
> 2 KiB of stack.
> 
> Guest copies are costly when Xen runs nested: on Arm each one translates
> the guest address with an AT instruction, which traps to the outer
> hypervisor. In a nested test (Xen under KVM on AmpereOne), a 128-entry
> call that maps 128 pages took 2067 us with a chunk of one entry and 128
> us with 128 (medians of five runs of 1,000 calls).
> 
> With more than one entry per chunk, results are copied after the entries
> are handled. EFAULT is not transactional, and partial-copy ordering and
> overlapping-buffer behavior differ from the element-at-a-time
> implementation.
> 
> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> ---
> Changes in v8:
> - Default the chunk size to one on all architectures, as the batching
>   helps mostly the nested case and the corner cases differ (Jan Beulich).
> - Share the space of errs[] with idxs[], which reduces the stack use at
>   128 entries to 2 KiB (Jan Beulich).
> - Increment i once in the loop, and drop the test for zero entries with
>   its U suffix, which is not needed any more (Jan Beulich).
> - Drop the INVALID_GFN check instead of keeping it in the loop:
>   xenmem_add_to_physmap_one() fails such an entry on its own, with
>   -EINVAL as the result of that entry (Jan Beulich).

Apparently a misunderstanding - I never said the check should be dropped.
What I said wants replacing is the use of INVALID_GFN here. And iirc I
said to do so in a separate, prereq patch.

Also, when you post new versions, you may need to update the Cc lists.
My email has changed recently.

Jan

