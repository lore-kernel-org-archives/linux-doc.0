Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924958;
	b=hz7kEBOiNAb/nedh+3S810hlWRHTIMt6mjFGB/6TgHqEvt6pJ5rdOZpAZR5J/nuAeq1G
	 zXNCj+FpvVl3KdVV/lGFGRzFx1WCxZIXjqyGuuduGciYfVdxquK8Isu099y0Y9KwgfRy0
	 4xCK1xp+8/1qb9RpsVuMoEzjp6YSFYW6niLRUKR43YgeXYGnzhOtTukO0BdxcbiVNWdIn
	 Y28g/TjqNQ5CrNiiGPLZkW2FkJvHRITMo6Gpnp9DnDeJLuTl5iQ/qc2yamVuOgtgtrKeZ
	 aw+a2vD1qCcIXIqL5Ll13VjkCjAoSqRyJ2eoPWbmZMq4dChevowXLCJIajlbtfreMQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924958;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=CUAxGy3GmWuRjvnOP8zIlCanNFVzprRHuSPTDOebn7Y=;
	b=bKAuT8mQGtQHppGDK74d+dpWiu1Z1I+l4WTxARQxE9M/B4idXfAwaFy7SxAJKX6A/6vG
	 XLHur0iLAZXpE0baGfnGn+F/7H1aZeDmPeUEj+OCNC+UNeK48jQ60N2DxDXirdedVuWat
	 Tf5dwFbzorADjxIGhGgS6gpDiaydIqT9O/EmObbSnuLJjnl7T0gNfF5y9+dGBMg75AQOJ
	 RaJgN4yMZQ8n62EbDd1oE4BjveQg7Lg5Rb/6WmRAGdLQy9Kfb2yY9SJfC4K2qa8rsvrIM
	 tf9Kw+XaLHUaVmKWZ2yhf+5k371bg2BsxZ539RLy1ZaTNYEwUpB0hD+jgm8zeSvHZrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZETuEvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3528F606A32D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:49:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bZETuEvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92781F00936;
	Thu, 10 Dec 2026 17:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924957;
	bh=CUAxGy3GmWuRjvnOP8zIlCanNFVzprRHuSPTDOebn7Y=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=bZETuEvPLNQaqVszyhGr1OKucvf5PqhXCZ5HnSDKw7Z0aUdM7aqWnFxzhmfmLwlXX
	 goW6ZMbCObrJGlJWYBR4JesOz5p46EH0S+skmcnc3vlnMiU3BwSjjll3QyJqygBMxZ
	 40kaD1tVRfTueZtpv399O60Icjux1SSsmkadcL5qgsn5ktfXs8J89Gzpop3CQVUbxh
	 J6CnD4jR3CEu8IPPgcjJEyb7+AHSpI9T1crEEiXEqDpNEwDzhmOvHEGwLpLN5kRlaE
	 WDflsS8+hoAlN9fU6/EhAHKrYpPCwwfCXQ2vptTpPC5pxo0C3dqxaMMRXMvEo7uqQ1
	 5vXC4i8UrhvsQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 07F54198003A;
	Thu, 10 Dec 2026 12:49:15 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 10 Dec 2026 12:49:15 -0500
X-ME-Sender: <xms:F-Yaa-ZduZG9aqereVWo_QFEw2ozoAUVWfE4Yr02i636RXw5Tu01KQ>
    <xme:F-Yaa8Ny4HW6JDLz4eTH9znFUaKX1HPjlIk4D6eUqCCzmJrsRJQtYVuFZVqAUu7Tq
    naZ89SRsBT_6f35dSnRb3LMd3PWHx42uvUG5bM5rP05mMu1WsIVZJdd>
