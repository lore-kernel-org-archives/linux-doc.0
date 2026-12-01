Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155056;
	b=TeJK0xFBNs0uhPxO5pzZh0rg/RCa78BqBdEm06UJsxWcGgq2WHlxQ5B5yV12D4ie78UT
	 DThVPMmcPj5s1QtEV3Fkau/l8IFwTDzav3n9xyFuMB+E9T3yr+9eypCoQaXi4IdbQ9mAy
	 2Tai/PHRozpLe/KKm/CnMUhPXqZYwtlABetzawbD88MlMJkx5m95wMT1YZx+AkAkajnEL
	 ivLGtMDAVZKH7QwJ61ai3llJZ/ATyEYSCRrm/nczNW2yPCQLO1WGDpMKY/WXnXrvG0QWi
	 MSEvMG9w8ign9l/UdpM0CPJ4WpDqDm1IUDz7WwjfPXdNuBgbrRa1PbFtpVBeGZK81lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
	b=Te+fF8PbPEPV+SdxxEbgm/8PHfyA9+De/3Wp3CD3p5tDhqtNoZ8pAf6Xijzm4wf5np8N
	 cbx32GDymcMd8T4ym/1iVrFO4dv40yg9mkJ8iiE8bNGddQ4cT3kiGwIcEV/ChKRHri7//
	 xbhfUc3IVs7NH7SAPXafFXbjqn7qqFyeGQGHGiY/Di/MR/AO1YMET/h4V7Lt+lQKVeiwB
	 E705lAKRjr8GPbRn3vkUMchEL8dibiPuIKrWok7sFmd/mIzEJgl355okMGUR99UzuyPZj
	 G4fxIsGSjj4zjaHcYA3aR+rEzRmUQt8KiL1Lp9QQ5qHesXoyZiUiMyyQBLJ/SwI21nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9kNOUfk;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC01A606A322
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC01A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9kNOUfk
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92130d3ee15so107979426d6.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 11:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155055; x=1796759855; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
        b=U9kNOUfk/DjtKDCUrVtBe6wIqO6IsR6ix9QCv8ahfiqwHUxqtRMf2zTuh/xiDL5Kh1
         7CqGlxtjVgqXG5BJr1aiXyZxDqNI6h0pyac3kUiy7AdDpUIA54nS42aPKbrm0Hc/NF0D
         m1+KaVzaFDBAo+7Ky2Cp4j7Mb+s5pRaVpm0Aj9kkTqKkEsod34YGUn7vS1AtzIDci8Vf
         3k1FJrabrmtch8jKHdS5USQWIQ7wHLD2JVYx6ZcJ4XKiXJar/eFbFLzNX1iLEABDMChm
         mOQdp4a/cAdVnpw0k8dx8i1Jc4IiR+bVDi0yr9BGKjnrz4NCnHGxNzosTh+R7plQIYr4
         Bo/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155055; x=1796759855;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
        b=yBAzzZ5vKlaL3iIk7N4hbQlEAlhU4YTNL5AdtL7sUnghLxWjM+V62MC8p5I+naKvSn
         ZUbt/O0uMqXs6vrlxm8/MqcRlY+um5WfVP1mYMV1GlvPiCYPotxdlLNbj6TtJdRWMK9V
         OBJsC0yddWnKkVUrmdCDKLE502T+erGse3cPGfdRRc55ZahD3d7GIFKU2LK44AEt3M9P
         nV91GKoO0NWUCSe48PihjQpWqps/XZIKPp6m+b+hgJYpQoPa1JHjjZO2OQUCuX4hBDwX
         UafUez/cbjs1daRHKXJILgipPfmwdcbkM1NRzE3ntGv/tv8NsleH8uY9dI5tYszNvrQC
         3sKw==
