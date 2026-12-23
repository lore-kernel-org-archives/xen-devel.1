Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4779606A333
	for <xen-devel@archiver.kernel.org>; Wed, 23 Dec 2026 10:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aol.com header.i=@aol.com header.a=rsa-sha256 header.s=a2048 header.b=Ou4vVW2Z
Received: from list by lists.xenproject.org with outflank-mailman.1546381.1721344 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJD5-00013u-QY; Wed, 23 Dec 2026 10:04:39 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1546381.1721344; Wed, 23 Dec 2026 10:04:39 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xgJD5-00013n-Nh; Wed, 23 Dec 2026 10:04:39 +0000
Received: by outflank-mailman (input) for mailman id 1546381;
 Wed, 23 Dec 2026 10:04:39 +0000
Received: from mx.expurgate.net ([195.190.135.20])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <jbeulich@aol.com>) id 1xgJD5-00013h-5O
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 10:04:39 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xgJD4-00C1wK-IH
 for xen-devel@lists.xenproject.org; Wed, 23 Dec 2026 11:04:38 +0100
Received: from [10.42.69.5] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9ca2-e002-0a2a0a5209dd-0a2a45058efc-28
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:04:37 +0100
Received: from [74.6.132.123] (helo=sonic314-13.consmr.mail.bf2.yahoo.com)
 by tlsNG-c201ff.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <jbeulich@aol.com>)
 id 6b2b9ca9-4cb1-0a2a45050019-4a06847b8b79-3
 for <xen-devel@lists.xenproject.org>; Wed, 23 Dec 2026 11:04:26 +0100
Received: from sonic.gate.mail.ne1.yahoo.com by
 sonic314.consmr.mail.bf2.yahoo.com with HTTP; Wed, 23 Dec 2026 10:04:24 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP
 Server) with ESMTPA ID 3821d8869897819986217d071c4cb60e; 
 Wed, 23 Dec 2026 10:04:20 +0000 (UTC)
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
 t=1798020264; bh=rRL+4EhKZW3yNK7YFouNXFfOufOujhnyvu9+gIxX008=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Ou4vVW2ZvmENBtpmr6deVUZzgrT1Yw0DIKUxB++GLfIRPPFpUJSvHBWj/WBm8xLvCTPndMK4y06
 kPxSlWoltlwqmCDn1nNGiV2p1qA8NAy4fIgmFHUc3TdPSf0sUU22nF/u5D+TpIKneARHq+WNpQkpw
 otqTJtiXMzz20Go5X2XmdVwqRFLTcmFaJo090nDS7JZs8yJcFCDkT2CgoQ+7tbewsvGWoYeSkRU+F
 TqkFBBwW9HvgQoS/hBjNFV3xqJayIucC3sR7iOUeu2mM+7CdHu1fVwI77DglxOSwM6g6p5v/Z/fcn
 94MV75aBXNcjDGUK1hbCYpC9x670o3t4YAyQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798020264; bh=SXbOcNPmBfiNFUzABtmqB9Vkrx56cxqL7Dzbm3wbt5g=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Qvrg2yIAvQ70fAi1wqRdnglEmau
 6HlCMONmiibeizAQsbX1GhbL5EJ2N3di6Y7MRiVUuKpyz5ZN88l7Vxb5nQxlfdKNpNdw4xr8h95iv
 OtMRZaeptibYGR3HXjMTE6Lx3Ws78BgTx3gcHanw9olrjrUXFC07mQYnm8RIFVS/Dn/YkjX7KTtej
 qyCARAMlLu1qKy2MHQxv3mpEd+BrAyZALEmx6P91jphW/cpc+Ivurlc1Rq4BEKZcCzeKYt3HliLLA
 GuQp2Ea6fE5xDa09k2MBLTwmiDXtshtLNZmnl1I0s0MRRsiL684k5XjWvxPhPM4Lox/SqNfkU/hKw
 bHf1aog==
