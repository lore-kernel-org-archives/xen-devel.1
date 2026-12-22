Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A508A606A31A
	for <xen-devel@archiver.kernel.org>; Tue, 22 Dec 2026 12:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=ouBLcl8o
Received: from list by lists.xenproject.org with outflank-mailman.1545045.1720169 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyhS-0000BG-3B; Tue, 22 Dec 2026 12:10:38 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1545045.1720169; Tue, 22 Dec 2026 12:10:38 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xfyhS-0000B8-0D; Tue, 22 Dec 2026 12:10:38 +0000
Received: by outflank-mailman (input) for mailman id 1545045;
 Tue, 22 Dec 2026 12:10:36 +0000
Received: from mx.expurgate.net ([194.145.224.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xfyhQ-0000B2-Dv
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 12:10:36 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xfyhP-006XxH-Qx
 for xen-devel@lists.xenproject.org; Tue, 22 Dec 2026 13:10:35 +0100
Received: from [10.42.69.1] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a68a9-8faa-0a2a0a5109dd-0a2a4501cb30-38
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:10:35 +0100
Received: from [74.6.131.41] (helo=sonic303-2.consmr.mail.bf2.yahoo.com)
 by tlsNG-d62444.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2a68ba-5bcc-0a2a45010019-4a068329acef-3
 for <xen-devel@lists.xenproject.org>; Tue, 22 Dec 2026 13:10:35 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic303.consmr.mail.bf2.yahoo.com with HTTP; Tue, 22 Dec 2026 12:10:33 +0000
Received: by hermes--production-ir2-7c4859dc89-l8wgb (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID fbcce47cdea4d4f013d012259176669f; 
 Tue, 22 Dec 2026 12:10:32 +0000 (UTC)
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
 t=1797941433; bh=bIdpwo9cR5Mpxjn5dn4SCL0nP0EN9N2LVtD1wYXuf1E=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ouBLcl8o8QDS6ShgexEp9sCHPP6keyTI9viZ79H5+SW6eoxm2XBTaWnr+XOfSkcEOJbmcY60hwW
 SWobu+OGRRVBepMunoGFikZN4Gc+Vdmb8Uc1cKG2Mpf1RqTwiBvzwdj5eEwzbVpKHwwtWXQ6KDh7d
 k/P4IYYaZ+tMxVwEIfJgwuHJ5KVpQ8APnzV7RxjC15OrA1Q0ASZ2mWb30TIlZiBINFycemrJ3IzFQ
 b8TedKHqXKTzII+0VXcWEyaRfAElQEk06U+At83u4hCJR1VdW9RjsT+NlVrFovzndeMEIcZoJgwpq
 FZI3FHd5epRhSAbzX6kWteZ9HH5dG9vZKA9w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797941433; bh=CeNdtxaToZjlkPLCCqZImCgzzcuOu9fEnAqaDMD7/nB=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=na8Zg+iXkTdZrdpWsRK+YWvtkJF
 A+NoE52FfbbrihJWd3+52Op6qBx2A0/CCEy6eb5zz564vwrnXk7palYdUbByrp33wtrIuSjPPkL03
 osOU6hgnvoOQrTs2uWLkJI030pUN6w0bij038wjan5KCMwmsbNqWEoVmGKPFcqiBpmpuzMFfAE8ya
 0DmaunSm1QJSBf9l3+2+gLxUd/7AI82u5dgfFjc/xyyt9huwXD5NrxNaTIbnX7jJE/k5cGnfi2vFi
 ej7xOqD7LN/es1lzq8OsT9yDJRgC/ObN/DjQ+o4fKex4vskfRtG+r/vzw2hBD9knxkTrx4tiPPlBS
 Z5wpHig==
X-YMail-OSG: zI4fjIgVM1kt.7VBGLkvv2mdjlqrCrTnJywFX712Bl_s_i96z.49IZG8FEU3.DV
 yZwoK._6nAzAdNrzbrGXMi0atKh_QBhpNLfz0seWsVyum9bHZv8NIG7OW_aK_U9yWyGbvC0RwU2e
 zvK7qslOBhI.knm6g.VjM4uf25i8.RrqmvmjZwaLHvVD4ZCyN6Ss0oQynZWmGfwjd6wZMZNpy1AK
 e8PFLoHLLb22YwRRAKsRnc.ZyU.B1yVaINkLdXe4bvAmMr__iC9gcsaIHEkfgebfq9fnTanoMsb.
 nt_gmotAXshrFNmtwipX94KgfQYAHKBpj9xQM__8QJhyqNjBtICwRLn2LG3CbxmRVybzzoRjuHlk
 tKHx.Vy.7cT8YAG3TfLEQUx5p5R.LlDe3XiXUYhKtty7r5kaZWbWfgfodPLQUpxaKCcLui0A_tff
 gNIyidz9jig1y_KBXfbN8GZ8kx1aTN2qF3ngiOjxsnYxj0jd7u7b3EMX4fLZgW5JKRZ7xFjS2zx3
 VzCpZYKxHJslO1e3HPkdn..DZSIpZlZJ1szfKmhQRBCh8cOSdkXucTL1mnBJsnleMCECAab4AbHT
 ZEBxWlNCds7x5yd6OVptGRGHmsQxUB59FqWJ5duq0Up_bu29z16D1e2c5153AkyV3Ylq06OXshOA
 _5RNRpI9.6yiY8D93d0ktxGauwP38Ys2S2ZJiSn2c6aAqMvo8ruOTIQk1lqR5pCDDrtVgIJZo2Qy
 31ctQr1MzTJKnYeI9p2tGG7kC2s2.TuDRTsqFsh7r6xaXC6SmkSGMF28r93spF31.cEmtLSzlceP
 iUWiTBAdnhh5wr5PxJcNlaJ1_apHP7h8s05zvr.VRsEXjvXXKNJ7UDKVoiGvA0Qw8M.VrFemCRdq
 3LEabWkEKcC0kAB2PrJ9g44WZ6Au8fA1L70C5.gknVeVtnERiDTEQlOX9Y_ObIEMEjrYDFOhr6.M
 xexDrIxDuUNyKGFXpA81im20RZF1M0m.oH.alD5Czoz_yGe..66Jl60n96_r_doJd1zB_JrZNkwG
 odHVAjtCDmjcn6zSxXyrOT59sDlin9dv3F5xtmrmdi31c7RSec6nucwV8cNYUbp1pWxMfGGh6wez
 h3tOzLhlswOfRdftxgozDowOznj3I5sTsQY21STShWWmu.DUuqyYDPpsE7E07qjizdKr7LJLnEpk
 dC8bAembV5ZyO6gp2XnmCoadfD3CUt5FjVZ3STNsGf3OU1Uar1NE05P_1exs7xClTKSG0d1qMt_W
 EQvdVmeopn0GqzBzWYCzeyunKXEPcku2WCZ2Mfb9YY0v29DS0NwG6OnUvd.2K6K._sbSGth40oWP
 ejvDyd3KhHsDA4q_7K8pqVMJ2lfwHu_RR1yegciMF.8.9e6oYrSVPEhRQgAFQZJHJSHbyDwlFEMc
 KGDqebYAvqgZYo.fnz0kY4VosrqTBaDqZHBiBtutfadYQDR8UKTEqD97_wug8i6Pb7Py44Kx0tAZ
 Fy.kr4K_bxGnBKfIlfnqFBnt3uq0ZebuXfYoG7u7ERQ1ONh7baN9h1nrH3k_kCErMVva3j7VYo1A
 gRcL0C_GJ_SVKetiRhmZGhgh8P6igJdftp.FN6ACcRM4CGPs.CanbQAaDM.rPKBinGp3UXtXZMMr
 btKyg7P_AJmVfQgb4OgLgL.QcHQ5YIhnl4qGgCwU496xHVjeTid94esWXYwdqIItKLS1R6R0FiQX
 QJxiKGvxMeFnYLiB_vYs.RSGosELLph4UlRY1sgFpvYEhgE2yDI347fjM1w8JTuSQ3PGpxXu9nu6
 WoTERoHJ1c..U0sXHZAya58vUr5..OAKxMZ.vzFSpJQpBqPvAGe0TbkXvqpiSDKxNFMiwhLRTbJk
 4b0VJlV.OzaMu6Y8TVHY_LPDlI4X1ivGvphTpoDF1nLmuH.teLjvhfvdY4OU.FyEpK7HCHNYcQOR
 rbPfSTIXEoFY6xFXFpqd9DD_cW.7kc9VEYvatHPEQ4lOPl53A55CrQz_18InhJIZ1ZCRRnqsuBt8
 50OGNnG3_mvnMeWtHvl_cHXARwPfIGfPbecBhmTJTSPs7pBlFZozXU_N1Kx4XVVs_BzoYZS1P2_b
 iH8NFO6oWy1yaU_OSFddzQDsVuf0Y2xyqA0BZmrckPGBcK70AvewOsYbn2JKG3wJxgK22ny.RqGY
 Ne3dFTnlGPPOTkAGdukzZz5p.n._GWNs8zo6Fb.7I0NkJBon51HUpU1wrSLZptm9BxsjNDJpPeHo
 rd8IikmS3EPagP7DTQgngW52MF090MzogWmgBeQA_1TFSkm0_msSYRw--
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: 9b850ad0-434c-45a6-b136-c4e2181e26b2
Message-ID: <c9989335-857a-4dcc-b1fc-4b4ca52ab64e@aol.com>
Date: Tue, 22 Dec 2026 13:10:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/4] xen/pdx: handle an empty region as the page at its
 base
To: =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>
Cc: Anthony PERARD <anthony.perard@vates.tech>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 Michal Orzel <michal.orzel@amd.com>, Julien Grall <julien@xen.org>,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org
References: <cover.1797869501.git.roger.pau@amd.com>
 <8467288b33f7ae9d197351fa175c72079f345d7e.1797869501.git.roger.pau@amd.com>
 <02df8eed-6356-47b2-8f34-545edbfdd62b@aol.com> <aype-xdrxvkBWGCY@Mac.lan>
 <cd6abb18-d110-45e5-bfd4-b5a6fb5e1ebb@aol.com> <aypoO8cwR1zNj-zk@Mac.lan>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <aypoO8cwR1zNj-zk@Mac.lan>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-d62444/1797941435-4F94F5FD-CF1D9805/0/0
X-purgate-type: clean
X-purgate-size: 1676
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 22.12.2026 13:08, Roger Pau Monné wrote:
> On Tue, Dec 22, 2026 at 01:02:46PM +0100, Jan Beulich wrote:
>> On 22.12.2026 12:28, Roger Pau Monné wrote:
>>> On Tue, Dec 22, 2026 at 09:48:45AM +0100, Jan Beulich wrote:
>>>> On 21.12.2026 17:26, Roger Pau Monne wrote:
>>>>> --- a/xen/common/pdx.c
>>>>> +++ b/xen/common/pdx.c
>>>>> @@ -231,8 +231,9 @@ bool pdx_is_region_compressible(paddr_t base, unsigned long npages)
>>>>>  {
>>>>>      unsigned long pfn = paddr_to_pfn(base);
>>>>>  
>>>>> +    /* Handle an empty region as the page at its base. */
>>>>>      return !(pfn & pfn_hole_mask) &&
>>>>> -           !(pdx_region_mask(pfn, npages) & ~pfn_pdx_bottom_mask);
>>>>> +           !(pdx_region_mask(pfn, npages ?: 1) & ~pfn_pdx_bottom_mask);
>>>>>  }
>>>>
>>>> Hmm, wouldn't we better change pdx_region_mask():
>>>>
>>>>     return fill_mask(base ^ (base + len - !!len));
>>>
>>> I don't have a strong opinion, I can switch to that form if that's
>>> your preference.
>> While I like the !! slightly better than the use of the conditional
>> operator here, that was only a minor secondary aspect. The main point
>> was whether to make the change in that other function.
> 
> Oh, I see.  Strictly speaking the only caller that possibly deals with
> 0 length regions is pdx_is_region_compressible().  The other callers
> of pdx_region_mask() are in pfn_pdx_compression_setup(), which doesn't
> deal with zero length regions because they are ignored in
> pfn_pdx_add_region().  The memory ranges array used for setup
> (ranges[]) should never contain empty ranges.
In that case feel free to keep the original change unmodified.

Jan

