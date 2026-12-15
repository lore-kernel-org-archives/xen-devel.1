Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0495C606A31D
	for <xen-devel@archiver.kernel.org>; Tue, 15 Dec 2026 07:54:18 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1531447.1713905 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNMK-00076S-FH; Tue, 15 Dec 2026 07:54:04 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1531447.1713905; Tue, 15 Dec 2026 07:54:04 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdNMK-00076L-Cj; Tue, 15 Dec 2026 07:54:04 +0000
Received: by outflank-mailman (input) for mailman id 1531447;
 Tue, 15 Dec 2026 07:54:03 +0000
Received: from mx.expurgate.net ([195.190.135.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdNMJ-00076F-Hp
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 07:54:03 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdNMI-00G48e-RB
 for xen-devel@lists.xenproject.org; Tue, 15 Dec 2026 08:54:02 +0100
Received: from [10.42.69.2] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20f21a-e002-0a2a0a5209dd-0a2a450293da-2
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:54:02 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-720697.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b20f21a-4900-0a2a45020019-a237832f854a-3
 for <xen-devel@lists.xenproject.org>; Tue, 15 Dec 2026 08:54:02 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id 5CB374EE0151;
 Tue, 15 Dec 2026 08:54:02 +0100 (CET)
X-BeenThere: xen-devel@lists.xenproject.org
List-Id: Xen developer discussion <xen-devel.lists.xenproject.org>
List-Post: <mailto:xen-devel@lists.xenproject.org>
List-Help: <mailto:xen-devel-request@lists.xenproject.org?subject=help>
List-Subscribe: <https://lists.xenproject.org/mailman/listinfo/xen-devel>,
 <mailto:xen-devel-request@lists.xenproject.org?subject=subscribe>
Precedence: list
Sender: "Xen-devel" <xen-devel-bounces@lists.xenproject.org>
Authentication-Results: eu.smtp.expurgate.cloud; none
Authentication-Results: bugseng.com; arc=none smtp.remote-ip=162.55.131.47
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797321242;
	b=DwLdklBtMa4ucNPnx8UKcf9rwscvaF1fPKmbfpn41CJI7KRXOa6WXdJ/UbQuW0/ouliS
	 AT0Q2XEwInKVXebCTuDAf1UdCxZjbNA95TMnFrJpzqdxJmZ4Cf3AX44MDW19C/oEOH771
	 O4Ant48Pyx35MiWEoImpS2kDxWA2tRKM05K2NF6ceM0seVnY5mzQfrs40qvtYApDtHKp3
	 A7u6q5tzf68TMdehPRFwwP1Lb6CSUBWdGsLIlOizsvKiogfvy2W7Z6N5VoWOwUCNjnEEp
	 y/OcdlxeTcKyMpFisMwH0wXX9oreRWFChyup6ZNjjEQxGUZBxAqXcpZVA7Kr1Wt3bethW
	 Ecc2c3E+1gf//yMginAAg0p9P+t+1d5k1iR/jX3rKnWs/xF0t52xn/Oe0s+VTpiui0nZ7
	 jUSwyC7NaN9NRVOFdasNINiF7JyDflHU4QN+PpFUxWZUTA/gBufxRu/CAQVCNoaEMWPTQ
	 ORGfqGFF9w5wTDRTnYZrE8/YuKhK4LuRzHkC64nQgX6NRrzSxJSEzyRd32fPjomOm5mJ1
	 p5bT3T5qdry3IQ5X9MvTJueTVATV4De4DBaWeLyUkbaB/VjkMgrqAVgpt6Y/TFOJXghUv
	 dWA9zdVPVaywEwgI7VEQ0eEa7GxJ/qzzizk1OnZGdlpH15C43Rk9BRZl8wcOp6E=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797321242;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=ESrZ2cpNiA7+mzXlY38FyNBfjvqb+3soyw+ewPiv1Jw=;
	b=ZrAjSx8knfv0OZkEnBHdxI0ObQ2kqXMqIJgEz3RaxZumhjtr1Iyj/+LjvdcGpn8QBU4+
	 w3NMIUToMuoI5cbvxIfPHzU17yf1BzW18L+W1v58eYGJWwoN2ggGciTsGCRagOcLipPkX
	 HyXsRmXzNStzbDpKxwXSHsYCUmOvuGAUbdhOQ56yFfF+Qr/r95AnhRQAG9Jxr8oxH6/Ca
	 tV4HXrSWHig0lKfioPm96UifKE7HWj+E6E9aZPwER4HvqElEggHzT89FM6CoojeJIlBzV
	 qwlAay+IpfuqQVlW0L9cvmSxkhfR9y0LxS2hYH9Kwu4EPVu28jG6BqOzVWq3nIOJcf08J
	 BFb5aXmBYu55lRZum5wIN8BFVoPjj3aCFIX5j4L28PMhdGmIMkEoZFdSs9JppIK7lKpfk
	 KVSq9WVLI9CSBFPcHFMudsgp7x3+j6ZjdNBUdLrHIdx4FwLM4M6W+0W9AgdL0PsPBD458
	 WY/AhejyWjNdfjzntIe+2AB+xfaX5oaTVzmvGyEUolu9qaMS/3Ap0aEdrsADvzS3LhhD/
	 pvLrjlTYmM9ec/39Vau9VBkvJBe9/+tk/iSLz2pzvScP0v2w+pWuLk8yROkpvxoVZSi5w
	 Oyeyx/fdtdajERVitu1+bLn8pqf+eJGroDdeU7KNFy369b8OpK/LIcXoQUoNhfk=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 08:54:02 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Stefano Stabellini <sstabellini@kernel.org>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
 xen-devel@lists.xenproject.org, Doug Goldstein <cardoe@cardoe.com>, Baptiste
 Le Duc <baptiste.le-duc@vates.tech>
Subject: Re: [PATCH 02/21] eclair: drop redundant mem* configurations
In-Reply-To: <ad261f7d-7c1c-7b89-7571-3605e5052d0b@kernel.org>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <fbf41167425f41152778330218cd7926ca9a456a.1797276215.git.dmytro_prokopchuk1@epam.com>
 <ad261f7d-7c1c-7b89-7571-3605e5052d0b@kernel.org>
Message-ID: <528dbe87ae0133d26860726b138f49e8@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-720697/1797321242-F2B976C6-31C985E9/0/0
X-purgate-type: clean
X-purgate-size: 2627
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 02:34, Stefano Stabellini wrote:
> On Mon, 14 Dec 2026, Dmytro Prokopchuk1 wrote:
>> From: Nicola Vetrini <nicola.vetrini@bugseng.com>
>> 
>> Drop the MC3A2.R21.14, R21.15 and R21.16 settings that mapped the
>> mem* macros onto the Standard Library checks. ECLAIR 3.15.0 does
>> not need them.
> 
> Why 3.15.0 doesn't need them?
> 
> Did you check that the three rules still report on mem* calls with
> 3.15.0? They aren't clean guidelines, so CI wouldn't notice if they
> went quiet.
> 

Basically it became the default and does not need to be spelled out 
anymore (it would actually be a syntax error to do so)

> Also, if patch 1 moves to the end, this patch must move with it.
> 
> 
>> Signed-off-by: Nicola Vetrini <nicola.vetrini@bugseng.com>
>> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
>> ---
>>  automation/eclair_analysis/ECLAIR/analysis.ecl | 17 -----------------
>>  1 file changed, 17 deletions(-)
>> 
>> diff --git a/automation/eclair_analysis/ECLAIR/analysis.ecl 
>> b/automation/eclair_analysis/ECLAIR/analysis.ecl
>> index 6d51cb15a8..4130ebc154 100644
>> --- a/automation/eclair_analysis/ECLAIR/analysis.ecl
>> +++ b/automation/eclair_analysis/ECLAIR/analysis.ecl
>> @@ -17,23 +17,6 @@ setq(analysis_kind,getenv("ANALYSIS_KIND"))
>> 
>>  -enable=B.EXPLAIN
>> 
>> --doc_begin="These configurations serve the purpose of recognizing the 
>> 'mem*' macros as
>> -their Standard Library equivalents."
>> -
>> --config=MC3A2.R21.14,call_select+=
>> -{"macro(^memcmp$)&&any_arg(1..2, 
>> skip(__non_syntactic_paren_cast_stmts, node(string_literal)))",
>> - "any()", violation, "%{__callslct_any_base_fmt()}", {{arg, 
>> "%{__callslct_arg_fmt()}"}}}
>> -
>> --config=MC3A2.R21.15,call_args+=
>> -{"macro(^mem(cmp|move|cpy)$)", {1, 2}, "unqual_pointee_compatible",
>> - "%{__argscmpr_culprit_fmt()}", "%{__argscmpr_evidence_fmt()}"}
>> -
>> --config=MC3A2.R21.16,call_select+=
>> -{"macro(^memcmp$)&&any_arg(1..2, skip(__non_syntactic_paren_stmts, 
>> type(canonical(__memcmp_pte_types))))",
>> - "any()", violation, "%{__callslct_any_base_fmt()}", 
>> {{arg,"%{__callslct_arg_type_fmt()}"}}}
>> -
>> --doc_end
>> -
>>  -doc_begin="Do not analyze intermediate linking artifacts, as they do 
>> not differ from their final
>>  counterparts for the purposes of MISRA C static analysis."
>>  -file_tag+={xen_efi_tmp, "^xen/\\.xen\\.efi\\.([01]|alt\\..*)$"}
>> --
>> 2.43.0
>> 

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

