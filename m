Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113043;
	b=0E6pNW/zSc5zYgrMDizXZfKiF9gP/NlhSw369w10qeHmthgaLL/uqsB5WpSImvCpfvPr
	 EilIVSv2rB79KJp8wpQqAXBNc8dLPYaJr3b/yeuw9n1HAy4hBGJ4Bf1P5Y2N+1MrQGktH
	 8y56a0z1KJ4ssPtUrjmGToGMJzfOfSlbTiCY8x8hVqKIG4Kr+ycEfArrL2c6Ced0xECJ6
	 iTSsu0IMh5SuMlRV7LB5QWLyPcqxfrrfPCkRBULZcr42onjk+1XHphaB2Psz8HPQyWt2A
	 ZaRBoUZApzXuWaJLb/3V507lpGC2tHo6gfdarX+Satch26SL0FU6eLn83CdTevATwUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vCbVYfreu+hDYN8cn7kj+FHYDhOqN1MIj1BINQnFLvM=;
	b=ndBHufMyaZzJFnFGh5Aic307olxK0+DK3kIAozKnmL8GeCvPI2gqXAM1wrFswuk+3jLR
	 u8AJMTddAAxE3jsj7vw7OeqloaDKp5Sr4bT5F2HXF0FEg3Mx/HbdVmCtuO67BboLSbcr7
	 topLvvA2GJYaiYqXMULWRfdfmBDCxpjVbOChvKFaZNt9fZrWKX8w9hmq51D416n7W3A9f
	 /a7votkbq7nzpZd+FjEc3Gloq+owJNbplrWUPN43QD0/wEFWBHnAHJnzHAgafUQpy1hD1
	 NzqN86I4vpngi3unRunwvzhGdjmFK/w9tq02aiStj+5CPm+9yhgq/iqAU4vC2eUY2YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=kW7eIFx5;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6AC606A338
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 08:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F6AC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=kW7eIFx5
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49412eb1474so7675036f8f.3
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 00:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796113040; x=1796717840; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vCbVYfreu+hDYN8cn7kj+FHYDhOqN1MIj1BINQnFLvM=;
        b=kW7eIFx5quMVeXhjsKxvd6wmAVFmB5gcULnhhZ3TC6UenlPWF+Xf9OGoOozrvfo+kY
         XJi03xIDP8aACcj9cnF2muM/pEF9zIQbrJGr45hPi1UiE2P7/i/GxTpu0kW324dGcyp9
         6t/0m2bsEQlis7nELGuxFETdaaf2mugw46sdDqoMmZMkWrwciJ3K+nmdrKOsuFZDNDnb
         XDMVeILapZ2dzyqVrJAJqM11jGKn/Zw80sFqGXD/nurSsbYy+0JHvPcFfQ0GQ4r5NDrV
         36Y9ZFc0v0z2RUeZvOV2caX65Y2Y/ev41kw8mvgZNCUKiPHOgvM0FYPobjbdCVgIDhGh
         jEXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113040; x=1796717840;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vCbVYfreu+hDYN8cn7kj+FHYDhOqN1MIj1BINQnFLvM=;
        b=ZNmp4GL6CuIkTtOPzSk/y5aDGgESo9maXJQPW2FVJuSEAjnxzldHGh0/Kb+m6aRMR4
         uFqnKH6OLOHoZ0MqKwMBGQTwKvY+prX/fQAczCF6TpPAMN4uILJms5nm0F458HnJNjW0
         i9q4o7cEE5PhlRWXoQCmNRWRP8dJdgtlvYkT5UbE1ZLgX6GhukfvAti3xBK0n//gLgkj
         K4jgkDMy82NQb7MMDpfl2twmSsLLaaqbjvz9poentJAySN1H+/aNCcRYIHSOrb1qy2Ax
         Fc7s1hPHuNOALmwBM4KZJkcKoM753qdh+3NUJEbKRJnWV4WbrF9w231ddVJGRdUT24me
         DJiw==
