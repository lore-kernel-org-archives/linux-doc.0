Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658880;
	b=FvhOWzPcLeqOd2gc5ewGxmdNVLpHXIDwfqG2aJmc4uvYvjFvfzQXH87T7JeggIQIfpNF
	 J8z/Wg6N0P7vM2tzEAKca40+rr6NX0+PbupzcR3esN5AoV8Ub8l63/kJWbNP3CepGPeL5
	 /D+5mpLVwqS3wnuZGXYiEbiLMpbUCktJLn086pwyML8Vve1baVRC5noFtr2Xao3lO2+X3
	 xmmVMlUzzrS9AjvVqQVdQ9Zr2nVIL33ebbM0wTC4FWLmBoh8txupuUe6hXdIrYlUIkeAe
	 MoKhjOR2TO65b+WhY0e7snyyR6WiGPVwJPkoj4UfzwwQNKXcTnWhXRj5oQWxi2OuW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
	b=gk6cIWWiY+Y6ZADOe99LcXE3RneQYVAyJQ0UUx1ncGe5JBAXlD5KcBam8+4tmjWOZIyZ
	 aedinb6DCK+DE6T4qY4vGG8XtxqV1tfoVfVYx9+A/RXjGokiCwVPKo9vOokezeUJQ1yXw
	 bkrsAUSPXpZ3eU6ElV9Bdf3l+Mve25Jx8rZM57Q8Q+ZVQTS0Huda9yLTctHvyKfIVQVnw
	 T81DfRypPXuc+7H9RQyAQ+rlt8M8VC3rmEF7qJfSVBq+jTxhDYNUSql00gaA+gkthwZu+
	 k/nm/ntxjNiEoXGmKh3ezy0CaVwppzATreAeNt7EucmwLPJ2jsOYCSWFMDO9kI+wBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C04606A687
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 19:27:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C04606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pWkxkCF3
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4413507f8f.3
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 11:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798658878; x=1799263678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=pWkxkCF3iJOXXaOa7OwttdAsq2ycQKs7ErSUK2UhajpW2lJhBr4UpfxHmUxIkBXA0T
         /XqiP34QNOD8pf2TyF3LGDkQtS4TqwFoaCRlEmsFL6NwsMtLETJjaVuw2+4obOHai2tF
         RSkBzVr6QYoJ8n62+VXlKovNUKS689UFuV1VQXkyQZW23gakB0j02wZziSFl5gnRDQ71
         aLSl+owME+BSvwURAC8YbTVN6kI09Li97d9va+EWmsn1A9cwxeySOGPXRWWYyMACVnYm
         5m1Y0RWuQSHjTA0auq6edRFDv4Q6D2QTIGiP67oq3BH8dHrJRcZqQCEtXCC6IhBQ1ho2
         rHYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658878; x=1799263678;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FJsaVIJe9kpj5on3BC6yq9FAoMKVVzmdBZZt3w/wwdQ=;
        b=WLyl7cXPvKyrZKP+qQ+suyEYh5btgRrejV3G/q1ZrZ/CxQNhwqCasfkeT0HwEk+kGj
         bYB6ZnhR5ab5JedcNDitCNH/pYh/kvx0fHPMHPtqWNwCYaYGmorUfkGCvceE7GaIshXb
         CJ6hrEb4gswNQL6ck0IyCBhC+ZzWrFk6uvcj2Sz3p3XvEOdagycqQ7qEaOxTCoWVNL0/
         mFpkegOEWX8Dm6/V5tygAvN8I/i5LI7XsbZ9u7oAlTuIYwxfj2/3/soQdex/Kma2J9Sb
         bTY3J/YF/hSyi0Z0Ve3mTkTNr8aTMIh1urg+ZjUsh4kSksJyDpTpntYVBrLg9xUA22pX
         pBEA==
