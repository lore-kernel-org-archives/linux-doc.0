Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556845;
	b=z17XWEiHpw40E0TOINKyfSiq/KnAijlnxij/cLBz3FK6e+ato+LdMmrUFxZPJuhI8UDD
	 llhmfNK0buXiwMtoHiiBnU3Z9KYLj54GH+a3QUjY4s/qJHPhyy0Ap6pTPTto+8vW/ooVo
	 UdzbDk/Pmpbo7s23SL3Htr1+Tl8TR5AShqzzPTddOteHlMScfKZl4giHRzCWHfADQ65ee
	 AT+HuP86vVQgAIH5Ou120B1eVpEzsbcWuqqi/m7A+niItQu90hxt0G9t2ic5FidXgz3u7
	 eKFfTzcEAtz1sueqH5Y1hODFnFZ7TAYMzOUyzRlQhc3KDTM7imbwIWshgU3CBAmhrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9bSTmDNG9Euxstc/CICyFHyLrGmsKhWF618KV0VGkeU=;
	b=FcjbhAtqTMTKkdnVRtGr05nr6RVo6Wd0MaraUqq/EHpFl66xX0H+fFbaeBDCr+pYDjH6
	 w/AWhts3NH2vpTOg3VLS+W5Ws1SyO+XqGA9Ea3no08/7T2egpJaGSLAVuiFTLtwRqfKra
	 l4xe461zSUcoJn/e/sfhblbHWR0cs9i+tHqYBhnfKRQafQ5dunkY/MCPeM6Nex0H0KtAg
	 Lk803uAXYVtK66Sc5A8QJu9Pjjf9VZ8QZsv5DzQLC9n8gKt0Wk+i7ginGbrCyf2Sh+k4t
	 sv1Y72/8fUCuIJ1t75oHw6TnqV531RmT55JQ427VZUtkki1rPJ34H34Sf0f6cgiQx/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELFB+sJz;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FE6606A321
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FE6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ELFB+sJz
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-387486ad5abso3977760eec.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556844; x=1797161644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bSTmDNG9Euxstc/CICyFHyLrGmsKhWF618KV0VGkeU=;
        b=ELFB+sJz7zMQRqzoxVpk294rK8yu8zXSl7pWbU7qRzSm3LGMhUMZTQyU+/IPEz2iSA
         cttqh58BnFsUd8aoUe0tfBxDNtPHz8ldpW82Yk+3GUrHj69906T9BKuogBhsxBK8EjRU
         pvKp/LPTnOksz5TDwm6Ds0tefjpBjs4F9I2KUBl908qjhBAeBxDt6UOVKKBMHE6dg4U+
         ZR0VP6kMglLeBxxHaC9IZeEVLkWWJS8JkvjyfjoDzVsCIsQs/f9FUGQ+1PWj61EZsKTT
         rPgms+wkfm10XKf/Tz69US1Ri8RHgFk1FTN2TUKrW+Yb+i6BDcUEQnl90gPbEgittkJW
         SGAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556844; x=1797161644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bSTmDNG9Euxstc/CICyFHyLrGmsKhWF618KV0VGkeU=;
        b=UgvrmUGBt1Qlpl6CpW7BowMF3U5+VWeiw9kFt96uQkfi73z0TKzwbhc3ywxI5TBpGH
         7iO+3L/DjqjJDiLwYYkSfxYev18xl4mqL9sKuwurNUJNKylhsdcymMwjrbrx6JndFH/3
         jYk01jWkDCVThzOgNC+yZy/3IcUxm2wDa9tZQxwsdWb/81DN1hHDa6um39E1S+HX2/X7
         2szSEK3cqfMpVYK9gegPITGWbx38/GD5YNd4vZXH9gIb0HJLvUUsQbQIL2ziFMYjpXcy
         u9AN06OtYOHZX02hzXdVgJnkAGu7e+/dx6kRkiok4+7oA6v0y46mLNjNd4gEj5w6qnXZ
         HC2Q==
X-Gm-Message-State: AB4q+uHJR2sCPOCk4wv0sXJNDMQpWXwJS2vuVYyMKY+fzJhZaq/UFF/0
	w85JSLDQhTkdgRX39i84jduv+0zzi/nre5+90m7SmzfZdxKJr8/un8UpxEAFMOCl
