Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556865;
	b=4KX2EupeiSh7yeMkALNO3ceAtS8kemW4iY8aaJ4A+DQPNBosOQ0LtVicQR+sLtjf+SNY
	 d07fVi2gBdi5RFAkK/Ln+VizExA4Oasg9hzBd4v8AqxWa2Rcnu4a4I+6zWk7CYy49XzXj
	 YKP8Y6lmgoTHvW0RJitIlG6Hki0n2Q6cf7ThTaJ55FRhFJk6/Bmszc8CTpwROkkqSEi70
	 UKJb30ehXY/hocmg2BfmAZQsxrEvjGLjtYHWK+Lo/haOftvMFgyQZHIlfhLT2JF0vhkG3
	 GgjuaTyrvOb4NAZT8CqNk/tkYLiI2UvatPgj6Qe4QfLmjBwlg8hvUhYkq4aSFRk2aKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5yELD1fSighGscPLwJH7ykE5jF0SXQOqiHqnci591WA=;
	b=m2ZY/BDij0Wls2vvHDYcHc/CISDFmjlj9SQTbomd6ErJW8FsulY5IagnVLMvdtL6fdMv
	 ST1RI69al0cbausisKZLTkOOnRMw8SvG9HuujlqoBFsTR+FxHnnMz8DUalOr51OnwJXdv
	 3MFKThadMA4hUWrcT227H0gH5fx+6en9ElSPQfoSWxTV4jhBkRQsr6I/2UmU8So18jkm2
	 nZ80XjNLl6L29FUURQGLeunnkq36LfKok/5mBlwRSX/anXrGSiygHufeVrEMX15CBlFH9
	 v0l/NDEI57j9d5MxTY7e8ygm0EFk+atY+trRXek/b/Ulh68jUxaEoEhX/LpbsScvP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6PwYNqM;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF57606A321
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CF57606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6PwYNqM
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4707343c88.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556865; x=1797161665; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5yELD1fSighGscPLwJH7ykE5jF0SXQOqiHqnci591WA=;
        b=L6PwYNqMX0Hx4Zs7E/Ta0QaeWLCEfxjv4UlBtYOL3XJClR949oQIl7qT2ddXift3tz
         UvMCwW8QqCj/QgqFUWcomFF6R9SjOo1A+5UeH9kEuisUeiXwf3W25rLCF6SNyMDFsrJX
         yQAIaaRx3qauzW+Y7l9UDM9tsVg1wwMTAdmTmPBJHgBj3LN7rZEfN48JjPareiKCkDih
         rMm6Bw+rpkXNLHLiMnnS91iaXUG/w/W6FrGKqsPbONDrb3oZ2B7JzVd+ckbX8KEyQ91k
         TKGSn9QsFdJd6luU+G+dnSgdpmTulgzJwkQs+qFw9oDeHCght/ZzJYDAWTgurvhonsCR
         XjJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556865; x=1797161665;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5yELD1fSighGscPLwJH7ykE5jF0SXQOqiHqnci591WA=;
        b=muX2q7j0r/KlvNcgY/qejhdlFH61VJFrPeqvMPVle3d9QdV4nstUkpZRO16ma94mci
         8OJFcrn7XXV6B8tFaIU5zD7Vbdscb+tVdwWW7/DdFdUZCBEn5cN18RuyxqFvuKI8qx7p
         XhL/xIEI5Gj6JPOpv7V6fgLjYHruAbF9c5+TSiQ1mQHRbBrjAlBm6xNAd0TDgrc/TUZD
         1hYLu8RjmnkCownGtmHHiDg2yJOQpmPvSuG0chplazKezbUXaH5X4bUWeOTOfTtCLdd5
         Cco8i24im+2DhNxx8m1JWso214xv+LG3aX4bGAWs2jpjd15I4abR9VGhASI84waRpVxi
         UbyA==
X-Gm-Message-State: AB4q+uEvnD3sVPW6vRyDLtPiqykuKLLzQNiSdXVWOUPmiFo2pu6mo2G2
	L8n6EwbeqAACoPlNgy4pXJcN8Dg47XGgkQrKAqNaRvXnlUlCe1cyGhaZnwMnLI8iAmKh8g==
