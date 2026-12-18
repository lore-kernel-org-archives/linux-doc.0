Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632722;
	b=1nkQxRlRUBSvh91zMztcnCjhhL681nm/DFtV+MXSssT9jqPS3IGT7w6wKTObTfr0BVkz
	 unpA3eqGPPZDFziu8zBHLqI8ZY632alTkgphj5uOpGyIRdyYMIq6ALXzkunTpx76blL4q
	 j8IzyHDRWbwgCwMddC6OlNpXXlgENuQIsb2ZHtiXoT4SQMf9XV2WBmaiuBfxggxQzdiQP
	 7yjh7sgkosGOGIUDMrR9fXDdfj9ALPk319EyEUFNGbk5mkCrmAJYtPS7w1eJx/UsJSfyY
	 Y2uQtdLffan31FGXmxLEzrg1by+4VRXSmIgBLmfVsrzUMtsxCmDVrRixcx3mFA5AX8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632722;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
	b=XgifxvaziwUX6Iick7/lOYTL3Rf8NAHVCdyyJo0qZ6nT88TB6egj00X6PLPTk+4QGJx4
	 JJuR+FDfQK91UpRxHMCPfOiur1qbNABgpjC5XIOEkGcsWl+nHJ4Sa3yCnKXXVwPFWSja8
	 T4h4ZfQ/hN1nX+GIKJ2j7SAejW6lulHj6KFbbaKPB/cCTJ+iBimnwX/p1Nhm4bj7QJwVG
	 Or4XyjcPgVgIt/OSmgWEhoJrDbRDiXETRC+SRmDlOIr3Jk2PcsKI+sUI0bcqxU6aV1kqM
	 dZUUgLF4SKqIvpm0ET5Q+h77DNQi+BSuSbBRnMuk7IaLr4TLOO4t681CDICepIJvQMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72483606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 22:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72483606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxC6B5e
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-5804f3047bbso177645b6e.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 14:25:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632721; cv=none;
        d=google.com; s=arc-20260327;
        b=VUmqA1UGjk4tb5cer8KoPFNj92cQZDoAzG8P7qYQRIPbxuCwEvMoHf6ehv4MeXdvK/
         FBN0EX0G0e+gW2H1nAjPAEoMQfkx7NH5Fzy1wWO5KP/5aaITvqYKp8hu0Go9vtQ4ejye
         Rn3GhT2xfBpSwpwwiOAOiVlt24H7Vy/CMgYlcM2uG9IT1udXHPWXG4Fdlq8cwkH/0O06
         v9GeROl/scRlyzJTsriRjETAUgb124XPAH6HukXl3fpP8sfqhT0PCMC7YcFhP5EUUV9n
         qi9/wXfHY5boqmtfTKEYRWYgteFtHMadxjFw5+giBLjKZLZYZ7YYDaQWC1imgvnMKCif
         +VvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        fh=JD7Q3Rdb7I8i8CDjte91W6vqX8DhNrLkyZBtQv8QEGg=;
        b=W/BMs83w8X2P6dKHez1AyFJ26CcdLtseONsB3oBYAkIJuhLOXHWVQze1ZSqBlwpkhF
         Bu7hjrhez1o+10TLRyKVmj9rhBk8XrFfj5/KOecsSK2iX9ifm7VIxEBpOXzODHvuc//5
         fk5ytsxj2hLcXSP0xIrbM5mCkfE+B5UR3ZVji/Z2epckDKbZ2z8aAtX2pZ60hYRcNVfx
         Mgk5teQil/uzhuhT4id6jkrhU/kA2Zh9LQb9fgRfXdxolWF7joKBQ6VuhZI4URmNKDH0
         V+r92kq/ufMo+/Y6rU3c91vR5xosajdlOkbxz4RMaqLR+y+TATw9A8CiV38oElNyWdA/
         LWlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632721; x=1798237521; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=KoxC6B5eEJJ5DOO+J48ZvgGDlJgNvlitZ+uq1/hTSf8oZs9ZOg5gE4xfT0VngIC3K8
         fexfRkD07zuT6Clo+K6xT+2DrFQNzIG+D/qsq5Gg73i3OpralI0eXAvuqJVY+AQKjol7
         ZfiShtVZpn6jEFWvFASraFoatPSBP1ZnodoM0h5NwCWcq1EVz6UBWU3IAFToecZN6zFL
         A46yfZi3J9ZREmN5Yv9THrWxkTe37H3T3dPBCJiWXNzLKt85wPGmqYX8jGtpfNCa/Apr
         1lKZfzbT3jVJgj+K7dtR/RpeVLPR7+T/oZzkqAeR9Ut/nTWDHXilV29yBm3hWJnZYcBM
         M7cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632721; x=1798237521;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NaoEszIL81UsZrvxfpra3HYdnVBz/0APZ0OP4uTkQc4=;
        b=GBaj74ZtLu8CUG+3bab1Ivwm/5BNXFjL8w8Cf+TMH91L5snSc4CokeeWMCSPEL+cUY
         c6wdB92BQzMK9sVcip7MpR6VZz2g4/lUjMM4hs8PjEgV5/xGzYUAcF5PNA+X5vwkzN+s
         lGPOoU1v0KW7s1tCdq/ZavUqX+hwz9tX2ku4XYBEWD6fudLkrKHcr8jyfiFCkxNJ9TNz
         GiIKlzR+aERGWJP3oIu6m+XbFpf8hvWNRKwc2G0v0X9sfRBV5Onuk/U0T0LxJloldzgG
         Cls9ld/zc2mUU3h29Z6OYSIc+x5N6SyeBzIF2wWweTbCVkbY+ZMuatISddmaWf3tDNUn
         G7yQ==
