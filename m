Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048683;
	b=3oLwGu4f2f6u1Sx1PwxuZas6n49W3MOWBOfLBuCuKd7DvA53iOO1Fag6+4EcvM6r3SKS
	 b6a3VZUy16A0kJ7Xnlpu8aA5cCwlJ4goHaZ3ewl+RrLlI3oyq5xCQZwksBcTHRXIFGk4l
	 trNOlT/UfDXnMDBBoto63kWrcRtLAzAiwO5CyV2vqWvQMExiAItTq9kyvXK0IYnzFiYXU
	 BqYuq9oUt1hJoAZGvRmgwPk1SgIByBQD+Lz6fN5pkXsZuHQnxV+IRNYGOExqsMAdiDOv8
	 TqjJqy49p1nugBYgf+nk516DOWyIBdFc19mpecIH1NPY7rVCu1DHreir/kdD2AqONuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
	b=k6enYdUGG7ll22MrxBUSuii5AvsJd+kZvxgh4HhpEyGTuV+JqwoW0Hk0FR0mUQYZPUx5
	 Tvmss4Ivx7iGJ6ppHmJUoXeKbMuAF2uleRrNWCf8aBHH7QlVirE6XOcpHCCEc9jEnORh4
	 PiACgoQ1XRz7k94Bq5t9GIL0HItYoV6cIJZkQQg+xXehB7nsrwNhmCwRivhHJ2SQWbsEV
	 QJj0q90ZXR76hkHKOyYcdDcajys9Q1CM3qFcEbTwbzyAPJ7jWN/F3Lz7i3viZh9jpomvk
	 zL7NHwf7cV6bZwudQ2L6/bVYBy1wAoqmiyqD6sGS6bEGFLv+W6z8fsahxd2wToMImcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A446606A32C
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 14:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A446606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdvBQOy6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so87863885e9.1
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048681; x=1796653481; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=VdvBQOy63H28IfT5exAQ+2E2fCQRPEWX0ZAtmldRFM6AadQwNqTKgA4YbkrhB8eVMa
         tLLCuBxDgI63LjPMalO34VPcN+gFV955Ij4nbjDp/GrvT5ISUe3EZK6iHt7obzufhof4
         90x2YE9J/vZiyvL8Tlmoetw4cl9RPah4/XqzuuNLliILGxeRJBLiTnp4FCBYroiqKzMF
         AezFBsaNXVJlxgY/AWCbK+ojO/YhFDSYxLy1canAooUqdJpRKuJ9P2PghcPQSWtpO/8C
         RJqZUgzwOmzDLXyFJBlSbMx+u8i/N0D29kFCp/EGzSz915mAQIOXm1VdmZkBxfwzk37o
         UPxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048681; x=1796653481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oGyI3mjCRJl4Ncgy66VcflEEZY1ngHdfWzboDiG0l+Y=;
        b=FZrjXbXMH+areORRyXxC96rcmx3v1S7+zi/5adOOQqNQS8NujPXqvqa1zXxDMX9Cuo
         q1/rlqmvfyBp5Rq4OHMQyr47JOUmvDrlNP0I8pb6ob0m6b+Uf9DwHs/69YfzI6gTZhjb
         WazGRdA8EN7H4JesmQewi3akWyIQGigvTk7nFlFBAbHejVGi/7VjGeGNSleL3bPwq9aS
         IJyxbgICmnGDqlOiel55L1lgx7l7Isj0QNDX14TOlaNC896CmYgQm4e28tQ83e4dzYcg
         ms0ZP1m5SqF02Pv12N56ibZty7wUxyw7vfetzrXNooRBZilFwrZV2lE8I0cvt1Bh7+j5
         54Hg==
