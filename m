Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632275;
	b=tJRTJ0F6sCwgqoyezytPgSgcrpPslQvqeT+Nr1l76vebnS0xiAwXXST32FjIIXzLqMT4
	 3dPatcA1zaY1EUTiii89JyccaSatCKX01Fhupi4Ccy701oI8NAOy4ISw0PBj4N2wsopvR
	 2jt/o/Gr72AgMEWVtamIu8Qc2nwpth0118R0DZj118kR0YWMMLKG0LvddJLVJ8slzwBMW
	 ZZ4fZhXPGbdMpSnqCP8NqUiGjEQ5kiC5141WMlqUcs3LOXB2d/HfOWdA2nIaxsYxkkA27
	 IZ8DyA/Rw4L/nMyzt11bC8aEr5rizbYbF4Ae5tMZXr8aXfNb5u/+o8eABWzOCNCcnmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
	b=E456zXjCunDKpDdq5kIhvvtrzM24nQFCpD/FpNNsj5Rr2aRW86xGO/qGId9YTIvXN53R
	 EFFn241/ouXJL8+TyvBvBOFYZgvL4wBpsbg2M/Au9uuNMsMr5ikTIPTCJERNfZ+Sg7wXE
	 8iB54ts+b3/MU3qTJSxBxbphQT2okaDSguGUqkGG6uOZFYBuf0rbgTMLNnA8F6rpJwgSb
	 djA6ymmgclh43jvdygxTnxLYlD4qY1jRUp+aNNhoLyEGuSHX3ZkkKd7harK2tIx759zzL
	 wK6WvQZRY0FgrDtv0nJ9VuzMtjdMjGpu1iOXN/KOT8SXb315zshjGy7+sLenrg2ezPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7CE606A321
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 08:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ja7kc3HC
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1262135f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 00:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796632273; x=1797237073; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=ja7kc3HCIuqf5yrB4zKHkdfpRMG/1OP/A0m56ENDpGZ9GJSQa1TdmByKx2SgwvrOwM
         L+rZJD0Vs9ms5OpcuqWvzg/PLAG5IIkhvErI8v/zE38BCrBjtEX6KO+TO6iNUMiyqXS7
         /36Ehzx82tJ0c7Zp+5wfO/5KhgaQfzCOjU1DuGZbNSSYCUN0alcq/v+YpJFIHIQ0PlsN
         HwTxx2F92BsgzQjphSscWJDWbCEcYfzrFYaFFC2LIA0TPwbqzVX9tK/Eqcm23rST3Usv
         NEjSGjZhHYAJg3+oKOYEKUyTq4RUjnCxosHhNAqWztU8aOxMsPrFKR9Oa+vhz0jFzsq3
         We3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632273; x=1797237073;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QmpXuBbQQo69gzcKFMxEX/6UjiLkhMJzNrE1kHbt+5o=;
        b=nex2TAQaJfp6gaOYGUxqDVp/3WV2es5AbFrU420BOQl2cARiEk3VMI48+ACOFdnnXt
         nYR1OtjAUrRIbbNuYd/OlpG/0yud+CbvkFnMlhVtOJ9P6B03APDr3cswqtnxX/pOOOVR
         40yE9fdzLv+rADV7ILVyH46iRm7nNtNbTL5bMwThcJB1U8EPmU2M/p0K3HDxQ8QcREKL
         apVlUJAary/thQJ6GlJ1+yNh2MTDlbUUp7NdOMBnPlOeTceWiQAMhkDydoR3JjkKuj3O
         81DJnr/SUgr0IG94VHlsHNGJpVBnJ5zng4PO+N/Hc++7UzQ6waBPVh+47WL3mY1f+Cal
         Vuxw==
X-Forwarded-Encrypted: i=1; AL+hErHdJdyXMBAswMSXXh5ySPlfZhBgL1DvMJSgzI8V1e2LhzF6hpFl4a5rPW3POiiG6cklSvQNjk4u9YY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjwTEz2MpFTa1afzYxSAvSQnrXTfMvZunhg12jHihLbhCjd0J/
	1kniTkJ44Fh+LTfyIybKm9iA59G2QyRuAf8e8W5P6z0I6SSnSie2QAZ/1GRYQNxdRRg=
