Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481235;
	b=y5yDMOCDEmitWj5W+D+QnwJDLeVmOkgbJkNBPxo9ODpZma9toDsV2OCzm6e9gJgb9J0G
	 hKB6ag9uU7JIZjfwa4B/kr3Z6NcW07xamrY498KteMygGLteEA/QyH6j20GXYdOr+KcKU
	 zdHVvDXEXwCMJ+AtajTiGwHLho2andCLsO3+/WKzC0tJ0UczK9oTjomBS3wGdIb7eOuW4
	 4+cl/WN8r6BA2b9NQKGuHBu1R/8UhS0vw+dseGBjYzaKwmMfIYR2kYDZG+mPNWM3hr9UR
	 xzGoiB9IILHkeg3fjOMVsIlkA6tRp/DtCAdAsMpHzZgx4NtfQqf3v0twdrK7Zj1sdSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
	b=D7IQT1dTlR3JuasGcAcXitQKWUH7y8VwSEH6qpz7xsDFDEO87r1oMk4tfQhKjIkjr4cn
	 jvUXrEl6eQmfk7ZDB2tIPZrIUwqm6P/TiKl0WDfDwp55DJ/6LxbaGI1mHVtp57aySRGSP
	 iTo+FxxhyBPAFWradHWb4LP4nnbTMM2EBv3yCGoof6IFFJhPrLba2lqMVyYKg/8Te/PY2
	 J71xuHKXSGywkGvxjpuUJgFqA+wGShNyxqC5YGlEkfWFQ9FkgHSNEBDjsgVSBRoVeEYCs
	 9YwfoAkXVmFJVplFrdPAqMUlXYubmrqFCVEt8gpdtwM64ZEvIUpjjxj4Gk/UrZa7eAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75509606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 14:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75509606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tYFZXpGn
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so2683100eec.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 06:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796481233; x=1797086033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=tYFZXpGnCFjQyJzg9QPjJKzi5nkyEAMgcrLxvDkZ8NM3x7lU6JgHNkMgG31Uva2He8
         Rm3DIq0il9QT4JnLthRWDDdXR13QIEQigizd39bp0qtPOJmj6RfF3egO1WZqjE9ltUYa
         ok+yDOrKlUBhxUtFSutl+QLxUZafKhwtZQ8vXPPK6rrhfhQPICx039pQJ6xdIX+tOyEH
         KEQm8hJlYfdN4CRNy9UW+oiTBXHg+KkUnVkChDjRCnqoZ3EPld0UfZV+rEhCSWMsIpAe
         o9Vx8ek+Mv8VU/f/QpSU3EpzKj1QoVreUM1pCde6MkxhNKaxmbFdVIcc8B4teJGk2I9r
         VQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796481233; x=1797086033;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wycuq+WNLQEInZ/KFhPzTup6pIfCQLDPifW8ILAIY7c=;
        b=eoKvkArnhGaanNXQ1G2lisYr+rk0sUobSl9JdFAabnKxFg/W0FUpztWADLYrekX8cS
         VQWZJI36ckZk6KbinLMRLII/RzXTsjIOSkoDuo+mntm0Ksj5Na+W++Bi/RZUCJcKWrlL
         74Aafok7vAR4MXBEmoLqeYZzNqeuW0pT6trSez/OURpKjGG6nXZPBGlttO6awa90xD9o
         NlSB0W1GQotjTsZg76kW0Uc012s52DWcwIw+vUiJCZEXu05g8X7EMlnw1vHxPuJqJnSz
         JYgMsXuZUxRNX2Qh8rxqRd3NRKwn1OfZPoEtGQVwNR4LglUwo71HTkyULgKCbVGqqCOD
         DZOw==
