Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458266;
	b=L59XiOv2SpSLQmux/2bMb31+VhUe9btbfSFDlJBvImcgB5ms6gjSliR7d0GsQtOYx1kg
	 178ODuKHtPavuQCVM2/M16DMxuXCJN4YNw8npJsai6WckmuJF6mE/Y8/3SG07HZa2MKSu
	 PFIrxDPfRL78u4uBbauCzVyU7oXoEHpePGZAARRdy6GQDUzZh5C64fwk86rquSn6dAWF2
	 /kIUvdzN1BbzGP+zerCMX9kehYu6C6LPikxR0BUT/iGYiocXv/oI3REv5zNR2VgtVD3zK
	 fHVoycBcxw/qsPL9HWM5MFEVRTh5erHDQZFKiBoL4KPUzwNGN/SX02xziqUsi1Gcojw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=;
	b=5FjCD9lwrDaZGqGOJ5YT+EKU1rf+1NMY+t0TeUFVVt/xwEXTma89xHCypUcgWD4RUi2S
	 Kc99eHDzn2HIfDXCRn02ossTsYWIRdR24DKsZuIm7eX/fxUSfxVoMnPVa8nwRwAxWFVoq
	 tRiKbDWB1L2S9P5BxA+ocN20xmo4TJ/EkKJ4HtjTsc9ZNTAQTOSt/PEQkgg9cugoJwwit
	 7UXi76H4h+mFgQqGuqYe8baQuUjn2PRm1LjRHRzPN6T7KSK/pYXVSpB7Q9MCq6d8XniUq
	 /f7p9V1ElKXsYgxUJp7B1luvoQgW+5G807mV1LN/jqNkfCcUk9cNzs+1Va3fzF1wygQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNQAzOkX;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD4F606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 08:11:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DD4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNQAzOkX
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so833779b3a.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 00:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458266; x=1797063066; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=;
        b=CNQAzOkXFTvbD0FSn7i/WLAVEDiFzFFWcf/qu7JgplYvfRe/IrMH0WdcrdP9ZpkuaP
         18c8v1mlxyUm98J26W8JV7AuJvWJdZFngmDS5alsEhlscb9KEw5DHSlGoH/1eStaCBMU
         WmijQBcHjNjO58hKLejPa39G1a2UzydAgeybNBcY0APNNEg7aSaSZpAH6gsyewimgfwy
         xT1mo0oEqmtl2Sto7Gng7mRj6FNwznnfGj20ccrVLOswyXThYQD/HWXz/RSvmr/GP/cJ
         c5CSHOD/WL1k9YLuTw2PDBZOl4/LQ0wmjV+BqRuFjZWFHdOqQOjbDm4QCb6rLecPeVO4
         rb1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458266; x=1797063066;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q91z2uMpC2rU3AWdpa/8aLEdL0fjKKe9LGg7YgYGSfM=;
        b=l64D7AdBLNVD8mQWfq0o5ZJeVMtwfnN1ECndmOfo6RHOui3tcx1nOwPlPeOCjo9AZ7
         LSBOibr7+w0h6hBgkoGS9Icaijo9+KSa8u5bJO/F5Jl7xOe9WJVzIl6BWmcQtvJszj3b
         S518dPXEFgd/LS/cHFmLYeJW5Urv3KH6AG1N+TrNZfTiFLj2pQLZ27Ruh/mYQFstAZmT
         1i/IvA2o+1Ny1hd2SUUum+LeUlaqTA8WMTD+ym8/AuJWqE66jl5gnLnsLt9MUK/f7b6A
         Kg9vZ/zTSTC1ciKhjMJtmS+wnGnUIgbShoEmG+KtoI3Qxq3vnV36swE/aWqIwytN99Ih
         02fw==
