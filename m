Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659042;
	b=DSc5D9SmoUK9RmxC+UOLHIyNPxcumXHvSjRoPanA0rzB2FqNp6gENb8vwd8udZbTCQKe
	 61IIZugWQQMo1TF0kHMRJwYWXVR+M3q0dklQur9Ukp0VQMsHxEJtWq4lwSjpjU3rHrymW
	 5K0nKN+cgmrAQP/cQkPfzD+JiXbwHvGt7IO0EHx+jvdFn/leR1/ioBWvWf41/aw5sVPd3
	 gboXDYll5bCRLes3ZxQWHhaMVO/tem0eaPkZx+b3PWN5jC4C2tncqucCZi+pEWm4rjojm
	 Y2CSOq6qE62wUv6kN5cb5HCMFvyLu/G06rHURUgYCYEUQ3OWIltTJJpxCHiHeFzYppw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
	b=GMavJ26evfXrEzyWcPWdqBahwW/IaUyAumgqSRer74ygHPbtbli/FT8/PKaQZVAYjHc/
	 g1O0B0Mge16AWPuvZn4oD5WrDR2P/XsP5zi/89qqHjTKwzOcqoPSa2OUbuHtsoU3G/f+p
	 7kFHLglVfuCp/D0ujgDO//rq7nhSK+VhXmy+Ctas0mFimpH5a/In4+HxKOZGNuAwEVEJJ
	 PUA+C8UBxqcy8pXTJLr8jbgpYzRBg0T+XPLehb+lV1/wCG94QSYQ8UFipPui/XTPh4wLK
	 sKxiCE+5+2iwZUoGajdFCCnT2fRaU9OeFkZJDg1gcCJ/kBVORXozkL+7GGVwEYodVvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="iDlS/tNR";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3E3606A684
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 19:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3E3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iDlS/tNR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so69150595e9.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 11:30:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798659040; x=1799263840; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=iDlS/tNRFNftyxxHwLW/LH0jcXygIY/NoNGoRf9L+kMZZDZm89hCRYoioYukqwIcun
         Fb76ebwbw3rjOnROUPqiOCpTpS7DSsL1y2gQLRC5ToDeu5GV9aHSUvMAWfXsLlXm+b0/
         7hGTO3rokw9BT0f/4IuT4WnDgtMxWz9kxFlMPz1iqdiTce05xm9H/GDACRPR2foMOXg1
         BUCwBl4tuAN7WPie4vQBCF9b0p405YYLbHrqDFUfiRJ9IEODpMsXKD0oN3PRmxIDCRfQ
         yJkiOZrBmx2Pg5mWBScGS8HOpYBkVZkpiUVNICoc8arOvryboWpux5R/QgLZrUClc13T
         SxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659040; x=1799263840;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vKjXgUAxlNcIuIV+RHudvkiHLjwGNzbPiSTmGPGcnyE=;
        b=salICUedtJrylC7CmmX/8iY3/FrI4nJRqaTSGY5Sp2xp1ltkWtSNa6kZwcjZ6ihqMa
         LTGLOwjT4vkUVsJ78ayUp+APSWXKT6mEiT0Va35/U4rZYqSDCGQyCAe536qSLxSRHVJC
         sXqgvoaakgD/YWda0PcBhypxC5qYIhuWnVZESdjQnp6hBrARhclxwnCJSlK1FOWqmrJs
         rnCa89rWVPpF3MkoxecZCwlKoHsKzU8DxgO+2wUc+GeaVuV2DtUHOkD3InTbCr4DCc1m
         L+h7LXiTbVmiS3QaiyXNHIN+RDbR05tn6Y+inkPKhB7Q8Q83BuUsjeUN8LgJNtgtzLib
         yNLw==
