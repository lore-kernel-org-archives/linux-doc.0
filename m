Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706764;
	b=B+deILLjKrT/hJATibw+SuowczQfU2XCoZD3vVT+DwjFVs2PSS8w3AWqUiEJ1216sxHG
	 JpA1rlU0xj5SrMuJPh0+VaTWQc3IOM8CKELNCKO9YJG1TBrjnVjUMouhvqid0bp4dyo+p
	 YkoW+fbiHhKBuueel+mgunZN1W6ou5i0We9gCZ6YuMRZuIdOHGBVz73Nuhl2l50CcaXgq
	 mEfLVP+WWwPKwaeiwYRmkw596Z2IaQFOjfiq7BZQIxRqpN2wZho177Dccx8WOGcSz8mlU
	 QWTuyEbyfg8dLkPvE2fZo0jTynwjo8BZmwKttswMHYILIPMZlW2WaUnz93z8QVTXeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
	b=n2olJ1J3a/VKY6q9q3PVsIEWIbXQJpdmecJAJDGPcbgno32vYjddVvDOVIg4SjFh3Y1q
	 rfEdqdBIwbUHhgn6NGOCUpBjpNd34CuCvXTdvUe/xbuYm6w/ubCOL5x0jxc4UMmeIKeNj
	 avcXmTdxx/tQPDAVNLLiQ8xXmsi+j2yJYGkTWr9wUx7Na1jyQIzIEJ8VTYlURpE++jDyw
	 BviHuzbRUnMZLbTVkKrztc98HfHa9gnRoI2H3OqBxyDdSvVRfxa/Dx3nSF0qdDihq63bx
	 ukqQIXGbe4YRGWuFVUIewK4/4CftgWeQijrqVhQfHZulXH+pIeV2jL/HXp2c3LnnKfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8mWI4S+;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D8B606A683
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 08:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D8B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8mWI4S+
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so23147075e9.2
        for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 00:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706762; x=1799311562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
        b=R8mWI4S+t6l7zDHCif5DDgB8CMmshrj1MGawe6dXRd3UGXYDkWLYhTTR/AFpRn3xgK
         XbaKO6P/NCAsDDobNZj16jd8EDSAGDMwgWVxKElzY3mt9PHIkwwcRQy4Y/0KWJeOKv4X
         DCwoR7Q1fjUM1ZODMCmMpnblln5L7lv68S8LR+8g75C1QH0nYHtIyiS4JPeLsZgUtvri
         nQfdva8gamwj/ZzY/a8UDxNytI17CXBh1L5EVE4Iq1uhpk28+DN/07Q0uGImxvSxXhtt
         5iMobcbCccrIa5Yd31NdKcD5cxh89in3onV3zrWzAs3XZfORwSNQZvObbSdvZbIO2b6w
         OY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706762; x=1799311562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
        b=cnzqy7sTimAD+mNjPUkXq3FDm3GBbcNKRPVFZduE8+nmI+7OunLzKChZAcDX3cln8O
         RlBXct/o8kw1Uk6GXItAqxsnVo5L5X3faMGRGEYWVI/vdjfhUYwhfgt9sMRaibvLnOUD
         +ZPsxjPAacOJ9hdgShHKay9hfTKvzHtnmq4nSbVwoG9ObnLsaS28pz2PJtGnUHiSkiJT
         c2vspQiThsrq407xAGYbqFhPWyywm5Lx++2CviGw7+9hY2YL09DpBxXg7toqwjk3anwx
         utVR8FKy9kym9jePtbz/d4pKfA7X5U0Klrr0RL3hFh/jTRAYoZD0MTMlvmwjaKi5SqGe
         2TWA==
X-Forwarded-Encrypted: i=1; AL+hErFI3zf6a/gLetdDkeQtzTUwciHS2kj53j2eCHGCKuk923+vPy01k9siJA/4vE45zu9Tfv4/cMJs3Lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uExSF2+HUaw3+BXgNlpArE9O0d5jh0G2UjtP4ezTlSuBD2mozCL
	vZ2YzsMeGYLM7MnWl6v7ya4km0/aemvZDuXG6z9qLMrjCGAZNSbvYQ1BSN5ZrNab
X-Gm-Gg: AZFdTZdSAfepEP1bU0DhduNAhWwU5XHLax9GJUEWGh+7P/+ZWmfMKLA7hF44Mq0PDOW
	gvTAen8fW3aOvTG/mxvS1QgitRbYokXqbD12H1qsNhbyy4CUtiioJgX9wGCOLcMMDobZ6LgPSKH
	OoTjwMpzokOZPFpRC/43WXq5Jqzu0Sq/9dXb7Tw5ef1ThF0lSXh9UhVAckhS3n1NkHjYENFYXZK
	pQcmx5vnAKppEQE3cCGAkwMNB+IowowJgrm4m8oi1EDgpvLgLtBlQJ1pEWYL6zHael84B6qnsn0
	RUKVaCJd2M5etlpBQWgZE1PrkzjLfNiqPhX8KgollfRtu38uXSf3dzsp78VZaq4GG5n0MpN/Xgt
	xgBdMUDJJlDinNgdE8C1yzr1aeEdCWHQXbjQYZzcRFXcx89CfJPF1Xk3c5w0byWlOlbB0CbHfqJ
	LwdRe/B2lriFZFz+ed33hubCJqklDnSUJ9bRjHSG/eMufbHKFWHguqGC7nf84Zraur8XovutKG4
	3HYZUeskCoaV0MMktsHjOhM486S6bBJN8GHG9tZIZBbkiMsXsJma6bFBfuxIHLJLCDYoABrwEPu
	uNKpicsJBea+plfp/t7h3YAsdtOhPx7u4kmjXoxo/YjqqTR+LiBOlHkwScb257hrWXNYoHKH5VN
	MIKxfMPpDxcG3mGiBtp4Y8Zn30EJgLFlxbNvoPhnoARNGFOBoz67c/MO3j0ThYSr4GuOT0zHy8X
	z0mp9phCyz5Ca9+xI9ILMHddyNn0NalGuPd6Vbj8AGwmLmufWqeV1k7w==
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr428435765e9.22.1798706761977;
        Thu, 31 Dec 2026 00:46:01 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm764380975e9.7.2026.12.31.00.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:46:01 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: lijunyuan482@gmail.com
Cc: corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux@roeck-us.net,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH] hwmon: (yogafan) Add support for Lenovo Legion 82WK
Date: Thu, 31 Dec 2026 09:45:55 +0100
Message-ID: <20261231084555.478649-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261231041130.514646-1-lijunyuan482@gmail.com>
References: <20261231041130.514646-1-lijunyuan482@gmail.com>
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

Hi,

Thanks for the patch and for testing it on real hardware. The EC0 paths,
reuse of yoga_pro_83dn_cfg, and DMI match on 82WK look good to me.

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Best regards,
Sergio
