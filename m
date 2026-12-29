Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548184;
	b=meDsLxr2KBKx7Yfd2FkLml2Zc2TYnTOLw+Y9h/y2K4n/LViQWm/B/6TCXx+Z1aVqQtHL
	 UjWOXl1wqvGdK72/PX6CNZMLHY/1n4yOIis6qk/eLWfQ8qrBkw0Mu8VTD5ifEbnlI/Qg7
	 mfF8BGat25frNiHWGXzNNomTwhF4LzziTVEsF2Zl7C2YUYMB8yt55WZNLhMQ7FQQC39pg
	 fr3syn/7w33bDntLrl6g4blD4GXChPmmrgPH8QavzWKdufnGVDp3t1rjsrJuXAzuAbQ6o
	 QhvEnkfb0KWC2l2HJJWP3mM8Jp4TVK1u0XMkRK6I60gIWO6df6ZO9P/K/uYXwS26JPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
	b=FEBPTOng37V3dtSMR8Xks9knPKc0p0UEKk22tzuxAq/WNUaCXd69QTQ8OufrFJcM5IpG
	 rVk/wFq6zSQvjMulTropMEYJFriOb3sni81j6qXqwgxg7L8V8uMZmLISJh5W3rkLCLEFC
	 OoVtPyOBxrlJ/9ma0vIRxuQfr9+dOIDuoi4uSI4bvfaHWSn5B5SVGA4ZOT/6FfBh40PEJ
	 jBfHv0mNvEkVeGmUiIwNYlxi9PW7bDk83cyJ/HOOFRv48cXGWPpJQcXVN8pNAv1qDzU+K
	 x4VDWEGFCi8tudR9eJp0jEDiOj4eMlMGxijttvlbD6QE9rEr54yZvy/bRt7tRxZOEMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmtA+DLO;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF6E606A31F
	for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 12:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wmtA+DLO
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c5c708750fso3527656e87.1
        for <linux-doc@vger.kernel.org>; Tue, 29 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548182; x=1799152982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
        b=wmtA+DLOgRS/3/+ZS88BmLiKv1NAbjnEoLJgD3cNv9FQdKkG8kEDrmZLCNh+OVdJmg
         r1z15AMxLjffOKB/Rhp+kBGkBDFxFwY0POn9dWTxpvAC7ye/S2WoRzYuOf83wTEa22/L
         4FF3cGTHomwtxw07hmvn3ruMynwYk20vdp5YgM9UrHoV+lNRo4MUbxAJ0YRSio9CV5rK
         FToNntVsnLwg5eLlHSheWusSlvWL8V06i5gGHwVSsqifWWyBJIPZPIBFbNJuz32v87HW
         TpNRFUEZF+sdOlkFnM2RkBzB6s5bectRJz5/d3OAd6e1wbwhP4s6zvZwInMzrJ8h4EiM
         PzKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548182; x=1799152982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CqAvHaXCVsQHjtgOSFayrbpHJiEQ+1k6m2VvKBwonQE=;
        b=zeXk9gUKgafz3aNV9eLWPv9klJYflWX/Yo/Q5xxOgwDSIaCnIhNZTpmtwE8yOmrBMh
         pJ+xYEzhUBq+n8qYCe/l+Lh8s+HGzVdXUhqJugfkVxJ/KbBmwNwOlcRPlBHj+Tj3KWsa
         yNUVuCotfYNSp1A0fA8m0Detx5oTLGRGgrr4vx1pd7btHYahoFml6zMAMXD3/9IEejlG
         n9ExdQLQ/EKcJhSdrHPlsm2WQWqdsNkYksXQIXaIY4hJLr+5XsupTbYSaCXlp1XVYfnL
         7zJV+5e+nznyoGVEwRc/7NSFnpr4PPnr6mv+aCsm6Wu9F3mbyyvRkiDFXfVj32mCJEwt
         aSOw==
X-Forwarded-Encrypted: i=1; AL+hErE5etO5TTl8Qoo4U5hGkH2qMHVWpE8Fb9rOWVI3+rshaGRQp8tx7mAFh/sSaNJZKcjwwZXTmETidxE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZMZfmOnv9dKTmATEiQJQKsVBYc8CC07dB/P07v5AGIOemp0z2
	2WUgdTM5m5rzJ4SjTRGPaWeFiMrKJEOpVYzwtxIdRPoQjhttlC9ED8fq