X-Forwarded-Encrypted: i=1; AL+hErEhY5aNK11zQn3+stno7szYW+yLeOuiVgiGeF9i7nPM4Gl29XS9SuTnKK9qMYQ1V/cyHwQvQq1UNRM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3NDadmkm7PHEciJt6HAW8nQDf4pHhCvPJlQ3Eym98tkmZ88c8
	SHvlRYalpGWS1eawrornAkMb1YaXDZlIs1RYff8Q/0JF/fMm7Wedslag5IdaArRlLbc=
X-Gm-Gg: AZFdTZes8oPIq3yrX5YsiP2Wb+t5vxFU7Z2kqfYUqqnM20aMjgHw7HdHyxbRHjhR3Hs
	a+9bt21+YqBBTqoa4Dzis3Ay9Bt/uyLKxGjs59UKvxmGVllenrhpOcjJNuND3ozRVoT8wDyzbWe
	qcFQ1yUV99sPyVmvCHEvmpgm4NzlkOGfo/J6k2s7imASidAEwcsOaN3FhSNX2ffMpbt+KySebZU
	JBG+8tz7ubhXZycKoif5hHsZUmbN74gGCRDSEXltmJS5Dv7q5Nl4ytxIZei15z9l4i/D3Xs6rz+
	gtDtGz0Wkfc1mfyu3FU+DYQxmTZKJhS+BBY7j5RJ96VQa8DeitjpLw0GOAOcM8mJXHUAIgw4NBf
	6Qv81okcY846A4hO5OdZcizYfQ0lkeIqJ6ufS6+uMQOYBByM1jfFGDD4zryql+awCXKm3vpoPqC
	gS2RA+3QCNzyAK4IUFvNI8o9Ci2DfjxUxksPn/qc/So3eFzCdSkVOHpYLDduO6XmqVetOZYQ4KA
	KxTkKCQtNPq2bZQD0O6IdcwmKYklvEIimkLl0zZZP4XvgJCKH2IzpQHZ6jSK7c1gzt7l7IFUBKn
	p2JIU5HVtpkRm1J5GV5YvhSYbsUlDTSPEWEJdFRdDD2vPpSZQh3If4UUal4+CzE=
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr619024695e9.9.1796048681328;
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
Received: from localhost.localdomain ([104.28.180.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm62407055f8f.56.2026.11.30.06.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:24:41 -0800 (PST)
From: Eli Gavril <eli.gavril@gmail.com>
To: Dipen Patel <dipenp@nvidia.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: Kent Gibson <warthog618@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	timestamp@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: [PATCH 1/3] hte: add CLOCK_REALTIME-correlated timestamp to hte_ts_data
Date: Mon, 30 Nov 2026 16:24:33 +0200
Message-ID: <20261130142435.1292201-2-eli.gavril@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142435.1292201-1-eli.gavril@gmail.com>
References: <20261130142435.1292201-1-eli.gavril@gmail.com>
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

HTE providers report timestamps in their own counter's epoch, which
consumers cannot convert to wall-clock time. Add an optional
realtime_ns field for the timestamp correlated to CLOCK_REALTIME;
providers that cannot provide it leave it 0.

struct hte_ts_data is allocated and used only inside the kernel, so
the user-space ABI does not change.

Signed-off-by: Eli Gavril <eli.gavril@gmail.com>
---
 include/linux/hte.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/hte.h b/include/linux/hte.h
index 8289055061ab..076ad0a4ba84 100644
--- a/include/linux/hte.h
+++ b/include/linux/hte.h
@@ -44,11 +44,14 @@ enum hte_return {
  * @seq: Sequence counter of the timestamps.
  * @raw_level: Level of the line at the timestamp if provider supports it,
  * -1 otherwise.
+ * @realtime_ns: Event time correlated to CLOCK_REALTIME in nanoseconds if the
+ * provider supports it, 0 otherwise.
  */
 struct hte_ts_data {
 	u64 tsc;
 	u64 seq;
 	int raw_level;
+	u64 realtime_ns;
 };
 
 /**
-- 
2.43.0

