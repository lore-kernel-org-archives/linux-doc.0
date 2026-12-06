Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.79.88.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572930;
	b=JvfX9uzSh9wk5J9sm1O0WExOK3/rXbx+HWabv+1hDQdVp59quZYwWo/DhqOfprERME4w
	 pxU/U7HO4hB4ASCExoDuZ9IqCfBuPMLM+Vu12sUowOdcMTx6xf25wqwbQ77tpyFp0fjxB
	 /SOTHiIuuE1C4738EN9k7dv6XBwAkyxCAyKOh0f/R7axyz9abeLWsvdVWdU7EzrP1LMKj
	 cRGujkmSYde3GAV+59ufdlgFxwQDE1ThNJJv8R5vzBp2xumEhmKGRecHNVzqLR/sUQTEF
	 MCo1xrhUSZrnI/AMb2DBWjxomybC1WWKKqhkRyLwktU5qUNYBbTg9HqYEG1Hywv+MYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572930;
	h=DMARC-Filter:DKIM-Filter:DKIM-Signature:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type;
	bh=KPPm1fO0oCV5uIbtiv8CUsMHHi/4hNTcDqXm5rIf/+A=;
	b=GBcO4Qtbm/likdTyA+vAz0850+xQ3frzAhlb1gs3sKqxg3XFuxb8CZKZW7orz09E6icg
	 9TLquAj5fVf1EJ+ssfuruaei39ymPebPnbaYOatfrVJPX1dl4xZIJnA421PVd+WQB0R/O
	 YGp4ZQ2VgnnZv2oY4mZPPydkZm2xRV4DSGzH/mNK2uBE7XlcJq90EbyMP2PjVY/dEinW8
	 vKxrw3mcaKx1KuKKCw8Y/FVbTczaYfpITBKfHWVhhf7UskeHscVYdduJSu7FgTml2YCLG
	 C7rMs5d24ltyUZdDAvJmQUeFZ2vpKUDI5Ayoju6cYS4bD90U6HnZscljzgr/sc9ooPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lwn.net;
	spf=pass smtp.mailfrom=lwn.net;
	dkim=pass header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=aQOLmvOW;
	arc=none smtp.remote-ip=45.79.88.28
Received: from ms.lwn.net (ms.lwn.net [45.79.88.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37FC606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 16:02:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lwn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lwn.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lwn.net header.i=@lwn.net header.a=rsa-sha256 header.s=20201203 header.b=aQOLmvOW
DKIM-Filter: OpenDKIM Filter v2.11.0 ms.lwn.net EEB3640662
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lwn.net; s=20201203;
	t=1796572923; bh=KPPm1fO0oCV5uIbtiv8CUsMHHi/4hNTcDqXm5rIf/+A=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=aQOLmvOWh7nmXSrubBWL0ALPIzBt4Igun02VuKAoiu4m+k+XOWU301b1QtOJEvwpv
	 rQTQpl1yT0GlKOWqDPWc8Q/8zSpnuVl7pzXTxrZ1LyRGi+l/KzVbSK+3ZKOCAOWJMr
	 pkiJ0iA9NA22WHkHo4kg5Za+O+4aEZ8k77+F8dcVVTN/oBgJ+QWve8BtoBXGxIFMRi
	 o5CHgJzFU+R74wLUz16pnZWqQS3IquW+48bJTJLKZ7VR602FDuA4EzOLdLv3V5T0dT
	 /zQQWfw4dZMapD/d71SNs3ECkc9A0g2e5+MKIkdk4VVfy58gFZn+uyujY0h/fIc6ck
	 vxb2fBdj1UyZw==
Received: from localhost (unknown [IPv6:2601:280:4600:9f::1fe])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by ms.lwn.net (Postfix) with ESMTPSA id EEB3640662;
	Sun,  6 Dec 2026 16:02:02 +0000 (UTC)
From: Jonathan Corbet <corbet@lwn.net>
To: bobbyshop-vui <hqm.langtiengnhat@gmail.com>, linux-doc@vger.kernel.org
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org
Subject: Re: [PATCH 00/10] Add Vietnamese translation of kernel documentation
In-Reply-To: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
References: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
Date: Sun, 06 Dec 2026 09:02:02 -0700
Message-ID: <87pkve4cud.fsf@trenco.lwn.net>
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

bobbyshop-vui <hqm.langtiengnhat@gmail.com> writes:

> From: Claude <noreply@anthropic.com>
>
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

So there is a lot wrong with this submission, starting with a lack of
proper signoffs.

But before I accept another translation into the kernel, I need some
sort of clear description of who the readership will be, and how this
translation will be maintained going forward.

Please start by reading the recently added guide for translators.

Thanks,

jon
