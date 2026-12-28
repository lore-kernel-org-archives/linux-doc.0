Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499940;
	b=CAxN6qQwAmdH6cYFPyZnsE3GaMwfoLRfaHdhY8BexIXr9ZHuGjfTWB4M81opKscqi7v5
	 Epl86sepd3LXKft++kaShX5M2fy5aYZYaItxhvg3VyLRTCe188Msft+o5od1GFgn/eevy
	 btJQQtb3fFfUFOyVxKuDw/v5ouZy8WuBBecTlSmR0TF6qNHZ4RCOgViIEHqMq0+YAIJLR
	 aFWDdl7KBtglR3G+om2L0ex1SRufvQ7m0kxFTuHLEDrtK7dAWcvmD1bbQbWcXfsH2u0+D
	 ao1KA9SRmGPTgrU6zvgTyPmSF8S1KFE5CCODBV2ZaRDXz2vrk9wKgg1a+gX1TfjnABw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
	b=D0OM3pUqbTpo9EjpgPGLY2tcuqDBycgYBnHMQoiXwOwfts15rwFxxh3qJgIFu4gfU3fG
	 oi0qZZ4A9r1G0YBSbvlDnrkEpP0BHkyKxmYw6ZKr9e1+aTxJHLcpyz7IBfKw2i/e+VP/K
	 9sNwsT1lK7c/ZFMQitd84Hk22JJKEIio1HQVqU5dNbrex1MT0hLIWalOgVwAdnwc4xWug
	 e1bIo13DWaWhzsHXFbnvGWw7NRDXiLNO4clLuEfyJA0IoQ0zL3c4edU7gPdsnhwwP4gxL
	 TNP6O8HECXuWj87HlfDHWsGFjSFtqvlni5ZNU9AZJ7t8+GKo+40zwrONQ+R74+gM0EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbp7VRPK;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4D1606A330
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 23:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hbp7VRPK
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so39767035e9.2
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 15:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499938; x=1799104738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
        b=Hbp7VRPKQiYm7T/5qUW9KAup5jC11f9s6yKkWyG77WytndLeVAsYTnhkwS+zI2Y9Qm
         zAfeoSmn9524TfFmYLtZcwwGf6gBe48/FB4NI/kOuNnGTSqh/Z5bg46dklPd0VWDXIFs
         c2Rv+Ont/XGOyq0OLoAw8Lce9iubN4ABcId/ojd0hYTDhmkO0cTWsqLGVL0IP/3kn0zt
         pUXWTeNhHkWa16UCTeG8WWdfz/8xOc9MeoDmTctaJinsLvjbjPuFOw60xlmIHcCTtxsy
         xawmIxNoY6aUiXRmt+IQZ2+CfmNoCDwx9C064FcSVOgnWzD+KUEE3GdwxRH9ea6bQoGi
         rDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499938; x=1799104738;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqEBagYaWKlks8EAFilOU0ELOts2Z9ryIaNBp5oj8yw=;
        b=Jwj0y1iDEvyX9fX1wDpIV+MMxhavp8IjII9WvVqtQJ2x3p8lwY72NCJqxjclFCBahE
         Xw8IVkeATuTofjmxIbaAobrwlaZ9TdoCuZzPmOot69DNMYLz2QeKRsq8nS781jB7yZrB
         F8qX/6+XnVkJuKy8zu7SJ55rh9vG1lTZl+N0+2gC9Ox9tpPYg4SQPfqOrd8L0C5WrSu6
         +Jjpg3ewbZWQxjkHeuX9geOCYZEjgCHfhYwXBehEFGlHj0cGwPFThNqZca21FB98NJT6
         RCiALrowN9iAXm65F52UBoYnoNwyDd/eIXtUalqTeoNFwaQftA9dRQ9jtmriQ29Za6Vq
         Wr8A==
X-Forwarded-Encrypted: i=1; AL+hErEs1NCR6ULolIPZuScqt6QmtwQe4b3RdPda+LwBFWzcV26R8JT9GGqh92jvpfk9NVsxXay7Npto7/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE82JQW7Yp1W/fk2CCDFdc2pxfBgL3JEJmJk1RHlcxFiErCs/WD
	U9f9OWz7JDxxaj9LaavuKp3I3jopl4B54DM8p5JMUVMcYjTaDGXF2vgtZLvnCc/Me0I=
