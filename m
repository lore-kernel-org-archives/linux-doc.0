Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669859;
	b=z4bRCYTA+N0cdn6q//Rk5OvpFoNruMoi0kzVgxOsTBkz1xnjNWzMdwi0Q3RDPa8RiqCn
	 CaRJXm+vsxJVzhz5Ga9dBxccFz21YGRGK4p9OSKqGqohNG0+tljpK9EnV1fWp6uMDCsMO
	 levtX/yzS4Ua7Fces7B5TCAkIW/yDuyIqhyN5Rk8tZ/DcdE2gPc5iduIMoTKz8wD1NYzz
	 V9729nvLoedEuGn1IQvw+yDH2rsGkSdz9aR5eoItTpTIYpnZDlflmBLEijrlMDIREHT/x
	 5P0I+auLpl3UQTRWPIc0qlmuC95gjR+5Rxb4Wwc0hroRcB2Il714jOrNuHGGQmfWHAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
	b=CWUWX7IsHGl/VIZlZRR1Q1B1m001I3v2fgIdGmA/ZSGXG39GW86bHej7Wt2LBfo/4e8X
	 0lTWsZjaBAtSnXU3zJ2UCQNIkKKS3qRo0l/JN2RvVvzmXE3N+1YMYQim9dyAV3JQCpylw
	 zhsG3TQKY84ENYGh3csgujwLWX7/ltObDhA5MBW7uTCcJRyNdN+7SHPuQW1R59LmyxsO0
	 fwwpxv/vjqA7fQySL+hmiV/7FAcRZGGgENgsDyQ1mCUC2MGMUrTXm/jgMlJ89le/6pAwK
	 ACOysTC+kY5eF9qjobOQetD0FBNYKgPjtd4ZnLZe/vmRUFPfddXN7voDRf9+pxhK7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBEC606A69A
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFBEC606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FJCjaLio
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so6020681f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669857; x=1799274657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=FJCjaLio0wEKFEcr3EV2rPvpSYzC9I/q0vo5Z6Y2jH+IHSLScSWoppAbAANDRA8wpo
         barrVOKyilw5rlT/7PM6gVcrjrsfkXdg9VSLIb5hqll9VxTgKU6D6OjaSO/FOZMNcEZZ
         PuC3lBYvb/MZKtXENRfTustECyDzsCTFo80LFzuxr0KeRmlwfSgIZ9i56PGe56A/mLUv
         lHrP3l85yctVy7jZJ6wEEFR+wIInFdCl69Bt3ZqkmSbogXBIh6fFkeUqNe9r1oiUVKq3
         g101r7NaztSjNQzz0X9XJNxwX/gfhwkfoptahB5yj/rDFCv0jnNvljtwiEfi2/keBJv9
         fyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669857; x=1799274657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UeCq96FkxmDGBzjB48C/hHmWaXCMYPw8LAaZF51ethw=;
        b=Qm6R7AAEX2yZ1npnFW2JaYgNP6UqDe7/sHM0JiKczL0KxvhdEKmlKBsLICojohyNLa
         8i1eXQuDUm9ALwpetGDq7vBW5z9AvdCW9fr6KXvdbdB3VJ7CeIu/rYUpbOaTHkUGUyyK
         ZLjIwTY/AkBOMnljJa50DQvpqQnNgQQwuoBMF7RFsmsXXCViMq0LykeOu2GrThGtQhaI
         KrXcgkzC4EOSXPafnFkNYg2F9JnLCaUu7nrdyrh0aW3sGyr8N2D7uGdz9ASJexq86UDr
         PGD9KXa7zfkXDar7kbS+wr1IBw4S0spcOtMhGFYGlcVkc0mNbz99Floppu3ybtKqZP/y
         PovQ==
X-Forwarded-Encrypted: i=1; AL+hErEdZvdYCKnVko6BX5r87ccqHgJe2JlfCt6ELokFlnbVBMmZrCF/Sm76J21HoTKuZ8PeHnjhSpr7mOQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPiNTJeUrqdN+Kj6z5yurInnsFoNJa/pIH8kK/nh0FcqWRD3J/
	A2mMUY6jubevnn8knaPsAFgoIkhUg1zlU74tqrv2nNEw6O1TwCKTkURoVnu6v1mxQuU=
