Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299039;
	b=z8rJ1CqNtvlLQcWnpOOR51WVw4xhyGDFAOpQVohFtagzUdO32Bjhx9T3vA+GzsIaYPo9
	 OOTAAaDq9SUM2nJudHvPUIN204Vd18LVbtV/4qVF+VF32Nqr9n+2zSxu6SyTAKqTMxxrn
	 dEdYMOHGS20prDtQmMwd/ED/a1nIS6mmKnPl2cjMePWuzGJJN0LZF9QCTJ8QiILcmGlbC
	 OA7/DimOX2iYP6NTOYcuxbcrL5ZsHGoLlBSDDMeVNAXWV6q5Pl7W6rhPYERXwqPo/3Jf4
	 Xwl5xAuTM3srGsEktxcb11+HfP9E7K2JhjUA/JjO0Udaoxaa2PL0vPV8xyVrYL9rJSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299039;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Q8x8I6uGs9BwdOhRRK9Fjb5fnUJyTAQUWigsYowOnYg=;
	b=jSf4V9fwjmEyL2mmJaUDKuVtahHKKRFDFna9qwYX4QWenwiZ09PmrXQb5I9WrVZHm4UP
	 zTbdb2o9wN562TgAmZvMf4dMCz/JJpaUB+c9OKKjGzyYFPu2VtQ1kw99W5EiKqWgLpEwO
	 FFJE55IsCPiCcJQjnRGp+hA2GEhprzEZylmLcxqDsaZZkOZtrlVVtkDQtR5ChRajcrZI9
	 bG9ntH7Tull+AFLohL4sU+wNgphIemzkjNL0LZyzl02lEOzGYc6oXw4kwEWp0259lQa0o
	 PltS8mmPWspdinrbfQeON9BKm1v42pZe2zcDZC1Hcg55Qwu+Oxo3iOphhnR+oFY1RBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FJ9jpTVW;
	arc=none smtp.remote-ip=91.218.175.173
Received: from mta0.migadu.com (out-173.mta0.migadu.com [91.218.175.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CAE606A322
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 11:57:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CAE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FJ9jpTVW
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZuoAeHS/epkgrZuhPoU66Rf4QYPEGXKFL3EI2jvVZFw=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796299037; v=1; x=1796903837;
 b=FJ9jpTVWth2S8FleTEvQKoO+OJ16iCW8yWylJFdPq4/o8D6sCUBSzdQNttnbDm0BHgyYFG5w
 6CzRiRrn/qd0ZCnW4tCsdyWnKPj8lOVkKvwt+c+dVV9V8YRcSyZKxTP7Ttp3Yi50WtsvM3rnjY5
 qd9bNLiQYE8HUKkO2fZEZErjp/IZPxj3l2kcsIhCncmkeOK8z0oH+LDLUzq4pL+seF5tRufphrx
 sajWctKaFURC3FAhs7h6X3cbmq9W58z78ExGZ7pMaP4vnSrGddW9r8FXwJFE1MVj7OF0EXKMQOy
 j+ZM47oAckPkurUwk9lF8q/Wl0llqXUnkRhQTPvmxPsBA==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a617678b610b8471;
	Thu, 03 Dec 2026 11:57:17 +0000
X-Mizu-Trace-ID: a617678b610b8471
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 19:57:08 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Chen-Yu Yeh <chenyou910331@gmail.com>
Cc: alexs@kernel.org, corbet@lwn.net, dzm91@hust.edu.cn,
	si.yanteng@linux.dev, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 05/13] docs/zh_TW: process: add changes.rst translation
Message-ID: <axFZFGnwkLA1cpC5@wyuan.org>
References: <20261123110637.172045-1-chenyou910331@gmail.com>
 <20261123110637.172045-6-chenyou910331@gmail.com>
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
In-Reply-To: <20261123110637.172045-6-chenyou910331@gmail.com>

On Mon, Nov 23, 2026 at 07:06:28PM +0800, Chen-Yu Yeh wrote:
> Translate Documentation/process/changes.rst into Traditional Chinese
> from the current English text, including the minimum version table
> (Clang/LLVM 17.0.1, Rust 1.85.0, bindgen 0.71.1, pahole 1.26) and the
> GNU AWK, mkimage and rustdoc sections.  There is no zh_CN translation
> of this file to consult.
> 
> List the new file in the toctree of process/index.rst, before
> programming-language as in the English index, and drop it from the
> TODOList.
> 
> update to commit fd5425b67355 ("docs, resolve_btfids: Document kfunc
> BTF annotation emission")
> 
> Signed-off-by: Chen-Yu Yeh <chenyou910331@gmail.com>
> ---
>  .../translations/zh_TW/process/changes.rst    | 530 ++++++++++++++++++
>  .../translations/zh_TW/process/index.rst      |   2 +-
>  2 files changed, 531 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_TW/process/changes.rst

[...]

> +取得更新的軟體
> +==============
> +
> +核心編譯
> +********
> +
> +gcc
> +---
> +
> +- <ftp://ftp.gnu.org/gnu/gcc/>
> +
> +Clang/LLVM
> +----------
> +
> +- :ref:`取得 LLVM <getting_llvm>`。

Just use "Getting LLVM" here, IMO.

> +
> +Rust
> +----
> +
> +- Documentation/rust/quick-start.rst。
> +

[...]
