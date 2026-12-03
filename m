Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308637;
	b=TyBojTs4M3C3by+cIasna8pMFT43ezJwxzCcr+ivZ0fg8V2X9bJcTJ4yQPdiAsCIX39F
	 iJshYZXbHvHaNlzDfOLh0oklNCVVLDW+3T7RCZYD3Gkn4Kvyy6NnxH2SOgHfmOrMJbmBF
	 5SokqlI8GlIBi2oZGLzCK26c1BuduR7AvF1JL/mqtx/kwtsBj6PNEdQpZs91vQC6lm+ug
	 Lkvd/Imkmz7FX2gSS9oN0HdZoQR5WqYaLYkSWjjROsqkX/zIMV6GhONltgpdwUH7r5YkE
	 4FjD7OfqfN0dQA/r8LXWzHqYSLdipZNubPSPpjipXvd5m0j3INVfPF+FlmAilHTzbOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308637;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=8EVO/vODbIRoVaDMyMWnwxuyn/KK2RjWcKHF77gbdCk=;
	b=A5vHLwBao+GBedXmG3WnUPP4Gtdg1IavBsrokHj97ATe99ig1u8RYGYy/DGJBFBmNI5c
	 MJe4IVnE3bJc5znJvgub5lD1aAa+pjLrqoJBwriC9PCvqC0hYX1rpYOqFj04Wzegq/72k
	 L/7iTa833+BdLHXAyRqw/jMTpH4pFxVfLzc2trpIgeedhSl2tpwIObwKZyPhCinZmVXRV
	 qS70ZKklceqq7WWsEM6Ph1ach/8xrZkNcVC4h5sd2xz2zsFIY+e2IhIRTC6/MX5QxQKZt
	 p2b1ZIUOoK5ktaeHE1a2UQBY9f/YMRtd1kFrq9FD4sWZzZjrh/dqkmU0KAA+qEx8L2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0E48B606A6A8
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 14:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E48B606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMB2Ww6IfhFrcW0WAA--.6320S2;
	Thu, 03 Dec 2026 22:36:56 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXUDeFfhFrSy2TAA--.35729S2;
	Thu, 03 Dec 2026 22:36:54 +0800 (CST)
