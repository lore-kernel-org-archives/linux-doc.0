Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020596;
	b=rAAt/+IJbTgXk19nMG5womMsJ2y0gQquFA8tRKUTQPikzSOQ5NGkAxXM3RDrAW8y2uef
	 hFeB0FVyjScjqMSPmtyQG32aPnc81jawW+Dh0M4T3ZZjNjm8jFt4Jm4vda6ofL86Fuiqe
	 6BKt/kuiJOarmHg+cgJPqCq6z+u3xJTdqz+nz/xNjVm4eAKDK+4LLWk1RFJDDESMoA3NC
	 OGvtuCJExCpmY772wFnvv0nIPuT2xXNPl8Mzm4shmVge+IzpMWruLnWHGGOPMpdTl2g+W
	 AD3YHFHl9xfJv74zxs35gGlvO7THW+kfntnVwUrgJF516GzI3Ot6/WNtInfhXne79Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
	b=14Y1J2PqmpYD2KzdnquxNtV5j+gu1c4jiQCsZtwDLCENJkTudMZaTywXQgK2LhkzWe3d
	 1wjHu1JlPU5dDvXgDEmenQ5VAyMR88PV/sAJ1YT/Xsk38KLn1TYJ3PqM79ERvNoGb2hnM
	 uTgRTnPKvz0tTo0M52Eip0JYqYheRsjJUcA4cJS9BYNiMvEcTfFOHkH8MOIt8zKUZZw5i
	 UBEpuFwmqVvBoG7tprL1qS+DARTGRcqN67PhVbilwkhY8ZAgaFdUPeAsyY2h2TfQWRlcy
	 cm+tyL9FeE3m7hCLiAyeasqHOIm5M/A01lxrDLQbYx8rby84MAywneY3tMRqQmX0xqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A47E606A684
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 06:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A47E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5322184a12.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=SXpXLjPhPwGNhYVF0ZbGcp9wro8+Fj4TCcEwo2FVHHpZbYaQNwYyh5MIjwqW8db0EP
         GHBoaNx/XjRVp2PkNySiZRJ56tpxHdWN6CAEMPW3zkxzFWA6UjJ5INiwSxAs7FVd3tEs
         SdRnibw0U6tArG1lvdkHVfKQSFwQZlOg1FoI6cb1z13A/m8pesrKXKiDalDQGyVOEk+s
         qMubh9NGmT8umgzzDKx5jd7yhzVIQfd5xL32GRbtCZZxMooYPGN8aHCZXKpRpAkiXfCA
         WD1gQfvdV9y8WfObjanbR5FBsl+mHaiD/s38p+wBsYUIU6Ps3LA0gVW9JlRwnc1G1mTz
         3ZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=UVqA6wmbnX3L9rMd/Lfs3FB2WzxtyxKrb25c9BAouz/Z9TuatWrGtZ8m8N+DC9i8Ci
         XUJwi7IbddrrgsRqq9xvfXM66IC5s/O+h4t7rzdPWyn+ZLHXnN73li5M6HVSyfuoZeSy
         dFNKxHEKDo0/hWUF+SQnb/F4EuXlyTYFyerhzV+guz14aqi9gUSAGySBp2mscsONo6nF
         bfn/R+HrT/c1XbSkK+kI7roDCLecmxooA6NgBN30mlSXeD4/789iBBBCNfJa9nhZkkYk
         o/dIUYE4BcYj2/RZnSlmXuFRndrvhelpfP5tVicoM+aw8DiIKYFHbx2p0oFfjV3LdYkn
         zfIQ==
X-Gm-Message-State: APuU4Z8MTdreHJ5eX6OVfHS1jzOCpq9WWzrQeUrH6uVoOey8YiHkaA9d
	cAkymJroZxg4gQPutB9AHyYwuwh0xyNqxI6Nf7R6iZCl7U9zA1pnOEdi
X-Gm-Gg: AZFdTZfM5swHB6gjsQor9Blfg2Xou/WzihZFBgj2Y/a1F+EX4rwqZOC+IMivR/jLZTt
	rUnJS9kJLtCE2zW0gP79WZPYxANeXR/xKVvo6AdIXP53/rom9MpVEzZ79HDaAKjEKNEIr1W7qS3
	MmrBkABFpH5Okm5LGqpOUn0heFHXGSBFc7/FLMIte7zYzW5FnDtHiyZMvhxUfiweeVcjLYWbRB8
	hcQ2H1RYOpf6ycCzjLlEGy0Bv/rq7nyagkSnBx9G8qj3BwnYnVUinL6cUOS14ODmi4wt2ye5AZU
	8uBYH0amYuEpCW9GG2I72lqgT2ZnZE46d1A+X1KtUEKVDcPdp2xKokfSrTuScGwbUJghVmhcW/3
	W8eBIu9gvrwc/WIN0oebVFR0me7urj4m63kTkZ34s3AX624wbUcBC8GFg5Yopxax5JDreMPdfaJ
	5WZhFCsizRSkLiE1M2fN3nBUAXkafSGmO0KqragzleZZJWJmkuhcSFfH1Jrir6GHjaYcPwuQSKn
	BFJ4MuhWm+ceWAnL3ihbhvVuXVLTIfueN4a/P9Mdq3TVXKEuoUkN62Kui94ziEkNlSgBWNxyz8J
	3W8GYmvZdfwXbZH8Ff6j320tUtA=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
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
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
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

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1

