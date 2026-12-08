Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730354;
	b=DcrxdruYTCUXxm7iTzk4vw6fK234sJBv6B5tm6TZWikyye3GhluBA9SbvcpAi3HQ/Ksg
	 pGkflmY7gC597qhU+hXiNj4lNZ8BMVb3nocmusS4L9k+jcIx7Cw/ydzYbwru5h1fZfx6V
	 /JYNkKgsX1flm4pbJTv6DhvMg8XTTWslBjibksj1Ri7VQX1QsX2qOzJoKrojgQ3w31CDv
	 7VwgV4gjyeeeFdJ0X4k5zUETlQgbas71plqz+GanpF01bUdVzXLQewodwvXnIgD+kT8sG
	 391trbesPN+VDhg/XjojgYJWosTedkFS4RQB9g8Zkexuv6TxpjCO0pXluZN48pXMcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
	b=mODebMXRV6+VlTnuAXLqP8Sza/DYlCTpSl5qEfOCvwBJ8SB/KCaQsali6rw1TsYrWhph
	 HjHxWyNBamMFj2ACcMi6JQy0NAY5jzZmQmIgOxoqaRCqTjJ/mfW7Mxp7TfPtlJxEA+1MG
	 1QPMKdFM2BEYexF1toGnJtMyOw6PD6R4zJx14lGjHdz8eI0IzddZ7wYUqofCIGkSdcMmA
	 KEywHPw5PaYEy5e4vJUZY7Okqe5S6WCVNgomJYT2MJyBXgjY2aE6VfZxyn6WWBj8LUBMo
	 ixh2DjlpvvPS9VbnYJDEM2PwyPc42Uu9Tue1claAwmZL4vwJCmDQDjVI7d5t9dbZokQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D321606A6AE
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 11:45:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D321606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o31c1DzS
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so2635508a91.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 03:45:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730353; x=1797335153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=o31c1DzSmH3Y/F/hV3Yl2umpZnA8S37Q+jra0B264MQbxzGbBHtYyn938ejzYox7aU
         fMijixm+U9aaqqDLhss89hg6HQK9Tumm+cYToBxKqQboI9ouB1fMj9mHgXyVeYMaBuqa
         W9/QSlIbwPh7+KRXiKNOdw3bvdU66TZpcIQzVf/DHvzPykL1e5fWnYSIIcMsEIo0J4qj
         fhojhoirYMznfocaJQXGVNr6twCIZ8s9G2T+0rhsP+Mcu/jlPhbuTxqNFtpGxu2WTSZ+
         SvxrsbO75Itq9oaWfnZDLhesniskZERQVj30v/wRv35DB+6P37aWXHoF+Oi5vLe4pN6R
         nC/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730353; x=1797335153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p/k8hjAF1BgxB0aW7oX/wOvFY0v0fzWHgbu/H0B8dU8=;
        b=UmQ+Z2yagFV4ZNc0AVm+gNJeCQh6OR6fri+nHjh4f3IxUC+r6z8DuFVBjq5FRXVDZ/
         fykIchKRjMFuxx/UrqP6o96/kM7QgoRjVxS70938QOoN+g3KshGQ26gEbglQ41Rs2ZtW
         dLGHp/vXmuxXg9vYmZz4NnD7OLldrZNdYWr2XIF8WpOPmEcs/QFZMMQQ/lsxiQtVn0ZS
         vALN0G0ZN4pfSTe1MyBS6C7E1uwK8ZXu3J2c2CerLUrru21JMa2HhiwDBOKRpxyX4Alu
         UaWaD2c5Jown6wYIU1UauWFYSn+gLa10SKm+yiH7sbT6BkllXyJjZjLjm7SSVgdNw/xq
         dTkg==
X-Forwarded-Encrypted: i=1; AL+hErEqMJlieTMoNrDMubFX0eBbtjp+npIXDUKbVxk+Hf9eoHTPgDSzGJNXJlf6S3I368FyGbR5LoJvA0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlgu7Dqkq5PdzC90I2E9f0r0PYbs9idr52GKc+Qx++K86hCaOZ
	wkfac9d9rwwjmZalgskboLWObtBim4ScU1xWTHlhqvt84+jgKnfIpksX6UZewN5D
X-Gm-Gg: AZFdTZeCAYcGwCL3v6wv7w9mRD2XnEuxBVodNcJ9CEkV8kq0uCfUzXbSdTSnniakd8s
	zpC1wkFlygS127wz20+ZV1nCsUyDwMciTTD/bRO0yRVSOwWyEtthZU8HQvfUgkojQDLuVkdAcTL
	+Gfx3wW1ctJvXtcP+pjq+rXD0FWIzXm/cSjICl8Y50Cf5EsWDfHipT/0i1HQ7lW1VALJF11kbcP
	laL7Gm4xQAVN/gdL1ggh4RyHifSkhdax+82leMxNOp9zHA68HoRIoxwQBSipCxvJF9T2Z2N3msq
	H1qY5ZhKTTCOPFjl0EOv9nG2Tm5OIf67d9+ZV4G6cue3PcB6jc3Md+NOEPqXHn/Fz/mvqdXWoRG
	u4AYQQOX2T0rS6X19RzNEnujjfn0nl6gKerDinmUL680xsKZdz4Gg75v3hC8L5QBwTKh4YOiaBf
	vPIxN4iO1LdztiaqWz34NW6WVAR7L+TXC/ec8acYxl8EJxvL2J1D8cnqvdWEcNZHOQbCvApT+Ju
	cjMPlDrZlg4/C/SUsw8TS1gdNFXtYYHmlX4cfSqo/qRaWVx4H/RFmVRSTcR4tf8v9x9c7mhytZV
	38ytLqlY9DUSxxjxifoTqupBOyL2xKBQO3lKgOBIW2j83YNnQs19wU/BPDXYJ1TocoUchIY=
X-Received: by 2002:a17:90b:3d8f:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b7e593a1f8mr7203312a91.37.1796730353339;
        Tue, 08 Dec 2026 03:45:53 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:45:52 -0800 (PST)
From: Li Pengfei <ljdlns1987@gmail.com>
X-Google-Original-From: Li Pengfei <lipengfei28@xiaomi.com>
To: sashiko-bot@kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mark.rutland@arm.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	zhangbo56@xiaomi.com,
	Pengfei Li <lipengfei28@xiaomi.com>
Subject: Re: [PATCH v9 1/5] tracing: Add lock-free stackmap for stack trace deduplication
Date: Tue,  8 Dec 2026 19:45:19 +0800
Message-Id: <20261208114521.1085474-1-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255723@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-2-lipengfei28@xiaomi.com> <sashiko-outbox-255723@kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Pengfei Li <lipengfei28@xiaomi.com>

On Tue, 08 Dec 2026 04:21:24 +0000, sashiko-bot@kernel.org wrote:
> Can updating val->ref_count on every lookup hit cause cacheline bouncing
> and atomic contention on hot stacks?

Yes, a hit on a stack shared by several CPUs writes the same cacheline.
The cost is only there with options/stackmap set, and ref is the exact
count shown in stack_map.

-- Pengfei
