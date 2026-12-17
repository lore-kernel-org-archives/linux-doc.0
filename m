Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525763;
	b=YXVxh5ubH+VOaHiqniTsVHS3lh7fWryegW+/x3ltCW0Bt0gG22GR4Haml2TsVz8nAoFq
	 Uh3PYZoo8gYdB6B9W6sAbCXiTQxPThpuD2IPSwpYK4k2bn1D2Dk0gTL/0wj37LG/EZB5u
	 xWNWLYRenSSbS54clFnULQMKLow9sAJTAK9dJg1+Lds2D5qX650KsH4YiramW4cSNl8uw
	 /SmxVMhSkCREZwC4meRKP66+/rXeBtF/GyBRgDN/Q5SN4agiSABzqkizfXBkp8TZKY8Dl
	 iIW+sgMREw+Yq1UVZ1RxMug/dv/ObqdAlK3vqRcmNsCI3HR0qlRK+xZi6mzI6RHvZGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525763;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dMXoLpOcG0o2uW3J502AQr59c4uYGiyQ3iYg29IDbws=;
	b=ph2SvP9S4IgamDYe1rl3539PfbJ4zA83vUhhFU3pJ3zTCVbn6oLGz+5npCqt29CzuWFO
	 UvNziipTY0L5Fnyf6q7aWJR+g3iAeUFeNUw9JEqF91x6SiVmX+gD/93zTMXP5griW4FHM
	 IelbP7IO4BAeG4WW8xQ9P3Y3M1ZjDdrGGT2cVdlf30zCgcl2Y4QTp0ewvf+8eFiNqftF0
	 iaBOE3GyB8kDE6wI2HjeLXqDyz8kIGyC0Gl2SfmEHhukeFoLs1POuDuvxeqKhcCJ34QKG
	 Iaee1+6sKJmy0Iesu1o8x6AWwZUW8aZvljKj/kMeBGgPecNk+7BDbNLuBKAXImcuFww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=j0hPsB5k;
	arc=none smtp.remote-ip=95.215.58.209
Received: from mta1.migadu.com (out-209.mta1.migadu.com [95.215.58.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D213606A323
	for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 16:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D213606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=j0hPsB5k
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l1K/D3v1OM1sIollC/1G3Zl0F5kY5uS8WlUdAr6ehXY=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797525760; v=1; x=1798130560;
 b=j0hPsB5k9FKf14XHCzq5xeIrWE1boPkUtKxR4X17+PZ4OXgSNos3unamA/fSI562e4mFZqx2
 QRL2pb2o+wy70b8+qFoRrv4yHkoVCBHyIcupqfYQCdt+PGdYojXjGvrQShfHvjqRTf30jOSvDZS
 kW7m7rBa6v3u85jKp0SklT9TmKDzd7K5j1GHhYbvNSMQt8sJewymJaPTlEz8aTaoUXYeu7t6tVV
 AYJrhwSIahJO5lGBZmbYyORJi9HHtXZM2cNOnjEoH/jcdD5ycXWxluBN1uLFx5dPYtsjGPA/cbG
 XNzuE4URbKjKoGk1bkeBsk3yK8+ChbDc4nE1rB5z2sTMQ==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6df02ae96477c0d8;
	Thu, 17 Dec 2026 16:42:40 +0000
X-Mizu-Trace-ID: 6df02ae96477c0d8
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 00:42:32 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Ronghan Yu <dDostalker@foxmail.com>
Cc: alexs@kernel.org, si.yanteng@linux.dev, chao.liu@processmission.com,
	dzm91@hust.edu.cn, corbet@lwn.net, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/2] docs/zh_CN: translate
 admin-guide/perf-security.rst
Message-ID: <ayQQ-NIbrhzRhRly@wyuan.org>
References: <20261215172340.944876-1-dDostalker@foxmail.com>
 <20261217154935.111292-1-dDostalker@foxmail.com>
 <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <tencent_A38B491C4C139399835835E0F2FBC8BA0807@qq.com>

On Thu, Dec 17, 2026 at 11:49:34PM +0800, Ronghan Yu wrote:

[...]

> diff --git a/Documentation/translations/zh_CN/admin-guide/perf-security.rst b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> new file mode 100644
> index 000000000000..ebd0cb040716
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/admin-guide/perf-security.rst
> @@ -0,0 +1,299 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/admin-guide/perf-security.rst
> +
> +.. _cn_perf_security:

Oops, forget to say. The top-level label is not needed, as we can
directly refer to a file by its full path in kernel-doc.

  Sidenote: Even though the English version has it, we better not
            add them just for "consistency". Instead, contributors
            are encouraged to check whether the top-level label in
            English version is actually used or not. If not used at
            anywhere, it's highly appreciated to write a patch to
            remove it.

> +
> +Perf 事件与工具安全性
> +=====================
> +
> +概述
> +----