Message-ID: <5d0a13cc-b5a9-43b8-ae32-27a7ac1eeec6@hust.edu.cn>
Date: Thu, 3 Dec 2026 22:36:53 +0800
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
To: pavee.zheng@gmail.com, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Cc: Weijie Yuan <wy@wyuan.org>, linux-doc@vger.kernel.org
References: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <20261203-patch-zh-cn-cve-sync-v2-1-365f94316775@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IQEQrMB2Ww6IfhFrcW0WAA--.6320S2
Authentication-Results: app2; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxJw4fGFy8tryrGw1rXr47Jwb_yoWrKF17pa
	nrKF1xJws3JF1YkryIgF4xuF1FgFW7GF9rGr47G3W5JFn5Ga1kGrZxtFyjgr9rWryrC3W7
	XFWqkFs3Cry2yFUanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQCb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vE
	x4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAaw2AFwI0_JF
	0_Jw1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF
	0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0EF7xvrVAajcxG14v26r
	4UJVWxJr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26r4UJVWxJr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48JMxkF7I0En4kS14v26r126r1DMxkIec
	xEwVCm-wCF04k20xvY0x0EwIxGrwCF04k20xvE74AGY7Cv6cx26r4fZr1UJr1l4I8I3I0E
	4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_JF0_Jw1lx2IqxVAqx4xG67AKxVWUJVWUGw
	C20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48J
	MIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E
	87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU3YFADUUUU
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/3/26 10:29 PM, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
>
> Translate the newly added "Getting security fixes" section of
> Documentation/process/cve.rst into Simplified Chinese, preserving the
> upstream :ref: cross-reference targets to process/security-bugs.rst.
>
> Update the translation through commit a0062a099c40
> ("docs: cve: Describe how security fixes reach users")
>
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Reviewed-by: Dongliang Mu <dzm91@hust.edu.cn>
> ---
> The initial Chinese translation draft of the added section was generated
> with an AI coding assistant (Antigravity) and checked against the
> English source. Verified with tools/docs/checktransupdate.py (0 commits
> behind), scripts/checkpatch.pl --strict, and in a Linux container
> (Sphinx 9.0.4) with "make htmldocs" using both
> SPHINXDIRS="process translations/zh_CN" (0 RST syntax warnings) and a
> root Documentation/ build scoped via include_patterns (0 warnings on
> cve.rst; verified both :ref: links resolve to process/security-bugs.html
> in rendered HTML). An unfiltered full-tree "make htmldocs" build was not
> run.
> ---
> Changes in v2:
> - Move the AI assistance and verification disclosure below the '---' cut
>    line as requested by Weijie Yuan and Dongliang Mu.
> - Link to v1: https://patch.msgid.link/20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com
> ---
>   Documentation/translations/zh_CN/process/cve.rst | 24 ++++++++++++++++++++++++
>   1 file changed, 24 insertions(+)
>
> diff --git a/Documentation/translations/zh_CN/process/cve.rst b/Documentation/translations/zh_CN/process/cve.rst
> index e39b796efcec..82486a2812d8 100644
> --- a/Documentation/translations/zh_CN/process/cve.rst
> +++ b/Documentation/translations/zh_CN/process/cve.rst
> @@ -87,3 +87,27 @@ Linux用户都应该意识到，大量分配的CVEs与他们的系统无关。
>   说，整体问题的解决方案并不是在单个更改中找到的，而是在彼此之上的许多修复的总
>   和。理想情况下，CVE将被分配给所有问题的所有修复，但有时我们将无法注意到一些
>   修复，因此某些修复可能在没有CVE的情况下被采取。
> +
> +获取安全修复
> +============
> +
> +安全问题的修复与所有其他修复一样，都是通过 https://kernel.org/releases.html
> +列出的稳定版和长期维护版内核版本送达用户的。这些版本发布频繁，且每个版本都由
> +众多社区成员作为一个整体进行测试。CVE 分配团队会在 linux-cve-announce 邮件
> +列表上公布这些修复，并且仅在修复进入稳定内核树之后才会公布，因此在对应的 CVE
> +公布时修复已经可用，没有任何供应商会比其他人更早得知某个 CVE（极少数
> +:ref:`受限披露的缺陷
> +<process/security-bugs:Disclosure and embargoed information>` 的情况除外，
> +其中不包括 :ref:`AI 发现的缺陷
> +<process/security-bugs:What qualifies as a security bug>`）。所有这些都面向
> +所有人免费提供。
> +
> +应对 CVE 的最佳方式，也是获取修复的最快途径，就是运行这些内核版本之一并持续
> +保持更新。不再受上述列表支持的内核版本，只有在有人向后移植修复后才能获得修
> +复，而这项工作是在内核社区之外完成的。
> +
> +如果您的内核来自某个 Linux 发行版或其他供应商，将修复合入该内核是该供应商的
> +责任。内核开发者和稳定版维护者负责发布修复，但不会将其集成到各个供应商的内核
> +中。如果修复送达您的时间晚于您的需求，请向您的供应商提出，尤其是如果您为其支
> +持服务支付了费用，因为保持内核最新且安全正是该支持服务应提供的一部分。如果您
> +的供应商跟不上更新节奏，有些发行版会紧跟稳定版发布并及时提供修复，且同样免费。
>
> ---
> base-commit: 799dd936553182df5770dde7f38d94c8337df75a

Nit: there is not a base commit in 
https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git.

Where do you obtain this commit id?

Dongliang Mu

> change-id: 20261203-patch-zh-cn-cve-sync-02e0f0e0b0b6
>
> Best regards,
> --
> Pavee Zheng <pavee.zheng@gmail.com>

