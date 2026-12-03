Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300292;
	b=YZE/cit/ecLypi8CYs04jl1M0+Zauq7F6lPJNKMHXm6VJSSm4DRMAh/BVLibkprXgvlb
	 7gpcxIyh1r6bckGxYqhnaR3MGByBHE2UGdYzkQzLhOISIwQrQSymwk/XnhuPQFWp5ZPRQ
	 q9D50KSLf7EIGpUFbATmCxUvZqu9o39fPWP8OCclkqbt5H0wVI3jzv/KtoioWpJrjv1qB
	 +z76/OzgURyGQDFpZBaKcrzruFivi8pLzm68Oih6a5q+Sbbe8HeF9lvJrQ9NAOBU9l+sr
	 9/7R7p2r4hzhUTXaGef0OSi0b5nHg5ubva8QhE1uzck7aQsDBpfJraKfJ1BXquOBssg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300292;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=V2nQ4TDrV+YDgfXfe3Jvd6TL6WrrOUoM7wOETy/3CBQ=;
	b=Zxa6+gcIiMczLzQc/KJYpIoPJWsc3pyrAELGd/CdO55VnifHdYftKkld1OJhkt+Sa+Zy
	 AzyqvK0Uy4G7M43rS6h85ipRzHUSxEUK/6rzFXIvQkoHnSeiNB+zvV8xg2Lnu+N3/hAo5
	 B5WcHIHOUrloRARoixA7iajqqR76SVS2pnQGUTPzrtncvTHOVQHU5dzRPD+G/7Uj82bId
	 pEMJIuWN56SrDwXRnAtP5fAcZD+qcZpyViFjOgzeGFKshtH0RWU4CDWqz+TgLChCq1hjD
	 iXIqQQuyA1ZsdD0mZTq3hmtymzN3yQYV/fTeymiZnuJzOv4cxtpXJgxMzTQw8g2dQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NWXmJONT;
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A81606A32C
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 12:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49A81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NWXmJONT
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wrEqXrGma5osLGheyva+sOrAqP6CaukxUxuJQ+bYxhU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796300288; v=1; x=1796905088;
 b=NWXmJONTW87ESyNnaIQ75E+q0TN5Il2ivFL17OiBlgh8faNSDcVdtO5v3fEE0FxKR6HIqCeh
 g3Lxh4zme8hZw+6Ju6Rg+9nYs1fi+pidlAH9PHE9jTZeDd1wXQZRg1pYhhDkBIkMpixaGAXCs43
 TVV+ZCaIEEfTveaqqRl3KE2Tsilalz8GRkPr8oJPXcZl+7A+cdGQ9kWbW+ZY4vpFyOBwTDZ6S6h
 aysdPcCRw2quK1F6GT85XZeuBmUAj9gAqdofqqccKco7sxosir9nzBJG/vh9leUjlqNt+n6jS4B
 2GEVRNSNy4B3gvqosz9a8Ow/FOXLHgHilacuQVty1/0uQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5dc98246ef8efa0d;
	Thu, 03 Dec 2026 12:18:08 +0000
X-Mizu-Trace-ID: 5dc98246ef8efa0d
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 20:18:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Pavee Zheng <pavee.zheng@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH] docs/zh_CN: sync process/cve.rst with upstream
Message-ID: <axFd-tuPM551y0D-@wyuan.org>
References: <20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-patch-zh-cn-cve-sync-v1-1-33a62229fd5b@gmail.com>

On Thu, Dec 03, 2026 at 09:38:50AM +0800, Pavee Zheng wrote:
> Translate the newly added "Getting security fixes" section of
> Documentation/process/cve.rst into Simplified Chinese, preserving the
> upstream :ref: cross-reference targets to process/security-bugs.rst.
> 
> Update the translation through commit a0062a099c40
> ("docs: cve: Describe how security fixes reach users")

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

The disclosure is very much appreciated but please put it ..

> 
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---

here.

>  Documentation/translations/zh_CN/process/cve.rst | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/Documentation/translations/zh_CN/process/cve.rst b/Documentation/translations/zh_CN/process/cve.rst
> index e39b796efcec..82486a2812d8 100644
> --- a/Documentation/translations/zh_CN/process/cve.rst
> +++ b/Documentation/translations/zh_CN/process/cve.rst
> @@ -87,3 +87,27 @@ Linux用户都应该意识到，大量分配的CVEs与他们的系统无关。
>  说，整体问题的解决方案并不是在单个更改中找到的，而是在彼此之上的许多修复的总
>  和。理想情况下，CVE将被分配给所有问题的所有修复，但有时我们将无法注意到一些
>  修复，因此某些修复可能在没有CVE的情况下被采取。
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

Although we have the corresponding Chinese version of security-bugs.rst,
it seems to have not been updated for a relatively long time. So I think
it's okay and fine to use the English original here. We can switch it to
Chinese version when it's updated.

Thanks.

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