X-Forwarded-Encrypted: i=1; AL+hErF+kxG7yP9XeeqWN5BbD+sjzJh2er/3uXzH/pWoBrPRKq2KeqRQoje3tAYBE9bIxa+RjGwv/APqgnY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8DOJFTy/GbbRsElg6a84OQVrt/fg4X0S/3t45U1BzzG4uj8FbU
	6gw2P8N+nqh3ut7oO+yTm2BkvO6oeWeTB0+aB/YQjGlSSzPpJQVR55E=
X-Gm-Gg: AZFdTZcZvmLSidR+N4kU1OFwXi2EceoH99cYyB3IgI9lsw+pB2iMMeBIlQS9zp94Rvg
	lCMphdeQh52eck7GT3+o76LJ39XFu8c/BrbKYP2yv7mF2AGiJQVf5wVogWXwljgVv/D/4r96Ayy
	YaoKm6PNLi4Q3fb20wWHgTkTzyvIyhqNF1WJMKi36hz7FasPK9+fLTrnhu2m4VPa1OfW0KFpmNr
	h4Sv5JFvzX5bR+IIM+w8NVAuaL77CmVtb+WlSh6Vi9MbltcV9kC69J0WFBaB0sgOmLUU540dPeD
	dMtxGXcBuHSUkNOTHy/1LERuoHwiYMwm17MtbKzjWuis1ePabl1hVF6Vi3zvdAQORoDUYxcTG7S
	PZ4/3BekMDEtRnevUnYGDHMWkItbrzaVArsfI7SnfAqdBqHtxu0vN7xvAAhMtD0IABwaw+Em83l
	G8WkN3IsRrCxFrtRm85mj+JTAzZ7cfHObpt/YQun4YjgSENdU2IvXmWv5M4hFVJ9hUwkBUtbXoI
	isajEM98PZ35Cn1eSjm87CgyETSDvvLebM0a+ZBxAEcK7H4JsqkSZpDoFcENwEIyO070PPhsE+2
	QSyVp2lnMe4ksax8h263RwCkLw==
X-Received: by 2002:a05:6214:2689:b0:921:7f26:97a1 with SMTP id 6a1803df08f44-9217f269eafmr417566156d6.16.1796155054753;
        Tue, 01 Dec 2026 11:57:34 -0800 (PST)
Received: from gmail.com ([2a0d:5600:24:6::11])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347966desm328129296d6.3.2026.12.01.11.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:57:34 -0800 (PST)
Date: Tue, 1 Dec 2026 13:57:32 -0600
From: Kyle Meyer <kylemeyer0000@gmail.com>
To: linux@roeck-us.net, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790 PG-ITX/TB4
Message-ID: <aw8mrCT3wFLjeKFc@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.

Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>
---
 Documentation/hwmon/nct6683.rst | 1 +
 drivers/hwmon/nct6683.c         | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index c47b0709c5e7..afbdeb3ac33a 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -66,6 +66,7 @@ ASRock X570			NCT6683D EC firmware version 1.0 build 06/28/19
 ASRock X670E			NCT6686D EC firmware version 1.0 build 05/19/22
 ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
 ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
+ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
 MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
 MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
 MSI B650			NCT6687D EC firmware version 0.0 build 09/27/22
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 3e8c4db0ce1f..1f3ae44e6f97 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -184,6 +184,7 @@ superio_exit(int ioreg)
 #define NCT6683_CUSTOMER_ID_ASROCK5	0x1621
 #define NCT6683_CUSTOMER_ID_ASROCK6	0x1633
 #define NCT6683_CUSTOMER_ID_ASROCK7	0x163d
+#define NCT6683_CUSTOMER_ID_ASROCK8	0x161f
 
 #define NCT6683_REG_BUILD_YEAR		0x604
 #define NCT6683_REG_BUILD_MONTH		0x605
@@ -1250,6 +1251,8 @@ static int nct6683_probe(struct platform_device *pdev)
 		break;
 	case NCT6683_CUSTOMER_ID_ASROCK7:
 		break;
+	case NCT6683_CUSTOMER_ID_ASROCK8:
+		break;
 	default:
 		if (!force)
 			return -ENODEV;
-- 
2.56.1

