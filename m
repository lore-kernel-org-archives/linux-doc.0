Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170976;
	b=fyc+7poVhwhwVNEl5DxuWzFmj0EI3t0R8OwNc+oKP33I7MdMrIad+cIXj22IWT6ylGbP
	 RWT4on0r6vyY5AAH4arJJ8JAe1vqXAkbfsTNys+DKTOHpauzVqsJjN3jNN5KC3M+1DXXc
	 bqDOMnzwlq5aBV1iMcIahgfV3yQcH3jwQkF2IXRzI9IjpLKg6rMjqQNXuF1FtJuzlYCiu
	 dADnbD9MFkkv8dxXpgH57obLfkKU/k7Ym1SEbvIAnoZGWvRvj01OWsN/33w+woGgxYDqx
	 PH/OAkcURI8dyaBga87ZuGJD+eSvnJRLXbrilw6QGlu+tjojwPB1lgdbT690nBlV3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
	b=zC1CH1PH+IMlQ+4B8+Id3dp3sqCLyDOVsCJxxSwIuj7n5qA55MFhXFinowry6X/RO8gG
	 VpQDbsMmHTWpKFhgItk+oe7KCX5hcoco4OUYOHWCIMO3t9zZ5L453FsETxfV5vKalj4Zp
	 f8h9ry0aip3hfRmyHsfyat07iOFD6cSDiiZpgwpgOCWmDypXuIubPlCNVIT4Dy48X0FvV
	 yzQ+O6NicKhWCq0q3+IbWX1Eb0aQ0OMhe8SHPdqMk1W8jTFUH27Qn4HczdwCAjXUioU/3
	 m1yQ1IhV43k3Oh8me4SdNHZB9l8jKut09CIjH55j57YRWBX9lzW/X7qVyYfNXyMtjwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6648F606A31D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 14:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6648F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoubqDHx
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c93485068so10969685a.2
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 06:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170975; x=1797775775; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=ZoubqDHxQsVw/OWs/SrzjJnJx/478EZhrRO0zovcq6UEjoMqJJL16th5O+BHky3H6c
         rJFBUCv607z/Vt70Z2bZy/X6EQLpHXMEY8fvlevsWFPE026x+2Ae5xqFoXiGCdZaROBV
         a1wWmHhuCxo8qlFsG0RzUrZbkWNa360tPYVllATVbQ6uqhMlPTzD6FBHO2MQMbVDS8On
         sMxasHNi89vQ4617MKLiv9HA2XtrorzxCan3t5/YBfhJq9I1qUzlaedkUmRC/dQxR6mh
         X5HX3KqHyMY8bJy2zVcC7ULeOvMbL5zVhG5xywInUQdHFGO8xGctC8ppcryyY6dHX1N8
         TQIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170975; x=1797775775;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cHL/ml/ceAlGe1548lYAkKWYUeLuAQOdtXtYH6cirzQ=;
        b=ZXSWJoBUB4pPfi47SFkjvYmRGQkYnwQOmab5UXmaSZ8V65gU3/0qAgJ0NserSi1UsL
         C9xF0Ugvw1FzmUUbtTyggMALulSiEJqeke+Uqfrxhqn1fzF1ProcTx4DZ9Sh2lhPLUc4
         HnFlqY1+F4IgO8tvx7MUi5yTO98AITeMc3wuWYmjN2sYs2Kq9WhZvfMrkZsP/9bZGhRM
         uIMs/F0xxFGjW3/AhDZBVZMOOuqB9v8ZJUpfRgI8jaMYS+mw4LivRBnY+EQFiCozNtCd
         tDA7Mgs+CxhKgqu8Nj/rfUUP2QGVEPgHhXyh1oEd0Bb363NY3RBQTBFlOHDbJRa5dt7B
         eYzQ==
X-Forwarded-Encrypted: i=1; AL+hErGhKOkHy+SIqWvtWfNMih2GFIPLNE1Fi+s4UcilvUEksIpRT/8j6t186kRk5oCYZZrLWaTKI6BUCaY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+yZxvXa0ufrldwLCwKhN8lThRpvpuTTdUyS4uM8KO0itkG08o
	JaBOXhoJgyFcjJDY9YMZ/gUEDgxB0o8LbjO0hCT2s8NhQyivaEKbEURM