X-Gm-Gg: AZFdTZfn6jolGxFx8jn4rz7DOKxKSKXlKE/SE0JvNjghNUOuyJfi4KIaK/OicQHjV93
	sTOiSu1Id9Yjknssovjkcdri5tiiCY17YQxKgaGO/zENPTSKfFIYdgLLhSPyLet+7BI1gabUVIZ
	8e4T3FqiDn4kzqdBuZ/i7wLbnbT3Gvh/hHqhjJphueLueOiqXxXtAKwZyho1DL2b55DIpMMKHSQ
	o2h7uDk/Pzp6H9S1mfGWeWcj7Jv6eMKdZZTPSonn2glimkBXlXYmcOGY71c/wxpOEqIJmW1Y9zR
	oej37/uaqSHvYRJ+XHPoEiI7DFFIhiGSH7HGFV3+lNoyUueyYYObdtwG6bE/AdaNVkRS8M3Y8Jm
	PRh2ESGYxFXyKFGAlcdNR4nlNbArchnhwgjBUdfA9GXUmR3/BAtK5CNA3roA9C9FohLB0XfO6B1
	EN+ZRrVZdIZ/Qm2Ww+NLSy43cDBQ2Dh6lDB2H2BTVpGKFX6nMryAjV6Lq9x6cWdBGf/JAQCKJd4
	QlpO14bOx12joncFB3HTI3198fujfhZoTpbYd0/BWsnqqmC+VYp6JMJbS9iXhSPl4xfpOQdv9Gu
	U6l1amw9hOG4xTJa4l2BB4M22FN0O29IptQiWTFMhs+YeBDIuuvzxUCV+tg6oAazGzrULpPwmHq
	/fH5bIvEmHKyJyojq86DHSayn5uT93HLfZc0GdXHjcybzfJNXIijfBnhQpJ7IGc/ag73FumNhcs
	hrezZFTf4yptsKK08=
X-Received: by 2002:a05:7301:10c7:b0:380:9c6f:ad0a with SMTP id 5a478bee46e88-387521691dcmr10248700eec.10.1796556864542;
        Sun, 06 Dec 2026 03:34:24 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:24 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 09/10] docs/translations/vi_VN: fix Sphinx errors and list summaries in process index
Date: Sun,  6 Dec 2026 11:33:29 +0000
Message-ID: <20261206113354.3916-10-hqm.langtiengnhat@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
References: <20261206113354.3916-1-hqm.langtiengnhat@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Claude <noreply@anthropic.com>

Fix an RST emphasis markup error in submitting-patches, drop a duplicate
label from the disclaimer, and add howto, coding-style and
submitting-patches to the process index so Sphinx no longer reports
them as orphaned.

Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 Documentation/translations/vi_VN/disclaimer-vi_VN.rst  |  2 --
 Documentation/translations/vi_VN/process/index.rst     | 10 ++++++++++
 .../translations/vi_VN/process/submitting-patches.rst  |  2 +-
 3 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
index 81e9a5c570..c09a46c936 100644
--- a/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
+++ b/Documentation/translations/vi_VN/disclaimer-vi_VN.rst
@@ -1,7 +1,5 @@
 .. SPDX-License-Identifier: GPL-2.0
 
-.. _vi_disclaimer:
-
 Lưu ý về bản dịch tiếng Việt
 ============================
 
diff --git a/Documentation/translations/vi_VN/process/index.rst b/Documentation/translations/vi_VN/process/index.rst
index 63c60a5184..e637ba37d9 100644
--- a/Documentation/translations/vi_VN/process/index.rst
+++ b/Documentation/translations/vi_VN/process/index.rst
@@ -36,6 +36,16 @@ Công cụ và hướng dẫn kỹ thuật cho nhà phát triển nhân
 
    programming-language
 
+Tóm tắt và bản dịch một phần
+-----------------------------
+
+.. toctree::
+   :maxdepth: 1
+
+   howto
+   coding-style
+   submitting-patches
+
 Các hướng dẫn về chính sách và tuyên bố của nhà phát triển
 ----------------------------------------------------------
 
diff --git a/Documentation/translations/vi_VN/process/submitting-patches.rst b/Documentation/translations/vi_VN/process/submitting-patches.rst
index 752bbd43de..bd5dfd8b69 100644
--- a/Documentation/translations/vi_VN/process/submitting-patches.rst
+++ b/Documentation/translations/vi_VN/process/submitting-patches.rst
@@ -673,7 +673,7 @@ nhân, oops, v.v.) đặc biệt hữu ích cho những người tìm kiếm tro
 tìm bản vá phù hợp. Văn bản nên đủ chi tiết để khi đọc lại sau nhiều tuần, nhiều
 tháng hoặc nhiều năm, người đọc vẫn nắm được lý do **vì sao** bản vá được tạo ra.
 
-Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào _tất cả_ các lỗi biên
+Nếu bản vá sửa một lỗi biên dịch, không nhất thiết phải đưa vào *tất cả* các lỗi biên
 dịch; chỉ cần đủ để người tìm kiếm có thể tìm thấy bản vá. Giống như ``summary
 phrase``, điều quan trọng là vừa ngắn gọn vừa mô tả đầy đủ.
 
-- 
2.43.0