X-Gm-Gg: AZFdTZfIGcWMSx+8M+gXK+w7EZJTu/b8Kug+zNsnksTlSZEpt0AUf2/NwQLcy1Fhhr2
	aas2UOsozRv2uuePIXUdHlKUQc3A3npWpWmsJNfGsjZXuNxUtXSB8L03w/88ckjEjY5mKy9U1Bh
	NzUkQikrHb9543palgr3lIs6ZaNaytXZbEufomM/ixtcD3gi2HSkfEu+LsKPjOs9I1PQi0zxcKc
	S7OnV8lUDuJfusTQ5GzsggkL3Ynrbjyfqgq5mDes1NQmvbC78AxzfPqMpJ/u8KWJOocHy2BW0U/
	oVpLMviWC9vQNijaXMIOVOyIMweJcza3Caj+p0KqG4OP6SYkoQZZqMXrtNRIAipPRfn6/GfvwXi
	zLSlvtiBK+SWTk6tgE/pt9e5o32m2bHxQE2fiSjafinPpnRzPGK1W9Aorq4t3HV089fdEYsiwu1
	/nO/C+fiz2K3X/M1z0LsCYa0FW8xnkA9sW7AHhALJQMo8UxkKhDKZRUCpbwOPD9LC7sqdZ6nC32
	+0prHOBF2Sr8gl4QJ+itaI28KTBcVmJC8UaSDDI4MVYT70mgDdE+REKE6+QvG1smbzjAjjCnUkE
	OrAO9AJgnv1lb72sOTaGmfklqT8LSSjeG76rqA60BE2kfh4=
X-Received: by 2002:a05:6512:3a8c:b0:5c1:5978:863e with SMTP id 2adb3069b0e04-5c5a40138edmr8022496e87.61.1798548182151;
        Tue, 29 Dec 2026 04:43:02 -0800 (PST)
Received: from pop-os ([185.229.191.36])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5cef219dasm3266557e87.57.2026.12.29.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:43:01 -0800 (PST)
From: Dmitry Bulakh <kudras3rdev@gmail.com>
To: intel-wired-lan@lists.osuosl.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Subject: [PATCH iwl-next] ice: document minimum Rx and Tx ring sizes
Date: Tue, 29 Dec 2026 15:42:25 +0300
Message-ID: <20261229124226.74812-1-kudras3rdev@gmail.com>
X-Mailer: git-send-email 2.53.0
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

While validating network configurations on an Intel E810, I found
that ethtool -G rejected a request for 20 descriptors. Neither
ethtool -g nor the ice documentation provides the minimum ring
size, making it difficult to validate configurations before
applying them.

Document the 64-descriptor minimum for each Rx and Tx ring and explain
how ice rounds requests up to a multiple of 32. Show how to query the
maximum and update the section title to cover both directions. Keep
the old section anchor so existing links still work.

On an E810-C running ice 6.12.105-tk.373-default, ethtool -G rejected
63 for both Rx and Tx. For each direction, ethtool -g showed 64 after
requesting 64 and 96 after requesting 65.

Built the networking documentation and checked the rendered section.

I used Codex to review the ring size checks in ice and draft the
documentation and commit message. I verified the behavior on an
E810-C using ethtool.

Signed-off-by: Dmitry Bulakh <kudras3rdev@gmail.com>
---
 .../device_drivers/ethernet/intel/ice.rst          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/networking/device_drivers/ethernet/intel/ice.rst b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
index 928ebd6c8..9acc941a3 100644
--- a/Documentation/networking/device_drivers/ethernet/intel/ice.rst
+++ b/Documentation/networking/device_drivers/ethernet/intel/ice.rst
@@ -1197,8 +1197,18 @@ optimization is required, we recommend experimenting with the following
 settings.
 
 
-Rx Descriptor Ring Size
------------------------
+.. _rx-descriptor-ring-size:
+
+Rx and Tx Descriptor Ring Sizes
+-------------------------------
+The ice driver requires at least 64 descriptors per Rx or Tx ring.
+To check the maximum ring sizes for the interface, run::
+
+  # ethtool -g <ethX>
+
+If a requested ring size is within these limits and is not a multiple of 32,
+the driver rounds it up to the next multiple of 32.
+
 To reduce the number of Rx packet discards, increase the number of Rx
 descriptors for each Rx ring using ethtool.
 

base-commit: 2d73360eb25127100aa6067cec588800b6b83b67
-- 
2.34.1

