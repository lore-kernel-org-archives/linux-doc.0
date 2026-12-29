Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798556922;
	b=VbGcJADZXrMw8eEMeTym2pspIQqQ//+73dqOUZkNt98/VoYEAmHUL2EemuIprWny+W0d
	 S2pWIqvlN+TVb7ZPq/qUouQ4n6zO+AoX2nbh7WvgY9psgUEx6vY4/+5Ln8O6zGbpbOP27
	 qa1ua2r+I43+QicIeoR0d3ml/JTidqc1ktbEBHzl209AFDScnAW+kZGHOSAdF+b6oQUK3
	 2McyAI4mwIfezDzTOtvsMltathT53bw+f61JNZxj1QA7jM8ndXBLh+O5om7asCWdTGGxX
	 6UZ2s0d1vEbor1Lle8yGoPyWHI1F5xYCOQtXpsGd2TWMJjZTQYvw7ojHAkO+a4tSs6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798556922;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=vKJS0Sd7WYeLiC4fdtEcfFKJHRpm4so9ujUcU52qJyU=;
	b=WdAy1jF9UxVAMgoUvU5cPXHfDDP9dNrMuaH34EObme3ncPMSsNncLkRz8+nT1NLXzM/d
	 PsXpwHoFYzbYikc0hOYQcAFMT7Y1l02hzGnK1vmq21EDdFVjMJTYA2BSu/9GcsK9gZ6ZB
	 1ZBMewmEU0J616/APQMp0HaNcdMn+29z40/XPPuKfcdXMLiDN7iOcsk7K9K+hT/zP2POm
	 8KCvkTd6QdLw0aJ4RnHfmBnkuT3b2BjjSV7azL2pzwvvFuLuzTURI5Ic3V6Fl9IP4ErGw
	 VGaLSIDnbS80WOmFiDYLE/VorOEhW4VDYWLzm9uO377y5GaWMSpI5kf/kI3rsbKEYkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=H99KdNmF;
	arc=none smtp.remote-ip=91.218.175.1
Received: from out-1.mta0.migadu.com (out-1.mta0.migadu.com [91.218.175.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40534606A335
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 15:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40534606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=H99KdNmF
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VaQlomkKyth3rXRgKfk4UJk3qjDnSXeWFHjYz/nY9Ak=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798556919; v=1; x=1799161719;
 b=H99KdNmFTe0hjmMr1DkGwXQGQohDlPbUdGQAukfinc/dJvM7mgfIRg9BDF1F1/EUdU+SCyLP
 tLXTvNiCClu+LaUKPMCKZ+MKo7g+eZ4ybTXRSIFfGsxohfkoiLMx+NdzIe/i6LXJMkpmd2xO+0l
 rzLyMibviQnSVbvQo67YZZDpQ/z/W1Vd++FLXgc1YZk1CivfLqFuk/CC/2OyY17FKOKboIkk4i+
 NrRXeKD9VIsiq3bEMbhJjAwT09CJqETZZHo3WFTom0sLcKw8JYfQU7sg85TxGQvXsfVoB+5FP6r
 cH6bl0K9BfFnh4zZe1tgBwjOvuCTR9yHM0D7iNerbdpOg==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a6405ee3c8449ed;
	Tue, 29 Dec 2026 15:08:38 +0000
X-Mizu-Trace-ID: 3a6405ee3c8449ed
X-Migadu-Flow: FLOW_OUT
Date: Tue, 29 Dec 2026 23:08:34 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Yiming Wang <yiming050305@gmail.com>
Cc: Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] docs/zh_CN: Add locking/pi-futex Chinese translation
Message-ID: <azPM8vJjV7c4wX4J@wyuan.org>
References: <20261205215929.97891-1-yiming050305@gmail.com>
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
In-Reply-To: <20261205215929.97891-1-yiming050305@gmail.com>

On Sat, Dec 05, 2026 at 09:59:29PM +0000, Yiming Wang wrote:
> Translate .../locking/pi-futex.rst into Chinese.
> 
> Update the translation through commit 95ca6d73a8a9
> ("docs: move locking-specific documents to locking/")
> 
> Signed-off-by: Yiming Wang <yiming050305@gmail.com>
> ---
> The initial Chinese translation draft was generated with an AI
> assistant (Claude) and then reviewed and revised line by line against
> the English original by me. Verified with scripts/checkpatch.pl --strict
> (only the MAINTAINERS warning about the new file) and htmldocs builds
> via tools/docs/sphinx-build-wrapper, both full and restricted to
> translations/zh_CN, with no new warnings.

Sorry for a late response. The reviewers' bandwidth is indeed
insufficient nowadays.

The patch looks good to me in general.

>  .../translations/zh_CN/locking/index.rst      |  2 +-
>  .../translations/zh_CN/locking/pi-futex.rst   | 99 +++++++++++++++++++
>  2 files changed, 100 insertions(+), 1 deletion(-)
>  create mode 100644 Documentation/translations/zh_CN/locking/pi-futex.rst

...

> +为什么需要优先级继承（priority inheritance）？
> +----------------------------------------------

Nit: Priority Inheritance, uppercase. But don't worth a reroll only
for this.

Thanks.
