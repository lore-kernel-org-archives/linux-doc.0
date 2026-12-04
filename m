Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354882;
	b=dChBCm5Bx7lagWpqfOecoj8kCl6LLpc2W72ckNSsg6HJg9XoObCSc4gRiAKo9woL+2LN
	 v5tiZnPo20/CNx3wyLF0t5weU0ZIBcpZhL6ed2TxNn3NVLbzNfOTLcZ98lZC4iMnjcJsQ
	 P6/Uz3YPvkJuY7CyXYiW8qD3K21CnH8K3OV3rBl3/U8oBvhDH8TeTI2NAF0MSuAMUqNeW
	 DZ8Q4HpAr6u9FJ5VlWr/NcpfVPto/Gy4emwaLPkow7UYS+uNfF3DlJGO1OaYHEGN0Uaf0
	 3V16uCJLqwNL/tgfvvcNsvqaRggV3caV4F5Rx8JW7ZD4V6yvdO5jTjARTnYkclUgHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354882;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=YV1ZwoQLyObwdsSF86rAGj0ViLi4yUyJATTKfjiYFTk=;
	b=YJ3Eiv7D9/JdEZ6HoOedllvnVatzBI7SX1PW5wOE114bscbhvWxET0k9qzLH+8v6GaZ3
	 Y/9u6istCtEDvEY7bAFJqxSGKqMmRoa4hSsAaa3ck3SvFVVqDmn+iSlNNaHAB4eXvG4is
	 +OtQHnP49wIBmd4skgT+kC+xiXKVtjoYrOzu1O5q6wN6M1MQ8R1Fk6qxUN3eLlxd1inEX
	 FhyUtndD6zPxZV3TCYrJMqoorI1dOqjrzu7wOP/TDDu/RpCunz/G4dT5j13ElDbyhzN2r
	 bHxrIHhFo7Soj6r7V3P4tcJ4mGLwXmpBDpUBemOAekK8qARtqfz1TOIpfZrmT6H+gPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F1D5C606A322
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D5C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMD2Osw8MxJrTZZJAA--.28292S2;
	Fri, 04 Dec 2026 11:27:56 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wA3wz04MxJriT2VAA--.41598S2;
	Fri, 04 Dec 2026 11:27:52 +0800 (CST)
Message-ID: <85a45354-f3b8-421b-84d8-13f663ffc482@hust.edu.cn>
Date: Fri, 4 Dec 2026 11:27:51 +0800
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
Subject: Re: [PATCH v2] docs/zh_CN: sync process/cve.rst with upstream
To: Weijie Yuan <wy@wyuan.org>
Cc: Pavee Zheng <yanzzp999@gmail.com>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Pavee Zheng <pavee.zheng@gmail.com>,
 linux-doc@vger.kernel.org
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
 <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
 <20261204030815.48907-1-yanzzp999@gmail.com>
 <eb20ae51-70ad-46f8-a93c-6bd5f178d147@hust.edu.cn>
 <axIxhXgwVFmn31Od@wyuan.org>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <axIxhXgwVFmn31Od@wyuan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:IAEQrMD2Osw8MxJrTZZJAA--.28292S2
Authentication-Results: app1; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7Ww47tFW5Aw4DWw4xZr47urg_yoW8Gr4DpF
	WxXa10yr4rXr1xJws293WSvFy0qayqy343W3W5JFyYvr9Iqr9agr4fK3909a4q9wn7Cw4a
	yF43J34Fk348A37anT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQKb7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262kKe7AKxVWUAVWUtwCY02
	Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC20s02
	6xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r1q6r43MI8I3I0E5I8CrVAFwI0_Jr0_Jr
	4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxG
	rwCI42IY6xIIjxv20xvE14v26r4j6ryUMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJw
	CI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Gr0_Cr1lIxAIcVC2
	z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU0XVy3UUUUU==
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/4/26 11:20 AM, Weijie Yuan wrote:
> On Fri, Dec 04, 2026 at 11:15:46AM +0800, Dongliang Mu wrote:
>> On 12/4/26 11:08 AM, Pavee Zheng wrote:
>>> On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
>>>> Nit: there is not a base commit in
>>>> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
>>>>
>>>> Where do you obtain this commit id?
>>> (Replying from my backup address as Gmail temporarily blocked my
>>> replies from pavee.zheng@gmail.com with 5.7.1.)
>>>
>>> Thanks for the review and the Reviewed-by!
>>>
>>> Commit 799dd9365531 comes from linux-next (tag: next-20261202).
>>> Sorry about that -- I will base future docs/zh_CN patches directly on
>>> alexs/linux.git (docs-next).
>>>
>>> If you'd like me to rebase and resend a v3 based on alexs/linux.git
>>> (docs-next) with your Reviewed-by included, please let me know.
>> I think this is better, but not resend. Just send a v3 patch.
>>
>> Curiously, which tool add such a commit? b4? git format-patch should not
>> output this commit.
> Do you mean the template "base-commit:foo change-id:foo"? I think it's
> b4 prep. "From: Pavee Zheng via B4 Relay" clearly shows that.

Yes, I rarely use b4 to send patch. It's better for patch review IMO.

Dongliang Mu

>
> https://b4.docs.kernel.org/en/latest/contributor/prep.html

