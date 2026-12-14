Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259291;
	b=Zcssiq9ABQqAj3mp0b7zAF/5qV0cuZLbvpLHcBJ7jQP5XTVZKl5YUVZP9y2IU/4f5r5o
	 fQ1Umy/sBNC46FWPvTCvFsReNJ/TlwN/eltroSI8hAoZEVXaRIxZJuzRrgqHLak7fF4u/
	 5xSjam2hvOpoN0xt69Hp54Yhg7nUWaxqPBGnh0gF9jwlN7au7gFQ1XUnzxSvkd6VfIk2R
	 /tM7GbUOa5NjFK9vbB9R2exjfCLeq1HCdUJFo0lafj8/xPbnmZ2OU85cSflxalao0ssbO
	 xwQlzA0GF7hunM4IIHe/w62ABONzZ7M7RH8AbJFuRI5ccG5FyYUbBm62Rdqft2QHZbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
	b=uDuOek2m/9s3P1ZVsq9SJJ+Q+2VYuPTRAOFoawqeO/YmoyNWJGhAjgTHDwvgUmabgZgw
	 X71GXWmRAIupROIowbvRzbwtigW5AWjpteHPnRBtJsqUpAHHKppYdf+Cz+CZ4WjDkNXvZ
	 YqopXFExSbFz1CJLd0wDs0MlA3NNEzLl5fFecIktKfCGSYlU+az/OU8b3boxRyeeJqa3u
	 MuSWyI/DLyj17R4TII4855b8oQ1SYdizRriNvxXfs3DHuR0sUodii4pcO4X7C0l0s15by
	 rELEw3KROZ4rqL2DVtsqzF/4i5zgTtvHv9jqie1Ei3EBMeoZUzrMBN74Rzy2k6867mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="E0/3mBGK";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AAE606A329
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 14:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=E0/3mBGK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2301006f8f.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 06:41:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797259290; x=1797864090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
        b=E0/3mBGKmF3T/8JqW7xtD28S7RQqIG+hVlzkE7cEc3fYLE1DxXKZgw7qVozqZ1ylS3
         j38mOwE6Il80ufh8GhXpGgC8loobsaNXQ2/auc1soElT/GP+4zHTTGhkA+4vlJNZSBiq
         +lRHcMMy76Xx0hWETkWbL4ipqS8Garnh7/mN2upNYNFyM5MTGduB9nnkdI8SiyPq8pmo
         t3sEsmpmsaSpoatCIJrhTiQ+MhSjoCf7ChVMFxA9lN818PXbLwFyQVd2kk/v8pvxad3x
         ig25CroewkMPe4JXHKO9EVI1J2BeAwzmvx/JB+eOOsN2vLlhud4413VbxUmUrp1tcwC0
         bBGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797259290; x=1797864090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFh8x0O48sbDY6XTcweZVHxXEFndulkFQ/8gowOUg5I=;
        b=ZVtHiK3XSiImEfYW3VOLsDaLbfN/JQYzzDienijKnF1yjfooXahaOAAuw2ZTLqk8eZ
         bubn3NpGBzaZYPV1ymi4B7xKvmWflg2ULLNens0hBau9ENqrBIK3xLTeuZBtoxcf94f5
         UQxHdIT++T4Uy33ppnkRP0nwNpQe7GcG3tg8S7T+exAHKrgnRF9BymgCTrMbM+YUeb6U
         ETb2cWdGTv6qNqPH3+a/CoQv2R6OJRkOhSpciSCBgFe1t5Gr7ywb/gNoBKQrIVL4DluB
         xd2nN0yRdgjNKGmaBcs9z6NeGytlb6AEZFNRU9GSbrf1dcqqgcfeeATtjkrew46c8kC8
         sMDQ==
X-Forwarded-Encrypted: i=1; AL+hErFVubqScVrNvLPFVpcp6UETJVGc4o7eqI0gU4w9Wu9nKU+f/ac0EpCKC2VbmakuXsM1vkuyBWMy7KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAH/sXvdhgZmOPrsYWiHjaOggWtqoEEzhHU/3kUZbS5vYUJYBd
	ubqa88LCQRlxFm/Nsfq7zkNw47AgcjhHO6i2GtOOWTnr0vrxjptVbJ1oXYVWwXiLoIc=