X-Forwarded-Encrypted: i=1; AL+hErH1sxsG03KXq79nBdHsaDRnyra3tR202GxUIrqfQifFBkn0r/5ivJRdN6wlI0chsK0OZ28Y5n4RKvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ykvW5kd092tQMy0zHyTdEpG2Osug9BswcWLKWSv1z8PF79Tnk
	niLMvDoIrazIPnvtd6WaN2fIGMvekLkZz1dTtsvkeS9JFwAdq1GkUEQGA9Lcu7Z/I6c=
X-Gm-Gg: AZFdTZfcSB4nmaUEutjnrFIOCT9QrdhUhcjvATX+PZPx+gT4sj5ccU3MmFvi4CtrSa9
	n1w4VS7foL1ib35c8yVyvwWq1kdzMgR/4T3v9zok3bLwMo3PhBSe3TG6J1w532d54JDwMiAw/K+
	pDF7wMlQY7h7mx3y2Nkdng+BgnKigE4rmu0EIujgJHvQaWlhVV/bGnyarTrvM5mGNu5SVniY7oY
	+hetTcNXzNeJNwX/h+JaMLa60wYR3E04NATsuoEVyEjk8Lm6ro1aXRqqqtyBldnTVt09j7umw8p
	WJevavsrvrzsbWDMO/GG27sRuXUjeG8ZKHTp4JUPMcjkxs3NuRe7JZ5nW/AIHxz35QhUX+3rvJ7
	2ccvOGFWG09bth8KMYfJaW19jmccv0NWk1MKS5Y99tByaoiFXzo3/vzm+xjkVm7WQKUotGQdDyc
	VTY6dtJQgD3/jTg/NXG0iK+r9I4E8pcAgEpTqCRwDl+xgDlHaV3cJgW89FciVeyhyoZ17DH8hMB
	QspXihdgCXcl5mBscUQu7s2QTFC386qK6Iqv0GJTuLd1cIGnFQK+u58nXQwTiqXIOSKIeRLgwDQ
	Ta3UfhAFPmeUkclb4rkrOd/nvKIXSHRQAAR6NAb2Vh13ZrciIpz6WBg8EK1j9wm0kgda6UDqjpG
	3J/7EdWoxVYae0Gj+CdD+rV2hvowJF8c=
X-Received: by 2002:a05:6000:40da:b0:4ca:c068:49a2 with SMTP id ffacd0b85a97d-4cac0684c54mr1017593f8f.51.1796113039876;
        Tue, 01 Dec 2026 00:17:19 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm78984722f8f.55.2026.12.01.00.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:17:19 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v6 0/2] Add support for Texas Instruments INA4230 power
 monitor
Date: Tue, 01 Dec 2026 12:17:15 +0400
Message-Id: <20261201-ina4230-v6-0-6b389e3b48bd@flipper.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNy2rDMBCF4VcJWkdlLrpEWeU9SheSNWkExTFyM
 CnB714llNrFyyP0/fNQo9QiozruHqrKVMZy7dtw+53qLrH/FF1y24qAHBAGXfpoiEF7E4EMBLS
 cVfs9VDmX+6v0/tH2pYy3a/1+hSd8vv42yP41JtSgAyXMEg6YjTudv8owSH3r5aaelYkWyUCLp
 CatTSZkDJli2kpeSYRFcpPgYuLofWc9bKVZSXKLNE12KIzUQcjit9KuJK9u2iZFEhPlYNvl/3K
 e5x8jrp5ciAEAAA==