X-YMail-OSG: AyGnSKIVM1ldWNiSxgJQOeA1kkp7Gc7uTzmwKqxVg3prHZMaXbHkqUfyBuW5YK8
 _Qq4g0hk1kxzsUNbpAJ7.SfKeDC7ht6jMsDVFcK9xAyp_pDRAGMysYOGQ2isdNVj09MJcLIK4hF3
 vlKXCc8JryDqIFE73s8F1WiqaVbwr8pZVls_e8TDhgOGLze6w_YYzQVp7LWsPc4vYt5N6A9scssr
 L2SLdrPs9m3UqcVjb45VJf7.Mt7cvxyOnneS0QyY2TH7EIbtT78QDeqs8Vfpx5J1GuETIf1dzCE6
 cxvLY9l3CFtgaA0emSQLogwID7bogpFRTIIfvLIiBe5YelZbZE3tWzQbnZjytNCL9Uu1P0xhOTDC
 Ul0HrhqStwm4L7QXT26beERSP4mBcSI7mQ7vMakl7uprHGxa_kvJnDkCFt_DjWlNy2WjeSE5sE4X
 d2Cb_shZo1ylud1rQYwvroWxdHccu7sXfDb0CGIIN6f5I_3QP2o0few1kPfHx3N88k3mffFwFxkv
 BSqia_5r0v9SrkBh3kozQGppQT2bTa2iZsojB3hDb2lPZyVIe78trg_gWrGbRjXkX._X3Q0dz13i
 mgsDJqS8HZLI7Ejs.4T79trqsgOfZ6VxfVJqjbc6JNw7iDJXnyWjVr4I_LFBzadhfVB_WP1tMkcN
 fqOmP_Aoq_vh.n.jevkxydjew4evARmnVIyCY0SIwTfYuxW17WA.pgBCIle91Zn7f7rzqe2Lg8s2
 qtSuaHahvJI3uEBp3vGjW8kcfHOnjl5x0O7LZzIedMqK_8e_Jgc7oFLZoMECNDMCA1o9b8uD2MUA
 ay2BcdYGycQNfddLpSK3NTLVr2ArcxBCrd4fL_a8Fk4uEUKyVuwQ2bsuj_OLRNGcZ_wAs0QvoeT6
 P3eCreHQp42vzMpBN3SSpFqi.P0f4EzYGUzkBTwHPFlLEyrBjNzwYtqwl1iC349riZoueEPtEU7Q
 w32MrZuHeSxrrPiBjEOojoOn8Fa._iN3hxmmITWV_bziPCT_aF7UiQ4M5QAjqHXm6zVXK0rnZUFs
 6JE.2ydl860RHn7w05AeOQvY0NTmYEzKRWIzQQiO7DkwgZ6uULvnoFFP3yseFXf4gX38tDU5eYai
 xP6IOBDl0ooEyvQ6znU9fY47JwcE0enPI_1DX6Ovt7cQjEveSRv14LurrKAYoQU0IunXVi13GiUw
 jDdDnhlDS1UQNFSSkIeAdE0Y0xFejteiH.kYjOljzU2y7amZ6.JBh9LPCRAb6hqnJFwpFBuR0V5J
 8joJelxA6uyFUtbZyrrBS6JswJwHoar_2WCX0SEBPZFzO7LlhVFy3yUVP7trOsRfh_LLJZL5nCh5
 FK0J8GubkBvH_ey38ZhtZ9LoDNSlP6.IMhg_yfCcBGdzc8kKic8uJSP2IxfUHf.rQOL.Kc5zYcaR
 GgTPyY6mdoWKK_LXk8v5PsyNi8r.Rfb1UwK.x8la8QtM8Qez5f0jMvJ_uUMOJ5g.dJDXkUAQ5BIT
 1RxR6ngTqzaNF1l3Mq5arw.41ICMwD5H1IgyRbg3iK7zDZbfvFV_sO45jUtwEjPrE8qIU5Ly.2RC
 .suQ29IIpAbVZPmk_kMVgZBoGeQ_EwuIm7OZHRc5C.O0L7O9XJ_7JGpy36BurbLMfSlDfXM7K6bK
 HG293ff412ygRcAIwJnNeO44AfkcsCnEHIzUB4_IwDcmfQ8veYUf9O502hQl8NTkDB26Gbap0snD
 41QS4.yfMV7.IsK0sXeawcFaM_D8UK7T2pPVfNZn.y8T1J9lZYnMfTT6OstQ667DtKsHu_Ht2se9
 KD3UvysAbLdlJUKGdqaGngbvAQOAY4nS0Y9HIlg5e1cmFGZsqDrW71.u3Lyk2AXxf3_EGYq9zPOQ
 usWn_BZ5Dp0BAt2fjR9byoL6xVZIRX7oMRYlCc0_6Ea5MJbiE0P4hJqIDx7FdlP.5RqY2L01UbWT
 It9ClljulZvyRdhX7zr9IbnPBsJfI9aH3H2zt7fImxpnkomk.aR0KuBTl11seCqzRTI8I1FDnnea
 UT6T4GRqg_2ZeOGhkuYG8sjtZ4YC_8GnS2rcVIgZWlDFwBB.QBARn2QphpdAsOrwUEtJFLRuvMEs
 ChfRXYTuIO2NIqweqUdl_bgA5oL3ra8bMpJGKVjrxLU1yp3pZp2Q99DsZKCZl5eU78VTzW8g5V3h
 RLYVqnKgsp2YsQJD9Ohmb2PdhYJtQxBzyp7FeqB5G2LUgXeMO4Hm0p6YbqrvjMyTJ9epVNBrrVcZ
 IGrkNPPbKKiCMW7Jb72xJrH4pTnisoGyUtw1fbZrEXNhZyNoBggG1jp39TUdQ07ctt6dJWdZPHSF
 xcBy9Sj40
