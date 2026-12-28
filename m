Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454442;
	b=WuoOjh0wS+S/915kzsompX+K3n8EK0AwuaJr/MOSG8PEXqWyFaJr4J4TO68GX39vqZPj
	 /ODb1a84NYKdWMnPlyxUmR+28KlWm2i2NmVMTl4WPyNihghH86d7Jo2ICUcExQLRqEvm8
	 IMHYZgv/5hBYPhlpcAf6Bc+0snZ3ak46CJ60mXiUW2Ei+impz53Kzs+wDB0R/ZrwtpDPM
	 YvXBx1RVIOEo8lFE//8F5fKxB7Gi9Cv9MArbHnJ/R2T5xjonZYjnxQES7pwsTdS3/LJJh
	 nlIiBcAjdyXYS27eViRL5NwNxy1zR4dox8mHxWQcdQo2yPCJqykX0xRyIgbYRAUGiwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
	b=bi2q3qJP/RspnqsvcrTVkoCPKDI0Y8UULxAMcs306MXp3nKWvlCpBgvLUaa5EI9agZod
	 X7AXUvrhHD1OqxwC8JJmvv/3uaHBWDdLVEoSKLaZ8Ho17w76F6ofTlAFT65BiXx3lyf85
	 Dyt76oBykK5Nmu41ZhvjT0xu+lkspncfiWhKa+dEZINqwRVNw9kXhqCGDbFEigfC6gDaJ
	 MEbHAkI2A5U57IinAzQB5PJozxa2X5Nh3wDQkh1RXx4mR3bWKyywnH1daJbPePQhjyabu
	 M1P/MJ46a23Fy9oyge+YE5FyEye9nEeJNHU0WyZRfnZRnjCSRPzk1WBFsNa30A5UtnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474F3606A31F
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 10:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5a4df40fd7so141130766b.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 02:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454439; x=1799059239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=Oi3X3BLkMKv9tl3HZItEaUfgbCspHMaUgb2aOBHpOIQfNfvQO1BrNMwODVFG+sZTXp
         erThirtXpEaMer767/JZaxG/l+R/l102byZUP84KSmaw2UIiJygEO6UDe1G7+5ZbiO3J
         ul/eB6DuhUZ7lMELNhgImaqqGOCOZNnwljGb5leQYZYvZcy+etnUZBA4N1B8Q7940SvX
         SulyGyZnRg1I+Wmnfke/INodr1Inrmg+zKouYRw/VU2YWtImvD89nKwIfPUtXDOg12Gv
         H2BbKoE/43blKaY3/WKrn3AbpHYAKrDs6kER17ir4gRljXWmNOms3qgnVlyPfjfIMoMH
         N5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454439; x=1799059239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=scO/+35uBD0M7wPmd9b6OhiE//7yT2iyuaOUF9aphUUhba3F0vAl3mMU5ljkgdQtJ4
         RWts8vp/TmPik52aCx+OpYaYtVov+i6ws/d4BNb5tZqMGGwE5dtrV2fvrM+LN6Okuvbb
         UF0ojIr37H6hHq0YR9/s6cnKl6lMr7I4yoY6Qed9oVdjHsQIvew5jk0xC2af3+4s40sj
         jlsQvm7e5RQtJFmF09ggtmra64hZa68NMgQ83FDoALwp8JChM7w07ymvgl5j0h0ibxPC
         kUINzauCzzPz0qfFlIPJvErILtzNFNKVmsMmgSGBvtkIIQrvJfQ8IEzmgNQ+9CW736m2
         gpYg==
X-Forwarded-Encrypted: i=1; AL+hErFil411GTuIYGDi898LRNDBodw/8sqGRaDOl3L3G6uD8/VDQYUre8ImBN2Qy4AG9q15HaadCScrtKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgcq3y6gh5AYYUk7LO8l2hi3K8oFtKTnwK4gvIABtP1wcmRJcE
	pUTMnrpm37oURwvUHdGXIm7yAUZlMXnnY3CVvwoL2M/1hZKyPEyg0cvY
X-Gm-Gg: AZFdTZdS+ozpJurR1V6xljnkFSCvZDEDd1iRsnFsyi8oWuG8RbAZOOcOUf3mGbeXxIn
	2LThHWyXFVRakZMcwl8NqRjl155+L7ISTCzFWc5zuD1vtkMj1aNGIBJzfmjhGbk+GNIb7zAPFlh
	nPvpSvkoFSNY6g9CpNn0seJiBBo5MbB6ljVAX3Zf/Ir4QE+tk9hcHBeOtnTF9JCtw7k+RmnJYeX
	NPXK5hire3JFSP52bl78xv+1YGSNKn5lddbmhhOOKUtRvO/SUR15HuNXC7cIAsXkO9tJt8tWvdg
	MCHlXWX3HS6ouwKIq6d68SpuExY95cT9C06Xs/NUKii4IqOWISIwjpI/ErrdLlD301qzobDFiaZ
	oOhC5m7VzxHuDic5Tr0h/Dlk0T4AmbjpfDLH6IUMEpGZ7le6vqaNQ8XYgAz9eE8UqeTFFj5OJOZ
	uVjuNQZ3SWUq61r9o+Dj3tjj5wtwZaEjZIiGpRsuUCm/ad5IPARuT282XPfnFMtm9p0UVAaF1RB
	2KU0q/UXf6HJxkqd2XFzlCCqxkOkvo9romIr3BLhC+3X5y8cgKHN4QEKRzn82/hpP0zmh8qUP/0
	2oSbYkHSzDbEbXJKnwugnm4xOcUYP3CyxFf7XbyTo2KDXwZSXj6PuCVt+80nGsHxQpiFgU0=
X-Received: by 2002:a17:907:3e1c:b0:c55:4202:adee with SMTP id a640c23a62f3a-c59ea812982mr1026321166b.21.1798454439266;
        Mon, 28 Dec 2026 02:40:39 -0800 (PST)
Received: from localhost ([2a01:599:10d:f11d:bfdc:d569:ceb:99e5])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5f57c5sm744768366b.47.2026.12.28.02.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:40:38 -0800 (PST)
From: Jared Frazier <cscidev001@gmail.com>
To: jic23@kernel.org
Cc: Jared Frazier <cscidev001@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] docs: iio: Link to the hwmon documentation
Date: Mon, 28 Dec 2026 11:40:33 +0100
Message-ID: <20261228104033.49320-1-cscidev001@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The IIO introduction links to the input documentation but not to the
hwmon documentation. Use full documentation paths for both subsystems
so Sphinx uses their page titles as link text. Adjust the wording to
fit those titles and rewrap the paragraph. Reduce verbose wording
like "as its name suggests".

Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Changes in v2:
 - Use full documentation paths for the hwmon and input links.
 - Reword the comparison to accommodate the rendered page titles.

 v1 discussion: https://lore.kernel.org/r/20261223112013.46640-1-cscidev001@gmail.com

 I used an LLM to interpret the kernel submission guidelines, suggest
 the link syntax, revise the comparison, and draft the commit message.

 Documentation/driver-api/iio/intro.rst | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..194f6a35cd3c 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,11 +7,12 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
-focused on human interaction input devices (keyboard, mouse, touchscreen).
+or both. IIO fills the gap between two related subsystems:
+Documentation/hwmon/index.rst and Documentation/driver-api/input.rst.
+Documentation/hwmon/index.rst is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. The Documentation/driver-api/input.rst handles input from devices
+such as keyboards, mice, and touchscreens.
 In some cases there is considerable overlap between these and IIO.
 
 Devices that fall into this category include:
-- 
2.53.0