X-Gm-Gg: AZFdTZdbov+aX5ZqFpM88dC/r83r/3qq2R7zffNBmHAmYfXS0XQPA3HYLJiGRbL1zOa
	rsoaDnpODrDcm4Un9+CrHjN5Zp9kbCSKT6QhKLuThWDauuAPNR8+qV3r53VgZOeR/JUITj8Gblt
	ca/wiVeGa8gYtlIjh/EYIqZpbD0uRbVvmGQR35+vG+R4C8wVJXGWEJDBjO0TuFZYZmqkq/cOwlL
	f6Bnrooqlq9vNomH6LXolAzXDAbAlFRlrL+GKl96w1n2AitWznRHV271/ah2LtEiKnvqcTJbRMb
	g/PoSGjJBjSJeOQK4+D8MWbIeirawUNvTyAoqN/PIMzn8rONxeAyjGu3tkiknUbOI7YBjDdQLha
	Du9M/vCNkCjNCqLmBd5DxV2IByQplrI86Mye3KPVe1Vm/pYXlHBcIuFsD61bsOXvU2DIGvnPYP7
	VeCGSEZSAnkpKpVDKJx2vGVnyTv3MzcIsIZk4AUMkO0baSQCi/CEtb06HzVf0fV7mZ64zqc+zMk
	zlsTfjISS7w6gcB0l4nE4mnC9PyIeKBxqBboKGenXFI6qde+CP2HYNZWo6oUSicJ7Tr3VOADPLa
	MWJLDqDlEyw/ZUrHxHXcRNX6O2/4/3igqhMzv2vtSHnRRi5fYvo4vHtaL/NKk7ZX6o5fSA==
X-Received: by 2002:a05:6000:240f:b0:4f1:5c53:aceb with SMTP id ffacd0b85a97d-4f15c53af0cmr26845237f8f.44.1798669857521;
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm44643140f8f.2.2026.12.30.14.30.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:57 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:38 +0100
Subject: [PATCH v2 03/15] clk: return the rounding error from
 clk_set_rate()
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-clk-ccf-range-fixups-v2-3-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2151; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=aDxduL0HEUndMr1bfwQKlLHjWg6R3uNe/j5nyfaIDmc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZKrYp2lFS8wPOkTNJ5Sqj75wbXV/twnn6gW9ppNe
 zzFrFm3o5SFQYyLQVZMkaWGu1r8naTWl1nTdW7DzGFlAhnCwMUpABOZup3hf8Wn+XY7Vkbaf8j4
 q6VUlfnvVt8ST4k5cwtaNZKyuKSlGBkZ7mSVOk/U3MxW+yxIumDpFVHh+q0GMayMX2JXFko7X17
 DBwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_set_rate() first rounds the requested rate, and has nothing to do if
the clock already runs at the rounded rate. If the rounding fails, the
error is replaced by a rate of 0. For a clock at 0 Hz, this looks like the
current rate: clk_set_rate() returns 0 and does nothing.

Return the error. clk_set_rate_range() now also fails for such a clock, and
does not keep the range.

Fixes: ca5e089a32c5 ("clk: use round rate to bail out early in set_rate")
Cc: <stable+noautosel@kernel.org> # clk_set_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 6f6ef93a6339..bb6b3aa6807b 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -2548,17 +2548,15 @@ static void clk_change_rate(struct clk_core *core)
 	clk_pm_runtime_put(core);
 }
 
-static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
-						     unsigned long req_rate)
+static int clk_core_req_round_rate_nolock(struct clk_core *core,
+					  unsigned long req_rate,
+					  unsigned long *rate)
 {
 	int ret, cnt;
 	struct clk_rate_request req;
 
 	lockdep_assert_held(&prepare_lock);
 
-	if (!core)
-		return 0;
-
 	/* simulate what the rate would be if it could be freely set */
 	cnt = clk_core_rate_nuke_protect(core);
 	if (cnt < 0)
@@ -2575,7 +2573,12 @@ static unsigned long clk_core_req_round_rate_nolock(struct clk_core *core,
 	/* restore the protection */
 	clk_core_rate_restore_protect(core, cnt);
 
-	return ret ? 0 : req.rate;
+	if (ret)
+		return ret;
+
+	*rate = req.rate;
+
+	return 0;
 }
 
 static int clk_core_set_rate_nolock(struct clk_core *core,
@@ -2588,7 +2591,9 @@ static int clk_core_set_rate_nolock(struct clk_core *core,
 	if (!core)
 		return 0;
 
-	rate = clk_core_req_round_rate_nolock(core, req_rate);
+	ret = clk_core_req_round_rate_nolock(core, req_rate, &rate);
+	if (ret)
+		return ret;
 
 	/* bail early if nothing to do */
 	if (rate == clk_core_get_rate_nolock(core))

-- 
2.53.0

