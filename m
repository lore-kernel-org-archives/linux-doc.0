Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978413;
	b=MsuOxY0dOmqmT+DuPyyZRxUroWdL+tMZ2SPwPHYaQOSE1YInjjAtsSlkyI+fza0Ut8n9
	 I55UYCWboMi3/N53cGsqmx5UjBEGQ2f55O7n9ifs3E83y0y6ix47qXcA7gOxn3/UgpBHF
	 c1QCTTkxTEuEU48zgeuKiQyi8sgY7GzXPOYY2GErtGLFrJL/T/iOQLk26qc5OPmgkyoPu
	 m8rm8JnMiducR+Iktl7cMsp8TmFVehYRtvsphVn4t7j34Be0W+wtL3JxJmtxLkqP04gnL
	 2toKejha7I/im8/FpIYAAUXi3cI5gk5xAar98ViHP8umjgjOB+NxcdAIhwd6MIfcFnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
	b=fqLDfnbbDaBtV7S6eTv9+qanh0+8N78Bhf8Fo/rmp/yiL+BHFvfMVgUqhIMDOpKfbFLT
	 CWojYZFxUR0+GimERMBqToh9QWPUBVc1nPYr/prSZaFkeVIy7OhRo3n2EdfvqHlJXva/N
	 haXLKo3Ndc0c5WIRm3/NoPWtDA7/rcfSWPuqZAP4fv0bchBE4exeewO0kG7KQ70cqoG8B
	 ih7wvunpAsbuIX2EGxAkb+xqHUJfE+wtcsUNN/H594PjLeRyY92lIWcAXaUQgL/wSnQLB
	 1f2D2cYYuUNtHOnOBhR1DGRrvKvd+aTxFHupAwn0R949J8SG70fHWPl+G6MGLygfVQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qVLpba3g;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BEC606A6B6
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31BEC606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qVLpba3g
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso5532005e9.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 00:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796978405; x=1797583205; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
        b=qVLpba3gsU+dUQbgOYfsuvX8zHmiftE5nNsH6FMoZpgeoXAaG0LABadVL6KCke6345
         RJFWovkU/tzoJtn95z0MJJfd3agiHPhhEIfaabVFBR5Tc+bOcRQ31YjVrmfIQzAFRSG/
         BnDfktTZt72eZ0SHjqotcxRLD2p8kepwLKrVt4UwdqP3LeKqfgWun2uvcbaiXuRKVZ18
         8XlKWOGWoGNGRl9KcJ2/7QqKrd2FTkxHP4qn+Yd9U45/bwdldH/yu8v/rxgeTxTnWZDP
         Jl00vKnNuiMuAK7jHoaTeKFtVzPg12Q+Ly/Zw/H2+JgimoDN1MiyTC8/WKIh7rfNJTM8
         BRFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796978405; x=1797583205;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6G9GyjV6fVt7gDQ/ZvtAtcKpzpQoaI4/KuGyZVXCS/Q=;
        b=ZZeU0pVnu7eZQxA4mBAg2YYHHJnHg0Ts7qOSVhN8/ZN/CRMqScK3u05DToa36nAR/J
         j3hSw3sVe2xBmApSIs1Te4pYFKxkXnDoZHGaPYCzab33QAOED0fZ3VRbFLlOKQBnovEV
         hMftgdYL1wcDuCeI5Kl8fWIfHS4J+V5MP9p22gvAP2kvzI9GIq07Av4oCcgnZ7uDIlVE
         fx6o3HBXZgxtyP4HEi147pW+GHyVX2CCbK/zWUjeggsTcUeeRZDvrWeWyDo+OwzQ9gW0
         Mhexo6BfyZJfQ5voTaMqbPyGvoxxMd4WOXchzV1tcDkJbDwQ1Cf5ikhjZBSo8KSGT4WI
         u+SA==
X-Forwarded-Encrypted: i=1; AL+hErGoqu+alBqtbuRfGhgtRjEFrMvwVP40yHFKERAmsmMkqZ/V7vm2/jEggwAYOENqEc37ZZa/S6kC14w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lq05O3dwCTnEZlpgC0teno8FrnlvxSTWbP3jY3D/WwVanZv6A
	1rsQu4cUUJHff5cJYBFBv0SbmICyJGhWdv6olUxBzg97WM/YOXacYPNJ14xDZVquh+Q=
