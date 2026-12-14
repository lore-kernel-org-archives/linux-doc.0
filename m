Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261386;
	b=PA76VcEhv7bYUPhiKaJ+p1JahfRajF1tFTsKAQ9cOML2G8AVEvYd7C8a6QNOPoJ7jLCe
	 vNXg7vJVRGSpcY13NkaFuSa7KcIvWalOluggWpkQGi9JVTjm0MNxfxhB0p01UdkFiRCJz
	 37eUcZ+j/p2B0TVY+xPyZ+LBsFpBbxCr76UG45Ao1MveukWhB/58hJ2VdgPJFWuxtf0ZC
	 RI8RJgq/k6pLyMtj095CjraCdOkktofJMdWtvlPCXMzJxBpKcIxNFMUInL185UcH5B6im
	 yI1VGjbZ2dtS2SX6g8yyDKuuCX02gV//AEVXuKwL3Bm5Vxgou+Lb71fyk1RP1zCclOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
	b=Pt7PY3wacDJB7Zz3inO5M/m1iFgAwCD603ZBfz8TK1DtPI+KWxdtL7oqZ8G/r/e2TIFv
	 HhCgpIrgYePn/EwJnWd5g2U3S6BMo48qAgC0YR+GriM49JHB4sr2JksZY06NswInzhb4D
	 jQzAHJTqBfZkfcUxbBK8zcJYNDRM54WajZv7KnTS6W8JypaqhFmUYq+yzoBcKQM0M+9pk
	 neW36tWYdpqGw5bWSTHDBXjiM+DWTETPSvd1p9aPeiA2aghVpjXV7WV1dZa6JDK2gzDsW
	 1UifzdzGFS5MSqS3uMps0+F8kej+JbMiUqwwE72IuvRMqx/DAaoRNFWSDt+vtL2JN1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTAHELVe;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB3AA606A327
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 15:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB3AA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aTAHELVe
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1795099f8f.2
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 07:16:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261384; x=1797866184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
        b=aTAHELVexJrUT1yh6Vht8bAoysPekDEXDTbnH5sknUYIDwM15ShKrN2q6BhnE2riP+
         gdEwKtQ2peaMcC3O6tEsoS8QThdAlG9/8ISNg9O2RHHwiXp4KfDB3ndd/WGLqrzrzRN0
         lfXb0FBZTGV2Tv2uLj8r8EZSkACihIYta2KM1hV5Ii0hxyGNQb+0QgCEiVPTgizMsfVf
         8s1DfoM88+lG3eNac7soguN8tVWy52TJbRj7BzMCrXkdlnMwmw1V3JDpYReHJHKk5PM0
         GaWgKIj+u3wzpWcllqK5yOyyorGRzap7gqxzqYsqPB9+Z3MevjFRpTGVtXOIB85WzcFX
         +yhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261384; x=1797866184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YL8SWERqOQz58jL3HoSRP4CfrRlj0TKRTXf/XZEcEKE=;
        b=ug/dX6r+7dwColOsHn1XqwRx7PUKo6Xj5v6jUES9zUZPDuDufjz/w64d4ZQ4PQv49s
         H2OGWOlKBnwUxmNAu1vVrJ+pNxn0PtIBRBDi1yEsLEXcs9PsZR6A8w+Wq0fWD/VqkLZB
         WiToNWpCJ0fwKxnEV/YoncxQCl6dwBptNLhuR9HDzK3TOWekUTZtqenZWrFwXnNql3Ck
         pE9K4qx7XXWHypO0bhHIjpEYh+jUzXmpeSVSCg6U9sL91CgvIulCauy3+Mibq14fQW3V
         tAr600G6t9evwLy7+MVWM1Bd4g5LmMRB9XQP+xJysRNY8s6gCmDT0DhR23eET0rl4ysL
         zMjA==
X-Forwarded-Encrypted: i=1; AL+hErGDHDfLmKQbYr4c0RPVfkwPLyFi7NrLEKXKI20VK+irUXmNwlTdQwFF/KS48LTCVYvcFX0BeqPiDoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHs07Wp523jzhZI5R9w67ATWb7Ia95iZCBeuYsvyAXaTG4ZHRF4
	lBEq92lzXusfyysgo2mJgwK+FIiz1B9CydAqC1m+jYAeOcfXDMeZYyMZ