X-Forwarded-Encrypted: i=1; AL+hErEI3EL66ykx6X+3JkBhPXBMq235yI5F4kxsGZMuRNqiMRqT9Tv8cOQiW9ALFfCVlBPj4kjWahmsk2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLpywu/EQr1Itxac2nheQLMDAm1voYzYtgBloLIrtlDtQ5VuOD
	2OXO5VLcb4ZCS/iH6St1SU0dgK3H2xqdEGhiBHbOM5265PcZCo8DXSXbwYw7JNkJEP8=
X-Gm-Gg: AZFdTZcPn8NXMZDOJNlnb7dcFlql5bZtg6UtGOFROdj7Xz6ZV6ipDyQRTwLl18bcgZA
	ljkoYprujwsA+cMPZ4rF5rzfZA6aNawua2rI6BLhOH01Y7dBWBOwAyoh0HXVh2Yw9a5By0fNQU4
	cb+X3l2Mt65/O20fy+Vm7I6BUfdZbw+Yk3a7Xo/PLWQlVW9/i++wD7gYUoGi+Q4I8W2r9Cqirtp
	nsjdVdt/Ovt4AHQbnEfPSPBbEXZA45CMzTVzoG3hBNhr/7leoxPghe/sI0NFRItIuZSsrR4WMJw
	fiCVjmfwq4DSJ8dl8wpeOZpvmNhvdsvt78sB7gVQY+3Y5QhdranXzd4OhBcfpC/0WNwiVLATR1u
	zawEjfD2Xz/RhE/LcLUzSGj1ZWtrPNs5oVQBG3qJaqcediLp4amg31jHd1mz5xpkJdnvupQ6VoB
	r213K+24Ir0g0wzgM+Y4PtuDRFya1z6eH4fqxHZH0/Y/bSmO8XVDQ9PD6ltp6rWEnIAVmREW2CP
	JRaLcIwhCfp1kz5DjFPcEJNz00nZfc/+nf7olDSvu2pGJVfLiwldyyzQ1gvxqf/RiMwnVkvLDd8
	a8Yw8ZE215bXpisxw5iR3zoI23syekPyINbSEtnPQPHGdUlH+ENQil4K+vkEcQ+zsKIDzSqNWqG
	NAgeyl1J7RDLHVPux
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr42982687f8f.24.1798658878276;
        Wed, 30 Dec 2026 11:27:58 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f169a5492csm20912066f8f.0.2026.12.30.11.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:27:57 -0800 (PST)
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
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <875wwi4v6t.fsf@bootlin.com>
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
 <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
 <875wwi4v6t.fsf@bootlin.com>
Date: Wed, 30 Dec 2026 20:27:56 +0100
Message-ID: <1ja4lmsh4z.fsf@starbuckisacylon.baylibre.com>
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
Content-Transfer-Encoding: quoted-printable

On Thu 24 Dec 2026 at 15:20, Miquel Raynal <miquel.raynal@bootlin.com> wrot=
e:

> On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:
>
>> clk_change_rate() has its own copy of the parent switch sequence of
>> __clk_set_parent(). This copy has no error handling. If the hardware
>> refuses the switch, the framework continues as if the clock has the new
>> parent.
>>
>> Use __clk_set_parent() in clk_change_rate(). When the clock has
>> set_rate_and_parent(), __clk_set_parent() can now program the rate
>> together with the parent.
>>
>> If the hardware refuses the switch, the clock tree now keeps the old
>> parent, as the hardware does. clk_change_rate() still does not report
>> the error.
>>
>> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
>> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>
> Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
>
> I don't know if you intend to prevent these fixes to be backported or
> not? If that's the case I would recommend to explicitly tell it with a
>  Cc: stable-no-autosel tag (I don't remember the exact line for
>  that). If you however do intend to see them backported, an explicit tag
>  might be relevant.

Good point. I don't intend to have this one backported, nor most of the
others. They are behavior changes for things that does not seem to have
bothered too many people so far.=20

>
> Cheers,
> Miqu=C3=A8l
>
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

--=20
Jerome
