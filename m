Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046666;
	b=YI9wSFxhuqrps7Yl6cVMc1TDxL4S3eTMpbKfm1USDvglFIRvXMbZTv5ufkwJQlqz0aq4
	 bVQnrMYmmmrGhzEIEmm0NVQGYsnZSBodDYt1abVHDmtjY6YQ+soJMgXRXWtpb9kMhwtzh
	 Ff3+rgDnop2H+1N2WxMQZIDShY98p1Jk8dCqnH8tMDHHak1nOGdftQTMVe2zv8GcowKS/
	 xkT29i2FfHuJfL8LXdsjB5EwABKcv0hFo/jhuVgkGJZoutT4jVdgpiqE/NQ3qdZYuHSLn
	 ESuhZWAIeLIDfVpRGIqqbFFVbqSY+vAbAUWJ1bwYRTkp1mdBFo6qeLxfxRIxgI8PPig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
	b=q4GfQlV2CyIP+gSG2UQbg3Rji7ry1cG/L9h9Zm8TkUxtFmCAw3qzUbhDMXqE7C8crkR+
	 XGVDggstEHT2pA178VBkTZAxddHHQRta3d++j5es4XqG5CeQ2UYWQPMPJIHiHK7vFgn11
	 I7DTys5QQwZS2JWVYZCsJgk0vBvBc8zmlWp6iwHmW2Ji9Q+qFszcIEqtGFLyYB7OT5KNK
	 PSG2axulCNIdQHf8ss+MCLgflAWE41xDtmRdDKATvbKeh9UKeYcmNJ7XVgKkuWAI5OJV/
	 j8la/wFblCTAsgE1YRNCK8tIfZjtv7V3xaYjSn3X+iYe0dxlsZD2NMf+xLpbOLmm4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79CB606A682
	for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 17:24:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Xf56Zx95
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1191116f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 23 Dec 2026 09:24:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046664; x=1798651464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=Xf56Zx95ECPbc5Rvu29Lr/uDgOF3BPjR9yLfKSnee2uQ/bxxy6ahcZ9F2PTivZcj/y
         /IXNyBBFFW/HGJoworVuuE4zDJEdRYdLdUAABo9DxdwhQV7BVkRCe0W4ekeUyRBd85yY
         T6CCCklEOFUrwmhj9pINld0uKOW9rxjmaluF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046664; x=1798651464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/iDeD6FS0C4trX3nUmfAwB+96CcHDjjaopFod3n4YY=;
        b=dyMIlUy9fUHazGa4W34WIUhTMjcb1XAxOqFOcBSeMj8lBiy5h7ZixQJ5tiSkzZJVpn
         pJY6NhkyziFJLaqfnRufMOkG032t+ZjiEGTVuwcsUst8XigzDnxpkNR8zUNs72TsQp22
         qcgZKMx7NEK6PPgAm3GBP1YdGAP2C9v0cgHjxFpCDRmv7AdEjv/withQjJrJEWiwyfDL
         0Xc/jUCr4hBG0HKSGfLFbnBeNyVQY4ZLLMT3ZVs8DaBGVUHnM7EhjEo5ekHAn9aJ3zim
         AxBngg2RCuwa2rXG3IxFxmewTlGVlLmFSrhleB1OOAjWaf2Y/BzgSTPXlhAd/oXT0eUQ
         s4lQ==
X-Forwarded-Encrypted: i=1; AL+hErHBknVu6QUwkVPXXKKqNNv7bWgB+LWASlEAadTPBpMa8v5MiEkcRhn29BN0L8ZH3JfdE3FhCfL+G5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uESuavDfqSlQ9YdgXp73nfm3/LMYkrZnWlf4Bd9Zd00R7L80FvU
	RMIBYK+Dz3tG3CU2n7Pilzxav6ehkKAG8qF3Hw38UiitF/VjirVRdxq0oyS76qK1De8hZQSXjaQ
	2eZAkRa8=
X-Gm-Gg: AZFdTZfu7YtO/VjirR4xr2SxbP8W/id0F3uSHPH6gWouJIxkOUtFwYxZHwJ/Z0bre1f
	Bj7BSHKX9RknYZIes1kaWvVn0HHpp2E7QGFMlhzVnUEEu3RJVu3Yihdj7Di/MgbJ2IMjUaHLgGC
	5Ubbug1S1ipZQGXrpmgMtdqbYGScZN5KQNqjcFim4m6FjvMPZtSr8qIBEt/fKwCUWHVhyiibrxB
	+GhbScuwLUiVjRwF3aQ1GutqA9fgcRc1cI0QRs623D+L4fhx2swKqHKuq8Y2TjpnLq/llr/20rj
	HxOZaWL/kk21Eqjq95Ia8pSVuhLb84cyX5djYk7z3UHi2EzX/lAGRYdy6CNrapILB9YvWQLAntJ
	JgL5mv4nsv9PwxZLH9vOfRSexmwi2KGn5jq7qCavC5QK1rtRHSBFs19aac/zEf1Am9WWdvGVx3e
	q3T3V3YlYIHYPsRy5okLTUs9n22pAsoJOYtImesToSRIGQEIAP5EobaIMT0G6AIZa6IvvAFoExP
	dDStMG4IsamdQQ97GSbKAvBerorrEASgl4jzntvfQ1EpifpFLF5t1sSpDmv5qbF6QLvUKFvlUlw
	eVCHR10K2Q/pc6WCZ8Wrr+P891vtwaETC1UcFF+ceaNyNK0nnW+Uzo8S11ccZHqNwoYRjAi36SR
	9Mzn8CDCvyrsUFt71Is6Sig2vHKzcukaEyuvku1QaKC/KW3L4XVwVsdPueeh0jpwaOL6ZNeiKGo
	UpYjrDsLdvLaC0UU38XOD/eUFo5J26wXescXaSBTS7d0S+bunAIg==
X-Received: by 2002:a05:6000:260b:b0:4f1:44a9:19b with SMTP id ffacd0b85a97d-4f144a90af0mr4520480f8f.9.1798046664143;
        Wed, 23 Dec 2026 09:24:24 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:23 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 3/3] Input: edt-ft5x06 - document report_rate units
Date: Wed, 23 Dec 2026 18:24:00 +0100
Message-ID: <20261223172403.8502-4-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
References: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute takes the raw register value, which is
in units of 10 Hz on M06 and in Hz on M12, while the report-rate-hz
device tree property is always in Hz. Document units and ranges for
each controller.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---

 Documentation/input/devices/edt-ft5x06.rst | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/input/devices/edt-ft5x06.rst b/Documentation/input/devices/edt-ft5x06.rst
index e410d73d4841..978eb2be613f 100644
--- a/Documentation/input/devices/edt-ft5x06.rst
+++ b/Documentation/input/devices/edt-ft5x06.rst
@@ -25,7 +25,11 @@ The driver allows configuration of the touch screen via a set of sysfs files:
     allows setting the edge compensation in the range from 0 to 31.
 
 /sys/class/input/eventX/device/device/report_rate:
-    allows setting the report rate in the range from 3 to 14.
+    allows setting the report rate. On M06 the value is in units of 10 Hz,
+    in the range from 3 to 14. On M12 the value is in Hz, in the range from
+    1 to 255. Unlike the report-rate-hz device tree property, which is
+    always in Hz, the value is written to the controller as is. The file
+    is only available on controllers supporting it.
 
 
 For debugging purposes the driver provides a few files in the debug
-- 
2.43.0