X-Forwarded-Encrypted: i=1; AL+hErGJBRpQmA7/LbX5W+HRPBtWmmrVY7g3khqav05VyEbRmMhzJq4tIendFQq4kjqg5TGpgZk1UjlUmZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj5VKrG+o8AMswhy6n0P047ECI9pbTKc0v4W5ra7/FL1NvHZj4
	7W3oN4oqjiW3BPIFCSWVoxoJzVFoV9Iezlt0BhAId5+z/xxXpw231pPIlktvSXa20QY0H35+Cbx
	DnTwYvtdmuY9PDOoMfipBR3vS9/giPVo=
X-Gm-Gg: AZFdTZevXry6hHTI7lAxnTw/NEcdNsM1RgdixpoezFx1lJJF9dXU7I/9FUN/cgLrEz6
	IdMuP57r8bH1GIJd1o3zlaJa05FqakDzTb0ba5YxG5mYp8LU1lVVuTlBlxM3i7+ZupWHSJo2Qy4
	EebTSp0pheMhsCFqlfwZkPc5mzb5I8SZk8gXGcL5jUrA2i2tqy8hhdCnsS3lEx6r+cVZ8w5RTMK
	o70X4MbcC31WMoISZFrC4xfQ7ReFZz72UvPF6JAJAX94S3dModsUJxOfex7x33wzp2elRZKTUgu
	rZ/bnSo19x2YxZja4CN8Xc0EtY3dKZ6Elq8GxVDQjY+BRFtVXbUJPH+jmnM5wZLa5tKwdg2hLte
	2BVQbh17JmPIA4ClgQchJoY624hpECmyidzQDxR7dqruzqmZUSXkZez6giOXaHZvf/i1a7SXaly
	n7wvSheh9sSNpfx4mE0rQ=
X-Received: by 2002:a05:6808:4c04:b0:567:de70:d493 with SMTP id
 5614622812f47-58542b0f978mr155930b6e.5.1797632721374; Fri, 18 Dec 2026
 14:25:21 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
In-Reply-To: <a804b138861822123456f462451096d3edf69e97.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:25:09 -0300
X-Gm-Features: Aa3M54pgFQZEQhcuMmnpJfFFDlSUxv4K2YxG-e7LzMrcgIiFqMAH072b9ymy5mA
Message-ID: <CAGSyskWYsHavC+328Xn8XJCgPb-3qxrBR8e_a7NdTvgYwe40CQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 4/4] selftests: netconsole: check that targets
 get distinct console names
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Add a test which enables two targets whose names start with the same
> seven characters, reads the console_name of each and checks that
> /proc/consoles lists that console exactly once.
>
> It fails with the first patch of this series reverted, when the
> console is still called netcons_<target name>:
>
>     # ./netcons_console_name.sh
>     FAIL: /proc/consoles lists console netcons_q3GAf8B0 of target q3GAf8B=
_alpha 2 times
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
