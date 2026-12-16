Received: from lists.xenproject.org (lists.xenproject.org [192.237.175.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 268A3606A32C
	for <xen-devel@archiver.kernel.org>; Wed, 16 Dec 2026 16:01:05 +0000 (UTC)
Received: from list by lists.xenproject.org with outflank-mailman.1534684.1715928 (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrQt-0005jr-HD; Wed, 16 Dec 2026 16:00:47 +0000
X-Outflank-Mailman: Message body and most headers restored to incoming version
Received: by outflank-mailman (output) from mailman id 1534684.1715928; Wed, 16 Dec 2026 16:00:47 +0000
Received: from localhost ([127.0.0.1] helo=lists.xenproject.org)
	by lists.xenproject.org with esmtp (Exim 4.92)
	(envelope-from <xen-devel-bounces@lists.xenproject.org>)
	id 1xdrQt-0005jj-EW; Wed, 16 Dec 2026 16:00:47 +0000
Received: by outflank-mailman (input) for mailman id 1534684;
 Wed, 16 Dec 2026 16:00:45 +0000
Received: from mx.expurgate.net ([194.145.224.10])
 by lists.xenproject.org with esmtp (Exim 4.92)
 (envelope-from <nicola.vetrini@bugseng.com>) id 1xdrQr-0005jd-Mz
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 16:00:45 +0000
Received: from mx.expurgate.net (helo=localhost) by mx.expurgate.net with esmtp
 id 1xdrQq-005YRJ-Sf
 for xen-devel@lists.xenproject.org; Wed, 16 Dec 2026 17:00:44 +0100
Received: from [10.42.69.9] (helo=localhost)
 by localhost with ESMTP (eXpurgate MTA 0.9.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b22b5a1-e002-0a2a0a5209dd-0a2a4509bfb8-28
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:00:44 +0100
Received: from [162.55.131.47] (helo=support.bugseng.com)
 by tlsNG-bad1c0.mxtls.expurgate.net with ESMTPS (eXpurgate 4.57.1)
 (envelope-from <nicola.vetrini@bugseng.com>)
 id 6b22b5ac-be1a-0a2a45090019-a237832fecba-3
 for <xen-devel@lists.xenproject.org>; Wed, 16 Dec 2026 17:00:44 +0100
Received: from support.bugseng.com (support.bugseng.com [162.55.131.47])
 (Authenticated sender: nicola)
 by support.bugseng.com (Postfix) with ESMTPA id 773A24EE0070;
 Wed, 16 Dec 2026 17:00:44 +0100 (CET)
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
ARC-Seal: i=1; d=bugseng.com; s=openarc; a=rsa-sha256; cv=none; t=1797436844;
	b=K1ZW1R4TWS7niD4fnxgYptjiV3VjwFAKOdSRxSx0GoLT1vPuN+A4kZCpL9EL5Q9Oi9WK
	 b1p9PX/SKE4rFgvZeGjtv+5QYSu66t+uTnm+ss8+Oz25JiwaTeb28eXgfAiOvdDoUlxmo
	 ZHS9vGnaCrGfTKgNFRjOWN5tqDWCmbCiJ+DCW/1o6iiNBWTnxHrIHfybhouSuWKnJ02LD
	 ETanhZJ07X+g02x7IuLO1dZ1rlM7rNHieMs4HVwu1nxzRa/MrM17oUiiSzkMzgZ3DUaFz
	 cndDkwojOTtypjbdOH7IiH/B9t8VPCMp46i4txET2DjwuBqtDAjSRN7ykCvrBv1aVEqCv
	 BPxDlUgNL3wOzfN09rKwui8tPDpZ1WkAtPA1K2uN1vkLtjLxzke/11u7vC36tTdJs+Ww/
	 hXYbRLZDZmQFje9MWM6xeHiw4B8uwwtMN+X2RQqycYt+Bsh/YwpuBcodXwEaZOUf/qwk1
	 6QzTr2J7fqgmN9DBLVYEe0Akb9/cJF/RECDtiXq83JsCYRWHy9Sw9mN1CJk85gIcklgDj
	 oJM19HtZb4z20ggiMbrS7yaBpIbgEwk08Eujrn5alZjS1l1VXdQORQl1evn6J8lrc2e3G
	 8B45x91K045owVrGkvD0kQBPU+ZqyTgVABN50oCh5okGBfWBm/+q/WlH6eQCJdY=
ARC-Message-Signature: i=1; d=bugseng.com; s=openarc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436844;
	h=MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Organization:Content-Type:
	 Content-Transfer-Encoding;
	bh=oEVMbZElM9nxTFy9ekmtUwBfzlfFWSdI6mgC8UGvDwA=;
	b=G1h8kpns8R+6FIwnLA+6wnDxh27l8MW8YpRdPq+Fv+g7lTtYh7qc8IKVOyWgjYOdKw5G
	 el5QddV80ZA6pr9Ex6sOsO9NDPJWsCG1/VdTIN5KnYZwTL4Ch7BvOqGetd/avhSgo87vx
	 Xz5loVvv9SW7nYbo6WkyH6jCJpX/ZMflt7WjQTV9AbBtKZKWdQYV/0yuhiJ75aLK+Qfdk
	 +kaIzjXHWu1qALKjGn1cz4OhRAE+nffLrKz1ndqerPZD2KbMvqCn+HJK7zOcaSNq82YA1
	 BF6myhY2f6t/IyLxoCl8DPJeSjLK0OKzhaLiWt4cfEnp0n6dEbMoi5GzDB/U0Idr8xk+e
	 rqLS1y3NP/5+McUnQ7sNuSBpHZCqvgJAdel3FpswHt+Cd+rBFrIpHgj87lMWkpBrHs0uC
	 KbJDQ9y5lmuBz7nE8WAb5CoNcW1s6Bzx278HkngRtdk/k8ToUxWwK42uLr/KPzPHgo9Z5
	 lrTPIT00RnlQF7t/kb085UO59EkCBKR0eBZFMDAyd7g6FF22HZofTJVFfDiZDGdY3KWng
	 3CjZfDpRrBNbPe7VMkTa957WstTe0FEHGNqNYXM8hJi35vSohVEG/oG2HCCz2xmOTHljK
	 wJYes/zun01xKvE5617CLFqMq30hJpsMpnVl9cuxTjw4KQILb+b7nXuTuaCtGRU=
ARC-Authentication-Results: i=1; bugseng.com; arc=none smtp.remote-ip=162.55.131.47
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 17:00:44 +0100
From: Nicola Vetrini <nicola.vetrini@bugseng.com>
To: Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>
Cc: Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com>,
 xen-devel@lists.xenproject.org, Andrew Cooper <andrew.cooper3@citrix.com>,
 Anthony PERARD <anthony.perard@vates.tech>, "michal.orzel | Guest"
 <michal.orzel@amd.com>, Jan Beulich <jan@xenproject.org>, Julien Grall
 <julien@xen.org>, =?UTF-8?Q?Roger_Pau_Monn=C3=A9?= <roger.pau@amd.com>,
 Stefano Stabellini <sstabellini@kernel.org>
Subject: Re: [PATCH 09/21] kernel: address Misra C:2012 rule 13.1
In-Reply-To: <87o6ancql2.fsf@epam.com>
References: <cover.1797276215.git.dmytro_prokopchuk1@epam.com>
 <91dd518d3ca7d4be704dc3355dbecfd229145563.1797276215.git.dmytro_prokopchuk1@epam.com>
 <87o6ancql2.fsf@epam.com>
Message-ID: <790fd1ccf9ff2347cbc15eca924617dc@bugseng.com>
X-Sender: nicola.vetrini@bugseng.com
Organization: BUGSENG s.r.l.
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-purgate-ID: tlsNG-bad1c0/1797436844-39CC7034-F0CCE18B/0/0
X-purgate-type: clean
X-purgate-size: 2652
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 01:52, Volodymyr Babchuk wrote:
> Hi Dmytro,
> 
> Dmytro Prokopchuk1 <dmytro_prokopchuk1@epam.com> writes:
> 
>> The initializer lists of params in do_xen_version()'s
>> XENVER_platform_parameters handling call is_pv_vcpu(), which is
>> covered by Misra C:2012 rule 13.1 ("Initializer lists shall not
>> contain persistent side effects"). Use an intermediate variable in
>> both the compat and native branches to overcome this.
> 
> Thinking of it... is_pv_vcpu() is a pure function, i.e. it has no side
> effects. Shall it me exempt from this rule? Actually, the same stands
> true for patches 7/21 and 8/21 as well.
> 

If it is pure it can be tagged as such. Pureness is not inferred in this 
context.

>> 
>> No functional changes.
>> 
>> Signed-off-by: Dmytro Prokopchuk <dmytro_prokopchuk1@epam.com>
>> ---
>>  xen/common/kernel.c | 6 ++++--
>>  1 file changed, 4 insertions(+), 2 deletions(-)
>> 
>> diff --git a/xen/common/kernel.c b/xen/common/kernel.c
>> index 499023fae6..777ce3f958 100644
>> --- a/xen/common/kernel.c
>> +++ b/xen/common/kernel.c
>> @@ -617,8 +617,9 @@ long do_xen_version(int cmd, 
>> XEN_GUEST_HANDLE_PARAM(void) arg)
>>  #ifdef CONFIG_COMPAT
>>          if ( curr->hcall_compat )
>>          {
>> +            bool is_pv = is_pv_vcpu(curr);
>>              compat_platform_parameters_t params = {
>> -                .virt_start = is_pv_vcpu(curr)
>> +                .virt_start = is_pv
>>                              ? 
>> HYPERVISOR_COMPAT_VIRT_START(curr->domain)
>>                              : 0,
>>              };
>> @@ -629,6 +630,7 @@ long do_xen_version(int cmd, 
>> XEN_GUEST_HANDLE_PARAM(void) arg)
>>          else
>>  #endif
>>          {
>> +            bool is_pv = is_pv_vcpu(curr);
>>              xen_platform_parameters_t params = {
>>                  /*
>>                   * Out of an abundance of caution, retain the useless 
>> return
>> @@ -638,7 +640,7 @@ long do_xen_version(int cmd, 
>> XEN_GUEST_HANDLE_PARAM(void) arg)
>>                   * the developer impacted will be the one best suited 
>> to fix
>>                   * the caller not to issue this hypercall.
>>                   */
>> -                .virt_start = !IS_ENABLED(CONFIG_DEBUG) && 
>> is_pv_vcpu(curr)
>> +                .virt_start = !IS_ENABLED(CONFIG_DEBUG) && is_pv
>>                                ? HYPERVISOR_VIRT_START
>>                                : 0,
>>              };

-- 
Nicola Vetrini, B.Sc.
Software Engineer
BUGSENG (https://bugseng.com)
LinkedIn: https://www.linkedin.com/in/nicola-vetrini-a42471253

