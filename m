Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C581C606A336
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 09:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=agVf1iu5
Received: from list by lists.xenproject.org with outflank-mailman.1546311.1721265 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgICW-0004Dh-J9; Wed, 23 Dec 2026 09:00:00 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546311.1721265; Wed, 23 Dec 2026 09:00:00 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgICW-0004Da-FI; Wed, 23 Dec 2026 09:00:00 +0000
Received: by outflank-mailman (input) for mailman id 1546311;
 Wed, 23 Dec 2026 08:59:59 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgICV-0004DU-Ew
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 08:59:59 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgICU-00Fapx-S3
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 09:59:58 +0100
Received: from [10.42.69.8] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b8d70-2eae-0a2a0a5409dd-0a2a4508a644-36
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:59:58 +0100
Received: from [74.6.129.83] (helo=sonic317-28.consmr.mail.bf2.yahoo.com)
 by tlsNG-c1860d.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b8d8d-f659-0a2a45080019-4a068153b625-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 09:59:58 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic317.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 08:59:57 +0000
Received: by hermes--production-ir2-7c4859dc89-zhdpz (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID cdc3f9cfb21807ead0ef7813e36fbb97; 
 Wed, 23 Dec 2026 08:59:54 +0000 (UTC)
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
 t=1798016397; bh=ZltvwctWG9tndsUai3q2wH2B7e7srLJcQF2ZgesS6J0=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=agVf1iu5iiRWxsakpW9TYaXylcdHna2+WDRSELvikcgeJWRnshYRFt46jmruWlb1/EWL9VROvY7
 865xvG2STumv1dpAIz5I87A4p6BnkPFcl8DroQRJmpqIJdGfKPh+0NK8zmL1zuf0QZuIdVpTkuiFf
 EXHW4PRBhgTEYbd58gHZHZ6Yvybb1W/p4UXP3je4QANyf8v5Qikq3VYLxLNHX/zpC8F3O/B8DqgTA
 ferg8vN83M/wimU5mqXT3stgKkLYXx+e56kYIeOaseRy55t37Eo9e+4L13tM77pNyVN/3t7IAETl1
 FJTBXYADc8ao2RfxfFc9SS/jUcaPjmjiR/8w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798016397; bh=AvGG9SEKC6O0tSWMCp5hDNqRyPCtLflB9W3ANkj5QHU=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=uJbOSYBcT6rkJTg1ZYCGf0B8AFW
 fqr4q6O7Q0dgANr6B/cB676cFg6W62xcrqvMzePprjCAYzqAg41j6dPpLtMDJqqG/CDr0jgR3cdaF
 YsAYxb1PgFXBaT9cNd3/s75sIbnxGAFeL2AngZsCL8UB9eaevZn4AvJIvfAoU1yKkEF0gQXB/elFQ
 1+0CZ5Bsm8KV03iegnFpUfTKe3gdkR6jHfSZi6CduJxcjtBUUhi2I6aIEF5lkNICtUGAUpiRZbEew
 cuaAKxJ5H/YlBhnckIDUNsHE1SGwn8Xww+8kmFdQ47XeYdgC2qvlVIZaxOQuKG00C/FRPnqzT2OVY
 3VYBYjA==
X-YMail-OSG: KIuJ4IIVM1keKh3f4Xc0fp34HECNOJjdiOcHgMqyiGP060SpsUc1Ssts14G7lEm
 aGP5qqZ9COZ53yPy73zgioy4kOkETbjpxfzqnqoC6vzB.MILPZOLyNBcTRhzUJllFIZS1YdOcv0l
 2ZQADOwj8WDepzjmKtUkkrG_tdEN.vgRy_YQl3X4.0D6BHP9V_iQqty8UV7uOGApxGgkb4l2w0xY
 LItho_t115syPZbp4e3csU.DiZXjky_BzOlCecIbdTA7ev3z.uI5hWxsihKpU.oT3M4Lzj8oV6I7
 mbVEdtnaIG376dFR4_ExsaQANk4FqKwvMtuxN4pNuAA6MZ393T25DZ7kxLCR2SyPw1tV7sOUqnMo
 gOsjdmF5hdbRmXQRkJwaNmkM5KU4VM.7XZbAHDkuq2z6.ICs_BonJwkXsFH0POCDJhKXo6DcLequ
 LEc4f_lp37YXacYh57HyVNTCar.5sc2Q7kNtXGX9wjl_8PpCns_dRen84ZBvECydLg_yKT.4WOqv
 yk8AACfQQziUKigFTj97q40VeBCnOZpXUAdA5yHAYXZZYkHc2.qoS9hVXKOWLIpC2zo1DDUR3XPT
 dScpNmnDDws3IGwyf0KwBwB4sm2vTC6CdApm2fulAo8woTP3sxZ71uwKM0fqSNvEEpYowYAOeQqZ
 INvSpwsaod_HFMIbBBdGUFbhT7506kwfYq3jWl9OHjnMwnpTCu5wSFu96aKNtb1Aphj0tpTomUBi
 Cls2_Kk2w3as82Hup1QpABYjuoSHmYYowUHR5XjYwrOaq3f_mVx3nJo7xiTL3z5DQUlVrdIofpob
 Kn6O5G3jusSczjNm_Vj434zMcdwKqEv2RC1ZEOOF4pTlX.mW1N_KZ6UuOX5eEUMO3G_lahVoz_1X
 wrwlIwEdfXFx2GbchG41m1v8nDQLJ5yLUxN4e0OXwFXWzx69gxBD.avyK1guR81jj3WUoRBeFJfx
 bAFMO067f3hFjlsPCSvSuHgqVNLIxc_w2vntcQoEpIwcGB.Xc5RDTsIOgP1un2vigw5K4BSgu8Ey
 xQcQu6MA.JuMnS4zsR0bqk3Fl9hwtzl599DfJ8Udi4OTdZv3bArorjIi.g_Pby0lPMqz1QUKSqE8
 WCfkAqT_OKfhbPbOD8vaU7_eDMcEHUunVM68u3dL4zv59RspaKWQ3wdaagmKZshpV.uxfNcs1pfb
 kmBACTH5aw8bXmcxutBgHyYebqxWKCCSLj9r.8D8PnRi34bhMj.mDow9RfYcC4FFduRsk4HeFnvh
 UuJvFAGVduIWKr2kdjGeZdvlqX6Fyqm8kfKhC1uGhtyXIk8Yksyliao0gdan2Y42LIgWJv.HRIYE
 ahI2efCUj_dKEcpqnyuXqhbD72ZjrnSVXU2Dfaw6CHvg1fUJdmI8rIFviNc_VPdhaBlqwflmeKsj
 9It9sY2wpvqRH6_xdQtVZsqUm_SnOAAvBG9glyh_G26634o93Cip.TYBX2gqajcFp_aZ9iO1c7vq
 BpyWt.VosHWer_iCKV0fTpXm.My20u5XXYgkfn9qneNsPAF5hBH30Co8fEb27Ew4Gk2khVfHoKng
 .BTyOOoBITIRIHgtSecL_QBERjUXlbW0xAb0k1wOSggrXrKtKttuGcHedKXfmgQIf62u7dLig4KH
 R1U2tIYW50fW.bbkMdzvXqOI2DMEeNWZITA8kEgktZTxPvG2eeOtb5hbMi64aSC2YPFE_bM2x4Yo
 XM3jgRcD4Lko5S1IBg8z1fcY23tTheecLSyTSbzElTls2shd_.DS5hj42k.LOJ26UTxsV4ZilalF
 9Qag4C8WG2OULLHU6ePcYADXYj5G5THBIS4zuXY_nWKlvgvYAWKLKvXkMU3aKcQEOtrbXht0B5X6
 N7stbM1uRT.ud4HILS3wwj4Ptl8dKCHefJOGtrXGwQ9wp8lW.vqoVkJ6J5P4VUN_B5T0KxFAxHlT
 50DXFwPeWzh2ouxTzAGC3R3GaHkR.yAWPqNwOtV7YN9JiP48B8e.2ro4nsGo5hP1DvapHHHTIxzL
 eWxuDN3WmXHtnd0VyUhnoRwQKYxtFMomkP.RGZ3.pJxwhwqMgn2QdFAygB7Rie6mSO0Hpi0XD.3B
 wemDxdbd0qCZeKPS12Kf_Ej3dSWzupCTbR.ARGbBE1uL5ZTdQZPElo_63BBtKIyPpX_OGv1sulC4
 wzJjjsAThTNrLj8kjW.5ar02RZu9h45qQpMguX1kIGkNH2xApVF6zag4wGWdoy0Qt4elzVOOywu7
 XU0uQcMMrqUctBdbwDwOwbxjeAo3T1eeBcAUBBJELQdsdK_mRovLWoaPcC.9NbEg5ZHdr
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 611ae6fa-fd43-4db5-b483-889709fe4cd2
Message-ID: <0429465e-c288-4a8f-9042-7c1d02cf475d@aol.com>
Date: Wed, 23 Dec 2026 09:59:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [XEN][PATCH v9 1/1] xen/memory: add
 XENMEM_remove_from_physmap_batch
To: Stefano Stabellini <sstabellini@kernel.org>,
 Haseeb Ashraf <haseebashraf091@gmail.com>
Cc: xen-devel@lists.xenproject.org, haseeb.ashraf@siemens.com,
 julien@xen.org, bertrand.marquis@arm.com, michal.orzel@amd.com,
 Volodymyr_Babchuk@epam.com, andrew.cooper3@citrix.com,
 anthony.perard@vates.tech, roger@xenproject.org, oleksii.kurochko@gmail.com,
 community.manager@xenproject.org, dpsmith@apertussolutions.com
References: <20261220145229.482298-1-haseebashraf091@gmail.com>
 <20261220145229.482298-2-haseebashraf091@gmail.com>
 <f7e3cf58-a721-ad94-f922-d82ca4fc6cd3@kernel.org>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <f7e3cf58-a721-ad94-f922-d82ca4fc6cd3@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c1860d/1798016398-CED4087B-8A12EC76/0/0
X-purgate-type: clean
X-purgate-size: 3660
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 03:56, Stefano Stabellini wrote:
> On Sun, 20 Dec 2026, Haseeb Ashraf wrote:
>> From: Haseeb Ashraf <haseeb.ashraf@siemens.com>
>>
>> Removing guest pages one per hypercall costs a p2m lock round trip and
>> a TLB invalidation per page. This is expensive when Xen runs under
>> another hypervisor, where invalidations trap, and it prevents use of
>> range TLBI.
>>
>> Add XENMEM_remove_from_physmap_batch to remove several pages from a
>> domain with one hypercall. Each entry receives the result of
>> XENMEM_remove_from_physmap. As with XENMEM_add_to_physmap_batch,
>> errors are reported per entry in errs[] and the operation is not
>> transactional, so -EFAULT can follow removals that completed. Entries
>> are staged on the stack in chunks of up to 128, and the hypercall can
>> be preempted between chunks.
>>
>> On Arm, each chunk is looked up, referenced and unmapped under one p2m
>> write lock; a missing or duplicate GFN gives -ENOENT. If the removed
>> pages fill at least a quarter of the GFNs from the lowest to the
>> highest removed one, or on Arm32, that range is invalidated with one
>> call of the range helper. With FEAT_TLBIRANGE that is one stage-1
>> invalidation and at most four range operations. The 128-entry chunk and
>> density limits cap the range at 512 pages, below the helper's 8 GiB
>> whole-VMID threshold. On Arm32 the helper flushes the whole VMID.
>>
>> In a sparser batch, and without FEAT_TLBIRANGE, where a range costs a
>> TLBI per page including the pages that were not removed, invalidate
>> the stage-2 entries of the removed pages one by one and the stage-1
>> entries once, with one VTTBR switch. A batch of N pages then issues
>> N+1 TLBIs, where N removals with one hypercall each issue 2N, so a
>> batch never costs more than the same number of single removals. Arm32
>> never takes this path, as its range helper flushes the whole VMID; its
>> version of p2m_force_tlb_flush_pages_sync() only exists to build, and
>> asserts that it is not reached.
>>
>> The interface includes a zero-required padding field. Architectures
>> that do not select HAS_PHYSMAP_REMOVE_BATCH return -EOPNOTSUPP; older
>> hypervisors return -ENOSYS. The XSM check matches single-page removal.
>>
>> Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
> 
> I think this patch is correct from a functionality standpoint, which is
> why I gave my Reviewed-by, and I understand Jan asked to move away from
> dynamic memory. However, on arm64 (defconfig, -fstack-usage)
> do_memory_op()'s frame grows from 864 to 1856 bytes, because
> xenmem_remove_from_physmap_batch() is inlined into it, so every XENMEM
> subop pays for it. guest_physmap_remove_page_batch() then adds another
> 1136 bytes on top, about 2 KiB more than a single
> XENMEM_remove_from_physmap on that path.
> 
> Marking xenmem_remove_from_physmap_batch() noinline brings
> do_memory_op() back to 864, but the batch path itself then needs 3616
> bytes (864 + 1616 + 1136), vs 1008 for a single
> XENMEM_remove_from_physmap.
> 
> Of that, pages[] is 1 KiB. Jan, would you be OK with an
> xmalloc_array() for pages[] alone, allocated before taking the p2m
> lock, with -ENOMEM returned before anything in the chunk is removed?
> To me a 1 KiB allocation per chunk seems a better trade-off than keeping
> it on the stack. At least we can easily check for ENOMEM errors.

As long as we're not strictly enforcing the "no dynamic allocations at
(domain) runtime" criteria, I'd be fine with that as long as you are.
It is primarily you, after all, who strive to have no dynamic allocs.

Jan

