Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797877102;
	b=2a0SBGnUGsUHv8PVJ8g15x/aUakf0iRuNxQTINingA1TAX+dDpuvT16Jo8cww4X7EGc+
	 CiO/v//S7BXza+WdhZkVk3K4/cqeabB0Eth3nhwKGDFiSwMP2v9pfv2cs18OoCnTeoQPq
	 oIN/Ob96QJGKzcGYuDsB5iP1+eqlWqNnTKqdv9/spAfLtebWOQIreD7Yw7ILjKUhhSKkq
	 KGA1E2ggZ+uT9sMjClhbxGnIen6ZxHA3I7yc0h102XwuGOm7taoBWZ2K0z/eAJQvpO3uN
	 5Hz8mwNhJjC2x1Tg5/Pz+N0SsmbXEGXDh8l8NWDnMLjVcIzK/1zpRGKxNJm1mbyhsEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797877102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
	b=peOrwMfEUle36qwM0XkXNbDHpH7StTG1/VzLMEfGvYVwklSeRj6R4b9vhJePMNdg3GvA
	 rHWCUhzxVZViAHwqI/twf/rwGH3p6367JZkTu6sLJHzU53qsyTB+e4UEqDmOhJ0kzgvI8
	 SYKrFzSk67eM1LcDB7J3yjlZcfR2KN99M2RnBkCrQr3DZwPTph6p+KmlIB7TcvE/4NMDI
	 pj7jMDLZzeYwR16JaSvmUMWBFPGMQbqBwg6fYK01zzxAteio43/aoYizRW5bng5wBlZ58
	 ldrs4UjXPFU4h5jCmwYJhF64Bm3iRoY5TbZMqhfcKWAIQu0mwx/qG7pT/5pmAti3lTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67A9606F170
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E67A9606F170
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zEwqkm7a
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1a3c08d6928so6522039c88.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 10:18:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797877101; x=1798481901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=zEwqkm7aGvAt9cWDn4li7ayo+iWayrkwn9nPWDXlIKRByuSQd18c1kqGBlQ2gfzEwu
         5McxttT89c+K3U9MTLrlc4rnpNwHNEETlsJmh2+vtxSOGoEfan+WdA03ArPgarKyyFoQ
         Joct3Zab9a4xe4S3Zg4NQv0cbHYNEkBb2e6T3d/LmfXAat7ulTwNgC7k0FBCVhQYrc4Q
         gMyAH1j2s0jYc2rTUXuxNH49q54gcRhb2ocVfWVFPOAJ9Qrz8Dvgv5yhr68HBQ7UJrKT
         vVfAdOq/kqjF8rXG7TqRnw3FYLRPvHNE2B6JY/GiGXcdFeIqDbC6izGv+z4FPWL/bwp9
         0Spg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877101; x=1798481901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sut8fxs2dhXYQ0BhQtu1URtOHnNarlhs5lxx1cYVFbc=;
        b=q7OElDt5OpDRByHXgGE0lQVrmn/BT4VTiEDip/LBqqpNZUomnfORJXmM6lwOASSsF5
         TQhYtO6xSZGRsZKQnS/x9wTh8gW2L2k78RqjKjpyX7DYYPQMVAnJzyVXG6A26pD3K80Y
         SLhbjdYszsu5dnTNScKP1U3rexGpjY/eC702j5xYgm1Gj26mBONANyYkZADxb6Xfs1az
         aarxo4XahOTKSbKxOfSCPj+Unt1So1sAeQj7tvALOt6DsSRA4/44Hr6Wic/E+wFVqKDv
         4lmdd+WCjDMtTmE9wqGNNMxzLtbX75tPVKVT5YWUcaFkF8ZjW2/Kn4Ja35wMSvE7Pu0p
         bl2w==
