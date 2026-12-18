Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566741;
	b=bQSN3tYxmbXqL98Vc64TMrNSO+oNLx/KwxtIP2chnOYOSDYiaFXmv6IA/w8FBkFOPqTB
	 F4QItvRGmbio9x1yGayRaBtZbCOYxnDFgeQCqMPAr4z/YInKERJQQSgf3U93yePGJ6cS7
	 v9OFNgX4gy9T+lEKAcBZjDiiz4xJRHz6Y2V8AM+0CxNy+DPTzT9s4X0g732UbxkfRKZw+
	 Ay1Lt2tDleNygEkDN6VSQQ04WSypVf/2nrPLmbISPsk+R1yIfEAiRDyuwBtE4NdfDGORA
	 vlqnA+obg58OtRTQgTZMsO/tj/V2bclkwcAsTfp63vfbtNFamLAscZMu6lZYkaEvKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
	b=u7g9RJ47CA8DNMe3oIF4ZugHjDt2ehOrQW8kKtiKkud7lZHMNbZYonQeWHWfP3J9TEwk
	 ocZmukBj1+qpXSs9suSnpv9S7UeFZAvKtVyIbCC9MYalz0LNj3YYvyTRMqs0O3vPRW2D3
	 NzsgNNf+xoLCAEC0TCottk3dIF5CeauFo5nGnnoZ3LC5sbeHaG7zdnc7n/V6mzTqCQSV4
	 yBis1h94mMZEUzvDOFZdrjEQjYxMXrZHH61ULcpBIM2rTXp2Atjjn6GtVstlPZwa1aBXj
	 xCGRgjJG/APZnTifVgxkr9fKxkyEar8rlWl6VX4b6/sjb3O1/5FbatCMiHPzTtgxBYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5+e33Y4;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F277606A337
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F277606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5+e33Y4
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so690346a91.0
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 20:05:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797566741; x=1798171541; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
        b=i5+e33Y4XQ+NevLaXLjLvqVJWmYKrdgyDAQfpB7xkkFHQ7CaTTqmBgbgrHY9zM0oij
         oAbe2G36MztR8sJnRVLQuZ703DdICnMihAbMVD9YxrANNv+fuvuxrtZ7pt0nZxjnF6A/
         YUb5tWFL8iKUZfBr83XBSBgu1QUulRLCMXmJX8snio0+uaDF4zvd6EzTQLeFJJUw2L7w
         qmod0v5/mUgRiu1hU4ftYeHFekeon7MGaOcL8HElGKo4H1g6bCVh4ZK3Yd2o3d1z8w1Q
         N3jisHFeV5Cj/H/MDgNKzWXFDrQ5Nl2JqXXsm9Ba4ZZYfL+1od7BxFbd9gF5PpW0q8P6
         51Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566741; x=1798171541;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N7cuR910ybtadeZb6AsUp1bzFWbbWjUSHnAX1NkAOrA=;
        b=FWPks0w33sehFG7PzuguFmYPZ1grdwdN+BQu/1syMYwaN3p48ON3AxU9aieCpltbXg
         Jj6/FTwbAQO5mOQvlnnNBsVFTzcXCGrlCl2GXuT4EUGZpSvcyVfEYm9OYU/wc+6DvpYW
         pO7x6m8v1VwQSpfr5XXfavjaZZox7sMcsmqaNbUBFTIAwNmu38bixomTryX964k/RbHR
         YCYCJ6FAwe58zAa/FVzvzQzubF6yinXsD7gkk1+w8SY0S6Kny8KB7acU3dXTOavfVvVV
         h6tKRb05xtZAx6SPqajJF/f8hfJQ36xuENNrZnrgKx4bOJ8L7/zBW0zqlmQqC3M+pcGW
         k8LA==
