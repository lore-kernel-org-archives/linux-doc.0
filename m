Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982233;
	b=sssz07xAShPbuQLp0og3uOSbenRahARaFHiuVVdgLDEOiSF//ERWiRP4qRsA6PdHGZF0
	 kaV8xvORz0h8a8K3glSVQw32W5tDGvCOHmwX4EKgp0PT69LGG15EaLDc8QLGsOs9ZW1Ay
	 A6+btkuY0VATvM0INyT/O9BrdTnE7goGkgV51JTnAKesPk9a4chxuaOqJ18Mw5kfrjbFD
	 VB9p+EyZ+doc7koVK7Mnp6+VamSiBMEQTiyjbXL1WrvpK5qmOcBoKwKak7fp/dd/XlGaD
	 jNmACbRnagsjIOhHaDibMvYqhQPZ4+aukHs6W1/ycXo/DVL3YGcQhLZ/LxPJS9/NyGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
	b=BkvVt4SPdxJiWmBH00Bvt0N9w9mddP3JwvqybqyAi35vAYpENM92rTg+U/vEd045KgKU
	 MQqn9iBBB1t5ZRVbJ2YUwtmVKHaGYdmsRn+SR7KEYbuVmhOfmTjL6RimsxCjzV3bJSdtm
	 laKGRR0lip2vnXTcS+donIJapqJs+L7oOjk6Xgh0V7UTxVnZOXca8pxuU+eG6zrIFzojL
	 2vLbK1uyc3CxC68tHT1khF64F+vAZFM7ufcD0/CTt2OrFQvhL4H6+yXpg6ZZtT2UMOLgD
	 q5ZOuLxz3dnOOdcz8wgUnML0NPtQ/sh+SMQijjXmxhYO3zhbpXnE7jSXMNvXDUrLxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8HQoRTL;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2324C606A69A
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 09:43:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2324C606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U8HQoRTL
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b402824d07so494279a91.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:43:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796982228; x=1797587028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
        b=U8HQoRTLi9vrgZKt1S8qjs8qjgQDGZdRCRcmT8doaB3MZParr6cdyf1q3ekIaxzIXx
         Z5WdxvOF+yJGjRPJHntLaAkg9PLcHxkgEn4unKhBEA3amtmovXSrcnogj9J+xPsMFW2A
         FOlCXjWTGeFGrx+yTrsZBXWJgh+FaSt5mfb2HVFE7MWIalpqkucK//4opGoXIfB5r529
         D6CMF6Fqc45memzo6kloPeT1VW/Sy3XY38rdagrWYj+1igyPvCDrUECwReadrTKy9Orr
         AtSxdmDw9qddtEZL3ng7p+2btHhgfL69LhhPDMe1Z7ttvpOD5JTX10et+4pZ8lducWjV
         jvFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982228; x=1797587028;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK+BT8n3o+1M2Z02wtviOWa1L5TwZGSHGqvg9bgvXXg=;
        b=d2D4islwrSxwS4/II0u+XLyzy7de1hcQv6WB/T0EvKQ6sCWShZRlx9F87l3OLsIgyz
         fr92GhJJoSQkB8RcMp2UGxL6pIDIDQ0thjBKSVhjRcDmH3hM22a7hr5aaHsDOIZJw79r
         sExqVqUBy+zaW74IlTt0OoAkA3acP/uQ6j9eUq5W2FR+v3YEzepf+67KmTmLmgRw+No5
         0RJNjEzoxmdYOuvLfrKZ+pbfIr4T9nzyHq+HuJlj/u5d/Z+zjJog5R8KwWDGG3s/HdBA
         axAlvd45oMPn5gKUlwS7oF5tOLvS/uL0CxDkhR4HQy2L3FBt1TLWjWFZQtDUdGKRSG8l
         b0fQ==
X-Gm-Message-State: AB4q+uHvfuu+ZuQCMmXGg+rMx93KIKB3MrsFrmFNJUdBfPVtM8ou2pPV
	PPkEqyU+BnPkVBb2dD/AcVSbbMWLbDHPMDvHq1s4HmSdskms1uM7h9ERcQFJ5/XzmL8=
X-Gm-Gg: AZFdTZdGYpLctkkd9K1NsvNKEZRqGOe3rrYEX9MuI7nS/AKxNY+3ypQbPgcZD9MBfmA
	ui/NQZb3+lIdfkz2E9eaEoGTM/ctD7uQtl7ls83CwnrQy84QeB4Jg7U00+9VA4vSckXicZjyTzq
	GPM+wZEwmz7lfLxi/XFVwUY+PgXTT6PZJbaK/e55IsjJCQGTTaDleQfVancE1VVTJHSnqngFp1i
	0A3KUmV3/nBrFgdRhTwaZIA0QA4kt/cq0TYfxWEOJ6lBv0hkxOMhvzhheaFjSr40YYt9+0QmRAq
	FlEVShWrnN5RW8okx7FsHL4Q+2dVRFNAe0uV3IzGu9Eih8/Uf47mbId/vdNnWkbBloTdyK7/Odz
	DjgSq9+SMhKCzelfVy/9kSiTBSpgTyaB7Yx62KFszhqV7PPePM1PD+DEttwquY1Lta8tk39hGSD
	9m/EbwwYaL1qg+mxINveLdgwrFmUP9P1ubbHh45+xFrk8yTvJP1Zjg8d+HekvrVVCZlp2dFrG0F
	0hDxWdSWjkaonNRhPRXS6TJB9Imz9cwZmAj2obBPP9s9xMSVdwANra+56KPn/UK8OudWCSrn0cj
	lPvihkblHqT+kbrdJuYGe4BkGgZFoComYtONeF1r5tF5OoSTUUB7QaaoChy65z9W/YpEmA/6BWc
	bSWpAnev6MJ8v/r0OpSG0Q0CuM6buKikXt5g=
X-Received: by 2002:a17:90b:2d04:b0:3b4:127a:2bb9 with SMTP id 98e67ed59e1d1-3b8ba6c4e1emr1784156a91.13.1796982228447;
        Fri, 11 Dec 2026 01:43:48 -0800 (PST)
Received: from codespaces-0b46bb.ktkhmpmw22vebpok31ngjx2qsb.ix.internal.cloudapp.net ([23.97.62.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm2722140a91.6.2026.12.11.01.43.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:48 -0800 (PST)
From: =?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <bobitanoshi2014@gmail.com>
To: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?L=C3=AA=20=C4=90=C3=ACnh=20Qu=E1=BB=91c=20H=C6=B0ng?= <akirasumeragi699@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>
Subject: [PATCH v2 04/10] docs/translations/vi_VN: fix submit-checklist title markup
Date: Fri, 11 Dec 2026 09:43:10 +0000
Message-ID: <20261211094327.45605-4-bobitanoshi2014@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
References: <20261211094327.45605-1-bobitanoshi2014@gmail.com>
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
Signed-off-by: Lê Đình Quốc Hưng <bobitanoshihung20140502@proton.me>
---
 Documentation/translations/vi_VN/process/submit-checklist.rst | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/translations/vi_VN/process/submit-checklist.rst b/Documentation/translations/vi_VN/process/submit-checklist.rst
index 9a309be795a..83208056ba5 100644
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
2.56.0