X-Gm-Gg: AZFdTZdccDv/DE3M5mahpjuC56rsfjd812rVlRLozUmBskHIKRWUtCiyNsk0cPzKJfs
	G91vfVdwhjr1kGT0zNW/przb0/d54mcmBK/pc9Le1Wu51JJS1wR+i2faFOAlfpGFzcljlnA/uiS
	APUW72To7gxmuZGLoA9OFmQDNfL0AT1Q7ySbgtUxyCyTX3FRQULWo+QVMKFQwiPKwO33uruJVHj
	ToLDZzTONQA6xkw5YngNe4KuIXJ1BN50O50CiQPlO7em6rkdAYWPdrFnYgeukX4rIIFMXzOI3IP
	jrsAVjCR34SLcrWtbHKXu4TeAQJjEpY+mPiIl8YJ5GbAIZOsHXe4bG9QCBVcVFTVX0MiDkBA3wZ
	DdHQKnVd1RnRF4nKb+edQ7jcVKJA9LxnloHxvlBHgouHe7lseZuklkItAP5gzInEDwz5ggdKZqQ
	ipTJT5Tibj2dYfQdENWf4Hiudj+GMasXpx0Ut6GxKrp6czzwBZoUbNmUB94c+rClWlDKINa+tH6
	at8GVfy6KWAdpTpZ8G8+gqLnLt611ioqsyMA7vwvrAZfNK82aWBeKdLk13tZD86hqTcmV8ZUFxE
	cH63Go7Jbm+KnoFYFUp4HkDysrPm7nUZXJOQIitZR7Y+FAuU0jKWDcH9VeZ+5jVhhJkAIz/PLab
	PgwZLmxl8VC6JKdctzpZi9TO12nM9EV9LJ8L2X8d3HDAzHh/5jZB0JSJbtm+N1pWrNDX/rZTjVM
	7oald9XhfFNESSyw==
X-Received: by 2002:a05:7301:1827:b0:387:235e:da0a with SMTP id 5a478bee46e88-387521b827amr7170199eec.22.1796556843957;
        Sun, 06 Dec 2026 03:34:03 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:03 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>
Subject: [PATCH 00/10] Add Vietnamese translation of kernel documentation
Date: Sun,  6 Dec 2026 11:33:20 +0000
Message-ID: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Claude <noreply@anthropic.com>

This patch series adds a complete Vietnamese (vi_VN) translation of key kernel
documentation, including the development process, coding style guidelines, patch
submission procedures, and other essential resources for kernel developers.

The translation covers:
- Process documentation (code-of-conduct, coding-style, submitting-patches, etc.)
- Cross-references to Vietnamese documents where applicable
- Proper Sphinx integration for the documentation build system
- MAINTAINERS entry for the Vietnamese translation maintainer

This work makes kernel development documentation more accessible to
Vietnamese-speaking developers and community members.

Claude (10):
  docs/translations: add vi_VN skeleton
  docs/translations/vi_VN: translate first process/ documents
  docs/translations/vi_VN: translate submit-checklist,
    generated-content, coding-assistants
  docs/translations/vi_VN: fix submit-checklist title markup
  docs/translations/vi_VN: add maintainer and MAINTAINERS entry
  docs/translations/vi_VN: summarize howto, coding-style and
    submitting-patches
  docs/translations/vi_VN: translate key sections of coding-style
  docs/translations/vi_VN: translate submitting-patches in full
  docs/translations/vi_VN: fix Sphinx errors and list summaries in
    process index
  docs/translations/vi_VN: point cross-references to Vietnamese
    documents

 Documentation/sphinx/translations.py          |   1 +
 Documentation/translations/index.rst          |   1 +
 .../translations/vi_VN/disclaimer-vi_VN.rst   |   8 +
 Documentation/translations/vi_VN/index.rst    |  71 ++
 .../vi_VN/process/code-of-conduct.rst         |  86 ++
 .../vi_VN/process/coding-assistants.rst       |  78 ++
 .../vi_VN/process/coding-style.rst            | 479 ++++++++++
 .../translations/vi_VN/process/conclave.rst   |  39 +
 .../vi_VN/process/development-process.rst     |  19 +
 .../vi_VN/process/generated-content.rst       | 114 +++
 .../translations/vi_VN/process/howto.rst      | 158 ++++
 .../translations/vi_VN/process/index.rst      |  58 ++
 .../vi_VN/process/programming-language.rst    |  60 ++
 .../vi_VN/process/submit-checklist.rst        | 137 +++
 .../vi_VN/process/submitting-patches.rst      | 830 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 16 files changed, 2145 insertions(+)
 create mode 100644 Documentation/translations/vi_VN/disclaimer-vi_VN.rst
 create mode 100644 Documentation/translations/vi_VN/index.rst
 create mode 100644 Documentation/translations/vi_VN/process/code-of-conduct.rst
 create mode 100644 Documentation/translations/vi_VN/process/coding-assistants.rst
 create mode 100644 Documentation/translations/vi_VN/process/coding-style.rst
 create mode 100644 Documentation/translations/vi_VN/process/conclave.rst
 create mode 100644 Documentation/translations/vi_VN/process/development-process.rst
 create mode 100644 Documentation/translations/vi_VN/process/generated-content.rst
 create mode 100644 Documentation/translations/vi_VN/process/howto.rst
 create mode 100644 Documentation/translations/vi_VN/process/index.rst
 create mode 100644 Documentation/translations/vi_VN/process/programming-language.rst
 create mode 100644 Documentation/translations/vi_VN/process/submit-checklist.rst
 create mode 100644 Documentation/translations/vi_VN/process/submitting-patches.rst

-- 
2.43.0

