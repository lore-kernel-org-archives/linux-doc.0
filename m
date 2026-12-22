Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797925247;
	b=bc8X95+TpeUmdjd764YKFvkdKy6xn61dgJXM2COQSK4exDBNRfST9i7qQMouMH3C0Afe
	 ACrkO4Sjv51R9f6i4KfUBBBga0zlpVY1rwPRhAxnkfp8pCtmVEeSyU53L0Bhur1oZPVcC
	 G4CjW7KMVxrft6wZ0wrPela69VdQrMCmTi/AdjfYVbaTkPWwbeihrPM30uJm06/djGkdo
	 DRoEgfMRdAjFWIYf1Grahc2HyEkq5igzs22wQbpwm9OAOUQU2BX3K6CbjQxLKRXINcCa9
	 rgs0mrE/UZ9PClwMf89qmA5PhnsHuUXlBVeV1/fGB9sTH83PMlwlAteA7zv8NtctKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797925247;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pO8FOmvlqCBdlKpzUVx/g5u3O9yiGtVp8SRHhPZnkn4=;
	b=C556VNa8l/ZljG+/Ev2j003UaS/oIHfbgxfqGfVpKgu+d2gQSDvG3nfO7JV45CTV/Mpo
	 NTcNCiyUem8I2lfLie0wGBG15xg+JO5PQLo3uQCNL6oOF6l8Yg7D/GhHX5pLUEH2DSucG
	 PPvK5AZO7JKAXwxj3T4zRMPQ86VQ2TbnPXrPKYwTnmqBKAhIEFyVKGj0UbCjVLS45xEsX
	 iIW9dB9GhesKMZ7byJ9bQ/rz7wChC9obHRuRn5++tiGLq8/naKwTFMmfEct7WCjOy8FXH
	 KnRKg4oAt/cqrdiLYmuI91Jedj/2Z+JlUTyxpMPvF31y66GUHf7iRXspGOoNtyzWM+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=GVFN0RJm;
	arc=none smtp.remote-ip=95.215.58.143
Received: from mta1.migadu.com (out-143.mta1.migadu.com [95.215.58.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678D8606A336
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 07:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 678D8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=GVFN0RJm
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+Q+2gFxpD31XvhvWT1z6a9Fji0D5gbjiNpAr064p6F4=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797925244; v=1; x=1798530044;
 b=GVFN0RJmhWdRATamIdQov8dY8lfkSabEIMogJehhsQCPdyLG03+m7F3UskiNL4I9JSPijh8s
 8pDdLW+SPEc20nRrKOxTb0YyVv7SVJf56g4lISLZAELFZHbP8QdznrnDQfSlGNzfNIZO94VzEXt
 Hhn8au0dSvrAynOWEmb+Jrv5clHz6ydbv/GeOjW29PmDEkSo9geCoLiYWMK+pCdz7XLwU2YbpIh
 1vCqoGMct/EnvlAT9C1JCIi/+e0plNOZXprAitSFJl7cO7BGdleS/tTesPRdrX//oKVT6G3YtE/
 /DS65VWmv8hcw47BA/OLqdf97j1dzTaA7ipZvkEwTM1Dw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a362bdda2f9efe41;
	Tue, 22 Dec 2026 07:40:44 +0000
X-Mizu-Trace-ID: a362bdda2f9efe41
X-Migadu-Flow: FLOW_OUT
Date: Tue, 22 Dec 2026 15:40:35 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yi Dongquan <1050663363@qq.com>
Cc: linux-doc@vger.kernel.org, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, chao.liu@processmission.com,
	Yi Dongquan <2206114165@stu.xjtu.edu.cn>
Subject: Re: [PATCH 3/4] docs/zh_CN: translate key request documentation
Message-ID: <ayopcxhK_Gvjult0@wyuan.org>
References: <20261221072945.199503-1-1050663363@qq.com>
 <tencent_172CEE05D237708CEEA098193831CDE31A08@qq.com>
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
In-Reply-To: <tencent_172CEE05D237708CEEA098193831CDE31A08@qq.com>

On Mon, Dec 21, 2026 at 03:25:01PM +0800, Yi Dongquan wrote:
> From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> 
> Translate Documentation/security/keys/request-key.rst into Chinese.
> 
> Co-developed-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> 
> diff --git a/Documentation/translations/zh_CN/security/keys/request-key.rst b/Documentation/translations/zh_CN/security/keys/request-key.rst
> new file mode 100644
> index 0000000..3578cac
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/security/keys/request-key.rst
> @@ -0,0 +1,184 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/security/keys/request-key.rst

Sphinx complains:

Documentation/translations/zh_CN/security/keys/request-key.rst:75: WARNING: Inline literal start-string without end-string. [docutils]
