Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839051;
	b=RfHyLRJgnSKpjmNN/iVqU6bvZnmhHUZ7hr5rtMt8B67O1L5LUhg0Y+BIzQ6zgqFafU4L
	 GNEXazi5ONOWirF9kZe1JEhORvxp1/qVZu3BVfklOwNlbZSHcmI+TTr6vwPRZDK69ZJBm
	 tVdTtucvPfqeKwQBl5eWh7bFbwW8/KjI7mqgezeeU0iOkVVl9bBiz5NeDDBtsfkFgoois
	 rDUtndw2aIIgY5X2NvDUQfFexzmfM5FLbBzGDrNmGCRl+vslbTBzVYC060WX10MJgv+w9
	 JPZi4dfHicbaUlkoI2V2r4uHS7jmeC7sAMAS4PMbW4VCec1bSBeB26iRpszJ40nlWDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839051;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=slrjcU30KPTHhQ8Wm6FztJ32b6eZ7H64d6kG/Pz0p8o=;
	b=pJLGf3rf+fKgdQfYrP+TFQlci80kA4S5uM9o1pqqVTleRoXvc4FoZHjvRrt9DIwZEfxl
	 j37xKAN3WhXwB9y0zrKUwYhbd3Vu0gYDFSKKqbJwkX03da99vvjJlv8RKdIsOmE2as7wH
	 pdH3wpuHemCIr4w1s6HCKO4eNskqMhBBnR9yuw73qyuJkfb1qqcu9nJswU83V6UlcvT9/
	 LLJZXmFjQRPZmEBBHnvZD3zZ7Lo5RQX8TcqWz/SYfAPYHtmvYxCNmDuhV+yuc/RUWVrDo
	 Kp560ygBmct9fpUajBn/OQpZ9PGJsYXS0yKLS7Jax5lhVhOY2jWDo3xERXkTeAYbbFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7CA2D606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 07:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMDWnsjG2ChrDQ4NAA--.33349S2;
	Mon, 21 Dec 2026 15:44:06 +0800 (CST)
Received: from [100.95.22.57] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDHz1fF2ChrG9YUAA--.36983S2;
	Mon, 21 Dec 2026 15:44:05 +0800 (CST)
Message-ID: <8e5453b9-02ae-4dbf-ae9f-adaba968ca10@hust.edu.cn>
Date: Mon, 21 Dec 2026 15:44:04 +0800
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
Subject: Re: [PATCH 0/4] docs/zh_CN: translate key management documentation
To: Yi Dongquan <1050663363@qq.com>, linux-doc@vger.kernel.org
Cc: alexs@kernel.org, si.yanteng@linux.dev, corbet@lwn.net,
 chao.liu@processmission.com
References: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <tencent_04A8CD331A1AEE04D231705EEE3B98D03808@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:IQEQrMDWnsjG2ChrDQ4NAA--.33349S2
Authentication-Results: app2; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoWrKr4DXrW8XrWrGry5ZFW5ZFb_yoW3Krb_Cr
	y8GFsIyFy5XFy7Ka10gr47Ar4DKFWkury09rn8tasayw1DXFZ7uFWq93s7Zw1fWr48ZF13
	GFnYqa9I9r9xujkaLaAFLSUrUUUUnb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbHxYjsxI4VWxJwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26F4j6r4UJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4
	AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07j6FALUUUUU=
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/21/26 3:24 PM, Yi Dongquan wrote:
> Hi all,
>
> As requested by Dongliang Mu, I am resending this four-patch
> series with a cover letter. The patches are unchanged from
> the previous submission.
>
> This series adds Chinese translations of the following key
> management documents and updates the documentation index:
>
>    1. eCryptfs encrypted keys
>    2. Keys core documentation
>    3. Key request documentation
>    4. Trusted and encrypted keys
>
> The translations were prepared with AI assistance and
> reviewed by me against the English documents.


Please do not put maintainers and reviewers into cc list next time. This 
may make your patchset ignored by others.

Dongliang Mu


>
> Previous submission:
> https://lore.kernel.org/r/20261221070619.198650-1-1050663363@qq.com
>
> Thank you for your review.
>
> Yi Dongquan

