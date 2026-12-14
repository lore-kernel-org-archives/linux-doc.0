Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260994;
	b=GzEnsrU2U4RtVlX8r5vV/Yegl6EUm6vkv1tZsIYXWLen1JRFq9kA9qdWiS/jQk7+Uyng
	 zkz4OekFgfVYL8cZBYanlR//xi5oGs88etm7dNLkiLq6MwrpZEY0GFE5pGTy7HarrK6xD
	 8QvvYZkUtPhGwowLZvqf8NmNZxM4DyC8wBqPymVhae/ttyMr3L65+idr1vTmu+3n6LTZs
	 llhkbNgirhccunOFdxo1nQ9V++EXAjcLmR/qB++Z5TFmeIkPgbRzUMGW0zL+ykYFEIO0x
	 DL/g9W4Af9nwYRQ91HKGud3QRaYxOYkVKoa3ogWaWjSh0xJcJTYb1LKmBhycG9zK14A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
	b=dmPnQUw3zAlPWjCuf79B2ulha+WjB1Z0F4lpdcsOw4aIDmXYC+YDebdSJnMPMjywtAMO
	 ZHCfTLG+fFHYaBV9JLyhYYY4/cRzGErk3CftHikrDBzj23ZxKPQ9pk3+VX10eB21CBmsS
	 luPrGtXpOiNHTRM2RerTFkV9oKtfPX3bfB6n5yb+CQnDaleubzQoH9bMQr7RWKg84ATTN
	 vBZpegHA6Ar4W4QPGoGgd0/ngu0ElbzNmw8rikCwhlzeXcVXbWZmT4ZydoFZLlTA7Sx+Y
	 5FG6xXXWYMIi9wNyp9KiwVLtuBWE8jZhhFSlvVlz32uv6oqctN18wLP4+hRoWIthfvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n50Cz0Kv;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F9D606A33A
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F9D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=n50Cz0Kv
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491971ac844so2758604f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797260992; x=1797865792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
        b=n50Cz0KvakvkTFaI/jbHd5PnO5japJ8krMwTe4fotd0veZXBmsBDW35sGfqtaH85Ty
         9caqL87ENVoljCqssmcUgCtBxn2JGcmdiCQA9oMgrJddGLN1NZ1wFbmxA1v9TCf1qI9Q
         WuslD7NnBVoxXtSt6I4rj3AeD8b8lsYPvGfEYWfa9PJXTCdpSc9V9WlvtQmOQXU6Y1NZ
         suII1mZ+/Jd5hByt+00sheo7fVlb/bpZJmv4Hla9k3TieqvO06O9n6CO/v6cvJaOxDmJ
         61fJPbr1TDcZcq8rOmVMDsaMk1RJlTTFolvt49oTN9nO9rNJGSwF1Ls4TBe+cTiNXpnT
         884g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260992; x=1797865792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2Rz73ktO5ktROpPmFmHPXFRlrXi+VERF78yfROAnfQ=;
        b=SPfN5TZ8n+8JQgyQf63Q2W1h38dvnpKZ1XtOGKwd2IKUTbv2v51jCD5mqJu+dNwH1U
         DxGHSXyUYXkJhba7RoiBy4dAStQ7/KJQXYV3gCHQ1rb6E93fCGuo+u5K5us+8Fa16c3v
         liIVhaTPARLN+ZkAFCP+ImpTO8sTwIjH2aR5TRi92HQ4Z1dJF/7/SR3jBjhiYeSBB99r
         j6SRcFsVWmeq8oErnKoMK7RL5djGdXEHfpATq8BU1xCTXfUopuo0iuYo9/BLfo6/wY4D
         r8UHpuM9Sq/sb5m/axN7iUUIqfdJCD/ikDzEAtsf+dZjC0fHa37R5sRXOkVYhKS9F8Ju
         KlwA==
X-Forwarded-Encrypted: i=1; AL+hErH+zpcDWqjzcXYRfULpgFMkWC3jJv162sD+Zw5BzKoXOuHtBQK/BLNw24F/4QLr7r5soZ8LD19ZTbk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHASu+CpKESNknHyzllwt/7wA5OS/Y2yMkgj8cLJ4ziY0P0DbtL
	AwjUYkdyEnwpOSt1DAgpXeXZgGV8OigrQ0igMNEJv9IkpSExqTjvphr7jjN8WwlmcWQ=
