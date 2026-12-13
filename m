Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185461;
	b=dPAxyjkRivy3J5xdvgvpKHMfdvURrccnUbA1eZ1WM/Aj0GZQbqkS6UECRsy/9PohBFqJ
	 v2Gw9UBWvtzieUNTk2KfxhbLDyR+kXbduajUc/nT7hW+rltL+brXstd6uew+ZPQ9aGdBr
	 4EIzemYpJ/Z9Y7IZsMUVM27SW+8PqFonlJ6u0qtu3PDyOOLNN7LmJdfC/cIwd2/zqowiO
	 Rx906vbQGc/u2RYKlvq+auORZyMMTkKBiYGQaq0Mh/xnNYcIOOS5v+a/uAclb8ToKuyGO
	 OkczrUKPx+eWe1vG+/j0eFOMvbes702DHPzv2UbhLtCK5iH7+EqxTpRINo0bfTcOlcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
	b=ObNcWLShV73ejmBJPk5oQmxg/Qfwp1hyJ8NLA+jDrD0j3nsFnqN1FQRbLAQCtRNQhfF6
	 i6rEdyIzwlD9+AoitQ6usPrsG+l7aV/ATxtZs+cvy4fAe7jfj4rImQyBmjSFLECf2ErC9
	 JXxjoyAPTtO2Qc66aYmAj/QYVEYhLSUhFNSAAQ9i3wnWIebO/Du9TBVEwcTSZYDKX+iP0
	 kK3tZekfaeNxxxu9Gen1voESKXiZMMsOF4Gr+GIKT6V8dp/QDBuMCo/ijA1I/Yg0wYq+4
	 1t+zBaK4ifHS7u7sDEmNvtKCGXvl0J6uKxbnJs0TbyKsDnYOz43InWKxq54wd2JQwrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20025606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 18:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20025606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ciHFNKSu
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1782388f8f.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 10:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797185459; x=1797790259; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=ciHFNKSuQ9GKmoLdSuvRAXuU2HGjMgtZHR4eSb7rVCHST7D/wuvX9qyNRJdKD4y1dw
         3NSsRUVRvzNwZSPmsd3IS7wBKd7EMsIjv5M4VitaR82ZTWzHbtJSScjcRm45oB5BTpnq
         dW52vvZrGfCkhv4GEvBiRqKd2ghwPL/aSZoWYzalX6dPna1xhigVL33k1B0G0dvh0gvo
         L6u21QI5BA70+hgBOu743dKQ01FtsffdQe7K6oeHhYdClF1VUUp0siwF903+YqLZUEci
         5XyP7VSD0Xa9XrpDHVn8T2zPo8ExwqYW2RW9JvPov98qIal3K0p57HhgwTsTVQGIE1Aa
         nItg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797185459; x=1797790259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W5qOm+v9cP6Es51IcaPZRSJaz1P3jqsQ0kNakh7ys+E=;
        b=V9Ujy1G+iP+PM5f1WC8sxJVCzIJhWve+mCFcNWcEf1d60Ix0vmthQeRyK4IfPU3L3e
         Xnt6zeVwFV9aIOeTDCOfWfCFItR92SU1v0IblZCOJ4IaGmbJycE3HvtaM3I2BcLSn2en
         6OZV2Cn3A04LRdhxsfFcwLBJ1toUnyAcLjTnzeB0CiNnnznf5MD7cMM/oGYaumyz3it3
         q7E7rjTaFmQQ1dQNQECnOZ/6Ke7nApdJxg/IYbF99zcAyJ+GmcBKhc2WrVCwpjIBvE54
         1Xb3yr+lpoYfSX+8H4/4CIWxGp3u8ECgLWe3qx6awSkmJ0EDzxbiQSsc85KcoBH3zLZB
         whdQ==
