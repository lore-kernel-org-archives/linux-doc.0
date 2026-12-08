Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737102;
	b=WOHvB2dEexMOamsEzyQZqZvBcI4aD+G/16p66iGzVAuXaC0RSULDiU9mu5wlpC/ju+3Y
	 s9TsbOPnTjNubST8SeLHyzGwRY880PI0g5kQr4DdXnvE9EIf1QFBMFcldwn1RgmbjiS+3
	 SKhHgDQux/y3QnrLmzt03Qvgmottx+PGD1Yh3vRU8gP/TEHaE0t9T+FoH3pMGOnQCJHdC
	 moDgILg+jvRdL66MJzr1NF9MooPonTmPSXYQLjOXXzk4X2v3dKr2riFDWJizL9RUsORTz
	 PMB7nHzF+dk0oPiWqFx9NUxo5Z5Z2Mfpgi7bERSjF7uGgZPqNmkBShMiTYfPWfwuWVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
	b=ocHD6OmX188muFUqpS+yHSYTJ9XtbngTknpsgfk9r0Ui9IBdQPR1D583S9lImA8sdRQV
	 Yc7/+8msqOPRc1kWntz1hxySXw6DnY/b0Iy8g5LQ9U/Y7KY5xy3eloXo+rOw9RI7GHm7H
	 qahvs2FaUNHp1xfFX9x1CnUgKIFL0V0uIY9DLN8eYXR9pfFmhTSxmRpOoBYsvbYjC34bQ
	 nT+2HVTH+WPp8/054BWGsyfW6LObvQOCreB5BRmYR7ptALgY5HR+r51C5v+6DsP7pGRVZ
	 q9MEiOEOFu7Yjkgch8U4L1A/yhs7MZIPdcr2x2i34/9sEdHIUo3TuiMERscV3SDPh/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EFKpcJnZ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E914606A31D
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 13:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E914606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EFKpcJnZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso43385735e9.3
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 05:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796737100; x=1797341900; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
        b=EFKpcJnZ/9Y38Q9juFT19K1eRhFwgdDYzNFyBWoDyqCf78rF732MRd7Ls7FLvHILCU
         S/Q7XTsXYipe0XE5+qGAr4fKU2LYmgmxF+wFBwaCpzql16v13ctQEyRZt6CsT8ETokq6
         XmJjWBMkNZ5RzRgz/xEtVI5GPeRDgBTdUPX/z6nKYSMMMtlLfstlbL7NKc7hswzqxvkZ
         JEudfkb7nD0nJzVsy9ZvvwecVadF6MjuiXGA4E6z+2WsmgM+T6qmRK1AwIOitmO06nOP
         x7fosFQQUPbwkTbZKAhRYzit12u+Cxf6YMKIi/2wW1WHDXrxLAaCi9oIP4EwCa2u3LBz
         PoxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737100; x=1797341900;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JbXGO6l6lP6BPFMDVbTkeTftECUZAndIdB17Ewr5wEs=;
        b=FUy0EfxIE3/lGLIK0BHYv18DPta78vpnsusPusto9vOLR29Et7kmlMMuGNTwDiBdrb
         dC7wimLZ1M+dc2rnDayXOttUvv30IEf3H2QeL3OV1FeYT31qB50IhEghuxgEOJwGrkG2
         gFewK5ZExycdgQk15HohKNJNMvo8UBkUGc8SmEqq6YEwjXDlGovMcgKtw2Fc7mtrTDPS
         ft2FaafEAMZVnMDiEHxiwXwx4GCx+0WmFIvQmsRRhWodAL+4jaQkiq7IpX6gIV659fw2
         UZ+hxGBr4jGn1puLXzS7EK+uBiUoCEW4m4QLwHhRFnh5kVvWq3lO1JJ7fG9FpD/IasN9
         cGIw==