X-Change-ID: 20260219-ina4230-74a02409153d
To: Alexey Charkov <alchark@flipper.net>, 
 Guenter Roeck <linux@roeck-us.net>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=12036; i=alchark@flipper.net;
 h=from:subject:message-id; bh=jSK+eqaYCdeVUSQVK/4Sgv+uo3NwjCYQWreEIVDZHn0=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWTzNfU3zrreOkH4rctnlj11KRs3LV/jWPM/dHmu7VH5+
 GVuzsGRHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEx1ZS0jw6qKxZpvy491dB4Rcbt0kGPLM2O2/Q7H2mJfCu16o5N80J+R4apu8q3
 UXMnk9+86IgSW7XPwfH9v5qcvb4OWtcXPSCvz5AUA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

TI INA4230 is a 4-channel power monitor with I2C interface, similar in
operation to INA3221 (3-channel) and INA219 (single-channel) but with
a different register layout, different alerting mechanism and slightly
different support for directly reading calculated current/power/energy
values (pre-multiplied by the device itself and needing only to be scaled
by the driver depending on its selected LSB unit values).

In this initial implementation, the driver supports reading voltage,
current, power and energy values, but does not yet support alerts, which
can be added separately if needed. Also the support for the device's
internal 32-bit energy counter reset is not yet implemented.

An example device tree using this binding and driver is available at [1]
(not currently upstreamed, as the device in question is in engineering
phase and not yet publicly available)

[1] https://github.com/flipperdevices/flipper-linux-kernel/blob/flipper-devel/arch/arm64/boot/dts/rockchip/rk3576-flipper-one.dtsi

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v6:
- Add the optional interrupts property to the binding for the alert pin, and
  keep ti,alert-polarity-active-high for alerts routed to SMBus Alert
  (Sashiko, Rob Herring, Guenter Roeck). Krzysztof, I kept your R-b as this
  is the only change to the binding - please shout if you'd rather re-review
- Drop the dummy in0 channel: bus voltages are now in0-in3 and shunt
  voltages in4-in7 (Guenter Roeck, Sashiko)
- Flatten the current register table and look registers up only after the
  attribute checks (Guenter Roeck, Sashiko)
- Size all arithmetic from the datasheet register widths and the u32 DT
  cells, so nothing overflows on 32-bit platforms: report energy through
  energy64 and clamp power to LONG_MAX (Sashiko)
- Compute the shunt range in 64 bits, as the 32-bit calculation overflowed
  and picked the wrong shunt gain at default values (Sashiko)
- Treat power as unsigned, as per the datasheet (Sashiko)
- Take update_interval writes as long and clamp them (Sashiko, Guenter Roeck)
- Add a comment on how regmap_noinc_read() reads the 32-bit energy
  registers (Guenter Roeck)
- Account for averaging in the reported update_interval: the chip updates
  its registers only once all averages are complete, so my v5 NB on this
  was wrong (Sashiko)
- Program CONFIG1 at probe: contrary to my v5 NB, the regcache sync on
  resume had nothing to restore, so disconnected channels stayed enabled in
  hardware (Sashiko)
- Set max_register and describe the readable and writeable registers:
  without max_register, regcache_sync() covered only register 0 and
  restored nothing on resume
- Keep CONFIG2 cached and issue the self-clearing reset with a plain SMBus
  write below regmap, so shunt ranges and alert polarity survive suspend
  (Sashiko)
- Drop the driver's own copies of CONFIG1 and CONFIG2 and rely on the regmap
  cache alone: regmap updates its cache before the bus write, so a separate
  copy could only drift from what the next sync applies
- Write registers one at a time, as the register pointer does not
  auto-increment: syncing the adjacent CONFIG1 and CONFIG2 as one block left
  CONFIG2 unwritten and failed resume with -EIO
- Write CONFIG2 at probe, so the alert polarity applies even when every
  channel is disconnected
- Stop reloading CONFIG1 from the chip on suspend (Sashiko)
- Initialise the chip directly in probe, hold one runtime PM reference per
  enabled channel, and drop them from a devm action that runs after the
  hwmon device is gone, closing the race with inN_enable writes (Sashiko)
- Refuse to enable disconnected channels through inN_enable (Sashiko), and
  reject inN_enable values other than 0 and 1