X-Forwarded-Encrypted: i=1; AL+hErF0VlvxLYW2cDnaAbX4AHTUK281aeWkoIa3OuTGnbQY70oqsz2tCNGakY5zYgsru3sTPXDYCI9GXFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhLtAGNhpk/yowVO0y6wPeR28iTOnC29dX8t7+qHRWCl7Cwbj3
	hVlFB260g1UHXS23ocfOuS7YiLvIE9h1G80amov/XqFoiTDmxNMMvfVP
X-Gm-Gg: AZFdTZdLbmN0B1xGCrgcDJMX1w1jJwB5PtAylsiL1MLK2vBjlUInq2k3jPRhRU7Qv8Y
	zLQsYy1pycx8Z+PSaIcbOsJUSJxrcHD926mX0zW3wIBsGvz1Nn08ZaIrdRgvqK3C/4n+w7Plamo
	f+tEmCddqgcE20Nlq8pqrHTwiinlrTXZOzs1qQCADUN55dXN/Z3TUNTuGQpIbICfWpjO/LN5caH
	C3PS+KGwEcveKhWj54wz8kIQGZdm+9qk371QTBw7ozTqfqsW9XojUWOycz4EqDR35YeEH9PexRR
	q6dol4gD+8AwkacXalIG3SND6TKDXypCCPEl3QN/Hek45YIl2q+TwPPt+tPf2k+v3ulQQvSEQnW
	ckZaDrXR8khRM6In89/mSjPoh+iH6XRkS8v+jZGgZ7JzjS6kFiZ5Gl/ByIn4oofsiJ/TGTtk1bo
	AJBK8A6pXfqP1ciwR8872ZJl5VSVChqkZw7Oqz9uYrvMd3ThKh74r91WodQyLWl5IZLWnQOSrxi
	+qmuP4ddrawFA6HAgctJrYP1+P1KHuicfxx9xnm86nY/4SQW9bII5mV/Zrpj+yd5VY0izedtlZE
	vxK0D/pPGhG/5PcWfZHDySbJGBTfJo1Kp9sc0507+hOKqxGZztvZNZeQKh+YBxeo4VWPb0d7Y3e
	LKOiMcHEbsoElRqFkw1WCVPt1tPMUuW20EOTWNyx2CPJJQ9MM+lleno732fTpxQ==
X-Received: by 2002:a5d:5d01:0:b0:4ce:f18a:4888 with SMTP id ffacd0b85a97d-4e55a7d97bdmr7698372f8f.40.1797185459364;
        Sun, 13 Dec 2026 10:10:59 -0800 (PST)
Received: from dev.tailad3858.ts.net ([158.47.184.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a152790sm4941684f8f.5.2026.12.13.10.10.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 10:10:58 -0800 (PST)
From: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	platform-driver-x86@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Sun, 13 Dec 2026 19:10:57 +0100
Message-ID: <20261213181057.652243-1-karpenkovladyslav227@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
References: <20261214-lwmi-fan-pwm-v1-0-b4d6d62811bd@rong.moe>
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

Hi Rong,

I tested the full series on my Lenovo LOQ 16IRH8 (82XW, BIOS LZCN45WW)
against 7.3.6 (with three small changes for 7.4 APIs), and compile-tested
it with W=1 on review-ilpo-next.

This laptop has no LENOVO_FAN_TEST_DATA and its fan SetFeatureValue() is
a no-op, so I couldn't test the constraint checks in 2/6 or whether pwmX
writes change the actual fan speed.

What worked on 82XW:
- gpu_nv_cpu_boost is exposed (current 0, default 0, min 0, max 20).
- With default parameters, relax_fan_constraint=1 alone, or
  expose_all_fans=1 alone: fan{1,2}_div (100) and fan{1,2}_input (2200 RPM)
  are exposed read-only; fanX_target, pwmX, and pwmX_enable stay hidden.
- With expose_all_fans=1 relax_fan_constraint=1: fan{1,2}_target,
  pwm{1,2} (21 at 2200 RPM), and pwm{1,2}_enable (2) appear; out-of-range
  writes return -EINVAL, and writing pwm1_enable=2 succeeds.
- Sysfs unbind and bind work without issues.

Thanks,
Vladyslav
