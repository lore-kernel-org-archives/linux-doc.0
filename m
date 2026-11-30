Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056249;
	b=YV8XLIDLi9E8/6r01+v1eAam7qK+bKwiAYjUJKu1r6zc1TP20Y3RSutBXrUHS2Cf+N0U
	 eWXMCaTtmTfsbC9lPFdspEkbdYoVtGVH+6oncP+77pnNoPoWJFe9TIpLLEVD/mjg7UC8N
	 VAj07XZ/fFyzAZheod2BsH0ZHcn9UasfcUTo5xqQm/kOWPfVmk38e7MZW4WuW7zXTuuEW
	 dyYbeQaVEatfePkgSIeMVXoP5c1Waht8dn9VCCaQHjXGXmDXKBqL6NmVWIFzmrTcDzOo6
	 9R6J6l5SWd+acRD5roFx5myzG0QkmF8EGnfoB8W/Urmi+s4bKV/RBV+1Eecb/wDKdyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=fHOa8+yjA7m7vFBlN1Y54aO6w6VDdPvV8nCjZU1NDiw=;
	b=FrsqF9YrFkRpRg50TYLPVsElX+KOmzeDl+iztFRtvFJj2uFeA20ixjTVq0Q5DUl0Hh/7
	 L+Q/Y0PHQMGtlnWBM/vxfZWPlAPThOUM+wyUD7dj8EeAW1KE2dlikuHMS8OC56lkxmRWO
	 IKmsg32gu8y5xgS2wT3CWHlt3fymi7cHWTIOlXAWHcMkUk6lnFq+6Zvspj9DkCtfCUGWA
	 V8SUpUozbrxk1EJIXw+bYiduqAG5gDK56Hh2VIfLz2qpSLsfFq1sWi7KUKscN1zhghOzb
	 pRw63If1JE6XIKPqcEqXlURosXz5VZwSrPtn8nv7YFdXppgd5uACLt1mpzZeq8l2Rbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Hovm+172;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B15606A6BB
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 16:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B15606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Hovm+172
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so92601905e9.0
        for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 08:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796056248; x=1796661048; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fHOa8+yjA7m7vFBlN1Y54aO6w6VDdPvV8nCjZU1NDiw=;
        b=Hovm+172L8NY1Mr+LnTrEaGvRrjpmSRFsSJa4ceQkjWSz9KaRj9p0SwBqckYIBRB4i
         6YuxDEO4PEUf4f4BNp0F55r43EwvhRkY3bNqVLYt6pz6ZKqo1VCaj82+06tgrinqf+Um
         dRW2SwkjoITOeNG+7tcllOvZt++JVYIVPRz/ZfOBEw9aPjCM1GFr9Wpu6zRVoShmG2Sk
         6tk9eSC7hRp031ep37UdrWb495DNLVrKCCuJ/0yhu2/vdd5fkKR8CuUd0K0zCYTdRtwl
         nw/lzo1MeDmtXkd2SIY4/uk/IQp/14QY3ja71euoGgsn6o0dBcsO94kBZwUg+aAKQ8Oa
         FJrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056248; x=1796661048;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHOa8+yjA7m7vFBlN1Y54aO6w6VDdPvV8nCjZU1NDiw=;
        b=nRpu9Uwh4v5ddzPvUB73HnZQbLMW26tyavn6TQ9Jcdxmhtn+zSPkYZMlJTlqyinPrn
         jhht70jQpjX6GO98hUad6Kayp9GP6nHaebAQ8V/AjZR2nSBiwL+tsW7iI5MRnClSwltT
         MHso3IfKkLtI4OXhLsIgWPfcQ1WRtfoONoPJxJUJs1F+1uHELdnzzPVraI1V1cT63yuS
         Taakz02XlmdGazJCBrNrLcVYoJuA+9wZth54oIK6eNWSBMyzxVQzGHw6kqnI7aX1si2I
         R1zEJpxSrTG4BLGMNmUL/Ux3V4mWmW4SWjQbt9cn7vYFJGEqM99cJdUqn/CtCqMv/HSV
         T7OQ==
X-Forwarded-Encrypted: i=1; AL+hErEWoeUVFvm/6tCYdhq83br09w5uXjxq56bu7kHbLw3aZ94WLaSJy8qiep2x/wk2Y6D44XQqDUTf1Vc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vSLWdEiN77/OuuyBstCqeu3dY3DX8wYuoRFu8M02nCXu2P2N/
	rBcsodAvkDib32ls0nYEWeG4iEUlwT1oamL7sY09JHGRot4aFIV05tKJurMUbpzIWTU=
