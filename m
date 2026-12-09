Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808270;
	b=4mGJFvGfy8ubk0EHJY3QCbsE4TTMBH6r5mqZoXt8r+Gy/ix4ilVnvqI9lMZcMEjmab5i
	 7lE8vGvApdumskOqRxIXTsliidxueRYALoZXgT4mKp4aNdWAs1kIBvHIIYNRCXdl7w0mo
	 U8Zq3I/JyAMKVCaqy254x0KN91vdKOIH86sOLsMvIQ94ejL1LfNyzGELRY66uofFnorkY
	 PWKdtKpXfG00wW9Sc8HJy+wuUW7jZsCZi/NwBUGmQUWx+ZUEv2RJGlFqKABCqv/WsoJ4W
	 A6jpBtzzsoheWyRoMXTCT85Acq2hnyNAzoWtk0Y1c+xMQWj8quthRSkTt4wYbmzYN9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808270;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/4yPgLCVcwPhm66xKOQJ17xzYxzrkdLNZzMIba7GO8g=;
	b=O9Mi6XVSKSCYPZ8RVxfwWNBjXzyIQRJ3YxfqX3HDpqzPzzPRo+OhOY1V1wtdozw3shQ1
	 Txms5/E4gBRzlTiDQDIApn1hVo7qLax7WkM4vJem8IPuMfSTPxBgx1zQcSMlOT0mhzXx8
	 pzZ5YCntcV2nF41Svm8zpGTz6pXVN/LF2hFAwQlhluEaNNp58V2lFn+qczXN4c68gyf0N
	 wZiZGksLl3ULUB6/Cw3DxP0j3AiWEkbnE+QoG5BiV+nqJGOhE3dD5I3uD0XX1BO691lGq
	 exWkY4OEILPX2J/nNQqxifwt59bn7oRhRzXbDehkK4S+0yWxvjSkJrtfzgmwWDDZ8jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aMvxliTB;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D626606A31D
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 09:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D626606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=aMvxliTB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796808258; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=/4yPgLCVcwPhm66xKOQJ17xzYxzrkdLNZzMIba7GO8g=;
	b=aMvxliTB1IVEuM6o4Mt6bKixOnkMo/ffJ3wLZGd3ZKt2b5XOmBSmPzt6NyBhSZaXJO1SDqwyPrR1x8f+9D1beLYKWkFzIVqKXqZkA1g73fEULr9KH3n8utZQh5HDQcbE4jonPX0ZmuSzLpgkjQ+kGcanNhVcF0/ahgXKykh/e6g=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R201e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=baolin.wang@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XGtHO5x_1796808257;
Received: from 30.246.177.79(mailfrom:baolin.wang@linux.alibaba.com fp:SMTPD_---0XGtHO5x_1796808257 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 17:24:18 +0800
Message-ID: <68d2faee-30fa-4060-8da6-4ba2a9757a3a@linux.alibaba.com>
Date: Wed, 9 Dec 2026 17:24:17 +0800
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
From: Baolin Wang <baolin.wang@linux.alibaba.com>
In-Reply-To: <fbdc7b8e-f132-431a-b69e-e47114883c2a@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/9/26 5:13 PM, David Hildenbrand (Arm) wrote:
> On 12/9/26 08:53, Zhao Zhengzhuo wrote:
>> The paragraph says there are seven valid policies for
>> transparent_hugepage_shmem, but lists six, and shmem_parse_huge()
>> accepts exactly those six (always, within_size, advise, never, deny,
>> force).  Fix the count.
>>
>> Signed-off-by: Zhao Zhengzhuo <zhaozhengzhuo@uniontech.com>
>> ---
>>   Documentation/admin-guide/mm/transhuge.rst | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/Documentation/admin-guide/mm/transhuge.rst b/Documentation/admin-guide/mm/transhuge.rst
>> index b187d618452f..fd427d44f822 100644
>> --- a/Documentation/admin-guide/mm/transhuge.rst
>> +++ b/Documentation/admin-guide/mm/transhuge.rst
>> @@ -389,7 +389,7 @@ is not defined within a valid ``thp_anon``, its policy will default to
>>   Similarly to ``transparent_hugepage``, you can control the hugepage
>>   allocation policy for the internal shmem mount by using the kernel parameter
>>   ``transparent_hugepage_shmem=<policy>``, where ``<policy>`` is one of the
>> -seven valid policies for shmem (``always``, ``within_size``, ``advise``,
>> +six valid policies for shmem (``always``, ``within_size``, ``advise``,
>>   ``never``, ``deny``, and ``force``).
>>   
>>   Similarly to ``transparent_hugepage_shmem``, you can control the default
> 
> 
> Yeah, why not
> 
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> 
> I'll pick this

Sorry, please drop this patch. As I discussed with Lorenzo before, we 
agree that the 'deny' and 'force' testing options shouldn't be exposed 
via the shmem kernel command line.

I sent a patch previously [1]. If you want this patch, I can resend it 
with addressing Barry's comments.

[1] 
https://lore.kernel.org/all/eeb806b057f2097a4d8d2edcb9ccf850aad8f38d.1789701677.git.baolin.wang@linux.alibaba.com/
