Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE94606A31F
	for <xen-devel@archiver.kernel.org>; Tue, 29 Dec 2026 14:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=aaJuxYLP
Received: from list by lists.xenproject.org with outflank-mailman.1552168.1723844 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYOr-0006Gq-8A; Tue, 29 Dec 2026 14:42:05 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1552168.1723844; Tue, 29 Dec 2026 14:42:05 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiYOr-0006Gj-5G; Tue, 29 Dec 2026 14:42:05 +0000
Received: by outflank-mailman (input) for mailman id 1552168;
 Tue, 29 Dec 2026 14:42:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiYOp-0006Gd-NX
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 14:42:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiYOo-007JZB-Ri
 for xen-devel@lists.xenproject.org; Tue, 29 Dec 2026 15:42:02 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c6a7-02d0-0a2a0a5309dd-0a2a450995ae-32
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:42:02 +0100
Received: from [74.6.134.41] (helo=sonic307-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b33c6b9-be1a-0a2a45090019-4a068629a1e1-3
 for <xen-devel@lists.xenproject.org>; Tue, 29 Dec 2026 15:42:02 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic307.consmr.mail.bf2.yahoo.com with HTTP; Tue, 29 Dec 2026 14:42:01 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID f8bf1380b7d5a15bd115d4fb9dff93e1; 
 Tue, 29 Dec 2026 14:41:55 +0000 (UTC)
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
 t=1798555321; bh=AVPdFZOz4WCW/9dEGhaRzCoy/4NdLEwExib2kGM/Ea4=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=aaJuxYLPxORz6VYIwOvqUc3xalexHK9rxCBjVTs4IuMznt0elZ7GgGNI4SSB0etovgTMKFMndZS
 p57dYPrsSKECOfNuZgBZ/cx+ZL42lCb7OEAKNldJYTpOdxYu08SyAf+z8r8PBeMxJI2j7U4vqOBeu
 7idl4zC2qbD+p8oea4BnEuhnI70eKXM4IXD/2qSPU1ODU/A6v6y6bnOnR05B59DyUzNxC5fTSHPco
 LvNqh8VqyTQQcGRhfHRpB8+H33jKkCFlKV8uWuKas9Ykv3MVov7tFiBcWM2NGaN7Y6FB5fizcAMBy
 iqSdHZD6ybnXAedeT16OH7MgbFxWDP/DIDPg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798555321; bh=VNtLIaRelYaS+iy/fURkPkCxU73Qyps+ZhnqKK60hlx=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=WecGS2bCaJDubdxs1Yk8uXtuKvH
 Y+rc62g/P0GXdDcIkMEZmwOQbkhoOXysjAM7kkNZqaiuXnOLWbt0AnnST5QzIUUP/eu2iH134ZHDl
 QVyS49pEi9qa1DuSpdc8L2qpd6Lug/yluQC5WzIv98JvvkLM6iFyhPRijCTD0K6n440OIXLWjAehb
 DPlyCgyaXjyUzkiC7ixfzdXdPSysoxxPfaL2DoDD8QuBEJU/MdICi+qH3NQUgBF7oSWW7INCjLi3X
 XWIK9RHCvUbxdILrDeAliUd/+mcPuIFL3Bq64lDS3Q2dLt3Uk/pknivYFhN6b7T0ZE0G+/YQDg+fH
 /YoWRkg==
X-YMail-OSG: k29SkeEVM1kZ1eCP8MFPJV7Sk24HCooaRuEyLsEHNPEdJDfIHOUIRyLDBEj8P7j
 kouPsRqMboqzsUPJVzw.DFc5ZXRbnnBqgMDtbz3q.lVI3DNmZ3xvEUtFQExmtTvi2kne7YNwKZdq
 Av1nQYWMy_FMB_cIwwFLOR5nwFtVYCLBYNJ1SC_0PGOakaOWzmE0lDT4vx_OjSFn8.DsqEALZAVd
 SjdPLRB69BREaeKdiVsv4kCYBcwjWR.TBIy4JUMC5hC9o1cM.tYxZ_.Vag_74Z8hFOLXhdIf27cI
 KEcT2r6CZ3P16brHR_BGGHf7hpNX1bWZ193OQZcn8NnkVszFGLofsMOjBXO7RKlBj.PGubRE5Zra
 i54XC4n0R_15.3KDOcX.yR_lAtsEJhjZjkBHxKo3teU1t1PLwwj_hKKOBSoZUjre1shSJC4EXhkZ
 hGw87s_vlLLMYMl_6Yta_dO01f.i2Pp1wZbAVF.fcBFsiHWFpI6bnGQfECoAxkVtdO9sA_gUQMb5
 614.4lNSbvJLUUl.EY_HAP6jlC1X26KgbA.kH9Yp8IeZ2sSFhShQPl6YoQ9YP7Th71hCIEo4c6bd
 ikTKH1TabLgcWpPOwiK0PTMpeyRo._34MsacgGsJ_3SfZFFQnEDee9CTEV0shJaOYP6HVKIHIQjp
 _PpOkiDbxwES7W0JaOiRkeSJapkMFUNWtKF_YbYOGGE7.vf0GvbbHAOi0w3j1IyyFjvbtcAZk8eV
 iRtdfP4Lz8bFywuR7C5OPS_y8yC98oGVe7aHe7n7nr9XxKg0hYtrr6xSD1luu.LI5j.izeatxssv
 pPtoGy5qTQG1Le45WfemDheoBf_NxOEhO_ggElAhAj9LfLpvzv_Fuqcg7jnJA8Ypgkm8S08_pJ5e
 cSllN90DoJYaHZzssMUG24ChhS7D2sDK0kgCnyEgNhAnl7loP6oH1Z7hjl_JFdcG_x.whYryCjp8
 pUVf3EZtiP05w0xhJiQz5TERlRQqR4fQasssRquNSEIn90MWiqrJu0SSH.GplxaF_8X_YG1UdN2P
 MgT1BqlcsOQigh1SXpM.pkby8yKRcUbfTz90O5qZZoW2pDFtDpUzND8UtOUZ42dvtOH5yC8H0J93
 OHmAjMje5Ub43zi_GXFqH7zyk4GOBtaM7CelOeJ2bGHb79vMLVjjFEVJjPHDquFKKXn1BId0iUTt
 PEHwIvtBHkuQq93sWq6MP9fbm5WRAnTbwYk6pPCMnyCK5HLy7OcBuIvMW97sDO51q2CPf5gSeNhJ
 XyRtv8Qg_uh7Ibk2XuvJ41i_q3RfCuXwTUr5hjLcup.hok1_hE6XqVO27.ZMncs4qfDuBId9RDU5
 mlMUePMf4G5H1EUp.XujWjZEd16.rkvMf0f1hZvmKVlBqhkrHdsXPUtQJeTBGLRIiuWMzeDg.3a9
 Cuvc1nxfDJjANGmyKMBHFk5DgFsrCY0dWHiVi5C6ceHu7foINPP2mhvEuHZPfE0EUODcl70gXOgw
 EXT4tWIYXCAQQPcfuuyP4xxQ3Cv3I6Sv2Qwwwf4W5sA9fJEsfRRP1nGQf02HNeyt9BKwFZ_preV1
 TocHEhKkFZx7ONHX0_rPE55Y1b8dqGb4gsUx1nZBd_g6cL4bUboVXzpbESIXHuObxRqT4PluxWoN
 NAStXws5oTu0Fc48AVIKXeZoW6RE2kSPd1FLzE6D.TStmReKM.D0g65NmRHNHjfuAl6enz9PlzF8
 QENKBGEfnL3Z.uUIL3.Y6kCN_MsyQAqpdzeHi2RbNqrG4w53.Dl95Z5O8w9t9z4Ce.giTwwbQFbd
 lC_rY8GipFGMr1_s.KlOlkJezyYvlv96cOQ9hy5AI5r7cnNEnHE3R06AIMhQtgVfIynNzPuyUWzl
 4UV8c8ybxxImABz0OH1YK1qJ047QBMAOpe9jC6Sx4HcRWIrBfaeEhS0BhPhtK69HF0uU7hogm1d2
 r_5yZa_6nbXSPwSEhKKAp3DIZDsY0lvi0oi7tX94ATlN4CQ6NvYcOT.nljyTIzgfCeeF6Tds3gfF
 3qk24XphdlUQa72Y2qQ7oqgMI3n4bpuHH9e_TaYWqb500IR2vI_binlJ6h_i9CaZB0HVbJuOfRvN
 .N0Khi8uy4kBEuV1DwMUytlwnt_.i1uKWT2C8HAHf6cVPW1mO_OcmwTqKlcAoKb5cVpdVksduKqS
 DN.skgs2pmiv_XFAuwvbwFu.B7KKY0p1WCA7Y_oOiUa_VFAyFZYB_uDvigOiYBdIEWO.IiWw4Oc9
 XnVuzcThQEO6dnevJtvZ9j0IOJhr2NIU5DBvzvimE6zVZ1iiywiQEh6D.mzap
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: a0603115-c65e-4d7b-8082-13c1513b329f
Message-ID: <00b2a2d0-fbd6-4673-b851-8dce74034713@aol.com>
Date: Tue, 29 Dec 2026 15:41:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 13/30] xen/acpi: Read NUMA node distance from ACPI SLIT
To: Hirokazu Takahashi <taka@valinux.co.jp>
Cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com, jbeulich@suse.com,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>, Julien Grall <julien@xen.org>,
 =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-14-taka@valinux.co.jp>
 <e536d1f4-7241-4990-c088-26ac5f33270a@kernel.org>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <e536d1f4-7241-4990-c088-26ac5f33270a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-bad1c0/1798555322-3A4DB034-27028236/0/0
X-purgate-type: clean
X-purgate-size: 456
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 01:11, Stefano Stabellini wrote:
> On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
>> Read the relative distance information between NUMA nodes from
>> the ACPI SLIT and register it in the same distance table used
>> when parsing the Device Tree distance-map node.
>>
>> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Acked-by: Jan Beulich <jan@xenproject.org>


