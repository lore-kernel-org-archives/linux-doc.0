Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795905116;
	b=CVJS6JIk6lmRn2yqRVxmwfhGiacAwlbQobnHpYl9U+JnsN2TISQSIv3pKLvqyJ5mAC8K
	 bZ5rUd0GQhDBNHl2Sx3b3sWS2a7PEjAOi6ZZL5ViNBRzVEHLvixJFh0hVFHNq0CrdZZ4Y
	 svyRIxjzvLxGsxQaGsvdt8wMqoNy4asE67w05nCohC1iC/ixgGpufIp/DcAmHxE5YDHjD
	 SJ7txQtMy+9gGvbiffOrBg0LdvkiNFw6XtzY/8L3LDIx1PE4X4Ptzt44ylFv10chjMwkK
	 CsHUBDsxEGJ07VZcHa41AQgWeoKWO9/6VuBv5Nbjyf035is63d/pwBsemWmy4VeKiNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905116;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Fv0A3ywQYvIm+FNqN52bzgzJiKVuiKA7JL64Py0xNLk=;
	b=x7lh3tebTpCSNKlSdKjsbe05fHLkIxGjUpJBFHn13Tik7LX9JIxR4zkSlwmytkebC3DG
	 5SSKQtNOHoOnW13gGh6Usf9Dypzcx4r7f4QU19WPBA0an3nzu/wEFDj7CviL7hagV6In/
	 mtfAum1aorYf394IEIPXDSOYfEh8wRD6jaCs/JoMfZdNhfSn5RFb1Br+yXF7wtx5k49FA
	 A5yVjiUdyylHByt4xzTRgrCUavT/B/FnNdHuGeH8Jv/KtGkxqGXxkBp8tZWIpEOHZ4bzJ
	 HNuPZOZw3DMR6BcT7iOiJk10tr2BGww9jwHdhEOH1XRYaMrcDSdC7NsJSgxkqJm2yvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=riwDHrbj;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8FD606A31C
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 22:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D8FD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=riwDHrbj
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net CA905410B2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1795905116; bh=Fv0A3ywQYvIm+FNqN52bzgzJiKVuiKA7JL64Py0xNLk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=riwDHrbji3Z72UxcMBBW/wTeUO6wNtPsE9cLZLe89ZJAUCHXsQLSvr2dQZSQNdy4k
	 jdumNlW9fopIg0zrPXqSTBjpaHXlSYi1lN4zBRkAUnLO6LZuJO8/MT9afsQZFpspg9
	 RfaSUezqWB5VaFWuDBirutTwMd/WXsWKutWTbO91caWIxurkOkEmJopCTfaHCFgiQO
	 vIedhkn7de1UgXsDVe/wyR565MkCefUofJxZx5Kl7xO2e/bLsq4jro5TN68EkYBXvt
	 GVcau3HuYLsd7DPbqF7Py2LK8YcjCMXEPwTGi3uHjVkI3X0gkFyzLnuT/B2ZMeNmuK
	 CMRXfqpAb1M4g==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id CA905410B2;
	Sat, 28 Nov 2026 22:31:55 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: alexs@kernel.org
Cc: linux-doc@vger.kernel.org
Subject: Re: [GIT PULL] Chinese-docs changes for v7.5
In-Reply-To: <20261127074432.230097-1-alexs@kernel.org>
References: <20261127074432.230097-1-alexs@kernel.org>
Date: Sat, 28 Nov 2026 15:31:54 -0700
Message-ID: <87ld6ck2p1.fsf@trenco.lwn.net>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

alexs@kernel.org writes:

> The following changes since commit d3b70c91af11cdf08aebbfdb166b333ada0276be:
>
>   docs: ioctl-number: update DRM entries (2026-11-25 09:43:10 -0700)
>
> are available in the Git repository at:
>
>   git@gitolite.kernel.org:pub/scm/linux/kernel/git/alexs/linux.git tags/Chinese-docs-7.5
>
> for you to fetch changes up to b25dfb30dde02eff911950646bd9d6060337bd98:
>
>   docs/zh_CN: improve maintainer/pull-requests translation (2026-11-27 11:26:36 +0800)
>
> ----------------------------------------------------------------
> Chinese translation docs for 7.5
>
> Update the Chinese translation subtree for the 7.5 release cycle:

Pulled, thanks.

jon