X-Gm-Gg: AZFdTZePVHvZSxzqY6hf/+/PG8E54C2AUuXjPW0fbwnXMT/XHpuQo1tQZ0N6QsPl6S6
	s1ADoTVbYVm8jBy4HVGXqxJJ2rS/47l3fqu34jFl9i8gzvNZAD4q3CCbLlhy3wMyU1Y/ePl9fZv
	LgavmJvO3vJ4kbSfIww9PBZCBEXIjR2R6iCK0/mrHDCokkZ/8XyZTy28lVBQuUHPoRlT3xvQ33Q
	uhH1a05Fy548so6esklIvMQe1+yP1QZdk4qamH+FQQBi1cx/iMWvocqERg/O70itGH01Tzeh6tK
	oaDX6VQjxIIobkrEAHDTWrww8enKGoYV6/OHdvxmGzgoeG8KXWG0051zHDKdWwpsnEebYjzWeU8
	PKW2Zposy2S1Qf4ItOFue6q1xxthUFoXArFqCfgA/BfRLJ9vwdTGlVK/dp9BnfuhaRk/p6FKdAo
	+qnQ4EFcQYt6SUxFhdEUkedEfO3yoWPMsYI/HVjYYCnsXLOK2oBnXJXzkr5pkiysDNfF8bNjPzD
	8YF+Tlxxvsw/oQf5CLCWODrBi6KqHhL/TAz0OP8ny5X42CgvBtrhkQ9eIsq+dHGEjJOAt0ayhP+
	JpEPeh3V1FzzuWaszUQYSjfa6YXnATtDweZ/+aDzpx4ACNKB7hE9MeQ0Ef7ZT3/xnVeqpYKmgvD
	4c18xWR3KoFn1pklS+otK3Y7E58slFP8=
X-Received: by 2002:a05:6000:188e:b0:4ce:31be:15d with SMTP id ffacd0b85a97d-4e559c4f434mr11652579f8f.11.1797260992148;
        Mon, 14 Dec 2026 07:09:52 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm1556366f8f.19.2026.12.14.07.09.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:09:51 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 14 Dec 2026 19:09:34 +0400
Subject: [PATCH v4 5/5] Documentation: gpio: pca953x: Describe
 level-triggered interrupts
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
Message-Id: <20261214-pca953x-level-reenable-v4-5-8ad94586bc57@flipper.net>
References: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
In-Reply-To: <20261214-pca953x-level-reenable-v4-0-8ad94586bc57@flipper.net>
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 Francesco Dolcini <francesco.dolcini@toradex.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, Potin Lai <potin.lai.pt@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166; i=alchark@flipper.net;
 h=from:subject:message-id; bh=R+7UhEaHNcGWAAGDsTBHUt+Ow4Syig7fNzFccV8PXfQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWQrsK2fkbbC/wzPs9hLTY36LZ3KFjIHby1e3/9n6bVHM
 ULnrZ2LOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZhqk1WMDN88qhJLc9UfcjMLMs5uLv83c6KasdrPuxy2V6LrNXXeVDIyPOaYtiG
 UfQpTbEGXjuGWebZ1n9+tWvVp2v+37tK/5kftZwIA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Document how the driver emulates level-triggered interrupts on chips that
only interrupt on input changes, and where that falls short of a
level-sensitive interrupt controller, so that boards can route their
level-triggered consumers accordingly.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 Documentation/driver-api/gpio/pca953x.rst | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/driver-api/gpio/pca953x.rst
index fa4a57aa82a7..c637970c35f4 100644
--- a/Documentation/driver-api/gpio/pca953x.rst
+++ b/Documentation/driver-api/gpio/pca953x.rst
@@ -598,6 +598,30 @@ level change at read time, and may not be attributable to a specific edge. This
 does not reduce detection compared to the generic path, but reflects inherent
 atomicity limitations.
 
+Level-triggered interrupts
+--------------------------
+
+The chips only interrupt when an input changes, so the driver emulates
+level-triggered interrupts: after handling one, and when one is enabled, it
+reads the inputs again, and keeps raising the interrupt for as long as the
+line stays active, as a level-sensitive interrupt controller would.
+
+This has some consequences:
+
+- Each re-check is an I2C transfer. A consumer that returns from its handler
+  with the line still active makes the driver poll the expander in a loop,
+  and other devices sharing the expander's own interrupt line wait until it
+  stops.
+- An expander whose interrupt comes from another expander re-checks its
+  levels only after handling its own interrupt. A level that is already
+  active when its consumer enables it, or that stays active over system
+  suspend, is only noticed at the next input change on that expander.
+  Level-triggered consumers are better served by an expander whose interrupt
+  goes straight to an interrupt controller.
+- A level-triggered wakeup interrupt still active when the system suspends or
+  hibernates aborts the suspend or hibernation, as it would on a
+  level-sensitive interrupt controller.
+
 Datasheets
 ==========
 

-- 
2.56.1