- Size the conversion time for one channel when none is enabled, instead of
  a U32_MAX sentinel that find_closest() took as -1 on 32-bit builds
- Include linux/regulator/consumer.h directly
- Reject calibration values that round to zero, and compare the full-scale
  shunt drop against the 4x gain range without truncating it first
- Correct the maximum update interval and drop unused includes
- Restore the configuration when a zero reading reveals that the chip has
  lost its calibration after an external reset (e.g. an I2C general call)
  or a voltage glitch, as ina2xx does
- Add Documentation/hwmon/ina4230.rst, including the limits of reset
  detection
- Cite the datasheet equations behind the power and energy scale
- NB: Sashiko's concerns about pm_runtime_set_suspended() failing with a
  non-zero usage count and about usage count underflow don't apply:
  __pm_runtime_set_status() only checks disable_depth, and
  pm_runtime_put_noidle() saturates at zero. The code in question is gone
  after the PM rework anyway
- NB: Sashiko's concern about the sign of the bus voltage: the datasheet
  calls VBUS "2's complement value, however always positive", and 48 V is
  30000 LSBs, well within s16
- Tested on a board with five INA4230s on a shared I2C bus: probe-time
  programming, runtime suspend/resume via inN_enable (including registers
  clobbered while suspended), system suspend/resume via pm_test=devices
  (restoring all chips from power-on state), suspend-to-RAM, and recovery
  from an I2C general call reset
- Link to v5: https://lore.kernel.org/r/20260330-ina4230-v5-0-eeb322d95b3a@flipper.net

Changes in v5:
- Reworded per-channel subnodes description in the binding for clarity (Sashiko)
- NB: Sashiko's suggestion to allow interrupts in the binding sounds premature,
  as the alerts mechanism is not implemented yet and there are no known users
  to test it. If anyone has hardware with the alert pins wired to an interrupt
  line - please shout and we can test/extend it together
- Avoid division by zero when setting the conversion time with all inputs
  disabled (Sashiko)
- Added the missed HWMON_I_ENABLE bits (Sashiko)
- Dropped extra sysfs attributes for reading/writing shunt values, as the
  implementation was potentially racy and it's unlikely anyone would resolder
  the shunts on a running system (Sashiko)
- Skip pm_runtime_put_noidle() for disabled (not just disconnected) channels
  in remove and probe error path to avoid refcount underflow (Sashiko)
- Mark CONFIG2 register as volatile, as the reset bits in it are self-clearing
- NB: Sashiko's inquiry about the update interval being underreported due to
  not accounting for the number of averaging samples: no, the hardware still
  reports updates after each channels * (vbus_ct + vsh_ct), but the reported
  value changes slowly due to the averaging
- NB: Sashiko's inquiry about regmap_noinc_read(): same as Guenter's AI
  feedback. No, it doesn't break the byte order, as it uses byte-sized reads
- NB: Sashiko's inquiry about potential falling of ina->reg_config1 out of sync
  with the hardware upon failed regmap_write() calls: yes, but it will be
  written at the next successful write call, so the worst that can happen is
  the averaging / conversion time can be wrong for a while. And it will return
  a failed status for the failed write call too, so no big deal.
- NB: Sashiko's inquiry about reg_config1 not being written out during probe:
  it is written out when the device is runtime-resumed as the refcount gets
  incremented during the probe function
- Link to v4: https://lore.kernel.org/r/20260326-ina4230-v4-0-c1e312c09de7@flipper.net

Changes in v4:
- Aligned the maximum value of ti,maximum-expected-current-microamp property
  in the binding with the one expected by the driver (Guenter Roeck)
  "2147A ought to be enough for anybody (c)"
- Actually requested the optional vs-supply regulator in the driver (Guenter Roeck)
- Program the ALERT_POL bit according to the value of ti,alert-polarity-active-high
  even though the alerts themselves are not yet implemented (Guenter Roeck)
