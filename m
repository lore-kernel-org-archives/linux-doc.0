Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020600;
	b=tTCSaTAcNZ0LL0jNFWBfxN50Z6+IgXdmjdpAXQgbPlyZHg11UXLDJCxQi6Ir8O1TLMiQ
	 +xc1/DS9As5GTllqlxJL6G2m+W0fxNIA0AAArrtGprj9O/DP9CLAkZHlWDo2A5YVA6Zse
	 T1SH8AHHxzlvB/fkk+JjgYra5y3ddM4HpwdEyVfwausDGwmhiCZqpJhgZ8VMxGILdjfmE
	 ynBuRj54gof+AkgS/K0aDXdLfUaWCOeAuMO229RASIYTnfLLWEe8Idc2TBUOhNw6RC8p9
	 pWzG+brhEbRv+YokziN+/7kU8OEzLuCNoZNszCKm53jiqqu3nk2p4TRROQx+CcBa6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
	b=kDtMYf0iUHnuxKE+oycOF8IZtbCocFap0cz/mQvWmCSpR1PbE2QEcSqqFg0cl2romU7y
	 vhBayeizGDRGAqBWdcRk0MrQ0SIB3kdg1MDIScOD5lWD14gFgW2+oH/pUD0eTCDc7qA8R
	 kWqONBQ6D94ByXL1vn5eGQYl5KF+uGzdw0J65zgJcYofi9Wo+7x1HDMPPuc/B5pEaZiRU
	 ykILbGLofB1gseW2bTRm+RSNiRoaXbr0ELSrY+SvhNg1GlbtKLroGMbL5hL+G2A3Zgo+c
	 6mQS6Xs8EM8nngdBTO5zDzqpxlS1Ek68lzNF/0Z1hgVIos1zrZorISwMpbJYoD1FNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB526606A69F
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB526606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cde7e8abf9cso3846316a12.0
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=FgYdMJa5pyiQzWpEgX0lCj9/E7rz8gJlEqU9wwWZpRU9IF5fM+McdzbkVRm6asEeeD
         QUccAjl9kDxJptrEiFmxC6tcWRXWI/V2MvQoCGPPnVFRO/Gm0V/xlkc4ZA1uT36HIHqu
         RXZD/HSDAEfpClas2EYqK+i/ylcffOeSfRSursOo8GFJMMemOnk5XTgI7X/nUFVyYVCf
         0X4U+GuPu7rYJq2jB2FfawZBbhZbqbYTsFED3nfTAL5ZZDtYH6wu93ccV7MKAF5gAVN7
         JvxXgco865WVU4R8MiW2isTW7hy4172hUybaKeFsTGHuBo1mf5OE+UDhHw54f9A8ozCQ
         Zz2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=Idj4UAO/IQeOc2TTYrHlfJ3pBQP6a+FTkQEijVt/I2UoHHMg50VlaUrf5IR8fhgPN1
         lVs99tu/1MUknHqnqTdXOz/0oNG5TpZvX3XOryj0k3wSYm4Rq/zMtnc/cEf8gi1mhrJe
         uQCa+09WrxAnnjGELXtBDly2PQ6r5mS8YeOrjs2q1dRZHT4hqxIbsBmqVZUSqQzJ/LOC
         rj/1+GkicM8zYj36guLQJcB4qhnM/oL03cuKSFsEsIAPNlYaCyQDftgoH3MK1NG0ezqY
         JngAABfyQbNJ8Qu5OCklbkUtUz/Q1fxJk0I4uBe4s2BzvDTyuu0Dqxm+Z9ZmMzJujJy2
         2ZNg==
X-Gm-Message-State: APuU4Z8BQfuIvcgFRqTKfUIh1KnvdMmnX8fqzUoZpSflyLdt0UbpKNUm
	7I5jiVkFyg5iubXhSBgae8ATxhHzGo67MDt1w1LobIuf+9PO+CbTimxu
X-Gm-Gg: AZFdTZfr/QBTLCFZwmR1jG8eCbnv2sA7B3izsAKYhxyGv04bBdRpCcvAiFv3qAWPqWD
	wbS8e0nUppfJ2pxArUhtrTpj1HiD2YWEfJlGCREi/dSc5ziV6aQHKIBK7Dy5cjhNaGTrluZgwwG
	hql+oleux/lRYMvJqqgSsjv8dkqdJxJFrYmYCcgayOZainEYdkr0/qVh9DZhI8TNDlg1W+Rk4Wa
	rMHyD8aBJwtKFoKydT9SGp5n7V5bQ8Ammj9TyJyEMtn1I3eH3jglrLlu+8MQBR++Aq1ZEl3C4ua
	6kqbuPcVF69Lexs/86DYwxvfOz3MPrLpOT2P2GU3BdGiB7k0dk5AfapFIS/8d3OWbUNNQ3dq37F
	UNoUGQP2yYI3C0CGoKWKyCMZHSw1to9VY6PYu6NW2OGv/QCPc7vpTv9c4qPgvEHCagWTklYbnfs
	0iPgOEOQRQxzdP4k/KmOWreU+B0MC6Wjl6VapR7Mp2NByZ99ZHnRODmvWRKFR5wlNaUubjxUqg/
	zV/S6wgTI81Xl1AxjIALabEoE9sk0BfdJf+1D1zlumTD8NCXViP4OK69dlAaglIaqBJpez/s56A
	99CxDh/oRiW52Mr71xCB80HUW1Q=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1

