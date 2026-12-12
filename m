Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069260;
	b=BsgVxOjDA7ZXtqjeUufmG8yf0Yb2E/CFqCpVPWIw04raArNtzGW/jBODyo5cJxLksvu3
	 8pfR26/9nGPhkeA5Bl05Js9nPczXGqyZMhdC0L9gM9gIXTJxMgnwogp5qsUj+InU9Fnys
	 Pn+Z9TRxhqv0ioIcWWRrNnUKbDv/tPXPvWHLnoGpm4GnEkWvtb/8/FRzmf9braPUBdl2J
	 KuScPyT3FbxeG5LXsQ1PsucoAFv5fl1yS/CaPxbKrj98QedI+smAugXXkgZFPlYsUjL0l
	 ZU3bmpF1et0+2bGHJPqw6KkMAjUQk6uWFZMK0YztqEw30HsCGZN5VECiPNBKwFkiW4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069260;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
	b=PuARNFPQ0prLYJ+lpDX/C3ca+cMLL0yclPXdpnFMJgZfnO6DeKR8ggYqjLWs4B8ioFlt
	 VDB9j7oWXgMGAAa4oo2tMMG5wEtoB03i93y/8rxfvFCEZxtsFjZVf3pOAjR+d9RLdrGTl
	 pB9dJn9FsDQvoKuCb/iRlVwvEsrQ+HUGCFSQlP2YzlO23X7k+YXGR71iVpRT3Lxa0/d7Z
	 oPcXKCVnJ5eCRhQFcJGo+HmUmQypr3emsSs4czsSFvpKfpoGy3f0tV+XMOV+MyM0zSluF
	 uV+UOEWkhtnJ8DNsRf0WYDDrD+zIuKobYPZ1PTjGvmcHNWv8s+U7HBMB3zk0fgOD9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUIkUGiz;
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E88606A32C
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E88606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JUIkUGiz
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3b02ef6d3fbso19062931fa.3
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797069258; x=1797674058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
        b=JUIkUGizWIOAitAW9UEjSjNaxpUwMYiQeTb5/HlKW08AONL3kptCzOw+wKvNnFKkHT
         V1Hbx6X0b/2zu0mR/HMt47f4N7tutbMFMjrPaCwTPN5Nh4qZsz+/piaIDhQpLRRfwinY
         cSREQ3cEqSZ7EIiAr0d2ciVYX56TCYKorpRHSuM+5WrIALa6dZYNFuSaMjvsyO1TggzT
         u8gnVyp7aK6EA95ifU5ZjobUbysub/fpB6Ag8G3gGj9iAxVPBLcBx+xNcMyF/AJ4GBRd
         l/MBuHI2f6edFx2MjIcU9oYrh/uLCrkQurSB1hObYE2F1VwNfnX3Z8WdeReOvscj/DC7
         HGSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797069258; x=1797674058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6jdjHC6uH3FAW8QNmZFU+JGowevW1o5AWB59GYrSo0k=;
        b=heQnfGz/K3W9Y2Q0eNDQjvGJqADNGN6gEmibMJsModaLwciPGUn66iUm/Ox2JZVwO+
         DYPxo1n9N4jRRsDm070c6bIjZm2WQcvXi24/diR3N8SlCnUWnajQ+dyR4jUNW9z5zUEN
         sWQF95424jSKCukTkMvKYyls/D/uyKVSCiN7UyLZIqGTn/x2S8ZKV/+hRq8ssk+FY6lU
         eetnZSc+NcyvbioFpe9bvcV53fb0Z5HGEBLK6EfUu0i3luPRlWDvP1Ynz49ksfyvaYEd
         +wSCir63aWK8+8lKdkA+f4BcvQkkRYfKoTIljRXbRxF3RSVr0MWXrzx/1rFmwyGacTdL
         EqmQ==
X-Forwarded-Encrypted: i=1; AL+hErFsCyF99woVUkRfzRCT9UiCsNmy7Wm9FMq5t34EW4Fv8Sr0Npewuz3PN89V2b2xwjC9VtcN10WVg5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGm5Pl2A/0sr2lix3jb93qFPAThZfjM27vk/RHWaZr6TT6T3E04
	PFEqGYHHv+OqYtyzEspPY67huZmU339sq30VB4t825dk99bGQaUCc0Ga
