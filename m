Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202551;
	b=pacHmjkHTkXeMBPVkWWT+iIb2D976EGN+x8tGUMYaNWfwKoeRUCh08WDAy2QI8SfulMQ
	 Pz2B4FQy54Z/HszD/wcHhniewC9r5SRE6Z2rhVu5z5IrWPkW3NENOYsGitqsS4WFwJD2/
	 Ri7Ge4R7oQU5TuKKDdU0HKQBPqkvJLs1ujPYIHcp410kHoXjjWkNwxXdcAtHG6Ldim0MK
	 cb2RveweSmVKNnl5OAqSfgvi63wCubtn5WylisY1Uy/6Rwwt1gqiCrWys0zVXtwK7cNnf
	 ziPNOPv6Bx8kyzOalSmiEhBf5ZfLIcrPPlYPbUzPVxx0fwG3r3QueoAy7ueKybWguKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202551;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=xRBj7We7iRxl+MEIrT+s52Un7fAl1E6xzNABXZ0d+qI=;
	b=2eg6fLU6SSUldW26gFTlbs951fGZUcSCLhxJ8RioVu1WKD5Ej3fOuaC+TcLXXXrwB//P
	 Bd29RIJKQoUWfo292Xc5Mx7Mr59B6agBYTlQAJexM3fUc0ykuVMlAEVEcJekyg/zQD5WK
	 2NsebQF5pdUXjjtjJwVz6MBM/fKs0uwBTrpdGL5gFqw0M3hdvIvVF13It2k28VbQesvux
	 JM+SS9FZQvPS3/eldXaF3G0Cs5GUaN/YXE0PQL7N9hZnYkZl3Q3k3hmhh1ObHTKntADyo
	 e4kYXYERDO7xM7R41cFULIV1a9UoZCeqjO2m426RvVzBDI5si3epdb+PYVCRfisAMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=VYYqXQmw;
	arc=none smtp.remote-ip=95.215.58.139
Received: from mta1.migadu.com (out-139.mta1.migadu.com [95.215.58.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BDD606A32E
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 09:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BDD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=VYYqXQmw
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xWKvRvsBINv4WNXvdrDHjb6xh2HWWo7P6x6HtbL41+M=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796202547; v=1; x=1796807347;
 b=VYYqXQmwqK/SfeTwydTCPeb866VxvN1zjOJk9uDIfHdpo0tR8eVDCB46MJsOgmnxxD6hFox1
 bzizYmL+AyNS2/gFMesVrm2r8b45BzdvWmk+779qwU+nN5jbm03RU4VeGTcXLDVwbdv7ZZPVq9y
 3v4oAOEOEf/l/VE6PWl5jurkwqH8WiC7u8UcOaYSoZfaIqzM8sXfSV4a3KrBEOlmbBLRZgPKC4R
 9hnPi3HDLnAGcJGCd0Hen5/Dn0qK10a9gac8RwK1xp2yaIjJ1Sco4RTZqHo9QCNVBUbdffjjbUB
 d6D8HfiDvgnv2yXV1BrMrITg6VI2tAVnntQSzZN2kK1yg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id cf78cb995ac1e709;
	Wed, 02 Dec 2026 09:09:07 +0000
X-Mizu-Trace-ID: cf78cb995ac1e709
X-Migadu-Flow: FLOW_OUT
Date: Wed, 2 Dec 2026 17:09:02 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 15/25] docs/zh_TW: process: sync management-style.rst
 with the English original
Message-ID: <aw_gLjFQ75cAo2JU@wyuan.org>
References: <20261123110217.170025-1-chenyou910331@gmail.com>
 <20261123110217.170025-16-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110217.170025-16-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:02:06PM +0800, Chen-Yu Yeh wrote:
> The translation carries no "update to commit" marker.  A comparison
> against the current English text shows every section and footnote is
> present, including the :ref: to the decisions label from
> commit f77af637f29d ("doc:process: add links where missing"), but the
> prose was converted from zh_CN and many sentences drifted from the
> original:
> 
> - restore the emphasis the original puts on words such as **they**
>   (commit 26f67b4c6e4c ("Documentation: management-style: Fix formatting
>   of emphsized word")), **avoid**, **two**, **in private** and **will**
> - retranslate sentences whose meaning had been lost: "doubly
>   managerial for making two inconsequential decisions", "coming up
>   smelling like roses", "Oops, not again", "Suck up to them", "in a
>   sanctimonious voice", "doesn't scan nearly as well", "Tag, you're
>   it", the flame-war hint in footnote 3 and the first footnote
> - call people 笨蛋 consistently for "d*ckhead" (one place said 壞人)
> - keep the book and song titles in English, as in the original
> - localize terminology (內核→核心, 文檔→文件, 項目→專案, 網絡→網路,
>   爲→為, 着→著, 裏→裡)
> - number the section headings "1)" ... "6)" as in the original and drop
>   the blank line at the end of the file
> 
> update to commit 26f67b4c6e4c ("Documentation: management-style: Fix
> formatting of emphsized word")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> ---
>  .../zh_TW/process/management-style.rst        | 294 +++++++++---------
>  1 file changed, 153 insertions(+), 141 deletions(-)
> 
> diff --git a/Documentation/translations/zh_TW/process/management-style.rst b/Documentation/translations/zh_TW/process/management-style.rst
> index 2cef0ef25ede..0d583a089f31 100644
> --- a/Documentation/translations/zh_TW/process/management-style.rst
> +++ b/Documentation/translations/zh_TW/process/management-style.rst
> @@ -6,204 +6,216 @@
>  
>  .. _tw_managementstyle:
>  
> -Linux內核管理風格
> +Linux核心管理風格
>  =================
>  
> -這是一個簡短的文檔，描述了Linux內核首選的（或胡編的，取決於您問誰）管理風格。
> -它的目的是在某種程度上參照 :ref:`process/coding-style.rst <codingstyle>`
> -主要是爲了避免反覆回答 [#cnf1]_ 相同（或類似）的問題。
> +這是一份簡短的文件，描述Linux核心偏好的（或者說是胡謅的，看你問誰）管理風格。
> +它某種程度上是要與 :ref:`process/coding-style.rst <codingstyle>` 文件相互
> +呼應，而寫它主要是為了避免一再回答 [#cnf1]_ 相同（或類似）的問題。

Shall we link to zh_TW/process/coding-style.rst?

I could do it if don't mind.

The other parts look definitely good.

Reviewed-by: Weijie Yuan <wy@wyuan.org>