X-Gm-Gg: AZFdTZdHF6Tdct+gr0XgLSR8ldnckzAHVTzKy+ZUTExApI5aoqrmnPtAIMrlfspIppi
	3KMRDr3WeFcPbkfDan2ihctXQqvwka1tXOXm4cmu85AOfJPALjlVmyKhL+4QsuFX7i7mJfSG9+q
	fwjaPWk8Grm4q53/F3CsEmaZzucLMeGQdyiRz4Gfam2YDwb8E5RGGxiPEfj3NFTiN7dtk3fxkQ1
	rHvQ6Y0U9U2DHMJFr9uZZ4ZUAAZiRuitmn7YKHjZT/ZcJL+SRA2a2ZaOi8MzlP4Rce3fAyC1u1W
	Pz1SS2/6aBSN9Qe5KQks+/8JGMUu5L5NoqXP4UnoPGmySPFaiSweCWZSi0JbVTwlYiW4S3aZFYQ
	5SVUznSpzGm8Ksw3PsHYEeWH5YtbrQqEC1fXsljqi6SphRiLkG+jSzSdbPejgG4Ia2uzI9nM5Br
	wXXt9Pv6ENmhHjkHnHHR3co0uHmodIFyY41+70ZJ6/Zjb0L3O2JYbCmw6jt3wmStt9Zawk6A6+m
	6o7OeU6TpnOVqN0OttVOgRP9UF24GY2eJgr/rWcktNLMRsjMXMBiFVrfXosqZMJurvj/Yc0kial
	5EdsPbsvcxCz48C8wXSIjXv1VYSX102BEbE=
X-Received: by 2002:a05:620a:40c1:b0:947:7f5e:2b63 with SMTP id af79cd13be357-94b003529c3mr710568485a.34.1797170975281;
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2720b45asm161904785a.11.2026.12.13.06.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:35 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:38 -0500
Message-ID: <20261213140538.d235cdb9ec748da8@gmail.com>
In-Reply-To: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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
Content-Transfer-Encoding: 8bit

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer still returns
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
buffer index and offset in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server decodes a bogus buffer index: kublk fails the write with
-EINVAL when the index is invalid, or if the bogus index hits a
registered buffer, the server silently writes wrong data from that
buffer.

Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
Documentation/block/ublk.rst.

Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
Cc: stable@vger.kernel.org
Suggested-by: Ming Lei <tom.leiming@gmail.com>
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
instead of skipping it in ublk_dispatch_req(), note silent wrong-data
corruption when a bogus index hits a registered buffer, and document in
Documentation/block/ublk.rst.

 Documentation/block/ublk.rst | 4 ++++
 drivers/block/ublk_drv.c     | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/block/ublk.rst b/Documentation/block/ublk.rst
index f07611b0d4..b182835fc9 100644
--- a/Documentation/block/ublk.rst
+++ b/Documentation/block/ublk.rst
@@ -599,6 +599,10 @@ Limitations
 - **Contiguous data only**: each I/O request's data must be contiguous
   within a single registered buffer. Scatter/gather I/O that spans
   multiple non-adjacent registered buffers cannot use the zero-copy path.
+- **No NEED_GET_DATA**: ``UBLK_F_NEED_GET_DATA`` is not supported with
+  ``UBLK_F_SHMEM_ZC`` and is cleared by ``UBLK_U_CMD_ADD_DEV``. Fallback
+  writes use the buffer passed by ``UBLK_U_IO_FETCH_REQ`` or
+  ``UBLK_U_IO_COMMIT_AND_FETCH_REQ``.
 
 Control Commands
 ~~~~~~~~~~~~~~~~
diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 3ab4a5e91b..5e0ed5afb5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5030,7 +5030,7 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
 
 	/* GET_DATA isn't needed any more with USER_COPY or ZERO COPY */
 	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
-				UBLK_F_AUTO_BUF_REG))
+				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
 		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;
 
 	/* UBLK_F_BATCH_IO doesn't support GET_DATA */
-- 
2.53.0
