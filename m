Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA42606A31F
	for <xen-devel@archiver.kernel.org>; Mon, 28 Dec 2026 13:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=p88PrYQ2
Received: from list by lists.xenproject.org with outflank-mailman.1551737.1723519 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiAem-0001tF-5X; Mon, 28 Dec 2026 13:20:56 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1551737.1723519; Mon, 28 Dec 2026 13:20:56 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xiAem-0001t8-0u; Mon, 28 Dec 2026 13:20:56 +0000
Received: by outflank-mailman (input) for mailman id 1551737;
 Mon, 28 Dec 2026 13:20:55 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xiAel-0001t2-Du
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 13:20:55 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xiAei-002Bc4-Qf
 for xen-devel@lists.xenproject.org; Mon, 28 Dec 2026 14:20:52 +0100
Received: from [10.42.69.10] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b326214-02d0-0a2a0a5309dd-0a2a450ad962-22
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 14:20:52 +0100
Received: from [74.6.135.123] (helo=sonic310-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-4011c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b326233-f2d2-0a2a450a0019-4a06877b90bd-3
 for <xen-devel@lists.xenproject.org>; Mon, 28 Dec 2026 14:20:52 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic310.consmr.mail.bf2.yahoo.com with HTTP; Mon, 28 Dec 2026 13:20:51 +0000
Received: by hermes--production-ir2-7c4859dc89-622bg (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID e73a9e350e53d6b302fda1fb2c631041; 
 Mon, 28 Dec 2026 13:20:47 +0000 (UTC)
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
 t=1798464051; bh=hfQGaMaNXrDMg9AXxBTJic9dNkRU1uz6nNnHqYdzmqI=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=p88PrYQ2McV8sRPVx1fxaeDyPNYQ2K4bQ++plrd6jKF8oJWjWLP5ajkQ6PSfmUc1LPbh3fyVh7g
 dSvqq+Mrd1DD0/GIFe/F+2FIJNDiTo1FIlLSnjZaF+WyGmhr4vU8RFx6f6cmrGo5LhSs1x5Kg5qrN
 jiGRXxVq9hTIjIreyukAULvPuQ9DosRgzYMKKDXlsaHyDeIjrXRZKo/cqKGwP+uIwbPhVfTqRLhqa
 eLpOkrhu98R2o6ON8u27av3ts8XyctXMH35qRV3PEXhlS9DmTTcbvEGnoFjomXDVn+qKh5sv4Nb3A
 rHnFFgNmlm11g8itgezA2jP3UTgKy0XuPBvA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798464051; bh=nA7iJ9/suwpkKilZFOUEOJyOdLTfO5BBz4K87/7zNmc=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Xdqx9+t7XwofnLPiB9Wv6IPvAtf
 6YFd0eEmdBlsvJ2rJLPKcK0P4O2e3scyuBTWl9yXIcTVHuq5/WZYgRAJzbsAhYF/TWeEzSG7Dd9Qx
 BKpT62PpzEcfGa9Cjr4T7jsFtuMff6QaheiUoWLBEqPW5/d9NbAfEvkYRMKRtV1Tn5UbDGcof0wIz
 md+FCHxZb2W8841Ax60Bb1bvI+2ZfOlY1O/lbjoQTtGSctZ1ELuJy5gktvGW2WbY0CYnVs8TeGwwX
 8nzm8ml8/C5CHK6mGtROTw94PWEWW3yAYUHua9dxKXeW4qeFMSzAKIuuI1jDR7uHoQB34nN0mw9q4
 31crxxw==
X-YMail-OSG: shLFG4wVM1nVihu.XC.Er._jsCqJtUy0XPKRKMOpCK9H.yvWCSmmhz2rjy.smaA
 yzn_qj2sDLHQ5o4qLIPjHybRDj9NFMlbczS_SYiMCgfsBRLpRWb5Tbh8Kf0f95Oan7Gif3jBruhm
 4FBeo2401PNyHK1Am74zycPXbpa15j3ZPmRvftzbVB1bTINWoNxV5x3pCvYTTJVs75ySjIFqgrCz
 8BcTmTBo.iUYsthWBDCsAg61HVWK_T6H3Itp_nyhOcrJA7_FJ8pe8Ma3BZEJ2jUl_odb5CA1KR1o
 XDiDixv5kDrhKRdkY3iuEd35IG1wmAxIH6.tHFS6q1lZe9rDBEwNQp8ux.JEVsX_kh1KTBk4op4v
 Q2dvw5nNd_aYuzrRA7fKNkFHCRVXz.5oq3gboYdRj6FDmUxK71Qxxt2n2snMo0.hMjlE6Gdfl7ZN
 7bPKClROay8WgBD44OmDVYYCb5peWXQq4jg48NQu1L1VFivnMOI9INbv0IGyA95V.KXqL8F5S1Pl
 B0E0vgHWQ_a70y3URKpatO0Y.5wioK2pPRsJg34veQhRJ0xdQleQjyXZYxTxGfIBxG16kkB.nzyU
 1JnOpbIHRJ8_xjf24_fEjRaEZKGJ3f0bs4nT9QlJ17H0Tx3seFPaiHfNEzVVy1X53oXTRmvWsuAS
 NMWJwMW3uwYwuw51iU6vjrP377ESIIZP.w6BqAyabtaaxD2fK6CrxbLlhNnq04plr7HcbZ6c2K2E
 lbqmMZeDGIoMg4I9ZfRwGHKVeqcQgR5jyj8yCxz71n87H3zt3CLrfRxW0k5X79CZQO5IHrUABjfD
 kdkhOfU5CRxNv4SMxyl.vVlqstMTv.rg23Dajejrupt2NrvlFOgi1JXTpmG6QTLXI2_5DZ3lRPpE
 DTScz9NJyLFOxiloi4ILVEA1xyal_cQSKBxW7cStC_qgPZhV0hYulU0i3aoy.6vMAD72V93zEufW
 .z4M_ZmK0DCXuBWbX3aYF2BvHLtrNe1MZEXiEEFgSgaf_5t8.kM_lIfW_7rDxaXwoZW0q_BvHR0f
 1mwLjPy4PNOjwUWzB3yxTz5Nu58BYXKdV5L7gk5cc46toLmXwxIQ06tJs9L966XDuPbyWOQGU1Yd
 3dDv1R50CCqzfqIPIippAq_DOd7UD9v5KZuRMXHKtMNIdhvUbJu9wwJZyIET.MWp2I2LV5TyaV9v
 yLLmrEzkd2iowsOuzwSXNkDoHGTn9hvGBaXRtfaph7cVCKZ7QSgaD9ELDTfR9cMdbJF_C3lRT3pZ
 z5vHiP3ECgyeL8MVWK6K9zVpa4vTOr3cYh6Edw.7bXJY.PUnUYpK_snO3kBkvqOwQUesXK5edZNl
 ZpqC6aeF6gywggXUHdGRi9IUK59ehL_FNTEsvCo8AIK4AW.aZGte1CzSW2h7FTOQHDhgCqomjn.5
 opPAdNiC_r08IuoV7.TOPBKp0rKFfw4108oq_r2ej7Dq.0sb57u2srCRTDf5EYJ4ypuhc9PmBNab
 gjZp5CgDTDyxJ295H.3oqGjfvpVi4k60Acx__LPq.m..PjoOJ.29bTrWmc42A7703dcduQKs5bK8
 VoPqjv8GrktEPbQxkNSO5pFPLcafKAP14DqCgKOXfjlCVONMu_m.gNd4EZHXtUPW4b_gB1H1pNwE
 wBaxjQVMKDJS_7ToyrJo.UMRWajWpS92LbT7QaJVH9zlDbNsdpAktzjEzF8N2lWoB5Vq7yXf3vlT
 UscDWXOLJ4PurA39oKzhih2GUbWcf28vhrAL8i9xLAuaExjyufT6Pr0rZMXKcLSGll4DEn89FWoc
 lpdgwKYHDbMLrPIB_xdaJBIUqcbPVkG.PmQA9KFQHzNHS3Acbr1fg6CeegtXDSamDd9zgIyRogv7
 sP64oGlushlxOx7vCgliDoxRIaDX6xm0I5PPIl47Nu8Zg2p4V5ZpZyswbD308GLQ5_gKnNWVlK5o
 QQTQ4i1Z_5HfyK0VZoQY.cT8tsHKxmPUudr8L.tOPO.Sjlk9ddrzWJmY03LA6qApO4PndvY.78xD
 TL3jdZCIJw2QQmJ.XJLCzZ_6qb6FBMdS2Aet3n1kPg1mA0YKELqANzm3XIpW36o9MNQGFsaZ7j_S
 dIZLpUM4oaOuU_oXqq_TCBiW011_D2Td8l9Gz9_fseaKANOnUVR4WqH2DvNU.46hSHV3vcsaIAjd
 psrKyZE0E2_M3vHZzqNTmP78vB5v7_luNBnJbtnS21kZHbsdG8dhrZ64D64m4kbigiglmOfDkXQY
 phs3LgPc.KZW1EECrDeFjEnygLdGzMU3RC9l3GK04ux8ppw8kB_PgLMaPar4-
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 81c2ddc2-90f4-456b-b5a1-69138fff19a0
Message-ID: <e1371a25-1332-47b0-9bef-bb980405c732@aol.com>
Date: Mon, 28 Dec 2026 14:20:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] x86/cpuid: Fix XSAVES to depend on XSAVEC
To: Andrew Cooper <andrew.cooper3@citrix.com>
Cc: roger.pau@amd.com, roger@xenproject.org, teddy.astie@vates.tech,
 xen-devel@lists.xenproject.org, chunjie.zhu@citrix.com
References: <20261226163709.304285-1-andrew.cooper3@citrix.com>
 <20261228041659.11027-1-chunjie.zhu@citrix.com>
 <ca29d551-3a39-46db-9fc7-a07174e343ed@citrix.com>
 <fedb36ec-c584-4474-bb97-6f987eae0080@aol.com>
 <4250f210-0554-4e93-855f-b135795397a7@citrix.com>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <4250f210-0554-4e93-855f-b135795397a7@citrix.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-4011c0/1798464052-526DECFC-E7BA670F/0/0
X-purgate-type: clean
X-purgate-size: 1731
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28.12.2026 13:58, Andrew Cooper wrote:
> On 28/12/2026 12:43 pm, Jan Beulich wrote:
>> On 28.12.2026 13:29, Andrew Cooper wrote:
>>> On 28/12/2026 4:16 am, chunjie.zhu@citrix.com wrote:
>>>> On 26.12.2026 16:37, Andrew Cooper wrote:
>>>>> XSAVEC indicates support for the compressed xsave format, and supervisor
>>>>> states do not exist in the uncompressed format.
>>>> Is there an architectural requirement that XSAVES implies XSAVEC?
>>>> I couldn't find an explicit statement to that effect in the SDM.
>>> See the top comment of this dictionary in gen-cpuid.py.  Most of what is
>>> expressed here comes from unwritten rules.
>> Which suggests that ...
>>
>>> These dependencies are present to give guests a coherent view, and to
>>> simplify Xen's logic.  e.g. in this case it means we can check
>>> cp->xstate.xsavec instead of "|| xsaves" in some places.
>> ... this reasoning may want be at least in the commit message?
> 
> No - it's simply restating the reason why we have gen-cpuid in the first
> place,

gen-cpuid.py exists for far more reasons. Even the table in question has
its primary reason to record true (i.e. not assumed) dependencies.

> and restating the big comment which already exists.
That big comment is generic, and whether a dependency is a true one,
invented, or guessed is specific to any instance thereof. We don't want
overly noisy comments in the file, but don't you agree that recording
(in commit messages) would be a good idea for cases where we guessed or,
like here, where we artificially made a connection where none
necessarily exists? Else we have nothing to reconstruct later why a
certain dependency is there, when it isn't an objective one.

Jan