X-Gm-Gg: AZFdTZerRgdm2FDDJ+84PiXJAf+XLqeUfWRdgNFxGT3sU6+Phgqk1kScR+L+mXN7vVk
	BbBcFqLkZZBMUNvSm2JhwYqREiMh9j9j0n7X53ds7dm+vjI3gPmaTsC9fnlH188YHyyaxrQzDl/
	jQmBRcX+r7oJMH0Zs1YmvYzKmC9QdWZ6fomqGEaPgVOBTyiB840hf9I6IvT6jcA7afC0Omux0S7
	8fh4vc+N43mQeiTq2Vi9gYuAilDwkazjfzmG3sW9JlQ5vq5dVxAo63Zqt8tK7cInUevFspMX/Qk
	UD49dedFNR0GcM/ZD0ps9rxZ/elv0sydNQnIQMmmHAAm4E9Sb5O1Qo+JAkVxgh0fHsLKhUhLAcY
	5cMa0Q/XvhPoyXWm3sXjo/XFLf5kHissgvKqPqXcxQI849ieyQdPlZ1iCjQNWHh4n/7ykswQwwn
	wR55mI0E15v7f6BuQtBPb1uVeihBEr63+ZYqS0xpnTCtc90OJXUEIOpa07YDEwNV6jiHNxuR0Ho
	okOP7ly+YVNM+KmZMdcCIqqX5vz86+Sevhp7rcaY3k9uQd4lvy1Xzaj6Hf8/cewB1OG5zKO83iH
	NZ6EDaqGQ/XKF8NehRNY5rYWEcRXJ9LCLI5Dh6YGruJ2CpmRAiugF6o7Ahr9OKr2RZf0vTOvjGb
	PWBz4Px26+i2JK9/TJzTEWYlLBOBysfPAGG5S6w==
X-Received: by 2002:a05:6000:2287:b0:4a6:8012:197 with SMTP id ffacd0b85a97d-4e55710033cmr11658471f8f.2.1797259289606;
        Mon, 14 Dec 2026 06:41:29 -0800 (PST)
Received: from [127.0.1.1] (2a02-842a-aa82-f701-f108-e3a8-38fb-79a8.rev.sfr.net. [2a02:842a:aa82:f701:f108:e3a8:38fb:79a8])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm10951910f8f.51.2026.12.14.06.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:41:29 -0800 (PST)
From: "Julien Panis (TI)" <jpanis@baylibre.com>
Date: Mon, 14 Dec 2026 15:41:05 +0100
Subject: [PATCH 10/10] docs: hwmon: lm25066: Document the LM5066H1 and
 LM5066H2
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
Message-Id: <20261214-lm5066h-support-v1-10-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Zev Weiss <zev@bewilderbeest.net>, 
 Potin Lai <potin.lai.pt@gmail.com>, 
 Robert Coulson <robert.coulson@ericsson.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Kevin Hilman <khilman@baylibre.com>, 
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 Guenter Roeck <guenter.roeck@ericsson.com>, linux-doc@vger.kernel.org, 
 linux-omap@vger.kernel.org, "Julien Panis (TI)" <jpanis@baylibre.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797259274; l=6335;
 i=jpanis@baylibre.com; s=20230526; h=from:subject:message-id;
 bh=WfDaxKq3eb2e/CKDKCuag7lpIjwLIqkBjl48aHH79ks=;
 b=U3GwMK37U/zJFxH0yYKInxkNWPcZiD0mtw37ChM4mSqv0mfilcoGePPgaoUvmTGdaOZAD/IKd
 fWfELv7KIuGCxVKJNaL2aFMyFxcKjaiixh1rUeVVXD4EzYC59HAXUXN
X-Developer-Key: i=jpanis@baylibre.com; a=ed25519;
 pk=8eSM4/xkiHWz2M1Cw1U3m2/YfPbsUdEJPCWY3Mh9ekQ=

Add the two new chips to the list of supported devices, describe the
additional sysfs attributes they provide, and list the manufacturer
specific registers and commands which are reachable through debugfs.

Also document that the driver assumes the default state of the CL pin
when the current limit setting is not described in the device tree,
since that selects the telemetry coefficients.

Assisted-by: LLM
Signed-off-by: Julien Panis (TI) <jpanis@baylibre.com>
---
 Documentation/hwmon/lm25066.rst | 103 +++++++++++++++++++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 2 deletions(-)

diff --git a/Documentation/hwmon/lm25066.rst b/Documentation/hwmon/lm25066.rst
index a2098eb24090..31720ff1cf26 100644
--- a/Documentation/hwmon/lm25066.rst
+++ b/Documentation/hwmon/lm25066.rst
@@ -57,6 +57,16 @@ Supported chips:
 
     https://www.ti.com/product/LM5066I
 
+  * Texas Instruments LM5066H1, LM5066H2
+
+    Prefix: 'lm5066h1', 'lm5066h2'
+
+    Addresses scanned: -
+
+    Datasheet:
+
+	https://www.ti.com/lit/ds/symlink/lm5066h.pdf
+
 
 Author: Guenter Roeck <linux@roeck-us.net>
 
@@ -65,8 +75,11 @@ Description
 -----------
 
 This driver supports hardware monitoring for National Semiconductor / TI LM25056,
