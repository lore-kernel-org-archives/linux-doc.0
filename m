Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310028;
	b=5VP2CFfLougIQ4mGLdemr9094JaMJv6ASnlDda8JhlteS3ZKuWPnabQpCJNCzRlhDGT+
	 Sdr5JJ73YyPUeo2wkAgB+bVB9fqC5lUPRXIE5k/7ZgdfULNC4FZjVBnjoo613zbtz3eqz
	 u69bv7MfvtWpQIs/JitND+vzyP7a13C9lJaBgPCLvU60z2osXO5tk8NtbPDtX0kOrGbCK
	 fjjlfnqMM50dWphxlSDtFkiOUKwjx5uGLSp2mXvGz4BkiFyUdkr74fD7NhRjgJ7ounAO8
	 sjkWmioKyG1hgZc8yhaLnNqqdzXwMw0v05RnmMutPXkrOFaaUyskfSoFlsc1qINkH6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310028;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Cc:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=+mFAfAjhSgX53bzquY3ALosHYFR5aXqjYasICYCdvXE=;
	b=kv4SdVxV53f364Dkz4FYpmq/BUuYWHlZl/fQyzu+T2ymY9W5bQCx7U+THeNeT7E6/GRO
	 8S1rNQQbHruA77Iaiail/fD6pLa7J4hctVwZZ7o5vQF8OMqPyE0fWx+dXUXST0BZqFycs
	 aCiZ3mxYQO0kpR9Pb2gObMhVdko1GVh5DOhdNIbddYYZmn+FnDR+DVi5bFyyQAwNxb3X1
	 Bqk3sgLBFi4as//UwTMN82IkNIyx5xioxJBByOQCw+KjwIvBJ87QN6S35yW+CUMZdryJx
	 0nV7jvwlRg/CKL1kT80fm52cdGKddPVM5PAIuNjZwjk6fDPnI9bJ5RYqEftiePQrLJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI+emL2q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8CB606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 04:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lI+emL2q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9FC21F01566;
	Tue, 15 Dec 2026 04:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310028;
	bh=+mFAfAjhSgX53bzquY3ALosHYFR5aXqjYasICYCdvXE=;
	h=Date:Cc:Subject:To:References:From:In-Reply-To;
	b=lI+emL2q6mMb73sRAolVBlFEuy/gG6Sca1QwfAlt9lOJHVeWcuTdqJlI0m2MLPNMk
	 ByOx9JIR4qfgeClN+TCLjQQyn7GY+f84jKM8iqAH66uPnjjxH0HNGPK3KeYMtSrXBN
	 DQHhlxxyELlhmRH2pyur6Z+iBIg+R19TGrWZH6pduc+wRrSbBHSgPdGwmyU1nfFYmh
	 LzW6M5p625/k+3EtyLNTeCGDWDuzcz92Uk0gq/TfS9VmPLCUFGEL61WNPQ3RvkNb8y
	 aTM2duzc6Ky1iiEXE9GQ52QWv1jW9rzWWSyBOwmZqBscnrk3RrnFIqLJEJsKs9qem9
	 0zJztHpgoWzfw==
Message-ID: <75d7ccfa-a07e-4f79-a04e-6ad83c8b4b7f@kernel.org>
Date: Tue, 15 Dec 2026 12:47:04 +0800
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
Cc: chao@kernel.org, corbet@lwn.net, linux-f2fs-devel@lists.sourceforge.net,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH] f2fs: doc: fix broken Flash Card Survey link
To: Hojeong Park <parkhj062@gmail.com>, jaegeuk@kernel.org
References: <20261205081011.64244-1-parkhj062@gmail.com>
Content-Language: en-US
From: Chao Yu <chao@kernel.org>
In-Reply-To: <20261205081011.64244-1-parkhj062@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 16:10, Hojeong Park wrote:
> The Flash Card Survey link returns HTTP 404. Replace it with an
> Internet Archive snapshot preserving the original survey content.
> 
> Signed-off-by: Hojeong Park <parkhj062@gmail.com>

Reviewed-by: Chao Yu <chao@kernel.org>

Thanks,