X-Forwarded-Encrypted: i=1; AL+hErFKTJPqpls8U99zhca3IpO40l1WbGTlpUSJNfOU4YZb0niNWaDoSOFF9xJWjk75/tfvd2rmfMzBfds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTp0z1EjjyP3KJJS7q7Kg1xN3T32GX6QRg1pnGvlx7rqjzzi+M
	d1eg4/c1YG5N0zVJWFk9mHoOXDYieP1QGvC7Pj0A3ih9PAQY+VfVVkGYT2qdD9O8ruk=
X-Gm-Gg: AZFdTZenWmHhMN+gSy8p6T2kCCPA3hdB/k8GV60h4cu2KSmBUnNW8e9IhSAMBI2B764
	Jc5Di1pa/Csv2oH/OGs4arv4w0Nmn6SJbJH7fbWbfzy3T6K8x+Kr6TNXifF8xSTlFBrTUG2U2yR
	mmnE/idEt9kzcA5XyvxnPMbAj/xFLudg3wRrCIXckUh3GlZfeopabA1b4AQ9U5UPFoAJjbMBRpG
	M1HReTfIzxa2WwJtdvuzKtDa0Jt5/u+ekehMjgz3esIBuKNW/pmV4raF+g4EZqkGM0HQNedms6W
	0LW+v3oIK5sY/8dLByux1KiKtBSc12aF/UsVmOW9n5swNU4b/g6PE9cJZXf1uZeGsnIiCu5zWJO
	3eOMC9Pq85oiMtx856eNT99+oI+E/FXe/OyMa/+9IpJJW7RzBYR+J3yl3tEY86kyFHTN5BDBPuI
	KdMCbCzWMBbliwxIOdie238JtIpSXivNCap9kn6m1GCvnTrLiNKCrJp2PSJx4ud5KlCzZd4L1qj
	DxP6V9atztnochEHZPp8Odh6CW8dBS1qyf9/0/GsB4UzFg3g+ArmKJHl56hVlTIBGilEcVUzOjQ
	9Wbkgk1JzELSo3J6bZypVP2fPKtkYfx4f7lY58viQFLhVV+//v6gZDXnxAzdI6+nCbzqJQ==
X-Received: by 2002:a05:600c:c4ab:b0:4bd:b9c9:52f with SMTP id 5b1f17b1804b1-4bdcf8bb3e6mr471661055e9.31.1798659040155;
        Wed, 30 Dec 2026 11:30:40 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm892950185e9.9.2026.12.30.11.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:30:39 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, James Hogan <jhogan@kernel.org>,
 Mike Turquette <mturquette@linaro.org>, Michael
 Turquette <mturquette@baylibre.com>, Krzysztof Kozlowski <krzk@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf
 Hansson <ulfh@kernel.org>, Sergio Paracuellos
 <sergio.paracuellos@gmail.com>, Heiko Stuebner <heiko@sntech.de>, Neil
 Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jonathan Corbet
 <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, Stephen Boyd
 <sboyd@codeaurora.org>, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-doc@vger.kernel.org
Subject: Re: [PATCH 9/9] clk: warn about pass-through clocks with recalc_rate()
In-Reply-To: <87bj6a4vbc.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-9-3c515a04a7f4@baylibre.com>
 <87bj6a4vbc.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:30:39 +0100
Message-ID: <1j7bgqsh0g.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Thu 24 Dec 2026 at 15:17, Miquel Raynal <miquel.raynal@bootlin.com> wrote:

> Hello,
>
>> --- a/Documentation/driver-api/clk.rst
>> +++ b/Documentation/driver-api/clk.rst
>
> ...
>
>> +A clock without ``.recalc_rate`` runs at the rate of its parent, and a
>> +rate request made to it is passed unchanged to the parent if the clock
>> +has ``CLK_SET_RATE_PARENT``.
>
> Isn't this colliding with the existing definition (clk-provider.h) which
> recommends to initialize the clock rate to 0 if there is no
> .recalc_rate? Maybe this kdoc shall be updated as well.

Indeed, I think kdoc is wrong here. I'll fix it. Thanks.

>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

-- 
Jerome