X-Gm-Gg: AZFdTZcNPBFne0TlvxNBlK3nEnk5fayLFlrdpGbxzszkgLviYGz/02O1m/T3sIDSKmU
	BEAclaw5zMdgGvxTh0k4xhDB/FU/+ezKWGszl/L/1iT0LDVyPz1J4sE800qT1acbK3kktF0lnjN
	qL45MUHjX68IlfmyxTSwV7MugYpPH+n6gjLsjXE0Ek8cYOLy4Yu+ehSd27Q9CTAG+PXFypOZ3A3
	yhKAL8WdcOVccax1fT+sh97Cl4tbYkWe/sYUcyxyxd+xZupT4Ve1N7jRElhA5O/6SQhxaA4Gb/K
	fcfB6YinTcj/l6/fxDri/aai0lQmbjyoQxBVfIcYtP+2GryNw8dps4pTTQmwm1DVXK8o8/5c9yQ
	qEiI6tj2j34XMqLN/FEugZF35Ov0lPpxw24i+4I3FfTJy005JyxF5dx0Mk3og6ty2cD4Kg2FTKs
	P/XOgvfgRU0Qt5Y1mVTozgb1E/nrnXPsYAQx7qChsJnE5yf3KwwnkTRdE7aNm/eDRyRME3/WjH+
	RTQhjJhKXtpSbQ+AdshZHe4+WHx01uZZtIkIun1YWRcxPMBtUt2nN206qsTAaYaaEtrLx9ONpKj
	/FkdYnZ80oOqMwjo2FC6EdrBI+EIZCjKOPBtyESA8kXmu94rI98jHL4xQHBPMqi4wMsVnN10Wd4
	du4bp12pR9fBVikqAXHhaBIMQvS9REZmIgy4bI5E=
X-Received: by 2002:a05:6512:2310:b0:5c3:a802:4056 with SMTP id 2adb3069b0e04-5c5189209c8mr122112e87.35.1797069257753;
        Sat, 12 Dec 2026 01:54:17 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51b010f03sm1500e87.81.2026.12.12.01.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 01:54:17 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 7/8] iio: pressure: dps310: mark FIFO_STS and RESET volatile
Date: Sat, 12 Dec 2026 11:54:07 +0200
Message-ID: <20261212095408.134360-8-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212095408.134360-1-zoone.rupert@gmail.com>
References: <20261212095408.134360-1-zoone.rupert@gmail.com>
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

FIFO_STS follows the FIFO fill level and RESET is write-only, but
neither is in the volatile list, so regmap answers reads of them from
its cache: FIFO_STS with the first value read, RESET with the last
value written.

The driver reads neither register, so this only shows in debugfs. Mark
both volatile.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261206100326.45569-1-zoone.rupert%40gmail.com
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
readable_reg would not help with RESET: regmap answers a read from the
cache before it checks readable_reg, and the driver's writes put RESET
in the cache.

Tested on a BeagleBone Black with patch 8, direct_reg_access against
i2cget during a FIFO capture at 1 Hz. Before: FIFO_STS read 0x0 in all
40 reads while the bus showed 0x01 in 17, RESET read 0x9 or 0x80.
After: FIFO_STS matched the bus in 39 of 40, RESET read 0x00 as on the
bus.

 drivers/iio/pressure/dps310.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 74d4111b5e29..52d26413b3f3 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -90,6 +90,7 @@
 #define DPS310_INT_STS		0x0a
 #define  DPS310_INT_STS_TMP	BIT(1)
 #define  DPS310_INT_STS_PRS	BIT(0)
+#define DPS310_FIFO_STS		0x0b
 #define DPS310_RESET		0x0c
 #define  DPS310_FIFO_FLUSH	BIT(7)
 #define  DPS310_RESET_MAGIC	0x09
@@ -734,6 +735,8 @@ static bool dps310_is_volatile_reg(struct device *dev, unsigned int reg)
 	case DPS310_TMP_B2:
 	case DPS310_MEAS_CFG:
 	case DPS310_INT_STS:
+	case DPS310_FIFO_STS:
+	case DPS310_RESET:
 	case 0x32:	/* No documentation available on this register */
 		return true;
 	default:
-- 
2.43.0

