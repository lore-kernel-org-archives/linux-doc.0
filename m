Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402084;
	b=KytLjf+pw2m749ghxVuhEC1vWa0I/55CDfvdOROvpOXeBzG9ezaoG16bRFYIv7rsaOfw
	 1/xhuaGGYbqvGQUtg0kdCbiFfef188xfkf72MIbZOEMGo4MPdvcwlCN4MgYG8d3ltA3Jy
	 VEwXHiK4ImE5+gBszFJDY2CW9f9ODJGFlyM/wJVsI+ro2PVQdYiQV5BuisXaupOIYMFw+
	 cHtXg/lZholxgeir00MqW52XzJ4DtJYWhRWOPR8sX8UhJ4lqX8SItTqgzQpllmMIH3sbk
	 qQEKTChNoIpmHynmXmtVOr4Aa1LMs8xzSsS/rswXT0tYuLE1j2gy245b1zLPD5/3tZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
	b=Cm72U8mVnIDL5If/JaNCrtqJe8gUxM1PHDsOyrn4K87F2ujDQYk/VvOspiTQpuzLGZe2
	 md20OfjyXbDF81mmA81X6vKXpfG264QkQ9zU/gK+ixEt0uBlbl7xJcGKbF0gUTgminifS
	 GMDurmypHtOAVyuAFhd9U0e2tDGBNG1MS6XGzdHq3LkFidi0IafvBQCmoN/af2rnHBo8N
	 eFX13h2eaK/9/fFW3WWwsHvtR4Qa/GwHQRvDs3KsfIDY3MTi1LJrP3JA0/g9QCyciUUrR
	 sp3lm1EYYneb0C5UPPMfQABGWh2kEFXOu61GFSxIFNI4PKNsc6TW/J1EllSeCFdg4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrWUOqUV;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70979606A326
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 06:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70979606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GrWUOqUV
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1022776b3a.0
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 22:21:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797402084; x=1798006884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
        b=GrWUOqUVQoKgktLPm8UoJzMbyvE/qNqvxXH+ktmC6bdsjHamMQ9nOq2vUU0j5Jw62+
         EL1o2DPlHmbW+fHO6H98yYVwmMs7VI62Fpz2ELFSlSdMlhtYTwMw+54PPVx5u7+HxUJq
         OmQajq99sYJpaMUsZZf5VwLJzJRPw6GaeC5iuNhdHyhBD3skOAztLWiODEiggWDuLJYR
         vTjkWR5/DJM8IGQb8qvr3hjoiFDYrTctYaZEijM1SQKGBXZTnEWkZDuOjuQIwwEZdvOP
         tfYz8sY5EM+hD/Wy1L4ShBgu5mjQSSi4PIN1WpwulDxZehzm2HalU1aER1zaJO+N8xnt
         KP/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797402084; x=1798006884;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w3GmZoXzz1RBkIVXiUxs/+tH82llxQzpf1d/fHXlXzk=;
        b=V/wevB3uqj/KcNkjeQQR3zO4qquA6jOyT/g3LQuoVJwYGH03BnsuFVQq/CvOz5GUiH
         Qr4JP3wqa7R0Yy/+rlzX6x+iiFHVAtw2oqsnRKqoVnF/4rRBHNzr2ItIImd6wdt0grHc
         aqm7U9WuLOL5P1OM8/eq5g5bMbaoaoumrbJt05Cpw+WnflBJ/Z9vmERf+xIvnTKJh0oJ
         z6m193CtTgDw59hcPh/MmTE6z1Hkek4nnQH9ZmF7d/VCdimTHZl+VDF4rAo2ouZ+zrbB
         AdA3IGOSzbKy8SZQpMqTMEp1p5wp9gib5qpQk9fHH54ydGu5R9McO8ATpsoVcyHMaJTj
         e4bg==
