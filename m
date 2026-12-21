Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829352;
	b=BAx1qy5CsLeJE2ptBW5izr5HUk76GX1TJCgrxgUK2bYqZR46i8U0YbfN1BQe7oGyxnrU
	 Myr1XGcSG6gIa6WnK1MBLpc++JGFvdM334PzFrAdbWUY16xMBlRSZvMgDQrofvyostjSV
	 f667ZJkMboUo/loUO4vXF+edsluKdnMMMffKd4nxR2UxtAUe/SyzCM0dF5GKaqQb4k97L
	 yzbFKArxYNGPKvuQAkHACgUskHvKQk6iG/kxfOIkIMe8nhneO10mWfXRUIIogJhVBWCzl
	 3SHN8U1kV5fVCKJuIhBmYoQIPb3tLhhF26/GVYHp/cfnYeCQqyzPBjXzCv9m8nn/zMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829352;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FFLDS0Sot+juypPn+ky290l0hhjIe7KyclWEw8jaTY8=;
	b=qQ28/nlD9P8fp6IzEWf64isXqzd+oL7jvYWE/VFFLAbcI+T8Cb/nnJh0e8SLfNROlliI
	 1jGiJBgPDbRFzIUo5XmQ1iHCXt2JVOJXIrXgIBJXq3CFEyBkl8jJfNEjHjdflGjaVO5zK
	 EgPYSs5MjfkBRDZDs/DLsTJWoc1Pm6R23C7+vCszdRZWKPsiINdc+Hzn4OIAyJ+5Lsc84
	 Mm5PPufx6tVYAEg3rQycKfA2N9tNitdJghDEiovPowxvx3tqv3iKed3a/J+jbxv59jD4y
	 hRgf7/ClaZOomRxubQUOcf0mIvjz00PJQt2tQeGwwgZ3wx3n43zNBhJKfEnfw9OZTgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NWJNd5ra;
	arc=none smtp.remote-ip=91.218.175.158
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0D4606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE0D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NWJNd5ra
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=OOjXAiH4U/ZJxrjx3g/Co+lVOk8XD0FVRpNwZKrT0a4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797829349; v=1; x=1798434149;
 b=NWJNd5raXJPfSOl/dWYMnbcY/PV3T84Z3O+Wru/O8DYSiLhHDX5eEM5HzV8waH1bNV5xTC1H
 gfDUFPxWqYJKonh/RZNPNIisqYI1uanELMZN9f3VteDj+moZKjWYOTIK77aVV586KSLaRLoesqu
 t/OtgStjtBeUw4/ALB/xQzN311n/ZeJ8yvC2IROsrk8UVKJmVtL2DWlcLXRwAx0yJ5yO6vo3aOo
 fVP9mWYuofJz3SXnP3oklmUP+8wL5Mz/opQgms9MKE3W4BQEdhEXwIctmmFkSHwCz0ovlDjma/w
 FcJCCWHCqaSuO1aB5HeROOvoUSv/TSS9wKChmHFtxkqHw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 45afb4a79e115089;
	Mon, 21 Dec 2026 05:02:29 +0000
X-Mizu-Trace-ID: 45afb4a79e115089
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:02:21 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 1/4] docs/zh_CN: Add contribution maturity model
 translation
Message-ID: <ayiy3b3K30XZov9B@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com>
 <20261219053319.6-1-YikunWei@126.com>
 <20261219053319.6-2-YikunWei@126.com>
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
In-Reply-To: <20261219053319.6-2-YikunWei@126.com>

On Sat, Dec 19, 2026 at 01:33:16PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate .../process/contribution-maturity-model.rst into Chinese.
> 
> Update the translation through commit 10a29eb658b3
> ("Documentation/process: Add Linux Kernel Contribution Maturity Model")
> 
> Signed-off-by: Yikun Wei <YikunWei@126.com>

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../process/contribution-maturity-model.rst   | 79 +++++++++++++++++++
>  .../translations/zh_CN/process/index.rst      |  2 +-
>  2 files changed, 80 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/process/contribution-maturity-model.rst
> 
> diff --git a/Documentation/translations/zh_CN/process/contribution-maturity-model.rst b/Documentation/translations/zh_CN/process/contribution-maturity-model.rst
> new file mode 100644
> index 000000000000..63be68d73c64
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/process/contribution-maturity-model.rst
> @@ -0,0 +1,79 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/process/contribution-maturity-model.rst
> +
> +Linux 内核贡献成熟度模型
> +========================
> +
> +背景
> +====
> +
> +作为 2021 年 Linux 内核维护者峰会的一部分，与会者围绕内核维护者招募以及维护者
> +接棒这一难题展开了 `讨论 <https://lwn.net/Articles/870581/>`_。讨论形成的一项
> +共识是：作为 Linux 内核社区一员的各家公司，应当允许工程师把担任维护者纳入本职

Nit: original word: conclusions 结论, consensus 共识.

> +工作，使其得以成长为受人尊重的领导者，并最终成为内核维护者。为了维系一条稳固的
> +人才梯队，应当允许并鼓励开发者承担上游贡献，例如审阅他人的补丁、重构内核基础设施
> +以及编写文档。
> +
> +为此，Linux 基金会技术顾问委员会（TAB）提出了本《Linux 内核贡献成熟度模型》。
> +这些针对上游社区参与的共同期望，旨在提升个体开发者的影响力、加强组织间的协作，
> +并改善 Linux 内核生态的整体健康度。
> +
> +TAB 敦促各组织持续评估自身的开源成熟度模型，并承诺做出改进以与该模型对齐。为使
> +评估真正见效，评估应吸纳来自组织各层面的反馈，包括管理层以及各个资历层级的开发者。
> +本着开源的精神，我们鼓励各组织公开其评估结果以及改善上游社区参与度的计划。

[...]