X-Sonic-MF: <jbeulich@aol.com>
X-Sonic-ID: f85b8dd0-1ab5-42ee-b962-d538aa28ea80
Message-ID: <5935d365-64ad-47ad-8feb-e60b0d84cdb9@aol.com>
Date: Wed, 23 Dec 2026 11:04:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 08/30] xen/acpi: Update SRAT definitions to ACPI 6.6
To: Stefano Stabellini <sstabellini@kernel.org>,
 Hirokazu Takahashi <taka@valinux.co.jp>
Cc: xen-devel@lists.xenproject.org, michal.orzel@amd.com
References: <20261221112107.338468-1-taka@valinux.co.jp>
 <20261221112107.338468-9-taka@valinux.co.jp>
 <a4def0c4-6ca3-2e43-d9bf-0f096dc78f87@kernel.org>
Content-Language: en-US
From: Jan Beulich <jbeulich@aol.com>
In-Reply-To: <a4def0c4-6ca3-2e43-d9bf-0f096dc78f87@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.aol
X-purgate-ID: tlsNG-c201ff/1798020266-73ABF2A1-2AE8BA37/0/0
X-purgate-type: clean
X-purgate-size: 1455
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 23.12.2026 00:58, Stefano Stabellini wrote:
> On Mon, 21 Dec 2026, Hirokazu Takahashi wrote:
>> Update the ACPI SRAT definitions in the Xen headers to conform
>> to ACPI 6.6.
>> This is required to get the proximity domain information from
>> the SRAT GICC Affinity structure for NUMA support on Xen on ARM.
>>
>> Signed-off-by: Hirokazu Takahashi <taka@valinux.co.jp>
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e62f8227851d
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git aa475a59fff1
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 2dab2b68d25c
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 8a8332f9f812
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 25eea70724b4
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git fe1c408d5060
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git e19481071d0a
>> Origin: git://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable.git 146b5e78b3ea
> 
> Reviewed-by: Stefano Stabellini <sstabellini@kernel.org>
Acked-by: Jan Beulich <jan@xenproject.org>

I'd like to mention though that this increases our delta to Linux'es
headers, rather than decreasing it: All the existing and new SRAT stuff
is in actbl1.h in Xen, when Linux has it in actbl3.h.

Jan