X-Forwarded-Encrypted: i=1; AL+hErG7GNlCDcIfI+YEBOcChPSQr406hglh0dR1b3Q/mpjecHU8pWh+vM8ouoVZizV1QMJH/dLqR/w1QcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUoQLCAeB5LA5h1QcfYGiilddxbXIprcftyKLfEfrgXcOjFQd4
	C2kyfYGaFPiqIeOaiZ6oajZL5vFP5xV/P9iQeDHtD/fjImB+nyZbIlJd
X-Gm-Gg: AZFdTZde0zT3q6TI8D6VZSHN/0GRAAh25IF+bngOIHrnYktsVjNOOqPGBgNdn7j59Pg
	/IHUhNYrwTxLd4nxollN5tT9JQ68DF4xjzlaY0EXKUH37h8DDhlUlixOqA3tt9fjnuLJu0G1Mw3
	Bm3Ats3x5y5GSC2YDPKrY8Gf2d2JlVeW7KKqM7lHPZD/p1KJ5DKLEPnpir8D2dkvnAFVicWcOu4
	mem4YNYx5U5JBs1Af2wsv63FdihBeZpzxhmWelSLvnJ8mSKltzgBcs7yRP2cV0a4JPUCnOjMJeZ
	RKAt7vMqvjUVolMEEZ8c7e7a0/ubUPESXNet05+JqHktwjXr5KOJBCtKHx1+leJG3+Hk+6W+haT
	keu1OxOjF4SGC7AzfJ66WZIW7idOyRPt0lzDNup7Q+JHQEsbAsIxjtT0US1r0MWiCF9m9n/3nLL
	h2BEV3UZI5Kye150iVR3TdX5RiKtcGYqXnldM4fnwNlGUUNDk7l4mZ+40bZI8UtLgfOlnWOcj08
	vMJudMhR0C9OBU6Ldl5BwSW+/wJiTI/7XoFXutlM3HYKICTY5AQb9XRZpyojnCQgPUHkqbNgg3E
	9g15FNwqObr6aJjc9NUfkH0Gn2wJ6NhpXbffIOtYH53R9Ovf7+4k4Kz7pS57Kr9YwCxSY0OE5hy
	rXukd+PbU
X-Received: by 2002:a05:6a00:9a4:b0:878:34d7:697b with SMTP id d2e1a72fcca58-8f0a3133378mr1018397b3a.41.1797402083686;
        Tue, 15 Dec 2026 22:21:23 -0800 (PST)
Received: from localhost.localdomain ([2001:e68:82c4:9c00:d8:9b5:ffe9:bbe0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a0b9a42sm3903719b3a.34.2026.12.15.22.21.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 22:21:23 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] docs: c_lex: fix error report for bracket back-references
Date: Wed, 16 Dec 2026 14:21:10 +0800
Message-ID: <20261216062112.72213-3-syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216062112.72213-1-syauqicode@gmail.com>
References: <20261216062112.72213-1-syauqicode@gmail.com>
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

CTokenArgs.groups() tries to log an error when a back-reference such
as \1 is used on a match delimited by square brackets. CTokenArgs has
no log attribute and sub_str is not defined in groups(), so this path
raises AttributeError instead of reporting the problem.

Use the module logger and self.sub_str, as the error at the end of the
same method already does.

Fixes: 9aaeb817ef4f ("docs: c_lex: properly implement a sub() method for CMatch")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 tools/lib/python/kdoc/c_lex.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/lib/python/kdoc/c_lex.py b/tools/lib/python/kdoc/c_lex.py
index efbc23c01ab..aeba72cd6c2 100644
--- a/tools/lib/python/kdoc/c_lex.py
+++ b/tools/lib/python/kdoc/c_lex.py
@@ -411,7 +411,7 @@ class CTokenArgs:
                 elif tok.value == "(":
                     delim = ","
                 else:
-                    self.log.error(fr"Can't handle \1..\n on {sub_str}")
+                    log.error(fr"Can't handle \1..\n on {self.sub_str}")
 
                 level = tok.level
                 break
-- 
2.47.3

