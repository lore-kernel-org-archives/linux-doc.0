Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306218;
	b=I2HH+ZjjmssZykIwlurjrhaQMf6mfq72+S8xqYY49C/tir0MXddMiB3rvTB4GK5cy+Zs
	 AcDJ/TJVUzZR+0BEoE+zE3rYq26EPmEJSiW7ScotiYllVgOMCRX07qfnzJHUpsObixZ14
	 sxdHDiAEcGIXoTrsp4KD6YPOrgEZ2JdfJy2tCI6E5kxwfqIW4sTJO/My7vhtdDm27oVTI
	 CzPc6pMzG22Rvq/JGl0Uvx5n3QW6OpOkDz0dCuy9vn5vcMHkXzwBErNJVrNZC9Nk1r8yP
	 G2gMiDXBVD4M+ZEwcKlWxmstNYaZISN8fjc/BEsvhMdf4WKS1MwWQtknuK5NhLclLTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306218;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=pYviATI9DqHKBxwjNKs6nGIHv/eRPx+UwTsbr2iHfY8=;
	b=zN11q5ir/VGpHtc6+kid2MjEHl3OG7wSGmpDuQCNHsPhJ+9eJ2rO8ZFIqcDwX9y52Dd0
	 280F6LH/94kncKnHXBVX7BCZ1BI2XJGOWvjwOL2ejgAbaRuZvismj7DTkmKEIrAQV1pUB
	 vQKBjCZyoSOI1ItqWAiCO6FD9fIeMFlJ5g/cSN609Tl0Wpg2wZiR3QR+ywHoXbqukmpIV
	 h/iqGOugPUKZs+7Z80aMcVzsvrCpgNa0MUu8msJjwm0LQT9fyxrSRPKEJMnC3Ot9t3R94
	 zmECU3lypdvnf2P1Ung3x2VhS42dIVveWxX3Ej3v53hh51JdI2ApAgYF7nBm+5TzvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BFE9606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 13:56:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.52])
	by app2 (Coremail) with UTF8SMTP id IQEQrMBGKw4cdRFriFsWAA--.6439S2;
	Thu, 03 Dec 2026 21:56:44 +0800 (CST)
Received: from [100.81.40.43] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wBXQRcWdRFrq_s+AA--.49212S2;
	Thu, 03 Dec 2026 21:56:40 +0800 (CST)
Message-ID: <50f8dbdb-dd50-403c-991c-687e02e7f192@hust.edu.cn>
Date: Thu, 3 Dec 2026 21:56:38 +0800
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
Subject: Re: [PATCH] docs/zh_CN: sync process/cve.rst with upstream
To: Weijie Yuan <wy@wyuan.org>, Pavee Zheng <pavee.zheng@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
References: <20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com>
 <axFd-tuPM551y0D-@wyuan.org>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <axFd-tuPM551y0D-@wyuan.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IQEQrMBGKw4cdRFriFsWAA--.6439S2
Authentication-Results: app2; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWFyfGw45KrWrCr1UKF48JFb_yoWrtrWxpa
	92gFn3Jws7G3WakryxWF48Z3WrKFyxGFW7Gr17K3Z5JFn5Ca95GrZxtFyjgr9xW34rAF1j
	qFWvkrZ3CryIyFDanT9S1TB71UUUUjDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQGb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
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
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E
	87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07jDkucUUUUU=
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/3/26 8:18 PM, Weijie Yuan wrote:
> On Thu, Dec 03, 2026 at 09:38:50AM +0800, Pavee Zheng wrote:
>> Translate the newly added "Getting security fixes" section of
>> Documentation/process/cve.rst into Simplified Chinese, preserving the
>> upstream :ref: cross-reference targets to process/security-bugs.rst.
>>
>> Update the translation through commit a0062a099c40
>> ("docs: cve: Describe how security fixes reach users")
>> The initial Chinese translation draft of the added section was generated
>> with an AI coding assistant (Antigravity) and checked against the
>> English source. Verified with tools/docs/checktransupdate.py (0 commits
>> behind), scripts/checkpatch.pl --strict, and in a Linux container
>> (Sphinx 9.0.4) with "make htmldocs" using both
>> SPHINXDIRS="process translations/zh_CN" (0 RST syntax warnings) and a
>> root Documentation/ build scoped via include_patterns (0 warnings on
>> cve.rst; verified both :ref: links resolve to process/security-bugs.html
>> in rendered HTML). An unfiltered full-tree "make htmldocs" build was not
>> run.
> The disclosure is very much appreciated but please put it ..

Same comment here. This statement is suitable as comments instead of 
commit message.

Then this patch looks good to me.

Dongliang Mu

>
>> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
>> ---
> here.
>
>>   Documentation/translations/zh_CN/process/cve.rst | 24 ++++++++++++++++++++++++
>>   1 file changed, 24 insertions(+)
>>
>> diff --git a/Documentation/translations/zh_CN/process/cve.rst b/Documentation/translations/zh_CN/process/cve.rst
>> index e39b796efcec..82486a2812d8 100644
>> --- a/Documentation/translations/zh_CN/process/cve.rst
>> +++ b/Documentation/translations/zh_CN/process/cve.rst
>> @@ -87,3 +87,27 @@ Linux用户都应该意识到，大量分配的CVEs与他们的系统无关。
>>   说，整体问题的解决方案并不是在单个更改中找到的，而是在彼此之上的许多修复的总
>>   和。理想情况下，CVE将被分配给所有问题的所有修复，但有时我们将无法注意到一些
>>   修复，因此某些修复可能在没有CVE的情况下被采取。
>> +
>> +获取安全修复
>> +============
>> +
>> +安全问题的修复与所有其他修复一样，都是通过 https://kernel.org/releases.html
>> +列出的稳定版和长期维护版内核版本送达用户的。这些版本发布频繁，且每个版本都由
>> +众多社区成员作为一个整体进行测试。CVE 分配团队会在 linux-cve-announce 邮件
>> +列表上公布这些修复，并且仅在修复进入稳定内核树之后才会公布，因此在对应的 CVE
>> +公布时修复已经可用，没有任何供应商会比其他人更早得知某个 CVE（极少数
>> +:ref:`受限披露的缺陷
>> +<process/security-bugs:Disclosure and embargoed information>` 的情况除外，
>> +其中不包括 :ref:`AI 发现的缺陷
>> +<process/security-bugs:What qualifies as a security bug>`）。所有这些都面向
>> +所有人免费提供。
> Although we have the corresponding Chinese version of security-bugs.rst,
> it seems to have not been updated for a relatively long time. So I think
> it's okay and fine to use the English original here. We can switch it to
> Chinese version when it's updated.
>
> Thanks.
>
>> +
>> +应对 CVE 的最佳方式，也是获取修复的最快途径，就是运行这些内核版本之一并持续
>> +保持更新。不再受上述列表支持的内核版本，只有在有人向后移植修复后才能获得修
>> +复，而这项工作是在内核社区之外完成的。
>> +
>> +如果您的内核来自某个 Linux 发行版或其他供应商，将修复合入该内核是该供应商的
>> +责任。内核开发者和稳定版维护者负责发布修复，但不会将其集成到各个供应商的内核
>> +中。如果修复送达您的时间晚于您的需求，请向您的供应商提出，尤其是如果您为其支
>> +持服务支付了费用，因为保持内核最新且安全正是该支持服务应提供的一部分。如果您
>> +的供应商跟不上更新节奏，有些发行版会紧跟稳定版发布并及时提供修复，且同样免费。