- Added a check for manually disabled channels in the is_enabled() function to
  avoid reading invalid data from them (Guenter Roeck)
- Dropped support for the single-shot mode as its operation is not clearly
  documented in the datasheet and there is no pressing need to support it (Guenter Roeck)
- NB: AI feedback regarding regmap_noinc_read() producing incorrect byte order on LE
  hosts is incorrect, as its implementation does a byte-wise read and doesn't care
  about the regmap value width or endianness flags, so it produces a 4-byte output
  buffer in the same byte order as the device returns, which is BE in this case
- NB: AI feedback regarding fail-path pm_runtime_put_noidle() potentially being
  unbalanced if the probe loop failed early is technically correct but practically
  irrelevant, as the driver will simply fail to load, and the usage count won't
  decrease beyond zero anyway. The alternatives are cumbersome for no real benefit
- Link to v3: https://lore.kernel.org/r/20260310-ina4230-v3-0-06ab3a77c570@flipper.net

Changes in v3:
- Updated the description of the ti,maximum-expected-current-microamp property
  in the binding to clarify how it is used, and drop the irrelevant mention of
  the PMbus (Guenter Roeck)
- Use div64_u64() instead of do_div() for the final division in the calibration value
  calculation to avoid overflows in the denominator (Guenter Roeck)
- Avoid overflow while scaling the voltage values on 32-bit platforms (Guenter Roeck)
- Use regmap_noinc_read() instead of regmap_raw_read() for reading the energy values
  to ensure that the regmap / bus driver don't wander off to adjacent registers
  during the read operation (on INA4230 the whole 32 bits should be read from
  the same register offset) (Guenter Roeck)
- Remove redundant call to ina4230_set_calibration() in the current read path,
  as the calibration value is already set when enabling the channel and restored
  across PM changes via regcache_sync() (Guenter Roeck)
- Add missing write_enable() function to make hwmon_in_enable writes work as
  advertised in is_visible() (Guenter Roeck)
- Add a check for disabled channels before calling pm_runtime_put_noidle() on them
  to avoid refcount underflow due to imbalanced get_sync/put_noidle calls (Guenter Roeck)
- Dropped unused include of linux/debugfs.h
- Add missing return checks on regmap_write() calls
- uO -> uOhm in the error message to avoid confusion
- Move probe-time calibration after enabling runtime PM to avoid it being reverted
  by the PM sync
- Link to v2: https://lore.kernel.org/r/20260302-ina4230-v2-0-55b49d19d2ab@flipper.net

Changes in v2:
- Replace u64/u64 division with do_div() (kernel test robot)
- Add an example with ti,maximum-expected-current-microamp property in
  bindings (Krzysztof Kozlowski)
- Include the newly added binding in MAINTAINERS file (Krzysztof Kozlowski)
- Use dev_err_probe() where appropriate in the driver (Krzysztof Kozlowski)
- Switch to devm_regmap_field_bulk_alloc() instead of an open-coded loop
- Add a bounds check for the calculated calibration value,
  and a corresponding error message
- Link to v1: https://lore.kernel.org/r/20260225-ina4230-v1-0-92b1de981d46@flipper.net

---
Alexey Charkov (2):
      dt-bindings: hwmon: Add TI INA4230 4-channel I2C power monitor
      hwmon: Add support for TI INA4230 power monitor

 .../devicetree/bindings/hwmon/ti,ina4230.yaml      |  138 +++
 Documentation/hwmon/ina4230.rst                    |   82 ++
 Documentation/hwmon/index.rst                      |    1 +
 MAINTAINERS                                        |    8 +
 drivers/hwmon/Kconfig                              |   11 +
 drivers/hwmon/Makefile                             |    1 +
 drivers/hwmon/ina4230.c                            | 1096 ++++++++++++++++++++
 7 files changed, 1337 insertions(+)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20260219-ina4230-74a02409153d

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

