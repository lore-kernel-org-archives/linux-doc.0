Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730372;
	b=PH5HeU9YcjUZpESEvHif64lp1gQJJmjIco4uMHn5EHtu2Wdk9ojGlOIyKKxRMrYamodB
	 Ur8t1bG1ETJAvsE4J8aU+bz7oxa4hW5ieblfBhi2olAJwe7NeSixGtOeb2oy0ix5gVkvI
	 MUzbxS0txWSTNAIQfKeAAjIhnyFXrXRDX0RW7L96vVCIdIi7DztaOuVt1F4/+Ht6Npgtv
	 g6rk30j5PWeBfZaGyZvqOilrt7970PjfDEHNHbBIKQkfeHkgH6GBrS0ZIpQjcrWunWwXQ
	 lInmYuXQQ51b10LNK1iOCAW+RF7bc4GzrbNWmC0UjPGt+lYefVfk+bD/B+qo7IighiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
	b=CBu3OKf84ZIUPYjlHQNkZkrB20hfNCa/yyJnfpR9Yvcre2Td28msjUHibA7vrSNWKU6R
	 3th5/h0rhgZtI8+VuyLJMxM0hLFUfk2didaA63BQUrz/GgClr/g8qyUh7h06FusyTEc/d
	 3xFky0WBONMWzotSsRipFl0ByBxfq8BTM75UIArVcPezP3cmeQTLKx2/Wab2c+VcDFTnv
	 o9fVeYkIkt9fZzpam+E9LDTmVsAju2c93SenoizYa3p++UA6ewaF1HAP6v+SmtOMvIjcs
	 sPWMV6p9W5j6xTqPwh0GKDpiYgI4g6jPXWoZ8Er7U0+S/JaBoJXSWkb8dWCVtwq03LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA38C606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 11:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA38C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yaP86hHr
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso444006b3a.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 03:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730371; x=1797335171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=yaP86hHrxew8CMBwH0wH6f80/O5+CuudkmThoY8LI5JwihfHQUueGuKc0bHxCElxqX
         13HXz5eiAQOiWYaDVedtbtXf7suqUAvjt5OXIEVvMjye2Tq+PYz4fUxWFzTA2aLFMI09
         Nh8/CbbjiQnQ1vaLXhJxGj0RkGyLq+SkLjX7mJvaIpjQb2Spcfo3rshsIwyBM1WYdimN
         m7B/D8Wlhf6dzpWDRB9jOnQCeVeDhLWjLZgHJBTFBAlOUFY8hFme7YTUr0BoZqHZglah
         YkookxsakY469kZb3yhgNgby6rQkHEF4CU3r2eZ5TtenmR6SpLmhFKxhEBkcjYFpq8lx
         Fzcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730371; x=1797335171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A9h7H1S9pOcmxcz0MwkVMyhu8YRllEv2qNF36Rgix+U=;
        b=gNr2c/eDomEiyyj4PYe1SqLzpupcmT2MuwP8W8bupMPcAkLC3BiZSIFdiXTTV/pbG0
         CHbeAp5ypPt53jd/ZrIKb/B56dgpn61YIdqbeikJg4PEArNcNE4t5IvDQu38GyjCBklF
         2qf/SDc4+QOB8UIZHeMOm9OMDRWy/EShimaw60eL2AcM7qdlSKqW98aBuSsepwwMi78W
         XJDT7gxXAc7vkbgV8azhKWSSlqHVxXOYNJvtW/+KonXUNdkBxOLgAejtIv1R0/5dIMht
         xd8XPhsV7u/UE/IKBmhi/c31o0BN4JfJeq7zAqIc7qrUtsGLoY5tix+rcA3u26wjFL27
         ZILw==
X-Forwarded-Encrypted: i=1; AL+hErG5IjWa1XHKLfE5wW8gOBSEzF3IFDZfOZKICz7pVDAg4ZNhKCz7ZDbr+CEXWlV+ZGzAq2rwX/cNNb8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW8lcjrClx8N4s8lNTUVMFNwUJHvLbQF7AZBPefnsdUqVPihui
	YVU6kf9MAIkrfZOd7zCrTdg1yBXMAr8IMKuYXP0SpOB6ViwZtUNWL8OX
X-Gm-Gg: AZFdTZeYn4dZmtnJoQumSzw7X8libkmDQpawtoqK+nBOCC027JRBPQX8igQZGzIxTg3
	HA3/TIg/y0PDm6QxU89GTBA2jnmiQcJ5vqRWhlcN/Jtxst5E4bfJ4VKAelhPERgrG3SQ77Zm9bG
	GuxJ/+ZioVtTwU0hECjn1ypp3dS3UZ8zKTVuDGng//OHrF7DZb1r+WzX8JeDsMMZQW+1z5yrfx9
	aFVRuPSxjvYJv5Edxczksz2Okc9on8vA0j06OzDKZlchiW0oi6ys6c+1ZdxxH42s5CWBB93+PTb
	a0YLRTMz8E5mcOJlxKnaVh2/MVIauM7uEstNcLY079vgAJRxu43a+BEJUo1yKJuNOurKJFyLF7K
	3QNOjO3i48+FIQl2ZyP3MydXiDSikWAo5+PvuDJn1eBTIjcjCD6CxmPQOQUC31gr2nFEQmLfqp5
	XIVcUoaWVywF6v3atoX5vUMMuJJQUY3uSQLQ1MLYF3rsVR2dxqtLw0nt8eKlQ+go/9RStxHCUVJ
	nc/+lDE//g2vi5sbBK4vWLt2nqIDvHd8wez6+ip2Q91j3H3o0UsnIiXv7wM3R8HL8qF3lAhNRg5
	OSdEc60H+Tm5HCzo4slj4rfIaNpckzC/bsNYmfKHfSwktN8+OUKMkYXYz5hpxH/6qkAoa/U=
X-Received: by 2002:a17:90b:5868:b0:3ac:928a:68ce with SMTP id 98e67ed59e1d1-3b84bd6c293mr1531941a91.33.1796730371209;
        Tue, 08 Dec 2026 03:46:11 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:10 -0800 (PST)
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
Subject: Re: [PATCH v9 5/5] selftests/ftrace: Add a stackmap basic functionality test
Date: Tue,  8 Dec 2026 19:45:21 +0800
Message-Id: <20261208114521.1085474-3-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255806@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-6-lipengfei28@xiaomi.com> <sashiko-outbox-255806@kernel.org>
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

On Tue, 08 Dec 2026 05:33:48 +0000, sashiko-bot@kernel.org wrote:
> Can the state D poll catch free_pid inside synchronize_rcu() rather than
> wait_event_killable(), allowing a silent false pass?

Right, I'll check the state again after records() reads 0, before
closing the reader.

The other points are right too, and I'll fix them in the next version:
add CONFIG_FTRACE_STACKMAP=y to the config fragment, close fd 3 without
redirecting stderr in cleanup(), guard the awk on /proc/$free_pid/status,
replace the fractional sleeps, and reap the worker before the final
equality checks.

-- Pengfei