X-Gm-Gg: AZFdTZctFJ650rXZAj1rgiZ1n9TycGz97KF5QXuCUyAzpd5UZmOWPTq1frg5oibMyEU
	MEAYB83BbJkhaHQnubU8771LK/EgsswEpBHi6+8aczd9XBqDluk3l04lRGsAG1fcZ1xJuP/KBmd
	NwHsAQSgNDgujnoc4oIa/MVXJWzapl1dcjz545sYdUe+05/KnfkRqT+Mvo43JBrIoeHY5d1P+m0
	5NON+rgkgSVbKR6Zib7Q8E88hcncCkO4AMpJsYC54ia5LYVdENUeNIdlEUbqW+CU41CNjjhC87w
	hMD5NiXHjtpxWunFxx8XlPvL/2GS6beLjdJAYap/59lvxX/QEPKaauHTXcvWrAg+G2xeC1O/PoB
	I3hAoF/Rv1/WcFHr+iMgYoDXYT/3grg5uBBQiqnzpC7WOr9s3MrXtVtFGdLPBhUVbY5Rei2GbBl
	nmStS23WVYvI//zRU20KTfdy1WVx/iBrW6UNb0cA+Pt0H0bl9HKqQB3re/adDc1TDKt5LKHdbVy
	y2VUH6xiaEO/TH5SHml0ZANjee9ykiEyOtgSDedJL3S6kKp91kFDbCWdlnt7435+h62HkMYBt5I
	iDF/LvPN86QC3BDXpMs7+YsVKmvtinRWq/PuJ/DD9/1SMq0z9jBX+GN/5DFfYfn2X5JACWbVtJd
	uyAJGDgv+88cmYGfw5mjV7bx3z9U=
X-Received: by 2002:a05:6000:2310:b0:4a9:4dfa:c150 with SMTP id ffacd0b85a97d-4d1ea1d5f3amr19982448f8f.33.1796632272987;
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:d450:3fe:c800:52b4? ([2a01:e0a:106d:1080:d450:3fe:c800:52b4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb80sm23406623f8f.36.2026.12.07.00.31.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:31:12 -0800 (PST)
Message-ID: <64514cc4-5f34-4cb5-b7ed-fcedad0bbff7@linaro.org>
Date: Mon, 7 Dec 2026 09:31:11 +0100
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v8 0/5] iio: adc: add support for the MAX34417
 Four-Channel High Dynamic Range Power Accumulator
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux@analog.com,
 linux-doc@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
 Marius Cristea <marius.cristea@microchip.com>,
 Andy Shevchenko <andriy.shevchenko@intel.com>
References: <20261130-topic-sm8x50-iio-max34417-adc-v8-0-6efef2782816@linaro.org>
 <20261205224220.26f7fed2@jic23-hlaptop>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261205224220.26f7fed2@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/5/26 23:42, Jonathan Cameron wrote:
> On Mon, 30 Nov 2026 17:30:34 +0100
> Neil Armstrong <neil.armstrong@linaro.org> wrote:
> 
>> The MAX34417 is a specialized current and voltage monitor used to
>> determine power consumption of portable systems. The driver supports
>> getting the channels voltage, average power and accumulated average
>> power and energy over an I2C/SMBUS serial interface.
>>
>> The MAX34417 datasheet only specified on how to calculate the
>> accumulated average power, but with the Sample Per Second rate
>> we can easily get accumulated Energy in Joules.
>>
>> By default the IIO driver only supports single-shot Voltage
>> and Power sensing, but the accumulation can be enabled by
>> enabling the Energy IIO channel which then enables the
>> Continuous Accumulation Mode.
>>
>> The counter is common to all channels, so when reading a single
>> channel we will copy all accumulators to registers, so in order
>> to permit reading individual channels we must accumulate the
>> other channels in the driver when Continuous Accumulation Mode
>> is enabled.
>>
>> The get_unaligned_be56() helper is added since we effectly
>> get an unaligned 56bit value from the HW.
>>
>> While Analog Devices originally provided an HWMON driver for this
>> IC, using IIO makes much more sense because it provides
>> much more flexibility to support getting the power values
>> and will make it easier to support trigger to dump all
>> channels in a single shot and then support the Bulk Update
>> feature to update all MAX34417 on the same bus via the
>> trigger mechanism.
>>
>> The v3 implementation has been completely revised since
>> v1/v2 to better match the capabilities of the MAX34417.
>>
>> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> Applied to the testing branch of iio.git, so lined up for next merge
> window.  Make sure to check out the minor things Sashiko called out
> and send patches on top if they makes sense,

Ack, thanks.

Neil

> 
> Thanks,
> 
> Jonathan

