Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796560796;
	b=w4v4TkYNDZejCqaE92qKT+QgJDZ6nhkSJXftXH6EBtxGUeu3V2zSu43LOP97BOcd+6zx
	 CZOmblSOR6KR+NwY5S8dqNu4WSZuXEU8k8k94H9DSCbf54ZEdu6UZo/Y3PnEguPux0Kcn
	 9k7LDDwD01cnyxYX3fHlC9i+fmhv1osOea9BdwpozEcQsgROWFeBiQsyY4MX00V7MNMuZ
	 5hC0TTHN9Gxs7xmco2FvJ0ERz19JcD4tKYDscq/JQxLnC5RjrnKNkr+3cs9BAgqPqGAE4
	 cVUlAVTnWsz9hj4SdzUOSCLN8kKf0kyCNXil8nI/uSPw64W6R7fN4D3s4eDDb/3ZDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560796;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TkwpSs8Z40PBTxrpLIOiI/OvT99Y4S/jP5C5XYrd2ek=;
	b=lC6nydtdE3Rkph534G9LD+aZY5bUDa6whaEbo0/GjVeIcqXYvw1BsBDvq4fWI7/HHO+l
	 LwpUyxhsi6PwZyORNbCOAUAttPCL+I+u0OrSwWAXWKqOekneFud7T7t5aNR7qQILFs6nZ
	 W7vO4uqYw98l1qlUt83OAQWziVxt0rhwgmEDsMr4KFhVzh84DzD3XbbTYHuIAKn7t2s40
	 Yzi0kA6d+1DV6wl7ZkTk2MG7Z1eSTb0LJloMlXvCjZ8i3xuWvoG555MkQNnFk+gm/AMZm
	 mTngLRpx27LtSmXdYtYP6aBq3N8mUDADJR8MT6dLbQ0MXw5aiPq3f2pkZb6YlBmE2dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=PKEnzzcx;
	arc=none smtp.remote-ip=95.215.58.117
Received: from mta1.migadu.com (out-117.mta1.migadu.com [95.215.58.117])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A119C606A334
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 12:39:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A119C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=PKEnzzcx
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=8ZSH3INTZhR1DhPYz+LnNev1Qwc8UuZ8BBybu8EqLuU=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796560793; v=1; x=1797165593;
 b=PKEnzzcxj3hZ/1uLkl8APnw9WDQzKZ2cas4mAsdJe22j8bMwMcjuxQS71K2wnB3DyTF8ztCD
 xN9PDb2ssafA6sGKWFtuBlAY8HojyUQwYiuMsIOaLuLK6cre6hDYCAjI3g1ZXCQoMlYJDgQZb66
 5odDNBPNmsVR0NS3LZkEk5FDqqeDibKhc/U1Kx1yNlMHLT/RGr7HtSEsE1KrFqlW/x4pe87cgWX
 X0Ig+gHSGWSOzPnSgNXDmMCXKv+yeRFWcSCi+U8mAu/jJ8/kZ03HTMwIp4tw/Fepi73Qfte6J4H
 2PJ5Q8gr3OIeIFd4V9w6PHQCqXF6Lsvtp4ioiwYKNLrcA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dee1de7802c30ab9;
	Sun, 06 Dec 2026 12:39:53 +0000
X-Mizu-Trace-ID: dee1de7802c30ab9
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 20:39:45 +0800
From: Weijie Yuan <wy@wyuan.org>
To: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
Cc: linux-doc@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, Claude <noreply@anthropic.com>
Subject: Re: [PATCH 00/10] Add Vietnamese translation of kernel documentation
Message-ID: <axVXkUB9ZHSUZ9M6@wyuan.org>
References: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>

On Sun, Dec 06, 2026 at 11:33:20AM +0000, bobbyshop-vui wrote:

> From: Claude <noreply@anthropic.com>

Hmph..?

This is *not* how we work.  Since you want to translate our docs, then
you'd probably read our docs carefully first.

Thanks.

> This patch series adds a complete Vietnamese (vi_VN) translation of key kernel
> documentation, including the development process, coding style guidelines, patch
> submission procedures, and other essential resources for kernel developers.
> 
> The translation covers:
> - Process documentation (code-of-conduct, coding-style, submitting-patches, etc.)
> - Cross-references to Vietnamese documents where applicable
> - Proper Sphinx integration for the documentation build system
> - MAINTAINERS entry for the Vietnamese translation maintainer
> 
> This work makes kernel development documentation more accessible to
> Vietnamese-speaking developers and community members.
> 
> Claude (10):
>   docs/translations: add vi_VN skeleton
>   docs/translations/vi_VN: translate first process/ documents
>   docs/translations/vi_VN: translate submit-checklist,
>     generated-content, coding-assistants
>   docs/translations/vi_VN: fix submit-checklist title markup
>   docs/translations/vi_VN: add maintainer and MAINTAINERS entry
>   docs/translations/vi_VN: summarize howto, coding-style and
>     submitting-patches
>   docs/translations/vi_VN: translate key sections of coding-style
>   docs/translations/vi_VN: translate submitting-patches in full
>   docs/translations/vi_VN: fix Sphinx errors and list summaries in
>     process index
>   docs/translations/vi_VN: point cross-references to Vietnamese
>     documents
> 
>  Documentation/sphinx/translations.py          |   1 +
>  Documentation/translations/index.rst          |   1 +
>  .../translations/vi_VN/disclaimer-vi_VN.rst   |   8 +
>  Documentation/translations/vi_VN/index.rst    |  71 ++
>  .../vi_VN/process/code-of-conduct.rst         |  86 ++
>  .../vi_VN/process/coding-assistants.rst       |  78 ++
>  .../vi_VN/process/coding-style.rst            | 479 ++++++++++
>  .../translations/vi_VN/process/conclave.rst   |  39 +
>  .../vi_VN/process/development-process.rst     |  19 +
>  .../vi_VN/process/generated-content.rst       | 114 +++
>  .../translations/vi_VN/process/howto.rst      | 158 ++++
>  .../translations/vi_VN/process/index.rst      |  58 ++
>  .../vi_VN/process/programming-language.rst    |  60 ++
>  .../vi_VN/process/submit-checklist.rst        | 137 +++
>  .../vi_VN/process/submitting-patches.rst      | 830 ++++++++++++++++++
>  MAINTAINERS                                   |   6 +
>  16 files changed, 2145 insertions(+)
>  create mode 100644 Documentation/translations/vi_VN/disclaimer-vi_VN.rst
>  create mode 100644 Documentation/translations/vi_VN/index.rst
>  create mode 100644 Documentation/translations/vi_VN/process/code-of-conduct.rst
>  create mode 100644 Documentation/translations/vi_VN/process/coding-assistants.rst
>  create mode 100644 Documentation/translations/vi_VN/process/coding-style.rst
>  create mode 100644 Documentation/translations/vi_VN/process/conclave.rst
>  create mode 100644 Documentation/translations/vi_VN/process/development-process.rst
>  create mode 100644 Documentation/translations/vi_VN/process/generated-content.rst
>  create mode 100644 Documentation/translations/vi_VN/process/howto.rst
>  create mode 100644 Documentation/translations/vi_VN/process/index.rst
>  create mode 100644 Documentation/translations/vi_VN/process/programming-language.rst
>  create mode 100644 Documentation/translations/vi_VN/process/submit-checklist.rst
>  create mode 100644 Documentation/translations/vi_VN/process/submitting-patches.rst
> 
> -- 
> 2.43.0
> 
> 