X-Forwarded-Encrypted: i=1; AL+hErHgS1+3+FsXKefPsD3EQwHy5Eg+VjvotrSh4izeFmaT7IjNs17c6R99TSMMnshoUcOYWyK2D06Qa88=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wBUI1xAOFTsW3qR6DYmgoDtnidqVmcJe/Enb3QmJaSM5xgzZI
	+uJyC8fSgxCUZVJ0ZWaLvZq+DfhqEaj1WJt2ckmF/kAY3THyYWaJQkb34v5gdQ+m
X-Gm-Gg: AZFdTZdX5LMipUzEBOqB0DQngOJvoH0Fk18X4pA4oI1ivW1rzJyyYY6ItfCBOI7x1Cf
	hlFL0NE6lkREo8qBib5zHdk27ndqYha69j6ff4VTYp8+gvijz3mdLQ/aQkTgAyfBvhkgDEA69CH
	+MRINe4Z6UzN0SC7dCCMqoUiu1UIlfgsi1F/HKJP+jVcxITyKBLGFeWICZr9gRFTBTRhicxamyo
	8O1hbI9RJtZrzYXtuBRsY/aUMmsy6PKNaOgBytvhRU0+JSw/ViooGFi8YNZDzHLtjTru2Th7Pgs
	1DbWdLfVH+johjDfEUaQhXsfKllby8kac3X3a0ZsiFWHLstyeVABbzxJydNTWoCy6MeVgP+0PUf
	YKm6O3bm1YHT+RAaSPJqxkQ/RX6YMf9zBgbsmAqtLKblnj9y3goXCLZKHvA1eGXeoKRNzh334G7
	+AKRropmAWfgQL5phFSBTggt2MnfVMp5uSZxO+uNCthbxlzteSY/eeBRYExOn3l68UCXU/CbGNx
	cjS3E6aSLNzAK4l++EF0Nz2NYmOexCmK971fLj23xgikAbVuOWF7xVAOB1TrYW45Q2CMxeE7dAP
	YI/Oy+vYVPYfm4wb+ssZMthVtAoulPMFnObv+EDkdBbTE9V2JmotJnjEMJNLl4y2Z+mZ0+n3ojO
	q5Q8=
X-Received: by 2002:a05:6a00:10d3:b0:892:a02d:b6c8 with SMTP id d2e1a72fcca58-8de2d4266f2mr3318306b3a.22.1796458265638;
        Sat, 05 Dec 2026 00:11:05 -0800 (PST)
Received: from EVO-X2.tailde7a2d.ts.net ([121.125.111.193])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8dfe398387dsm526494b3a.49.2026.12.05.00.11.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:11:05 -0800 (PST)
From: Hojeong Park <parkhj062@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: corbet@lwn.net,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-doc@vger.kernel.org,
	parkhj062@gmail.com
Subject: [PATCH] f2fs: doc: fix broken Flash Card Survey link
Date: Sat,  5 Dec 2026 17:10:11 +0900
Message-ID: <20261205081011.64244-1-parkhj062@gmail.com>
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

The Flash Card Survey link returns HTTP 404. Replace it with an
Internet Archive snapshot preserving the original survey content.

Signed-off-by: Hojeong Park <parkhj062@gmail.com>
---
 Documentation/filesystems/f2fs.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/f2fs.rst b/Documentation/filesystems/f2fs.rst
index 55798421f2c4..72027197dd07 100644
--- a/Documentation/filesystems/f2fs.rst
+++ b/Documentation/filesystems/f2fs.rst
@@ -626,7 +626,7 @@ start block address of Main area with the zone size by reserving some segments
 in SSA area.
 
 Reference the following survey for additional technical details.
-https://wiki.linaro.org/WorkingGroups/Kernel/Projects/FlashCardSurvey
+https://web.archive.org/web/20171016194250/https://wiki.linaro.org/WorkingGroups/KernelArchived/Projects/FlashCardSurvey
 
 File System Metadata Structure
 ------------------------------
-- 
2.43.0