X-ME-Proxy-Cause: dmFkZTFKhrSy0KXMwYHOLritgXjHYRTwI5jOcNxfifSgHghk188Re3IIff62WwRkj0SCMa
    QbIO7EtvOq5G76UeIjxJRlepQnFWnh1RZNcGZKkwnueHTZPLpLMNo1oWsbe+ezISnT1JB6
    JtNBcXhrMIMvkrFPc/Lwemp8fknKHhOpjtktEhgCrW6US/vsRVPnA+NgN9M/nfWY8F1Loq
    GsCDKWC7JEdrl+zQsYuegtDy445Q7od3ps4UWpi/ADkL91ZBLU5RSyTCXOZcQLPnM1EZeP
    X/e7ag8w0Nlg2HsVuBqRsS6jBeqieBLjfeY7xYnJgP1RwOZFLPuk5PWqZPfnYRklpSDoCG
    jgscHWre5poBypR/B8Q7VUkjLK2Q9NNaSoMspenTxmXEiKocb0igySTPNE2RzOVXVv9MbD
    Fs7ZZ6qF5rmoMKNlhoHPenahfrWgbqM2hACAA/aFCY0YfXnRhwQ3qhX6msLLKjdJtn0Pe4
    teXfWhHMR0X6uPmbvqvIq7vyhCnuG8RE40K3nLykMyN8Ow/Ou0kWIweltXvQyZErsRUYtk
    TiXi70WqlEeVrbd4Sou0Zl2aD2zrrgCuPHVOro+slyLQ0h2W0DtbHfT5LDHq06IMjW5vkd
    Hctf45t99rPMh4XAz+Vz3SYCLSaEAuoMmmCZ8i/r6vlGOGAe4dzlIIGm6zxw
X-ME-Proxy: <xmx:GuYaa_7cA5koZRVzRAR3XEYHAH9KZBUr6NNwM0jotx_wnNtBEtYMiA>
    <xmx:G-YaawybXHn6Kc7CYliyEb6GiAQh1n1x_2JjHK2FgJlU13OBfWoYlA>
    <xmx:G-Yaax-z3j_iouo6NjUk-IUKJNF6RFpbqdQGIzlL5T-uxT_g2QrJMA>
    <xmx:G-Yaa0EIx5zvzdmZOv7McmKrDc_LwHuLoZ7au-8XrHBwAlxyK4dPFA>
    <xmx:G-Yaa7CigAfAsSO4UFdKGDSH_9SZ0dWZiJaGqNvTy66ZlNsIA3qM4y39>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 76202F80093; Thu, 10 Dec 2026 12:49:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 18:48:50 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Mikhail Rudenko" <xyzzy@yandex-team.ru>,
 "Ilias Apalodimas" <ilias.apalodimas@linaro.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>,
 "Javier Martinez Canillas" <javierm@redhat.com>,
 "Maarten Lankhorst" <maarten.lankhorst@linux.intel.com>,
 "Maxime Ripard" <mripard@kernel.org>, "David Airlie" <airlied@gmail.com>,
 "Simona Vetter" <simona@ffwll.ch>, "Peter Jones" <pjones@redhat.com>,
 "Helge Deller" <deller@gmx.de>, "Hans de Goede" <hansg@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Randy Dunlap" <rdunlap@infradead.org>
Cc: linux-efi@vger.kernel.org, linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-doc@vger.kernel.org
Message-Id: <306859a9-e548-4939-9130-7f1d0adc8251@app.fastmail.com>
In-Reply-To: <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
References: <20261210-efi-earlycon-v3-0-126a3425417c@yandex-team.ru>
 <20261210-efi-earlycon-v3-3-126a3425417c@yandex-team.ru>
Subject: Re: [PATCH v3 3/3] video: aperture: hand off EFI earlycon on aperture
 ackquisition
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 10 Dec 2026, at 18:41, Mikhail Rudenko wrote:
> With keep_bootcon, EFI earlycon can keep writing to the firmware
> framebuffer while a graphics driver takes over. Add a handoff option
> that unregisters it after framebuffer/drm device successfully acquires
> its aperture or when a conflicting-device removal helper is
> called. The option opt-in, default behavior is preserved.
>
> When handoff option is effective, unregister the EFI earlycon when a
> graphics device driver ackquires aperture (unless it was unregistered
> earlier).
>

Why would we ever want non-handoff behavior? Shouldn't we just do this
by default?

(note that this is a question, not an invitation to respin the series
with that change without any discussion whatsoever)

