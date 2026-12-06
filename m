Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556854;
	b=SfZ1cjpeqnoMoBHMTQfEDGk7ERj/fcjX50oS9eUhf3WOZGYUyPZ5s5ZyVdwrsyDYqN+x
	 VhLQsaR1hbKkwxbyFroKDDW1feNNjInp8TZ+K3WV+8QiD3NjMEsH56da77vxbWx0wcbaU
	 ccoA7mhILqos0/04dLzMWzfF8aSsSdJVFec1vxvjsiKS79mFqlIsiByweIZ3v895iSmiu
	 9AqrVujvnTcViBmrmFnbv6t76mMyFAimpWvffjTP3pF48DsqusKvIeAE8qkyv84hZB1Z7
	 I7Z+LLJK0xC0dsjmVg87ChfotWn1BQ85Vu1l9ohKkUFLfCsznIc9Ge+A4NFDtIhuOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=VzM++g/H4DyPdb3+xul7PORHW6bPg2W/5HWr57cuNSo=;
	b=Z4VLyrIuK1r6MPzQq6E3/zTwR6BYX64eFbE8xbwYTU/A7IoQaXfkmngZ8sQsDYHlEsl4
	 S0i1rop4kqKAoOomtx0ksMYoI8yLOAOUOwdGtHFs6togYU42m8rUnwSR6/9YS3JOxauB5
	 33SPimVBs4g8nOkHSC2Wb0ahN0rF7bVoELEmebB7zyKupdLmg/inpVnWUd+yVQDqgOLOs
	 p/UpiJRrR9sZLib2UYuZ14YmCdrZl/eWfyInhP9kBdZp/NNwOYhQTcNbewgsGuOA6+Uvq
	 XkJtZwWXYM0w4wVDmR3OmYbCo7srnmP/I2TtnT/sGUO/AnZWViIKr+Bsol6/YjexzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIA09kvp;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9178606A321
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 11:34:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9178606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MIA09kvp
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so3165749c88.0
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 03:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556853; x=1797161653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VzM++g/H4DyPdb3+xul7PORHW6bPg2W/5HWr57cuNSo=;
        b=MIA09kvpB+kj4/oWRfXtWQxOl2oznsa8fnthFIXRR1MxlflsZFwJ+faHQyKIV3niL5
         D7Zh2PlsgZnlQo2QLRoJpj7ljXVn4S4tam84W7/IwVArIVPPVfov38Yfuc6GNeyJwgG2
         dJ1POntbvReELNVlBP2UmL9vbQ9fVzAI4HcEWXJmDOPnZwc/lkudJggmnltWkIh09szL
         UE6O1jmHslGGTvp1/vR/mI88c61H8Dh31wlFTRRgRbA7DeZeVEUgPkpZGJY704RpRyWB
         6Ht5Uq6ZPxKQM2lEigmjde3XR7TMoKpLJiiDHm7IA2ZmuTLEWiLqOTKUNS53KdEST36f
         Jduw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556853; x=1797161653;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VzM++g/H4DyPdb3+xul7PORHW6bPg2W/5HWr57cuNSo=;
        b=clcgcttjsaknpNk4QSUyq8yjZzuUjCno/mE5dc3QYzNCtCOqRRcsKspxIBZ7/zCg8Q
         GPn4rv8imbkJnr6vTog98nEeh6ttiLTMyoVRbqOQyGTlD778i4REtbUDrpdaiw+wW43z
         CPj3Tkr6SVz1lA1A9yezi2l1RUD8KNAIC9BXUrlIIm05yX4WdUjnnDvfnn/e7S6oVTLT
         Rl0sDZ7/A0Pd1wtGinPlrK41XN8aBuLsSex8ujpqc8IJ57/mAT/nu/OMwtkzvDT9+mT1
         ajUDzdpgviy54atRJ677KJw1Pe2sAI6v9twkJbFqve9U0lFshulNt3YiniODAN4aLjjb
         V4kg==