X-Forwarded-Encrypted: i=1; AL+hErG1DeSBxjmMIm4qSVMfvJyslwe2oYZOLZ8jrpEW/sN0JFLB/TIakX4M0sm8PKwtljUEEVUUqhTAAtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7bMZv741rJ0nJ8LLkwKvp5PfHiTjczMOpfJiY6k9nEOP9jb6M
	o4yTyd+L4tB4/z4OSOEPaD1RliEw/h2YqUbhZZlfv6EgkfDbJkn//zSh
X-Gm-Gg: AZFdTZdUij8rdJZHCSE7u0UDeLTcNp/bYeLE/N3D6UP+2k3FDSbVjpOSsKx8PbyadsH
	cJPSf5NPDxKKv0mskrixRFye4pZF6byLoOxRCVZzC8F1kEAL+T6XT9uAlZu32JQh6lG9yH9ZDDs
	bTxs9mvoQykaLHKuuZKfrR+fn2x8lqjQpEvExpkGivI2DVfhckCwJxhwztdh34+4VqEzNIfYzLw
	ldeF4jPJc8ZulFz0vlxW1cxWnf/BFQ1b0WFBS3oOPyL+f4C1vw+vSgV7sx0h1uMfknKGUdiyntV
	0OQj2GpLtywKrEe3AXzfLh23sQTO3eBzGrqbItRVZs+HPvTzP8AUnfAU65FUb4YByzLUtoC+HL1
	jAPs6eDBBWnwpxCteZ4+ZfgDxU7v/xM6QzG97OBF/Ny4fowTP9FE2M0tB5vxEu+zjVEztkofR59
	SRvQHz9qcBF5r5tGX1VF1mEf8afzAnzhxyzIZT7nkkB3TxowdXcMV+vVhynjN2zlHHYtvDixsGs
	+4ZeQWBrc6XuyuLhnIVcTx59K45M7obohoPm6hoSIk1BcinQbQPHSVUyAdY8/fLxKhINynGMBv+
	7eiFfmDEcsMZb3UWbXbdg48QpqwIWhuai9eUhxq4wHAnRKY2Fi1XgGuuuWhrRLjTNYmfk8xpM0U
	74PzsuBumsLUQZCuaijLCWvCxpwAE8vhD/SIdsi1uTHpP+9AYhFCkTsSMZzBrR4RuVIJ+ga4FeV
	kXLSgKbnPzht7H+0Wf
X-Received: by 2002:a17:90b:270d:b0:3b9:4877:abda with SMTP id 98e67ed59e1d1-3b96f59cde0mr3103173a91.5.1797566740545;
        Thu, 17 Dec 2026 20:05:40 -0800 (PST)
Received: from suryxks ([60.243.5.195])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm9790685b3a.22.2026.12.17.20.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:05:40 -0800 (PST)
From: Surya K S <suryasuresh9876543@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Surya K S <suryasuresh9876543@gmail.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	kasan-dev@googlegroups.com,
	workflows@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH] docs: kcov: fix typo in kcov.rst
Date: Fri, 18 Dec 2026 09:34:04 +0530
Message-ID: <20261218040430.20125-1-suryasuresh9876543@gmail.com>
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

Fix typo where remote coverage is misspelled as remove coverage

Signed-off-by: Surya K S <suryasuresh9876543@gmail.com>
---
 Documentation/dev-tools/kcov.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/dev-tools/kcov.rst b/Documentation/dev-tools/kcov.rst
index 1a739290c..58ff228bf 100644
--- a/Documentation/dev-tools/kcov.rst
+++ b/Documentation/dev-tools/kcov.rst
@@ -9,7 +9,7 @@ thus KCOV can capture precise coverage of a single system call.
 Note that KCOV does not aim to collect as much coverage as possible. It aims
 to collect more or less stable coverage that is a function of syscall inputs.
 To achieve this goal, it does not collect coverage in soft/hard interrupts
-(unless remove coverage collection is enabled, see below) and from some
+(unless remote coverage collection is enabled, see below) and from some
 inherently non-deterministic parts of the kernel (e.g. scheduler, locking).
 
 Besides collecting code coverage, KCOV can also collect comparison operands.
-- 
2.53.0

