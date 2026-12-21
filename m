Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830121;
	b=rdwSRTRIkFuJleA0llrmT8W427yf7Bc4TUEGBRMVzepMObbI36gp8AqK1arSv7oNAa0i
	 v8tjBM7+li+Q5ovONnkobupW1UXkfygP/EYkjf1qi6W6qUrTS+kD7sVmzoWT2thFrFMwO
	 HaQBmmuEoL6v0G0Kg6IgZQvhjBQoyu6lSbWENTSIbSLW3fCdwCOPa5R7ihLFEZGUUB7/I
	 pUrPUpkDolKoH0J8qx+SFjo1HCMUa+/DlL4beCowUQTxoqXHPAs74nTnPUtLlh0EEb4Q5
	 ydEycpcR8ESsFxgPMoEuYG9Dfc3pEmNFxqbc1EYrreWycsGxSBbBlK8FkKLOw+SY8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830121;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kcOqidm7h2Op72qZWimhei7TLeI2TACF1PFai3ue2jo=;
	b=xKY5hYhaIqB+NvObaGc1RStekaomy9uzLpLV4QG7D//I8ow9p85v1wZkSHBez8Bpy8RY
	 xrr9rOqF9ur2IJtfhB5R9grxzS0NgxDZsmgvk8Td8twJRXMnEFghy3pHTe1LHluuf/XnC
	 CXU0qIC/UhrcyDhPyCQ6pg3PLmnlhqRSUctGpah1ujFnpBhWagK4xQmCdkoZSe5HaUWvt
	 U896m50GzmOc8jGUderla74nWn0MSlW81K2b9yj5q5JMdDhcflHWoOV5U6ii0qZvk2fYB
	 IIR08VXZ6iy4sPBJlZZedHQNSx6KSyeZ83JkxKZRX3D/8Gecy54+Is2p02YsgI9glPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=XO+IBeuO;
	arc=none smtp.remote-ip=95.215.58.168
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A521606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 05:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A521606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=XO+IBeuO
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YgO7hRRDxWZ/v7OyX3SF6GLYg93dhg86/NRBdookbwE=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797830118; v=1; x=1798434918;
 b=XO+IBeuOBsaVWu9jM2a0DJKZAc5TgFmPVv4Mm7hN7ytZLRgVYb7cwNUnzQAb6al4Com2m3RG
 CReGx9R/ocV64zWaaExNq5+gdsE3PLJG5QW6584qSq9lZGLlYYb8RAtaxrYwlASFqFv0ddg6Lfk
 6hnDfwpcDWs81aOb5dinLmV9u7nzPUNngf38iAsVxtvJCuDvt0hB57hhMnReKZHCw/qQaF+FTlN
 Ha1mnADHGp6YXCFpEilAIhsohHd0WUZvLcPVvy8fxpCZvFwN68lusdfMBy/M+IFmM4wncKckYG2
 3cypKjWQTbbB7V/CG50GuyD0wcKDPfbM0xE091A4WX7Vw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a2e60a704e43cb78;
	Mon, 21 Dec 2026 05:15:17 +0000
X-Mizu-Trace-ID: a2e60a704e43cb78
X-Migadu-Flow: FLOW_OUT
Date: Mon, 21 Dec 2026 13:15:09 +0800
From: Weijie Yuan <wy@wyuan.org>
To: YikunWei <YikunWei@126.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, dzm91@hust.edu.cn,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v6 3/4] docs/zh_CN: Add backporting translation
Message-ID: <ayi13ZhOif9n8nuf@wyuan.org>
References: <20261212073757.4-1-YikunWei@126.com>
 <20261219053319.6-1-YikunWei@126.com>
 <20261219053319.6-4-YikunWei@126.com>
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
In-Reply-To: <20261219053319.6-4-YikunWei@126.com>

On Sat, Dec 19, 2026 at 01:33:18PM +0800, YikunWei wrote:
> From: Yikun Wei <YikunWei@126.com>
> 
> Translate Documentation/process/backporting.rst into Chinese.
> 
> Update translations/zh_CN/process/index.rst to reference the new
> translation and drop the item from the TODOLIST.
> 
> Signed-off-by: Yikun Wei <YikunWei@126.com>

Although it has been a while since I last read this article word by
word, I still remember that it flowed smoothly and had no major
issues. So I will no longer nitpick now. Hope this translation could
help those folks dealing with stable tree, or hope we could get some
feedbacks from them, as I heard many discussions and grumbles during
the CLK conference last month.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

> ---
>  .../zh_CN/process/backporting.rst             | 458 ++++++++++++++++++
>  .../translations/zh_CN/process/index.rst      |   2 +-
>  2 files changed, 459 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/process/backporting.rst