X-Gm-Gg: AZFdTZeW1kY+Xc6zyYMUAE3/eFNuaY3DmBx14shYrgUHFSgg6GKJAv358XS5XcrAUwt
	cs9OU0pbo7zdB/VUk9Ns5yHq/ehyCPAdBI6buafDCs/mOKJAZKYY2hr1MNhY9hIlCd3RQC9trSS
	3F61/5R0SR5OvNXjOo6FUYO2jfCwaqLW0BGvTxZOOhW5jE/iOMGn6TYMzr2e6YtojJ+nbVIC1ac
	7Q0lgJ+Eouu2R6zSxqYWnHoFrCsUBhfrhv2vbXpKpSl14IN8NsoQpKeg+i8xysNqtXdVNPQbRvk
	oF2FKFN40mAkd6H9jFdCg4YBQo4M9fDkS/lrJhN1gueLIx593Qvkcn9pquR0Bba4pwGkfPVSfZ4
	iNgPp2d4Utq2kNqjzu5fEX5enTER16BOXptT8yBc90r+9fK9JjDPHYXjeNBnHwIF1U4HIywIJ3c
	FVGIjVuJSNILLhia8KcoFE8qG8aUHeeOUDTf5qAK7v2+GDxGzJMWPl0ctCtYF3sHKnl5X2f7/hk
	POJHJitUfpTAMrIHiXuPRncIW+GFAgXzyksY4/XBjve0SHo0b2CeWdERLXEgY73XBQzAlktX6IC
	Pc838FP9tpoXnWssM2uvWrxeh2NmtBS62vlnn3K2BCtzL94Re0wL8j0pxFkvgyg0xEBGeaiWnr6
	tBXINJ6V0S7iUKF8zM14+C5w/sKeu2cY=
X-Received: by 2002:a05:600c:19c8:b0:4bc:78e:3a70 with SMTP id 5b1f17b1804b1-4bc27beeb0dmr31896075e9.34.1796978405517;
        Fri, 11 Dec 2026 00:40:05 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm34949955e9.0.2026.12.11.00.40.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 00:40:05 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 12:39:37 +0400
Subject: [PATCH v3 6/6] Documentation: gpio: pca953x: Describe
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
Message-Id: <20261211-pca953x-level-reenable-v3-6-5faa8dccbddb@flipper.net>
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
In-Reply-To: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2132; i=alchark@flipper.net;
 h=from:subject:message-id; bh=GJ0lunV9+FM+Z8G1Aa1mgTAcL/BiU1xgcXHTlaop9mU=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRLb7saty/R/efqKrE3E/yuf8939/zp1sLydcc64fNns
 qYGytUUdExkYRDjYrAUU2SZ+22J7VQjvlm7PDy+wsxhZQIZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkY6xjpGDFycAjDVZscZGW41b7w8d4m93rYFE1NuTVpts3lS0bE6thCfBqn3zu4pzHmMDN93TTf
 YG6oWEvW4yFZi17RZ8XEvNrW8c5Ms05+Y9OfuJF4A
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Document how the driver emulates level-triggered interrupts on chips that
only interrupt on input changes, and where that falls short of a
level-sensitive interrupt controller, so that boards can route their
level-triggered consumers accordingly.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 Documentation/driver-api/gpio/pca953x.rst | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/Documentation/driver-api/gpio/pca953x.rst b/Documentation/driver-api/gpio/pca953x.rst
index fa4a57aa82a7..43c68defd8c8 100644
--- a/Documentation/driver-api/gpio/pca953x.rst
+++ b/Documentation/driver-api/gpio/pca953x.rst
@@ -598,6 +598,29 @@ level change at read time, and may not be attributable to a specific edge. This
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
+- A level-triggered wakeup interrupt still active when the system suspends
+  aborts the suspend, as it would on a level-sensitive interrupt controller.
+
 Datasheets
 ==========
 

-- 
2.56.1