X-Forwarded-Encrypted: i=1; AL+hErGbZxCpE0aaDE6s6S3W7lxLNWwL1NlX+cy+z6PSRusZQFrYAZE52d4oleBWdVBhqIP4wHHwZ0RMwRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG50Q24Pa/dDuP/qZRk25ynSVROwsrDghFxxBmpjvbO1Mk/WugI
	rpYUn7inWwAtPlxn9lY0B+4Goz/rnowDj0ZUIJGFIIclRKjzxJR6D+EB
X-Gm-Gg: AZFdTZcjKm97l0aJUB5EZHlBUOC2OElzISyX5LxTpMKNR0owrMc5Qpc/kJKRm0Q4LbL
	8FNMjEVsyLjb20tsKpT7Z8biKD0mEJrbDQyeNzlUFZVyoRmtuDo4abB80W3SDv75q3iOS59UPFE
	CYDapR4jBXmNqOnBZSf93ulOo7G0ZSNZni454F+htubwifFkPq65Obyun5QPwUfZcKKa87iqjEf
	aoV9K404hX9I8Uyc3lXWJt8fYDKQ7y+mt8Rd2u74Ks93Nr9tUkllZ0dGULGGSJMFDgHCCVYTtQv
	M9wvVQhJaitMbxeAWSPoPX1Xj8IbANvPdG9jdXC68y7t9JIZMxK5b+dVzfXaqJ1HR4hR7s9m69Q
	IkDUYXptdlGp8rJYitcTqXCqQvSjqWQ8qkLZCkQ2Hhb26O34ZrfRe9AycJatpuy1vGr9pZ4XAgU
	59awqK/r85AjQtenPix25sSE3KJd0apJwgDmq3+PShMP6xCaXyHy1dg88e/i3z/du2U2m3FScP7
	ivJ58rY1D1ztXawizKk0GxBcJv6A5WyKooUTqkiRTOATz2GfQA7WzTpyMpL5WXlKgTh00tzHblq
	rSxLSnla6gbyvDwnaU+KuT3hNf+UlMTwk1Gt+cPqIgm1tG9CAATc2aWKzAvtDSafz/YqhtM750W
	p25NG3fZ4ZkLAQr+g
X-Received: by 2002:a05:7022:e886:b0:1bb:1c51:64d9 with SMTP id a92af1059eb24-1c1506b6a39mr9523529c88.20.1797877100838;
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:2160:8954:6bc2:ce8c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm25273426c88.12.2026.12.21.10.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:18:20 -0800 (PST)
Date: Mon, 21 Dec 2026 10:18:17 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Manuel Ebner <manuelebnerli@mailbox.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Jonathan Corbet <corbet@lwn.net>, usbb2k-api-dev@nongnu.org, linux-input@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] Input: yealink.rst: Fix wording,
 quotation and typo
Message-ID: <aylspqP1QxkJMR3d@google.com>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-359-sashal@kernel.org>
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
In-Reply-To: <20261221171316.1184659-359-sashal@kernel.org>

On Mon, Dec 21, 2026 at 11:54:34AM -0500, Sasha Levin wrote:
> From: Manuel Ebner <manuelebnerli@mailbox.org>
> 
> [ Upstream commit e0e7f6cc8d81ef39293fbe0d19141680ec414599 ]
> 
> Improve readability.
> 
> Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
> Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
> Tested-by: Randy Dunlap <rdunlap@infradead.org>
> Signed-off-by: Jonathan Corbet <corbet@lwn.net>
> Message-ID: <20260908115551.1345764-2-manuelebnerli@mailbox.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
> 
> LLM Generated explanations, may be completely bogus:
> 
> I recommend backporting `e0e7f6cc8d81` to the checked-out **Linux
> v7.3.6** tree.

Yes, that will undoubtedly be the most important stable fix ever.

Sasha, you may pull whatever you want into stable trees you run, but can
I be please left out and not CC-ed on this crap? It is not good for my
blood pressure.

Thanks.

-- 
Dmitry
