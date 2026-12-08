Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744533;
	b=AF41QglNWvHw7zUCjN9ksn/FHT+SuBGX02z7Bm8ELLJbayKKWjDVRev5tzeVOW2cb+Te
	 9u4mDXfwp7qs3iq6aDeZbeekzB84m+mPV7H3uO6LJrPRhf6iWY35DqxHVZTcuA6UiQHGP
	 XBpqBrosAkV6MOAouDWVl1hm/EXYkUqSBvpQUG1oQbbz93yjd2DniEMBH76oeqWWH5vH0
	 0+NPqeufK3U7xUxFyUR/pDt6/mi7buZT1gQIi6LdyFuB03bh6QgZWc9+83i4Yfni3iGzO
	 ks+DGOikq+f3vp++bU10oXDVMC4SLdgtiG2mkK7ac04f/IpnUXxYPHx0feq1QCygEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
	b=1dmFPfw2OlPRVHwqZoWP7gQ7YEfFTeL3yZywT96oIY77h/SYSXJwcJ0zws+xrj7SW6H3
	 gm9m2jUVRPy2kutQubPgeOdYrIYs2EQetmgFOxvbaNDEIM/MQKnT1rUCVFWkPBvVeZDHJ
	 Tuh2He3UnU9q+/6lwiLMjMkDEKtore4i3eshNQmOP3r4Kyc4bUyH2mBav3DWL4iFfrU8V
	 yWB3ABM/EdzDwwbAzrq6smPl2D0UfWkY++uQ7DLP75U66kRrW43FB8otay2vq8mwBvCY6
	 eObk7DeqfsXAmxSjpfdCBiQfDDoZ4MG8w/Aa49BNulMHSE2HK1wHWjhRHZKbuk5uGOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C896606A68F
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 15:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C896606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1LKfahW
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce16016c6faso891657a12.0
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 07:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796744532; x=1797349332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=T1LKfahWg57szuo4DAYx+PE4AzulHuEBiPWe5/mmcQsBkKUpZXmGLl/XdVo7mJkGFQ
         6Zk8KYoilMp6hQXgm75Dt3Yv/ukC0E48Kt51HuQBykybFjZI1eZn2Ju9RazTtC2yu44c
         7PxyIovUnQGBvM14d3kc7eiB5/c/OY96JGKYRXUkaR/BhD9Z5CS7YzN5WKfcSkCsNQZE
         AKpisIF/4LVafmJYDCV2ihRl2IoBm9GT2VaMox8/jQrFzj2pVOPrM2rrexwq3uowX+9E
         JffyDhVR23mx+WdxtuES5mdWQcXZ4LGX9yAff5RLy5Yr67x2OSEETBZSVE6CV2cmBxRj
         4S4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796744532; x=1797349332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UgrgEoqeKnwJLvMrgMVmMcDrmgm9cNoFoVJjEmuy9fA=;
        b=jfCkkUW9MFOrOQu80T3BobwtDVRaCrv4/zCmvsOjE9uGKQ2+NKdgljSxTnQjLAKUW1
         AKSWYbsfpyv4U3luWRggbAu8R0zUCSD/fjA7kGrC7Lqhe7EZO1sQHvKNmqpzePxs4xZk
         +aZnkgT2XIElAQIHXFTM0TFRHGmI+6e8BBBXoZcMFJ+Su3aIB8m5yqJsZob364a3UvKo
         TnabTH5yh25k4HzfnjJM9Kpu4zfa6yRF7LWuEWcALvvSZBAJP54+dQJlpq5NW6/Rpnbw
         mBvNnIhBYXrMZcUtTudROoPdY+6Fa+bivsNb3xrm+/7/UsQZEiZzorHpvmrDO3OrT6Pu
         Qupw==
X-Forwarded-Encrypted: i=1; AL+hErFJUlK1o0SdouIKjXwWPGHIOBvTfFllXfDztVHCtonQV/jsBrL7anS+dr5DTTQLpqIKgE6mtVw/pt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/hWKWCGpiH1Aw9n5aIQFIM8MTwsShH2QiUD6h5qARslO8M9HF
	huUMUJqmWgZ8HFO1clTxP4l8GeVUfSNnyKd5bwkVKQSsYoBHmTFNYpR7
X-Gm-Gg: AZFdTZfkB5pqO7d2lQB5bnwg/43dRHfWtfeA8BYVpCHbVcL1cd1DXRE6IvMd5v7hVVP
	JdHULsENO8k2sEZaMDrJlcHSNP1Pmw1NNX5n1QGMQrCDXI2VLPdM1D7X3zScOtQY0lRll9xbTFV
	l0iVd/DA3mtSgQTDNvBmKrBPvw3i/iDgPu572Xp9qgroLlVRt2nb8OViDA7jbEHJ+AsRN2sTOEM
	dWKT7EU4YmNLvMtYSdz2mUnHWkLV9yhpkZc+kpN7USua4AKCMePMMWZgQpEFaNpt/jYUDWtxDKf
	l4XRKej0FKm72dSYd4oLOypH2q8Ff3f3qMRJ64pni9Z3fNNxMYdmEEfZtLZ3wxEprVzMCCrNIru
	txXIHSOUp/rV4iUnnHLQuJNX6p3yonEckDxP68SLXM1SG7NA8uebB7FMCK3FLJyLi7b+ZGT26wV
	YoWl8GLEm75soOC8djXajdIskYbmoSMmBN3uxLlSt1vbMLdFg4QJ/nKFiyNti6H70ivvupdUumd
	UoswIIMbQhs/3jCRtemJqq9jo1IDO48UkO/qSjBgN9NmuIBryVdTN/+UGtRu8aDfgwj47MpiT9M
	uEiBOx6BuhSKh0YHtr28DUIdIrOmck1J9OoNZT/NDcZvrNkc+IpDN4fbHakQhEVOBElItg==
X-Received: by 2002:a05:6a20:10c7:b0:41c:291a:befb with SMTP id adf61e73a8af0-41c291ad002mr165372637.14.1796744531939;
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
Received: from archlinux.taildb3d7b.ts.net ([188.75.205.146])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce15ab37929sm3044624a12.25.2026.12.08.07.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 07:42:11 -0800 (PST)
From: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matvey Poloskov <matvey.poloskov.dev@gmail.com>
Subject: [PATCH] docs: sound: fix typo in utimers.rst
Date: Wed,  9 Dec 2026 00:42:02 +0900
Message-ID: <20261208154202.48812-1-matvey.poloskov.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Fix a grammatical typo ('binded' -> 'bound') in the code comment example.

Signed-off-by: Matvey Poloskov <matvey.poloskov.dev@gmail.com>
---
 Documentation/sound/utimers.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/sound/utimers.rst b/Documentation/sound/utimers.rst
index ec21567d3f72..c9280e972f6f 100644
--- a/Documentation/sound/utimers.rst
+++ b/Documentation/sound/utimers.rst
@@ -79,7 +79,7 @@ So, the example code for creating and triggering the timer would be:
 
     /*
      * Now we want to trigger the timer. Callbacks of all of the
-     * timer instances binded to this timer will be executed after
+     * timer instances bound to this timer will be executed after
      * this call.
      */
     ioctl(utimer_info.fd, SNDRV_TIMER_IOCTL_TRIGGER, NULL);
-- 
2.56.1