X-Forwarded-Encrypted: i=1; AL+hErG6ADJy+zlv3KrIbFbi0cDGeTUspPIp3uAUKQJOyI+iK/SRK5OSsp9pRPa1PbucYSk4eA5RyOr2dTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z91QPZuEpPx2P7spFVri5jf792yG7R2anXg9CWjLWLyOMqzKj6A
	e3ELlMBI/dYYXBRqr2P+jQGrexiMmuQueOLv7Y/GyiPgstNTx0SP60nTN6R2ACEdkrmizttNuGh
	DFLXjrAQ=
X-Gm-Gg: AZFdTZchgTR+DUHC4nzyQQ+q0UTzrHs7/SeftuP5+InapbTNZN0qaneZEioMUpEQ9UI
	G1udDjxqDskfDy/GD0LviUQ0bn2yjsqOruOhZ79mNLCwXdMZWOWqCrAgypoeJzIpU/EUn3dPKH2
	ByH2DaNyUze30gMFua8f+Pyxh3psO4V3iZiEJKE+00fHPPmBJhTmNNCcIN4YX9duLaLxq9wHT2i
	DRZEu1fgt4fvUZ6xEvimYPbU7cAnRFa+rfuPqG7J7d925EPiUzD7I2bnkfMGZwlDGsY/EjrgDja
	Xct70bqz6A1KplOv6CEvq6neJ33X7rIXLlO0OVv75IQHc00IFor+ju72ODbd/aAJCfJ80xryLMp
	Q5FN+/SyiTPJcaVeLpmjliQd7G3MLn7mCBHyUL7dMY+msZiCk+lqhhKGq9sWNSX61LgOvp+yVOR
	eElvj8qpQdgYUsABbjHnB+gYyaVeJsA7pjvjNUK6g9bzAHPVpHe2w4qN2sn3MsLKYPmlrHCgeoh
	ClxXfjILMb1AqZ8T92Q5fMHMuvBKFfCu0mKNojDjsbLg5gD4CoU67CEDXUuOqjqL4a6II/SxrX/
	91QFJt8ze9UtBGfVHdB6ESVw9zMjrzXvsuY8E8+CymTt7mQHxlOaaSWzNgvgqQGtrLAB7UsvCPH
	W
X-Received: by 2002:a05:600c:1d1f:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bbeb850fb4mr271300855e9.9.1796737099956;
        Tue, 08 Dec 2026 05:38:19 -0800 (PST)
Received: from localhost (ip-005-146-085-079.um05.pools.vodafone-ip.de. [5.146.85.79])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d1723b8b6fsm32600219f8f.10.2026.12.08.05.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:38:19 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH v2] pnp: Documentation improvements
Date: Tue,  8 Dec 2026 14:38:02 +0100
Message-ID: <20261208133802.3423627-2-u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=3314; i=u.kleine-koenig@baylibre.com; h=from:subject; bh=KUVr83BIesBkmAHv7Dsj3ol8cj6hXMr8PM0ztbrWuwQ=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGAg6YmeH/jMB4t1V/QITojGhqD8SnkuZMP2f6 uXrJegLnuOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxgIOgAKCRCPgPtYfRL+ Tsx2B/9XN0oldmnjrlhKLp34mJdOapGtxf4wVrQz2Ory9ZAdvFiS7jKZU+5ENu0tkZFTA1p/lJb le3i6wp+1N2bcUtD4r4zUPn7xJho2051WPpUQNQqrXFRTRx2f6mqs/o2QlXbK0l65VDku87nY2s VwIYrDuGUzD+3j98fQ8eX4usQhWQxUpgmSP3hP2os8RjsH107CpHQcDw5YIx+iVsJ6o0GykVIbE SKZfhhzi/6Fzgl7U77EBIzp57EK4UQuqtO2XSKJGunopA5A+AIClecWXs4mlRQ41W1EtY+yaQ1P T1V7dbvDL84xGtZUqxbKzUtRJ1dsr9S5zkF8Cx4gy+5VDaK8
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