X-Forwarded-Encrypted: i=1; AL+hErFf7LCnE7E0ax0tMu9+TUW7Pb/tC6b9HfE8vko1fny2iklJ2cn1LARXhZpuEEn6TbI/uXs2gwqSMc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsvoXCIKNGzbzpfd4zd8b29C7P43U2xB0zmU8/1cogWEHU8TNq
	b3QpweqAb8FzgatQqzz6vMW/luSyx24VRdDCP2OJ+42VdCV+wSaeNJlAvJDRsfGhNanoXtwhS0Y
	iiOC0uCI=
X-Gm-Gg: AZFdTZc5HVQmFREfcsibKFlj5vzeHg4DyhrQaP1XhycGl93xLuvrmDFSpeiv+kSENoF
	Y1BJthNYIqlwsSUQxFzI5zMTaAyFHzGBiLg7/jK3jgMs7k9SvAP9Dg94EI1tdxSbR/iYbmChH9O
	e1jAbSrcckpHCOE969K7IlLMgC/C+sYt8n40bZM6x7AXLAExpZuaiJR5T9eZ+CZNpdONvSn81aJ
	Ss0VAopOupWwfdKwpvhg1rXTSl4I4IWDXrVwwR9Qg74HzoQssu1qSQZ+U7WfLd4m1ogPh/8t4bc
	ZNY6GHQyhnrTEuVkOWj2G+Mq1ap7mav9u5Zp+ydSJnc+ZzLmATLVMdVAHOg/cxKT5+GTdC1PKmM
	W6wokvHlcWdr+xEPyLVDmzW9V0/V5vkXqTR/A87KaW19ksfuYkifH8mqABqh8Juyx8ZqEUrIOUo
	Iqv/67UHuDRzwHXQd+XLP/TLFsxW4GnXasvfYbf65Ss+XyRMsYRd5uQ68uLr3gzDNl2esGeZgEV
	oEjrbjQaC4o6beNJ6s/bErmhyM1F9ZcyXbOaTOENqlsCa2sWgAF1E95bEiOJa3xB7YBfU0Wtm3r
	3/OClPR2h9Zk8uzl+dIGZzh6xWv6CGbmS/wO+hCFRDGvU28B3O1AK5TunhZB9Q4vwFENFlhH7h2
	CZb2/D9uIP/glq5xgfdXiBATIlsOdl1I3DgJ2KSMDCgREPXFH
X-Received: by 2002:a05:7301:6405:b0:387:58bf:9f57 with SMTP id 5a478bee46e88-38758bfa222mr4168019eec.17.1796481233514;
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm19616460eec.15.2026.12.05.06.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:33:53 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Md Haris Iqbal <haris.iqbal@linux.dev>
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
In-Reply-To: <20261205141912.37608-1-haris.iqbal@linux.dev>
References: <20261205141912.37608-1-haris.iqbal@linux.dev>
Subject: Re: [PATCH for-rc 0/3] block: error injection delay fixes
Message-Id: <179648123285.22506.7832315391234199419.b4-ty@b4>
Date: Sat, 05 Dec 2026 07:33:52 -0700
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Sat, 05 Dec 2026 15:19:09 +0100, Md Haris Iqbal wrote:
> Please consider these for the current rc.  They fix the error injection
> delay_us option added in 6bd856cc9996 ("block: allow error injection
> rules to delay bios").
> 
> 1: fail a delayed bio if its disk was removed; unbinding sd while a bio
>    is delayed oopses without it.
> 2: clear BIO_ERROR_INJECTED in bio_set_dev(), so it only covers the
>    device the bio was delayed on.
> 3: copy the flag to bio_split() splits, so raid10's discard split isn't
>    checked twice.
> 
> [...]

Applied, thanks!

[1/3] block: fail a delayed bio if its disk was removed
      (no commit info)
[2/3] block: clear BIO_ERROR_INJECTED when a bio changes device
      (no commit info)
[3/3] block: copy BIO_ERROR_INJECTED to the split in bio_split()
      (no commit info)

Best regards,
-- 
Jens Axboe