-LM25066, LM5064, and LM5066/LM5066I Power Management, Monitoring,
-Control, and Protection ICs.
+LM25066, LM5064, LM5066/LM5066I, and LM5066H1/LM5066H2 Power Management,
+Monitoring, Control, and Protection ICs.
+
+The LM5066H1 and LM5066H2 differ only in the number of gate drives and are
+identical from a PMBus point of view. Both are referred to as LM5066Hx below.
 
 The driver is a client driver to the core PMBus driver. Please see
 Documentation/hwmon/pmbus.rst for details on PMBus client drivers.
@@ -82,6 +95,15 @@ details.
 The shunt (sense) resistor value can be configured by a device tree property;
 see Documentation/devicetree/bindings/hwmon/pmbus/ti,lm25066.yaml for details.
 
+The current limit setting selects the conversion coefficients used for the
+current and power telemetry. It can be selected either by the CL pin or by the
+DEVICE_SETUP registers, and the state of the CL pin can not be read back. If
+the current limit is left to the CL pin, the driver assumes the default state
+of that pin, which is 25 mV on the LM25066 and 50 mV on the LM5064, LM5066,
+LM5066i and LM5066Hx. Boards which strap CL for the other setting have to
+describe it with the 'ti,current-range' property ('ti,current-limit-microvolt'
+on the LM5066Hx), otherwise the reported current and power values are wrong.
+
 Platform data support
 ---------------------
 
@@ -137,3 +159,80 @@ temp1_crit		Critical high temperature.
 temp1_max_alarm		Chip temperature high alarm.
 temp1_crit_alarm	Chip temperature critical high alarm.
 ======================= =======================================================
+
+The LM5066Hx supports the following additional attributes.
+
+======================= =======================================================
+in1_lowest		Historical minimum input voltage.
+in1_highest		Historical maximum input voltage.
+in1_reset_history	Write any value to reset the history.
+
+in2_average		Average measured voltage on VAUX pin.
+
+in3_lowest		Historical minimum output voltage.
+in3_reset_history	Write any value to reset the history.
+
+curr1_highest		Historical maximum input current.
+curr1_reset_history	Write any value to reset the history.
+
+curr2_label		"iout1"
+curr2_input		Measured output current.
+
+power2_label		"pout1"
+power2_input		Measured output power.
+
+temp1_average		Average measured temperature.
+temp1_highest		Historical maximum temperature.
+temp1_reset_history	Write any value to reset the history.
+======================= =======================================================
+
+The chip clears the minimum, maximum and average registers of all channels in
+a single operation, so writing to any of the reset_history attributes resets
+the history of every channel.
+
+
+Debugfs entries
+---------------
+
+For the LM5066Hx, the manufacturer specific status, configuration and action
+commands which have no hwmon equivalent are available below the debugfs
+directory of the device. Register values are read and written in hexadecimal,
+action commands execute on any value written to them, and block reads are
+dumped as space separated hexadecimal bytes.
+
+======================== =======================================================
+diagnostic_word          DIAGNOSTIC_WORD (E1h), read-only.
+status_mfr_2             STATUS_MFR_SPECIFIC_2 (F3h), read-only.
+
+adc_config_1             ADC_CONFIG_1 (EDh).
+adc_config_2             ADC_CONFIG_2 (EEh).
+alert_mask               ALERT_MASK (D8h).
+bb_config                BB_CONFIG (E4h).
+delay_config             DELAY_CONFIG (E7h).
+device_setup1            DEVICE_SETUP1 (CCh).
+device_setup2            DEVICE_SETUP2 (EFh).
+device_setup3            DEVICE_SETUP3 (F0h).
+device_setup4            DEVICE_SETUP4 (CDh).
+device_setup5            DEVICE_SETUP5 (CEh).
+gate_mask                GATE_MASK (D7h).
+iin_offset_calibration   IIN OFFSET CALIBRATION (F2h).
+oc_blanking_timers       OC_BLANKING_TIMERS (E5h).
+p2t_timer                P2t TIMER (EAh).
+pmbus_addr               PMBUS_ADDR (F7h).
+user_data                USER_DATA (BCh).
+wd_plb_timer             WD_PLB_TIMER (E8h).
+
+bb_clear                 BB_CLEAR (E0h), write-only.
+bb_erase                 BB_ERASE (E3h), write-only.
+fetch_bb_eeprom          FETCH_BB_EEPROM (EBh), write-only.
+power_cycle              POWER_CYCLE (CAh), write-only.
+restore_factory_defaults RESTORE_FACTORY_DEFAULTS (12h), write-only.
+restore_user_all         RESTORE_USER_ALL (16h), write-only.
+store_user_all           STORE_USER_ALL (15h), write-only.
+
+bb_eeprom                READ_BB_EEPROM (F4h), read-only. Returns the black
+                         box shadow registers, which FETCH_BB_EEPROM loads
+                         from the internal EEPROM.
+bb_ram                   READ_BB_RAM (ECh), read-only.
+bb_timer                 BB_TIMER (F6h), read-only.
+======================== =======================================================

-- 
2.43.0