From: Uwe Kleine-König (The Capable Hub) <u.kleine-koenig@baylibre.com>

 - Consistently use named initializers and simplify sentinel
 - Skip assignment to .driver_data if all are 0
 - Use consistent spacing to match Linux coding style
 - Fix prototype of probe function
 - s/pnp_id/pnp_device_id/
 - Drop non-existing .card_id_table and the respective pnp_card_table[]

Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
Hello,

there was feedback by Sashiko[1] on v1[2]. I understood the part

> Should the pnp_card_table[] example in step 1 also be dropped now that
> card_id and .card_id_table are removed from steps 2 and 3?

mostly (not sure what the steps refer to), and that's what changed since
v1 (i.e. pnp_card_table[] was dropped) but I fail to understand

> PnP card matching in include/linux/pnp.h uses struct pnp_card_driver
> and struct pnp_card_device_id rather than struct pnp_driver and struct
> pnp_device_id.

. There are still drivers using pnp_driver, so I guess keeping that is
fine?! And if not I'd let the improvement do someone else who has
expertise on PNP.

Best regards
Uwe

[1] https://sashiko.dev/#/patchset/20261123120920.2569882-2-u.kleine-koenig%40baylibre.com
[2] https://lore.kernel.org/all/20261123120920.2569882-2-u.kleine-koenig@baylibre.com

 Documentation/admin-guide/pnp.rst | 24 +++++++-----------------
 1 file changed, 7 insertions(+), 17 deletions(-)

diff --git a/Documentation/admin-guide/pnp.rst b/Documentation/admin-guide/pnp.rst
index 24d80e3eb309..476306ee7369 100644
--- a/Documentation/admin-guide/pnp.rst
+++ b/Documentation/admin-guide/pnp.rst
@@ -203,12 +203,12 @@ The New Way
 
    ex::
 
-	static const struct pnp_id pnp_dev_table[] = {
+	static const struct pnp_device_id pnp_dev_table[] = {
 		/* Standard LPT Printer Port */
-		{.id = "PNP0400", .driver_data = 0},
+		{ .id = "PNP0400" },
 		/* ECP Printer Port */
-		{.id = "PNP0401", .driver_data = 0},
-		{.id = ""}
+		{ .id = "PNP0401" },
+		{ }
 	};
 
    Please note that the character 'X' can be used as a wild card in the function
@@ -217,15 +217,7 @@ The New Way
    ex::
 
 	/* Unknown PnP modems */
-	{	"PNPCXXX",		UNKNOWN_DEV	},
-
-   Supported PnP card IDs can optionally be defined.
-   ex::
-
-	static const struct pnp_id pnp_card_table[] = {
-		{	"ANYDEVS",		0	},
-		{	"",			0	}
-	};
+	{ .id = "PNPCXXX", .driver_data = UNKNOWN_DEV },
 
 2. Optionally define probe and remove functions.  It may make sense not to
    define these functions if the driver already has a reliable method of detecting
@@ -234,14 +226,13 @@ The New Way
    ex::
 
 	static int
-	serial_pnp_probe(struct pnp_dev * dev, const struct pnp_id *card_id, const
-			struct pnp_id *dev_id)
+	serial_pnp_probe(struct pnp_dev *dev, const struct pnp_device_id *dev_id)
 	{
 	. . .
 
    ex::
 
-	static void serial_pnp_remove(struct pnp_dev * dev)
+	static void serial_pnp_remove(struct pnp_dev *dev)
 	{
 	. . .
 
@@ -253,7 +244,6 @@ The New Way
 
 	static struct pnp_driver serial_pnp_driver = {
 		.name		= "serial",
-		.card_id_table	= pnp_card_table,
 		.id_table	= pnp_dev_table,
 		.probe		= serial_pnp_probe,
 		.remove		= serial_pnp_remove,

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.56.0.rc1