X-Gm-Gg: AZFdTZcsF9dUkcTMR24i488WUzMuTrYAKst+5hb9jxx8BycsKyjm2ZEDVb4RngywbyX
	69t3MZNAD+Ko4oq1YWxSQE2dHs5qOToRJFGwE/GHs9jJgtosPyZtJ2oe5ozyu54IR2fhYfz8ZQD
	jQKZH08XbdKEe7REPZUCuDZk4FQvtAfx/qKfwyCOu8WS4S/NXhri0LKBgW3xuERZdYtB2kU/qh5
	BZ4BcPNDuf/BudY/70MS7D4KSqhVSSY5Q5cDoWrQG+Ke72oE/BGbbENpL8+YXft5+xG+8ZycHd5
	y8+JKviwN8giMZTLdyaIXU3bSyhD7CVkfRgj0lsh1L638GkfyR9hO3j3Oqmh1aCr0DMMaBylhzD
	i0I3jNvqEcGbD1uU6d0le80u5If7HIpDtW5jdnC0N9oyh5+ovAyDOQc3wZQUpLkRjCN93yMShvJ
	MTsc448k/EcqB9fCqg3uwdmJzwHzzAUpak5q7Dgy9lWIyyO0lbJNnyXgzFbm+wyf1eT9BjBWkb9
	4lBVVg61sHxdJfhwEKIIeg8vpoxm209wbdvpvrD6+lnUVqetFIXMbD+4t3s/UYaU3a+TjLaRma6
	7cALN0HAKMTzKQUUG0uBrFdJ+b13LOzwWYvj+xE5Rii0ixxuFs3Eaps0f9rkj6M9kjI3WW5O
X-Received: by 2002:a05:600d:6512:20b0:4bb:be79:27 with SMTP id 5b1f17b1804b1-4bbbe79013bmr105888215e9.29.1796056247414;
        Mon, 30 Nov 2026 08:30:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884c3063sm900147645e9.15.2026.11.30.08.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:30:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Mon, 30 Nov 2026 17:30:39 +0100
Subject: [PATCH v8 5/5] docs: iio: add documentation for MAX34417 driver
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
Message-Id: <20261130-topic-sm8x50-iio-max34417-adc-v8-5-6efef2782816@linaro.org>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
In-Reply-To: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-iio@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5700;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=CRl/5FuOtmmc456qGW8jnglQqn2/Xc5Q8KqF+6Tk7Z8=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrDaSwj6xwMXF28IdN8UkKAGNQEvHu2uo2o/itZ525
 O6rOL7+JAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw2ksAAKCRB33NvayMhJ0RQBEA
 ChXWSovPSpxWB7j0df7Slp3+uPtb/r1RskWnYhyF0MJjXf0DNoiFEyVZB0wincGDHxEAHeHg8bSTRn
 i6Zyy1FvAezRx5kJ2K6+Br/7YxWfhobhp9fXqbInOinpSb+iE8gHedqGmNDKd1gBh/AdROIn1iYKF3
 y1JjLbH4zm+rQZx//Po9TLSHJkhmO7iIsi04bQPY/nmoYM8y+vWPoRkIpMP75i24vZy/WU/UFfyQpG
 jYDXAQeuWXckOjSYEV8bE9o8tBb9OlnaTOAj1wVZ9emnekkl+r8QQudUvkwjpYNK/LmnVFN6ego0+F
 +7WrPkeUq/+0W/bCcjk2wM7jP1X8edEPWEJAMbRJKW4zOsri9eYW6Q2DTj7O4IaKJQXaPsNX5WgvzJ
 rIVeRKk1wbn8Ro6Cy3KZ4MUBcvXnYn2QLbOBOSLuw8C8MQq1/00eYTGIkEbdDuFsA7jCcXno1fURJp
 dkZn+tLqe2LShCfIa7/VYTCxtkxt0ENIWyzdml9j1+IoP297we5Q3eCvtNifEOZdt5l804lIOTZlLq
 4UBztR9hSSOaQX6qSS4pckJ2CDILpgZ3j7nNI5ZXo+eKZUAghBD7iuGKQIhYcYQhLQxl+++M2dG5Mv
 j37zgtY8qQ3kBFas5ZqzggRg9XJWf6I0hfsAUFYbe6iDcUf1QIoh5a2HSxLg==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

The ABI is complex enough to require an ABI documentation
to understand which properties are available in CAM mode
and how they behave depending on the selected mode.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 Documentation/iio/index.rst    |   1 +
 Documentation/iio/max34417.rst | 131 +++++++++++++++++++++++++++++++++++++++++
 2 files changed, 132 insertions(+)

diff --git a/Documentation/iio/index.rst b/Documentation/iio/index.rst
index 8376c73c29f1..604d5c314014 100644
--- a/Documentation/iio/index.rst
+++ b/Documentation/iio/index.rst
@@ -46,3 +46,4 @@ Industrial I/O Kernel Drivers
    ep93xx_adc
    open-sensor-fusion
    opt4060
