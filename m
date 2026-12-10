Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.172.75.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926589;
	b=AEU5GOpo6iuQBwfCQFkT+3LkUrQBk/nhThNkqxLbGBueCTQ0HIKnap8QEQCWul+ntnOL
	 RNjNndF9Dk8a7YkwyMN6a/AkSm2IJEXNzlmEGsST8NVkmaGv3wKauoCAmEKfWAJlv0Toa
	 5vYL26bTjZkjSLIggUfbjVr2s25x9tTVDFatWlP29mxEjXqoY6DBkdttm2z3vfU26N0dV
	 xbF/asS2UHyuMgJoOcO8GsUEVcLULgCDdFHlUxQz39QTE5EbhiZCNB0sr+MZG0KHf+7xs
	 9KZkYl/PGeEQnQB+jM3k+r2PvMvtQDJBn8Ev2ST91jVno9UtQVlxuns/t9yaL7nYw6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=at5ZTCPTo6Sbm6oKJLZYGXdYSCPwhdTp9yRkDn1vUBM=;
	b=3q0sT3RptgnrMSeKI/g5BcqEo3g1qERWMBAAmDtu51LgbWgxwKQm2+OscYqIldiIOAxY
	 R8zVrtogkAa32v+NOxDQjKd7YgCmIpbIXeY/Icy7A59E5eqWZUjXSLi4iDbKC1JViyZu9
	 iU/nASeZc26g04NH5KXF0XzwpiDWkTtADMSRyyIjtGHgRLjwuFfvnLQOjW0N2CR5iTRuC
	 UOLAv2Ziv/Gh+Faezg8tBoeBppYmw+37mTVfMGx42mGXyvJ2LYAoRBWqwOOhgJahq6Ff7
	 iQKeixjPA9csvMDyOzylgqQZFixWsYFPqTFn8/MHMYtlU66eY/FzX9QE+kX2NwlCfAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mantly.vip;
	spf=pass smtp.mailfrom=mantly.vip;
	dkim=pass header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=SK85nncq;
	arc=none smtp.remote-ip=144.172.75.126
Received: from mail.wgnode.com (mail.wgnode.com [144.172.75.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D79606A335
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D79606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mantly.vip
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mantly.vip
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mantly.vip header.i=@mantly.vip header.a=rsa-sha256 header.s=dkim header.b=SK85nncq
Received: from mx.wgnode.com (mx.wgnode.com [127.0.0.1])
	by mail.wgnode.com (Postfix) with ESMTP id 4jlgrN6StDz3NtD
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 18:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mantly.vip; h=
	content-transfer-encoding:content-type:mime-version:references
	:in-reply-to:x-mailer:message-id:date:subject:to:from; s=dkim;
	 t=1796926580; x=1799518581; bh=at5ZTCPTo6Sbm6oKJLZYGXdYSCPwhdTp
	9yRkDn1vUBM=; b=SK85nncqnrDKoqMYQnNgQ1wxrzkIo50RTEZAMVG35cl7g2/E
	KQ31360hEhOJcf1f4z6yQx/yJHBDLz2Utk0u8H1aMl6xauP9WeMVWgT4ADekjO1n
	+QdxMwVZ+g0aBmTVXQbXwdKiTjm2+RgV6HifLd3wjQAgfW7zajZnyZiDQH7TN3De
	F6Ppy4spOoyyHiwbGTmFfiLht6Ys+lX2SaNNqTqRB/CG46LflOUmc87mEWI+8Za1
	JKZbbYv39tYDWRwr7NaeRoDP9+jygXq+bobJlJrHvai6tRcPPG74S6crlWG04jlD
	e/5Q2j41sam+uebuyM38JEVafAkpDqBkfIZr7Q==
X-Virus-Scanned: Debian amavis at mail.wgnode.com
Received: from mail.wgnode.com ([127.0.0.1])
 by mx.wgnode.com (mx.wgnode.com [127.0.0.1]) (amavis, port 10026) with ESMTP
 id 68GbMYLTCQqL for <linux-doc@vger.kernel.org>;
 Thu, 10 Dec 2026 18:16:20 +0000 (UTC)
Received: from william-x2-elite.localdomain (pool-151-202-48-158.nycmny.fios.verizon.net [151.202.48.158])
	by mail.wgnode.com (Postfix) with ESMTPSA id 4jlgrL4Lvvz2JqV;
	Thu, 10 Dec 2026 18:16:18 +0000 (UTC)
From: William Mantly <william@mantly.vip>
To: srinivas.kandagatla@oss.qualcomm.com
Cc: abelvesa@kernel.org,
	alsa-devel@alsa-project.org,
	andersson@kernel.org,
	broonie@kernel.org,
	conor+dt@kernel.org,
	corbet@lwn.net,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	kuninori.morimoto.gx@renesas.com,
	lgirdwood@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sound@vger.kernel.org,
	perex@perex.cz,
	pierre-louis.bossart@linux.dev,
	rdunlap@infradead.org,
	robh@kernel.org,
	skhan@linuxfoundation.org,
	tiwai@suse.com
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection for WSA88xx
Date: Thu, 10 Dec 2026 13:16:18 -0500
Message-ID: <20261210181618.29458-1-william@mantly.vip>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
Content-Transfer-Encoding: quoted-printable

Hi Srinivas,

A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.

Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
driver is the loudness ceiling. Even with a host-side port of the Windows
Dolby tuning, the output stays well short of Windows. Raising
platform_max to 87 gets roughly to Windows level, but needs a software
bass limiter to avoid low-frequency over-excursion. That's exactly what
SP should handle properly.

I'm happy to test the series on this machine, including calibration. Is
the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
trees the right base, and does a 4-speaker Glymur retail board need
anything beyond the CRD DT changes?

Notes and configs: https://github.com/wmantly/asus-zenbook-a16

Thanks,
William
