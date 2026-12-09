Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808547;
	b=u0IJolGmWEWBJz5Bv5mOoIgLjIE23sEIzIir2sSuFmkGubfK+6FhipLrez2FNLDNf0pI
	 57YdnxKRG9Ssszy+jXD1GQaCN3E0KpHs2FaM3MfXr7xs5fBswuOJSDzlD2GGX8XBoMZUr
	 s8FfGDUADqGB6ITV55wMRpwH61ewKFIuebbyz5fqbO9z9gElkA1F5Zd9WAW0MsvlRmKEn
	 OrOrJeks0g4gXj7atTHgd3m/B9JLb0EaM5xX26Rvnt2jbBxUyqFRwHWKyueZuRGNyI5mD
	 59UXp/cOMw1V2vYslfsgTXEU8yAOEB+SJeqGdOY3AcApTsSO50Zg3IsVA+nIepHY8Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808547;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NgRsZAdOxxA9Ft0iAmNgDtRr56AX4Utne5r/IVFSA1Y=;
	b=3I6HhmM30Rv4MM60bq4VrXp2K3mC63dCgKN0twZvxHe7t3Kj6sH32mSfSVrq4QWwsA0c
	 AzHFe/P7Iv1s314NsZng86/5mNSgcrdzOeqbkcclvh4l9FnVzOeamSE99qgqr3Rv7KQNm
	 3SnQNJJgjEcDKmbLNlLBXwgJHSzewS0Rc/tUk34cxNEv/G556LrHgcXNOl9k2xF9qUlIT
	 PcnMovmKO9RVfbbqNtAMOJyRtkZBa3TxGO5+D7RjE2MLXDrEkm3Uixokhef0OkWAZQ1LO
	 LBzhK1RqCsJONewiqjv89Twd6JSIvfjJya6P2VxZNrO8Bq1x06soCcf/K+rEkjmXBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=APJxeCjT;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D22B606A32D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D22B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=APJxeCjT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796808542; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=NgRsZAdOxxA9Ft0iAmNgDtRr56AX4Utne5r/IVFSA1Y=;
	b=APJxeCjTMcTqHmNf1x2pJ5tPRQ7x8nsQ7EeoAB8Nz+7/6kX+CQLXNOeUnwqg2k2ZGT4B3gRAug0LQKA8YQkT8nATZWvc+bnwDQWhYA84y7xSjheq6iGyXtaVf06bbh6/vusuG0mgsYpTbjXvgSxHYHy6TFnyAP///X3JEdq4118=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R991e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtDKPE_1796808541;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtDKPE_1796808541 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:29:01 +0800
Message-ID: <03cbed3d-7343-4471-9445-86560c6c7d9b@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:29:01 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Docs/admin-guide/mm: fix shmem THP policy count
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>, Zi Yan <ziy@nvidia.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org
References: <06AECC7186CC8C70+20261209075345.1319618-1-zhaozhengzhuo@uniontech.com>
 <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
 <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
 <31faf348-7b3e-4539-b01a-b7acbe51b3d6@kernel.org>
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <31faf348-7b3e-4539-b01a-b7acbe51b3d6@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/9/26 5:26 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 10:24, Baolin Wang wrote:
>>
>>
>> On 12/9/26 5:13 PM, David Hildenbrand (Arm) wrote:
>>> On 12/9/26 08:53, Zhao Zhengzhuo wrote:
>>>> The paragraph says there are seven valid policies for
>>>> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
>>>> accepts exactly those six (always, within_size, advise, never, deny,
>>>> force).  Fix the count.
>>>>
>>>> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>>>> ---
>>>>    Documentation/admin-guide/mm/transhuge.rst | 2 +-
>>>>    1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
>>>> index b187d618452f..fd427d44f822 100644
>>>> --- a/Documentation/admin-guide/mm/transhuge.rst
>>>> +++ b/Documentation/admin-guide/mm/transhuge.rst
>>>> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>>>>    Similarly to ``transparent_hugepage``, you can control the hugepage
>>>>    allocation policy for the internal shmem mount by using the kernel parameter
>>>>    ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
>>>> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
>>>> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>>>>    ``never``, ``deny``, and ``force``).
>>>>    
>>>>    Similarly to ``transparent_hugepage_shmem``, you can control the default
>>>
>>>
>>> Yeah, why not
>>>
>>> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
>>>
>>> I'll pick this
>>
>> Sorry, please drop this patch.
> 
> The six vs. seven is a correct independent fix, no?

Actually should be four. I'll drop 'deny' and 'force' here.

> As I discussed with Lorenzo before, we
>> agree that the 'deny' and 'force' testing options shouldn't be exposed
>> via the shmem kernel command line.
>>
>> I sent a patch previously [1]. If you want this patch, I can resend it
>> with addressing Barry's comments.
> Then do that, please. I'll not queue this here for now.

OK.