X-Gm-Gg: AZFdTZdEw5eoolDOR5HLhImEccbO6BTXD9lUugi7I3lxiOn3Mu6r0eFy4zzcx4ycVs4
	XicODCUqFGIu/dZRdzsaP/wKHbwpdu4JkHQB7rBVJXhdeuh7qNmq74cbiMC/gTaM3bltsRj7GOL
	MpVxmp3zDPgogNBTKVgac7+oVUMBFy3xxW6zVFVbjW2+YpYAZz5MvO1wYNDVqI30sixK2E2IgNT
	gTFQd5MVkBEvlbi7kVhnZd76Lo2uFKbUwY/clrc7T9mAPfZn90T+nBbt99239YI0k1oZAu9ksXB
	ZMYprgjcxlhrjweh+yhqCRduqluK4RxE3bcKrbQ60H94lBDGTqCUB/xFEPLyJB04daWnf4xMZmg
	UMIRZciw4pE1jgSrqzr5vXOqgdErvAv6s2ZyG/kNSMyuSIuzzOrUAKePgki2JWN4GVD9mhvWTof
	Kog4Rc06z5w4X8PBNC5WEphGVf0qoUVLBH1kHtSW4be+d3o7d9Lw8JBdobBvEqOQeiAR67BLo+N
	LZjO3jLaOtE10jjoDIxvZFraKI8uaOiwv1ubRBxyILuwDLLnZ6KQyAZkAkEZHr7OAkA+0tGrpK4
	i+C4ZzTV4CmcnDQ10t3sYV2eXM7DxIeM3+akrrkchPcPbyhQHvWMCEb7X2kLEi2A1QTXnr/rvGG
	IgJKXC8T6PBk/YDMVTk2Sb4dXbov7XCxzQI5ekWojxb5nsJXlDThAtK2+n0Fe2wkTOSxbBtYQJn
	MtDVLfJuE=
X-Received: by 2002:a05:600c:474a:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bdcf8b0ab4mr372832475e9.23.1798499938127;
        Mon, 28 Dec 2026 15:18:58 -0800 (PST)
Received: from Lenart-PC.local.wgn.si ([2a00:ee2:300:4d00::b27])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm732908965e9.9.2026.12.28.15.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:18:57 -0800 (PST)
From: Lenart Kos <koslenart@gmail.com>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org
Cc: "H. Peter Anvin" <hpa@zytor.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] Documentation/amd-debugging: Document gpiolib_acpi.ignore_wake
Date: Tue, 29 Dec 2026 00:18:53 +0100
Message-ID: <20261228231853.88852-1-koslenart@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The guide explains how to find the device behind a spurious GPIO wakeup,
but not how to stop that GPIO from waking the system. Describe the
gpiolib_acpi.ignore_wake= option for this.

The section applies to S3 as well, so drop s2idle from its title.

Drafted with the help of an AI assistant (Claude).

Signed-off-by: Lenart Kos <koslenart@gmail.com>
---

Notes:
    Changes in v2:
    - Fold the text into the existing GPIO section and rename it (Mario)
    - Clean up the commit message (Mario)
    - Shorten the text and reuse the GPIO 59 example
    
    On a Lenovo Legion Pro 5 16ARX8 this option stops GPIO #4 from waking the
    system. Tested with S3 only.
    
    v1: https://lore.kernel.org/all/CAFdvZNtFYLX4_=T6d3LOdPwQXGjrVAe9Ym6Th_ZMtc=sL1cFMA@mail.gmail.com/

 Documentation/arch/x86/amd-debugging.rst | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/Documentation/arch/x86/amd-debugging.rst b/Documentation/arch/x86/amd-debugging.rst
index 6ebb3c862..fcfd8cf04 100644
--- a/Documentation/arch/x86/amd-debugging.rst
+++ b/Documentation/arch/x86/amd-debugging.rst
@@ -74,8 +74,8 @@ needed.  These commands can enable additional trace data: ::
   # echo 0x0800000f | sudo tee /sys/module/acpi/parameters/debug_level
   # echo 0xffff0000 | sudo tee /sys/module/acpi/parameters/debug_layer
 
-Spurious s2idle wakeups from a GPIO
-===================================
+Spurious wakeups from a GPIO
+============================
 
 If a GPIO is active when waking up the system ideally you would look at the
 schematic to determine what device it is associated with. If the schematic
@@ -131,6 +131,16 @@ to determine what PCI device that actually is. ::
 
 So there you have it: the PCI device associated with this GPIO wakeup was ``0000:c2:00.4``.
 
+If the GPIO should not wake the system, its wakeup can be disabled with the
+``gpiolib_acpi.ignore_wake=`` kernel command-line option.  It takes a comma
+separated list of ``controller@pin`` entries, with the pin in decimal.  For
+GPIO 59 of the AMD GPIO controller: ::
+
+  gpiolib_acpi.ignore_wake=AMDI0030:00@59
+
+The ``_EVT`` handler of the GPIO still runs while the system is awake.  This
+works for both s2idle and S3.
+
 The ``amd_s2idle.py`` script will capture most of these artifacts for you.
 
 s2idle PM debug messages

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.98.0