X-Gm-Gg: AZFdTZeRn8a6qcJG362OT2AWs5wTFWJbWeOSly7u3EWb5OpNTL3H5HgmDdcgadH6Prc
	aDZUCv7Wqow7GIJdaNd5yreHyPcItm5Dzbx65kbmU9Q+4JtMsuuu2tFCx+3VgCmsLA+HqxeIMT/
	aIJvSP9emz0EV/te8eSyZg5QCJyaIaqyeIDMCeprWPWGHmgU04lxUmnrvcG1eMaQepmOg3JxsWG
	CGslw1CAzR0DbK1EP3lLKUBnHaW27Fdzgvy3WQsxlrTXBcUGEctUYwNetvnrZbtXTz24V0ZA6Yl
	psxcp9iWHZToH+wujG3RQaNc3gyR0VFvQI4GsPOmdkXMbn0PUJQB/t5tNR5q6ArOdCClX3Nd6jc
	LdPpyYyxZxwyIYX2eE4a5LnaNgM2fJNEe20GQ3L6W20v0Ud6lIqwqJ1VqY58subDQ15gnjUnZsh
	xVhZZ6//zY4PwiddfivI1hZ9zb8CI9VuMGN4V0m6ukqznyoXGAi9pEBekfqsomvVY4bTEQSV5vY
	0X+eOiP1B4NeD8uXEb6pyohKH5MdhCVUiKYEa+KpVl4hZ/n6df2vysH5arAg4H1b9Ql+7wnFnhP
	mdLxvLc5XKKWRJA45LLxwJ/MfHFBYuBBnKO2HZV4
X-Received: by 2002:a05:6000:4509:b0:4e8:45d6:a605 with SMTP id ffacd0b85a97d-4e845d6a65cmr2166314f8f.23.1797261383911;
        Mon, 14 Dec 2026 07:16:23 -0800 (PST)
Received: from [172.24.138.145] ([137.71.226.102])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c20941asm10805850f8f.12.2026.12.14.07.16.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:16:23 -0800 (PST)
Message-ID: <92c53e75-40a1-439f-b063-84f9c11eb0a0@gmail.com>
Date: Mon, 14 Dec 2026 16:16:21 +0100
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
Subject: Re: [PATCH 3/3] Documentation: ABI: Document AD7768 modulator
 frequency
To: Jonathan Cameron <jic23@kernel.org>,
 Janani Sunil <janani.sunil@analog.com>
Cc: =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Michael Hennerich <Michael.Hennerich@analog.com>,
 David Lechner <dlechner@baylibre.com>, Andy Shevchenko <andy@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org
References: <20261209-ad7768-power-mode-v1-0-0489ab11896d@analog.com>
 <20261209-ad7768-power-mode-v1-3-0489ab11896d@analog.com>
 <20261214030415.6171b8af@jic23-hlaptop>
Content-Language: en-US
From: Janani Sunil <jananisunil.dev@gmail.com>
In-Reply-To: <20261214030415.6171b8af@jic23-hlaptop>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/14/26 04:04, Jonathan Cameron wrote:
> On Wed, 9 Dec 2026 14:45:51 +0100
> Janani Sunil <janani.sunil@analog.com> wrote:
>
>> Document the device-wide modulator-frequency controls, their
>> relationship to power mode and per-channel sampling frequency, and the
>> decimation-preserving update behavior.
>>
>> Signed-off-by: Janani Sunil <janani.sunil@analog.com>
> https://sashiko.dev/#/patchset/20261209-ad7768-power-mode-v1-0-0489ab11896d%40analog.com
>
> Has various feedback on the series.  Make sure you take a look.
>
> This description is useful because it makes me wonder if
> the existing oversampling_ratio ABI can be used here.
>
> If not I don't mind adding new ABI but I would like to understand why it
> isn't appropriate.  Oversampling and decimation are pretty much different
> ways of looking at the same thing.
>
> Jonathan
>
>
>> ---
>>   Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 | 22 ++++++++
>>   Documentation/iio/ad7768.rst                       | 59 +++++++++++++++-------
>>   MAINTAINERS                                        |  1 +
>>   3 files changed, 64 insertions(+), 18 deletions(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768 b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
>> new file mode 100644
>> index 000000000000..272cd4f56d7b
>> --- /dev/null
>> +++ b/Documentation/ABI/testing/sysfs-bus-iio-adc-ad7768
>> @@ -0,0 +1,22 @@
>> +What:		/sys/bus/iio/devices/iio:deviceX/modulator_frequency
>> +KernelVersion:	7.4
>> +Contact:	linux-iio@vger.kernel.org
>> +Description:
>> +		Sets the requested device-wide ADC modulator frequency in Hz. The
>> +		selected frequency and corresponding power mode are applied when
>> +		buffered capture starts. The available frequencies are derived from
>> +		the input master clock and the MCLK divider settings supported by the
>> +		device.
>> +
>> +		The output sampling frequency of each channel is the modulator
>> +		frequency divided by that channel mode's digital filter decimation
>> +		ratio. Changing the modulator frequency preserves each channel's
>> +		decimation setting and updates its requested sampling frequency. It
>> +		also changes the set of available per-channel sampling frequencies.
> It is a bit messy because the filter type is non trivial but in some sense
> decimation rates here correspond to oversampling ratio for which we have
> existing ABI.  Might be worth considering if we can make that fit rather than
> introducing this new rather harder to understand extra frequency.
>
>
The idea here is to allow the user to select the operating point of the device via the modulator frequency, which corresponds to its respective power mode.
For example- a 32ksps and a 16ksps can be achieved with an x32 and x64 at 1.024MHz (low power mode), or x256 and x512 at 8.192MHz (fast mode). The control proposed here allows the user to decide the power and noise operating points via the modulator frequency and uses the existing sampling_frequency attribute to program them.

Best Regards,
Janani Sunil


