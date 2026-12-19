Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715770;
	b=D2zgI6B6OA9UZ20H8Qo8kI4lYZ9/HA9pJZ5KF8AKOoUvuMNmvFbMrYxQP08iXuUN1Nj7
	 PlZGW+HDtX5ZkS1O4iGOj8EK0x8qqdJ3pK/IUVOOjkKQycwAwp2E2DlAnWxHY2OiKD/h3
	 Diw+KsVGl6txGmoZ3sI9V1xFQ5ff+0KLgTfG6TCnZQ6FAd90G/P/HWmWOPtachKui84qT
	 DOE4qwPRaX5IVuBEF9cn4fYXwYgLHXkgYyb/sCh5VYp5Z2o2po62bJpQcdkYbGM3bir4f
	 Iavwc1hpwEvRRkAEBVh1F/2Rm0NLqcJAXo3IR8acdGYPKS/97m0IrX2ObaAPr262OEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
	b=fxpewWY7sFI0voDRDm9WMlOphhjbOXhVjeUy1e66J87ciAbC69P5dkykxbm5hLcTFu5l
	 0Y4FgnhsLSbCj8MDowhgi/sxZCJ9bGCBMI/rws3hnEnIb11I1eIrvWGG6w9r9k/tlvAg4
	 yxXvXtSU74XTaswtMZrin99iOf79e/yfpmOHaxUMhepN/d7ZDg5TUOdKOzipdOUX68kmX
	 Cjbnuyt++wXej3R777cNpZUOP/O4qZVwuis09jFrlNvc5LHu6wZgXAX3h4mcn5PjKZvwW
	 Dh8B+7i7zuLeWpBvau1lS/QcnoIaN5SFYDxS79ShdtkoGmP1zsQUFcg5mxOiSplnATA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B9B606A334
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 21:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B9B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38a43c0b706so5015171eec.0
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 13:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797715769; x=1798320569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=Fx2saCQIwFbrIAYcVXJciaCnYhKWzb4mzKhiS4MabdS3e0Jd5sEeArDaLZjN0G9qj5
         ZK9ALYgVfjJv1dfja0Zgcfv0mw13D42KTii2t0WPn4Bt0xQ51RrNok5wLOkJuTDcQ3BS
         VtrOXKROk+yE1eI6LCB4JJXTOB5a3UUfwdccxQjq2JE5A6v0bH3C6BqNiKr6vG7Veabc
         d7PLE7D5fEGtzp0AbiO3knb2Ht6fgV8gJHyxMO0QMdsDtbE7nT77orjf45WLL+Hy0Bo+
         jNLfN01lZntbndwYpfDEGMk6LiY0/k2Rjtcy5DCPfEDi0mPOh6QaYZsi+xtawWOVgbrB
         Esyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715769; x=1798320569;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=XE5cxH5w+ggf7H2LaQvkXqXCd2csqRQHFima8swQ3DXU2OtTuuO+Cay01R39cHvfIu
         CFH1u7qrOzhTTaLgPSRuPQjJ0YEEuEb2i7cm/4jPoUbZ99bw1jTBOGQuhhW2DgcLIkUe
         aPdTFijkhPz3OdJnQb8UIx9wXfdGAq8EIb3wtbJtSUxIokQ/+2sKupRdcDTniHpxhKsE
         sbk3TkqjB1tmPfb5tX2uSUbzhDP+MqsEcx8iDFhBqoA6CY6iIE49ASjWIeZNVu+ueCYk
         mBW88hC0ZMarsNzk6xY4yc5bBDkuaXiE8AvAi8OuBNvaswvUo3y56e4fJus9HjMbdtA8
         MxSQ==
X-Forwarded-Encrypted: i=1; AL+hErFiKTYZ6TQVsyP7/Yk0/QNbfH2DuiblOiwxuJLVBZJy8ey1Gh0N+nFq1VsGZvJvT9aeS+SHBK7fgKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmS2XvkkAUIJu39QSHz6t5oBXTcxtO1QCwXyd09iOm5bWHV9P1
	mBVM+U0u/ErUYGrvYtmr7TSwv2sRfJq3ebcamG9AtcXFE47SovNYxKWbL/QW7Gn1azk=
X-Gm-Gg: AZFdTZesK6YWYk4zrX4A5tD6Y0wDH8qDHU8Y0MBdGlEu4Z+6FMlsbj6Gf5+qAOMUtdl
	l1t5ZZYt+WRVIwwZqTT/CWs0qGW86lPC6CBmPDsX419/7iQuNCZiNNOjMrmXMFBXMs7SZMYjCgL
	jNWuIvC6niwt736tY9Qzlx4aS+ETFDA4WonCvUri2DXxri12twQbn6bAJl6MjoCO7dfJ2ffXmKO
	GAv9RqGhZqroeDPbBZ8ITieMiKPXml0Cq2naD6F18VPDnPyi/iUtGrkYF+SCkbAyse+3E1JgJJE
	XndESVmp8mDbfTrRv8lifssdSEb0UE5aQ+Y6hDo+TpHd0DZyD9e2Jls/5M/QJt/Udus8ioErPUF
	CGz2eYQaRMF//cVD9NX6J9A17YDtI8EY04CKUxCYE32x8rLhSYEJhE2hPTHWukwttFVQaGVbAXn
	sA6dKxHXFvhzgnTKcfrSQDj2bAERGiIAEoryVils7/PUwy5Hwhe2b7NHaxUg3MLEGp4QSYLaauY
	BsQmrIzJORblTDr/ImzKbfWfsCp0fNq8luYDwOflchHlj8yOw7+3zB7w5MtMNB4bevTD3Tc8RhQ
	aGXi253U9/wL8QHqpGoi1hrIyK82Fo/bpvkhj/hhaoWMOMjGZAaZBW/G5edrQpV+tNrn/430CfY
	0rJQAJ85yfZfxsvG4O4KBwvyJ+NnINDIgGDuVwOe64HrzXz2pBXtlW7ONZ+IwMBRPTOZSnw==
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr3760366eec.0.1797715768623;
        Sat, 19 Dec 2026 13:29:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm9020621eec.27.2026.12.19.13.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:29:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Peter Graham <petegeeg@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
Subject: Re: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-Id: <179771576737.1184632.5697376169841825704.b4-ty@b4>
Date: Sat, 19 Dec 2026 14:29:27 -0700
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


On Sun, 13 Dec 2026 10:40:52 -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
> zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
> while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
> writing wrong data if the bogus index hits a registered buffer.
> 
> Changes in v3:
> - Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
> - Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
>   echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).
> 
> [...]

Applied, thanks!

[1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
      commit: ad78e89530c1569bea8004a43c31213f9125351d
[2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
      commit: b4157e095cd34c055d821541deaec9dab2d71209

Best regards,
-- 
Jens Axboe



