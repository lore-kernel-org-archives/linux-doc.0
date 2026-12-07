Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635048;
	b=xRV2e74AWql/LZNabUnbftOkyxoja81WSW3nVIEx/+9eIwySkIy00ALXDGKG4ZwpAGi5
	 AnXiPjgxdkjAYpe2gjHTlvJig4awWwnCwa2Pj4E70gcyv4VO5vM0+gzfKehIWpy7azDO1
	 7hgeGZBFZML78SVeoYQQX4PF8A88vPAR3UwbzbbC5FcXVEVboy2Hh6nh8LljZROFIw2rX
	 SgGfMpxjJ7a19TyTiOnwgjrlWZgIC8hQ7RRbWkhM7T9Wb/ZFFNHJcu80YKXl08k46Cji/
	 Y4zL7Lv9EOd57PvH8YdD5aht2l0PTtjU1jHKGOv8Lq3zMIn1q7mWU7YdKA6vPEiGZyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635048;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=xzRnLpLMprwLeoFrJFoZOFXo0nIu9Q/guCAfL3ildCk=;
	b=MTte729U7zdHgIYP7SWZuT23Esn6M4VrJJyPzhmNv/ZaICSw3PihKbUPz0GBN6fxAFe5
	 StjHzdwS4SaIhM2M1QjRF/ejaBgjtZV3u0CpoVgxyeUW1HzBSyoYM2oYUWWIjHE/E4kZG
	 tR86J1i1dAG3D2aT8yKcgGUbeWZ4ZcUDRhV1LSk4Z/0aL2fuaFn9ZaCUzL7GAciQUqDjv
	 XCSJvxuzD3Coe8PsFG5tTSxjB8JeC6I71l/Ui6JrrF22R4IL2W7q1VIuAsu6QdZV5EQWn
	 sSKu2EWIwmEPMPIs7WBXqha54abMeI/ewL8MDeEGRtSmoQzKfS01CXrLK04rX/n1zaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E59E4606A31F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 09:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMDWHM6beRZrMCddAA--.51146S2;
	Mon, 07 Dec 2026 17:17:15 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXQReZeRZr4p9MAA--.58895S2;
	Mon, 07 Dec 2026 17:17:15 +0800 (CST)
Message-ID: <e6fac9b3-82de-4b6d-8d3c-8eaab6ae20b0@hust.edu.cn>
Date: Mon, 7 Dec 2026 17:17:13 +0800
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
Subject: Re: [PATCH] Docs/translations/zh_CN/mm: fix CONFIG_SPARSEM_EXTREME
 typo
To: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org,
 linux-mm@kvack.org
References: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <348AF72591419D23+20261207085137.917042-1-zhaozhengzhuo@uniontech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMDWHM6beRZrMCddAA--.51146S2
Authentication-Results: app1; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7tr1DKr4fZw1fKF1ruF4kWFg_yoW8Xw47pF
	WkK34fGay3tryYgF4fua1DCFyxt3WDGayUKFy2ywn5JrnxAr1IyFsrKr9Iq3s7XryxZFZ8
	Xr4rKrWvv340y3DanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQCb7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02
	Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC20s02
	6xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWUJVW8Jw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2
	z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUVYhFDUUUU
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/7/26 4:51 PM, zhaozhengzhuo wrote:
> The config symbol is CONFIG_SPARSEMEM_EXTREME.  The translation is
> missing "EM" from "SPARSEMEM", so it refers to a nonexistent symbol,
> while the same paragraph already uses the correct spelling below.
>
> Signed-off-by: zhaozhengzhuo <zhaozhengzhuo@uniontech.com>

Except the tag issue from Weijie, modify commit title as "zh_CN/mm: fix 
a typo in memory-model.rst"

Dongliang Mu

> ---
>   Documentation/translations/zh_CN/mm/memory-model.rst | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/Documentation/translations/zh_CN/mm/memory-model.rst b/Documentation/translations/zh_CN/mm/memory-model.rst
> index c0c5d8ecd880..2f3627bc3dca 100644
> --- a/Documentation/translations/zh_CN/mm/memory-model.rst
> +++ b/Documentation/translations/zh_CN/mm/memory-model.rst
> @@ -75,7 +75,7 @@ SPARSEMEM模型将物理内存显示为一个部分的集合。一个区段用me
>      NR\_MEM\_SECTIONS = 2 ^ {(MAX\_PHYSMEM\_BITS - SECTION\_SIZE\_BITS)}
>   
>   `mem_section` 对象被安排在一个叫做 `mem_sections` 的二维数组中。这个数组的
> -大小和位置取决于 `CONFIG_SPARSEM_EXTREME` 和可能的最大段数:
> +大小和位置取决于 `CONFIG_SPARSEMEM_EXTREME` 和可能的最大段数:
>   
>   * 当 `CONFIG_SPARSEMEM_EXTREME` 被禁用时， `mem_sections` 数组是静态的，有
>     `NR_MEM_SECTIONS` 行。每一行持有一个 `mem_section` 对象。

