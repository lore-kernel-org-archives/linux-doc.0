Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730363;
	b=KdVdOXr4wRyuh8OcgCXWTLFh0lawFeA3Knz3MXOMf/nUlO2HweLigGp32lmk5XL062eV
	 pA/qvmFhkS7cv0IsZYQID+jr9fsMO0hr40apWwvpph0TRIlLIZXuWFnfL9JFZ27u6qhLg
	 CieYFyQpnjAisaW8+TiwIgdLKIYmjbSvcycOKRZzhN5n8Snub0aMjwxCtPsAFJpsyqWfe
	 xTit+Aq6U9tpXB1ZRBnUWvVgIcMaiMea+98ahX7//U7SEWmbqEXW4benag0sfrcRrQVPc
	 VOdrBFfFgFO32mLMyngv3AeYhIj+vYFbk5zQWLc0hZWxrz4Mx+ahqakrq7m8yKZfTIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
	b=O4g0uaogAC1LS/ZxsGbeT5LVKS9it9nkSbCQdSwjHLxV00m9aM6gi11n8Fn/eNIBERKo
	 FkwOjS7PrpKXAC4tyGiZJkHbRTOoaLN8SXsqkkc3RQi+hC+cCEdQxgXL9u+eYfwRGdU1j
	 odtmmRNErRSVxGs7Mty5Da2MnT60nS604ypQuHyEKlPpNBY9hiZa8OWkptwgQ3EthWSmJ
	 uzQYwZAMl5j8kNhTJo2TcdXv+0J47uUXUfVK7FZ19fxfy0/7QLslNhcUoMRCnpGtJpq86
	 6WzJP9S3AiMinUhW/zWx86klIqmwnUP5VmY0RLk/Bfu4Bx1Gpq/wL5prpxvaoo/L+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79B2606A330
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 11:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79B2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=woOfHo8W
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b49a6e8212so2704763a91.2
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 03:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796730362; x=1797335162; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=woOfHo8WuG0KWpg6xVJ8088TyPW3xjT3pRWthMtGI64C8/m0IwHECTAn4mSJFIhPSo
         qbCZrBxKN3tQKHLM3k5DSbM+xqjO7H0nPFIiamvTTQQBgIZpud+ngh/AjiLSchfK67Et
         bZ2fCHkLItQzuPrUOv4ZeyeoZSR/VYpwMHtRPQyR/4ZrR1dmkLgVjaad/RUTSwZxu5oy
         jb2qRkjP1+Yr8FTc95dzoHCE1cpLtxaN29Hoi//PkodBORzvP/ydDaqwhb7wsGjz12in
         cOD9I30053pVGnNtNpFeHss7jpU+43Fgsln76ywjV/TIvw17pgiqZY0ECqmw60XThglh
         ZvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730362; x=1797335162;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HtVclQXvgrQVmI0tJEenIRV1IBy7vd6i719BL9mp4D0=;
        b=0NiidG+bYA+tccr1BksjAzkmGYBvpfC2dR5aooECbfOUuC83MGk0Age+TncM/NpBFM
         RlZVLbxyZBrThSxoPkfQ9L31qIlI2s87Q/lgtV7GzVOKgdyElnxplwYxw4k+9bL5kO51
         3OdNTL0BkECqCU3uOUYhBY2YJSYM5VVAH6AJ7YeyKtp5QYol97S0uM8gxOra5lHB/BaD
         ZDoruDiBoWGzT7IvNX7ylofWsTRw351YS1qYeI9pru+coxtmQX9aMtLnx/jQo3vlCMfp
         Ire1MwETX4MSRvbYIbzCv1oLCDfBrp5WgZ9LNvT+nivQ0s08FvlBFEQ42tz6l3cSuYUE
         LjzA==
X-Forwarded-Encrypted: i=1; AL+hErGHC9ANpWzJP/B09DrFdwiW5OayOHbLSBEJoQU6axBCvzIE+TSnyFYRysBFuSZCqtHDyPJpXOcRdZ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGPZvqCCK91W/rX9MyCHdEfpANCEv5nPpXeV/vxQb9HU/LBokM
	qiV6XXXTX5tnwLJPKLOrGpDGaB6ifi5I/+BxPNX8cBEozXlIi8hXmmEv
X-Gm-Gg: AZFdTZcrPldCbGSK68ZQ0n8LLI/9a1D3g/kNg9KUh60WCbweGLjXe1RRbfceqwPIizT
	hBPzs1GOPrBCLMACy4Y8MscE2AFZKVas/JGuSuwGdvECI3OGwV14JCQm7DjnPfpg0uBneMQtBII
	Do1KJrFkhtBDXPpAliaRndZBi/WUy9IvA89agICduvbrfS9mcUo/Dfj46ydNeD0e62YncEp6+cD
	tYGLdKEdoO3LME6ptSpXqKEuv/weEKW4nu7ONJr/pd4Fz7EKRffOIj6XPL4DRrcCOZVcYjv0day
	Znqc9O7Xq7A6EhwT2bSykdvYVAWLM4WWivnHk9h9pv4rmzBWIaxuIeggqEhWTxM7NRmORj3+HVk
	6WYVncKSpOLnnif3qTKOkE1aPWUmxa5cxEzEshu57hRvefw1zow1KyTpB+eJCPdtOaUrWyazj3F
	C4oheciM9P5MD5cm2Tvgvc0xzY84S0coJCZnPvyuVsKEAaYUij2gdRgUJnN2LyxlKTMbdHHv8sS
	TZVpbvemZ/yDych0m+LH544SJXwGu3JUc7JZ+hM3GdOZKh+upteQr+sYES0pX8PLv4LE2xyyW4I
	6qlOwrNJa2RVVkuSeWlqw/DMHWzsFoRTjHqANx5co5KDaVdCS9KHTl1849BiukRUNur5PAI=
X-Received: by 2002:a17:90b:2790:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b5e069fbd4mr13249913a91.49.1796730362285;
        Tue, 08 Dec 2026 03:46:02 -0800 (PST)
Received: from lipengfei28-ThinkStation-P368.mioffice.cn ([2408:8607:1b00:8:51f2:324f:1f76:ffb4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b85db073casm2039494a91.15.2026.12.08.03.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:46:01 -0800 (PST)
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
Subject: Re: [PATCH v9 2/5] tracing: Use the stackmap from the ftrace stack recording path
Date: Tue,  8 Dec 2026 19:45:20 +0800
Message-Id: <20261208114521.1085474-2-lipengfei28@xiaomi.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-255814@kernel.org>
References: <20261208035113.853398-1-lipengfei28@xiaomi.com> <20261208035113.853398-3-lipengfei28@xiaomi.com> <sashiko-outbox-255814@kernel.org>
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

On Tue, 08 Dec 2026 05:40:59 +0000, sashiko-bot@kernel.org wrote:
> Does returning false here double-count dropped events in the ring buffer?

Yes. If the small TRACE_STACK_ID event cannot be reserved, the full
stack cannot be either, and the drop is counted twice. I'll return true
there in the next version.

> Can wiring ftrace_stackmap_get_cookie() into __ftrace_trace_stack() cause
> cross-CPU cmpxchg contention and cacheline false sharing on recurring stacks?

Same as the ref_count comment on patch 1.

-- Pengfei