+   max34417
diff --git a/Documentation/iio/max34417.rst b/Documentation/iio/max34417.rst
new file mode 100644
index 000000000000..bdfbeebbe133
--- /dev/null
+++ b/Documentation/iio/max34417.rst
@@ -0,0 +1,131 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+===============
+MAX34417 driver
+===============
+
+ADC driver for the Analog Devices `MAX34417 <https://www.analog.com/en/products/max34417.html>`_
+Four-Channel High Dynamic Range Power Accumulator. The module name is
+``max34417``.
+
+Device attributes
+=================
+
+All four channels (``0`` to ``3``) are always exposed in sysfs. Shunt resistor
+values (``shunt-resistor-micro-ohms``, defaulting to 1000 uOhms) and channel
+labels (``label``, defaulting to ``channelX``) are configured via devicetree
+(see ``Documentation/devicetree/bindings/iio/adc/adi,max34417.yaml``).
+
+Because the device operates in either Single-shot mode or Continuous
+Accumulation Mode (CAM), certain attributes are mutually exclusive and return
+``-EINVAL`` when accessed in the wrong mode:
+
+.. flat-table::
+   :header-rows: 1
+
+   * - Attribute
+     - Availability
+     - Description
+
+   * - ``in_energy_en``
+     - Always
+     - Shared enable (``0`` or ``1``) toggling CAM across all four channels.
+
+   * - ``in_voltage[0-3]_raw``
+     - Always
+     - Raw instantaneous voltage measurement.
+
+   * - ``in_voltage[0-3]_scale``
+     - Always
+     - Voltage scale (``raw * scale`` gives millivolts).
+
+   * - ``in_power[0-3]_raw``
+     - Single-shot only (``in_energy_en=0``)
+     - Single-shot power measurement. Returns ``-EINVAL`` in CAM.
+
+   * - ``in_power[0-3]_average_raw``
+     - CAM only (``in_energy_en=1``)
+     - Average power accumulated since CAM was enabled. Returns ``-EINVAL``
+       when not in CAM.
+
+   * - ``in_power[0-3]_scale``
+     - Always
+     - Power scale (``raw * scale`` gives milliwatts).
+
+   * - ``in_energy[0-3]_raw``
+     - CAM only (``in_energy_en=1``)
+     - Energy accumulated since CAM was enabled. Returns ``-EINVAL`` when not
+       in CAM.
+
+   * - ``in_energy[0-3]_scale``
+     - Always
+     - Energy scale at 1536 SPS (``raw * scale`` gives Joules).
+
+   * - ``in_*[0-3]_label``
+     - Always
+     - Channel label for voltage, power, and energy channels.
+
+Operating modes
+===============
+
+Single-shot mode (``in_energy_en = 0``, default)
+------------------------------------------------
+
+Reading ``in_voltageX_raw`` or ``in_powerX_raw`` triggers a single hardware
+measurement cycle (enforcing the 1 ms minimum interval between ``UPDATE``
+commands) and returns the result. ``in_powerX_average_raw`` and
+``in_energyX_raw`` return ``-EINVAL``.
+
+Continuous Accumulation Mode (``in_energy_en = 1``)
+---------------------------------------------------
+
+Writing ``1`` to ``in_energy_en`` enables autonomous sampling across all four
+channels at 1536 SPS. ``in_powerX_raw`` returns ``-EINVAL``.
+
+Because the hardware ``UPDATE`` command transfers and resets the internal 56-bit
+accumulators and 24-bit sample counter for all four channels simultaneously,
+reading any ``in_voltageX_raw``, ``in_powerX_average_raw``, or
+``in_energyX_raw`` attribute causes the driver to read all hardware accumulators
+and add them to 64-bit software accumulators:
+
+* ``in_energyX_raw`` reports the software-accumulated power sum.
+* ``in_powerX_average_raw`` reports the software-accumulated power sum divided
+  by the software-accumulated sample count.
+
+Writing ``0`` to ``in_energy_en`` disables CAM and resets all software
+accumulators, counters, and overflow states.
+
+Overflow behavior in CAM
+^^^^^^^^^^^^^^^^^^^^^^^^
+
+* **Hardware saturation:** The 56-bit hardware accumulators saturate and halt
+  after ~4.55 hours at full-scale power without an ``UPDATE``. At least one
+  channel must be read within this window to transfer data to software and
+  clear any hardware ``OVF`` flag.
+* **Software overflow:** The 64-bit software accumulators hold up to ~48.53 days
+  of full-scale data. If any software accumulator or the sample counter
+  overflows, ``in_powerX_average_raw`` and ``in_energyX_raw`` return
+  ``-EOVERFLOW`` (while ``in_voltageX_raw`` remains functional) until
+  ``in_energy_en`` is written ``0``.
+
+Usage examples
+==============
+
+Single-shot readout (``in_energy_en`` is ``0``):
+
+.. code-block:: bash
+
+    $ cd /sys/bus/iio/devices/iio:device0
+    $ cat in_voltage0_raw in_voltage0_scale
+    $ cat in_power0_raw in_power0_scale
+
+Continuous accumulation readout:
+
+.. code-block:: bash
+
+    $ cd /sys/bus/iio/devices/iio:device0
+    $ echo 1 > in_energy_en
+    $ # run workload (read at least once every 4.5 hours)
+    $ cat in_energy0_raw in_energy0_scale
+    $ cat in_power0_average_raw in_power0_scale
+    $ echo 0 > in_energy_en

-- 
2.34.1

