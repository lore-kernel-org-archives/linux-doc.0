Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354165;
	b=uw8/oup25bqR1jsm7IUvFkIHVirVMpigXLp5c1INDGbVhD44txEGiR0KvvVcd59If+rk
	 9p/bTC3CdYw+XtO0OYpWu90C36xIktdYkVSq0ZdGOTJghGrzXpIyTZ8moYp23uNCmrTOE
	 agk3bEZM8KQ8DSAs9BcTeSMuVXibc6PBDlpqQ096ue6kH8Qdp8L9vCproWgwxePm3m9nz
	 pfsC4xK/hTMsVCFttX77nVh/atkUhcAWHYhtw2mGQwN38mOrIwwi2VJsYDNsvzf7tlwGV
	 qAj+Xg6kM8TjsR7Y+CimXqvAnAeV3Ojpq1WXO5bO3nP3Rr1CJddhRd54Y0VycDrGoMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354165;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ruSYjTU+/nDDI2o1CAaUTTzoImBtR21aK1RCNGoaU94=;
	b=O0Ba/a/Iut+68bbvTtUMki8JxneOQGbblX5RcP0YXuAAh9QrxY1HLkqMNOdg752RsbzM
	 GVlZS2dSlDBFdguVrmxG+2cGxbeJxIBrH/+o2fljnnhNmn11bV34HwWNJTiy6RD0UZipl
	 9xdmPdf8jSSnAwvWkhA0gf/Rp1L2rpjo3ecvklBcvypLvK8nflISmxynNQLr/UgHI25TQ
	 9j0QnnT73dLYIiFvg3yqGNgdcl6a8Vfb98t5C5A0gestA6uAT5MXU+bUvDLIF8pcv9mBu
	 wmWDdd3HcJ7VEoH9sw4HM5k47x33Yv5N6hL4ogSYOexSvDtzRz/zigiCLTP4W95x+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E685A606A332
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 03:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E685A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app1 (Coremail) with UTF8SMTP id IAEQrMA2e8xtMBJrsoZJAA--.28125S2;
	Fri, 04 Dec 2026 11:15:57 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wAXrDxiMBJrvhhBAA--.48986S2;
	Fri, 04 Dec 2026 11:15:48 +0800 (CST)
Message-ID: <eb20ae51-70ad-46f8-a93c-6bd5f178d147@hust.edu.cn>
Date: Fri, 4 Dec 2026 11:15:46 +0800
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
To: Pavee Zheng <yanzzp999@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Weijie Yuan <wy@wyuan.org>,
 Pavee Zheng <pavee.zheng@gmail.com>, linux-doc@vger.kernel.org
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
 <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
 <20261204030815.48907-1-yanzzp999@gmail.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <20261204030815.48907-1-yanzzp999@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:IAEQrMA2e8xtMBJrsoZJAA--.28125S2
Authentication-Results: app1; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvdXoW7Gr1DCF13ZrW8ZFy5Wr1xXwb_yoWftrc_u3
	WrKr47GrW5Jr48G3ZayFs3Zr4Y93WqqFWrtry0vr9xJFy5Jan5GFy0gas3twn3Jws7Kr1x
	CFy2qrZ2vr4avjkaLaAFLSUrUUUUnb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbHxYjsxI4VWxJwAYFVCjjxCrM7CY07I20VC2zVCF04k26cxKx2IY
	s7xG6rWj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI
	8IcVAFwI0_tr0E3s1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIec
	xEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGw
	C20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48J
	MIIF0xvE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E
	87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jfvtZUUUUU=
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/4/26 11:08 AM, Pavee Zheng wrote:
> On Thu, 3 Dec 2026 22:36:53 +0800, Dongliang Mu <dzm91@hust.edu.cn> wrote:
>> Nit: there is not a base commit in
>> https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.
>>
>> Where do you obtain this commit id?
> (Replying from my backup address as Gmail temporarily blocked my
> replies from pavee.zheng@gmail.com with 5.7.1.)
>
> Thanks for the review and the Reviewed-by!
>
> Commit 799dd9365531 comes from linux-next (tag: next-20261202).
> Sorry about that -- I will base future docs/zh_CN patches directly on
> alexs/linux.git (docs-next).
>
> If you'd like me to rebase and resend a v3 based on alexs/linux.git
> (docs-next) with your Reviewed-by included, please let me know.

I think this is better, but not resend. Just send a v3 patch.

Curiously, which tool add such a commit? b4? git format-patch should not 
output this commit.

Dongliang Mu

>
> Best regards,
> Pavee