X-Gm-Message-State: AB4q+uGHlkL/dYRQPmugveVLllm9JyEmFgfNxAOGd7tm4rU8fopF2R+j
	RXGvHbk5iAWyIaOhNHrYNFdplAQlKpNtHCRXraM2v6T3iQBWt/zOWGZT0HI1AmfcAmAicA==
X-Gm-Gg: AZFdTZeYZ/BI3su+48xU0Czx3YJkvqwXoJpl1T6VQpCL2ex/7jywJUcdV26OCZ07e8B
	rLXxppuy81N9ThBTI6wWRzoQlh433tkP8BKOZ4SRdezQubIhrdi5IQbGFhY0CnBHdXEfJyslkUs
	XFfliR8P/QWuxexNARbkjZm6jFg1W32KbBVU6eNKnHcpNMZDO95VuZNwZo5pe7HnssSPIuu8Nll
	DgeFN2bpa1wBvFSKmX8UKN8fZWHfDKMWiA1tj/kQuqlxdZv+MJvYEvaOHIQu5t3mLEbdmC2gQOD
	8Essq/4wjJluqOcKsJisCPNLQNecx3gm/a6QpyF10NLgGonEDRlXkVE0fWMfiGdN0ofDvnUU9b0
	WQjuv6VQwoMpv3YgLmC8lqaj84fyd/PuTmMSgKlEbib8yH+bLuNzvieop+Ez/EQuHJsuGG7TfPY
	MvweNGO4PoeedmUi//Ib8juxo5W6tHix31GVnkah1vL8lkyCgpOCNg9lriL/XTXFgAA5DAY+lzH
	IhrxWa0uDUFqYkq7qGNiFhiTjU6j0Ho6zUrtRyEfZZz9ysMzK80SAoI6xbWVeiu8/ho0pw2GCIf
	8cr8HV0ymi5Od6XJVMnWAXl1bO2OOlTsgKd7o32R81iKLsH8MZNXfCOF6fm8IGc36aNy3OjXqYz
	FCvqyVNLEDNUHLWSmrZvWEZLRBf/sQP3aMo/lcuNMMvvsC1Rxnm9Jsc1WoqBigHFy1zRv23ACa9
	gqUgBcJDEhK2KxeA==
X-Received: by 2002:a05:7300:d0a1:b0:387:490c:a366 with SMTP id 5a478bee46e88-387521e4fedmr7786889eec.41.1796556852976;
        Sun, 06 Dec 2026 03:34:12 -0800 (PST)
Received: from cs-138426738514-default.asia-southeast1-b.c.k3a175a5f60fae8ea-tp.internal (232.152.240.35.bc.googleusercontent.com. [35.240.152.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm32832815eec.19.2026.12.06.03.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:12 -0800 (PST)
From: bobbyshop-vui <hqm.langtiengnhat@gmail.com>
To: linux-doc@vger.kernel.org
Cc: corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	Claude <noreply@anthropic.com>,
	bobbyshop-vui <akirasumeragi699@gmail.com>
Subject: [PATCH 04/10] docs/translations/vi_VN: fix submit-checklist title markup
Date: Sun,  6 Dec 2026 11:33:24 +0000
Message-ID: <20261206113354.3916-5-hqm.langtiengnhat@gmail.com>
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

Restore the section title that was overwritten by the previous
commit and make the over/underline match its length.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_01CY6mfC1JEHRmRrfMEH1SAH
Signed-off-by: bobbyshop-vui <akirasumeragi699@gmail.com>
---
 Documentation/translations/vi_VN/process/submit-checklist.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 9a309be795..83208056ba 100644
--- a/Documentation/translations/vi_VN/process/submit-checklist.rst
+++ b/Documentation/translations/vi_VN/process/submit-checklist.rst
@@ -1,10 +1,10 @@
 .. SPDX-License-Identifier: GPL-2.0
 
 .. _vi_VN_submitchecklist:
+
 ========================================================
-=====================================================
+Danh sách kiểm tra khi gửi bản vá (patch) cho nhân Linux
 ========================================================
-=====================================================
 
 Dưới đây là một số việc cơ bản mà nhà phát triển nên làm nếu muốn bản vá nhân
 của mình được chấp nhận nhanh hơn.
-- 
2.43.0

