Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795890474;
	b=2O7tgFBv+qJT9R8gQL5q0BANxZy+USFiIhiHHXmxBli5ifHvkQbZd0jRAagC/HmxNmKq
	 hxxbVA9Igg5uGRhHmMXAetxLhymEacYHFmLT5jSnkjTrtFwXy4K1kwSvsGji3fgqFd/E8
	 Zj1Z7XRrym0EBBJxqWpOpCKihxBQsTSV5Sk+emKMXVKYEsc5Jg4w3i5h+gVtv8ulLmEW6
	 5YMNR4F0ZENBeFnkKCicPjIn8JDolQ5XkjRhJcfqZjc+Y2BItDzwRHQws5nPsAi326S3O
	 O7uBdfHn6Q0j25Cp9vGn+4k4UMFRtm1axbO+2tGydDcSgnkHbkTOwX0Jk59MUaLmHhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795890474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
	b=zYBDhPrkPeXrdZ5TJ1eGa8dFteLBoJFk2bQYZ93UqNrR8GV//rYiZfVHI4cogyFX34il
	 mRQYKpZxTtArQYqLhIspM8gZkwtZystZtduEfIhnd4qAhVGBcCDsMzdw14Nl9+vCA8Lqw
	 mjcVTfojeZF70b8kzzlA8c633vkm9eap7T5O4qBBRGGaExLoQ1Sm89DTqzYsLT23OQdG/
	 z8fo723zI1iBpPIUQ0sSVtPj2+4ul5WvsL4CvbsRgV1VIZw15w/sYR2P4b2udBDmS85rI
	 ErX9diqn+26ExwNCcZk9bLx1rJkCh5FAxRegr57icY2BxOqMJwSnKgMe3hAdhcaTH3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i5ph78qm;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E31606A6B9
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 18:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E31606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=i5ph78qm
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b2d14968c9so86184407b3.0
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 10:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795890473; x=1796495273; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=i5ph78qmR6TS4lDtiPa/uEWjxLt7/sYnXoM8P4ugjRid3t+og6xxwR5T7r9B3WJBlu
         qVIjeYvpPsRCpyvSImvNGhvs0oy15P3XvItx2HsaBqdNkBDzPQlBLEAoScg4dFJpEcCD
         HELWeMDHrOmbKAhaSHblth7pbaJlLfrozG0oY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795890473; x=1796495273;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PW6VqNGtt0Xn7Z9rDv8x1cEDI/qhpG4GN81tYMe/l/E=;
        b=b64vOZlBpbZETEL2N7mGLIrqjO1Gdd6Xy1T8vPip2EZrQJjlQCT/zcUtlcOQ9uR83L
         Y3QkZr/9ud5cK+iNRLL5DQXRxTrsiWD/KRrj+upt5RvDoueR9AI6AG+rJNyP68hVOKD1
         Wwz0p0FPOFNDDUtYHqm1qQlBnBjLIsCKsZcMNuTlciRSXk8fZSoxRwCZDsYAHJS+CxaU
         hbrESx374wnxmPPivTotTRntQ0DiEYPbs+8YtM7BPi2os7b5Pgenq42V+jWpJKGA7y0d
         30CJC/lKbxkgp/3RFyhnKSyVEuzuVJfcMkoJXv9rOHWsm1Rc0H3OdYdZvdWH0xlM6H2q
         HMmw==
X-Forwarded-Encrypted: i=1; AL+hErEafwjuTFYBWx5Gs16bKiRGohkwZRGGxfCih8fhnRGg472Qg55+IHp/u7XvPE4AgbUnAmIW+io9HYc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Ux8yr1Wh1PkdzNvWRq5MovJgnLijjqhIB+7Qx6MN6Trjphj9p
	Suja6BsyJV989LWQT3YUudtMZHF1U92pHhUJ+/QQz/1ZKfpi3Ks4ew7dWcZ52cN0luk=
X-Gm-Gg: AZFdTZdByHvyI/dC8j2Xr19s1lqfaTGuMYrkSEVEzF6AHZ1y3kZYJ3FtYdvZ80p9TzQ
	ifSPaNksTbyxqruojgu4oxL9oV2Z44cPTtF/WVbtDXWGAxYQJpJOlxbJSyAHMi8EZcPiYuDy14z
	hFb+yoExLETVlruFMw8TnxImMPR5q1SkDrpoms8wPO/WF8LytfLqITAVNHRWbhrwiFA4LgUQUt+
	bmntAcV1KFEzbmxbEFtkSolvpYt+ztwDt7lSyjNxvCaBWowRliiuWVh1KSRFUPTAaUhT2LW/2NE
	NvaJJG5x96GV89hh7L6RwXoXxrVWyhEwr0CZdETJaRT+1yCczkDkQngfxnlOsip/8Dd2etqVUIh
	oOPUdeT8yrBlbON5YCJufzH4tTtLCCQhmkHsGEVQof+KkPP66FiVZLSgPE/5RyBitaFJ8OcqRzZ
	Ale4j9ZSd3VxDhQX8IM1I+AfYB3TYx4/IcTRXLeyw180/Zv16b9nVHxNrrtCbM9lveFEtCs5sWZ
	Yq7nxnYVXZU4oxK7zomP/XQRgECMM73G9lClxDDTQlJofwob7vb8FyoHdgOCyzKaWy68ybvdnyV
	jfXl4zNiIg9k5tneynWfhXpoRGMNTFLqk0fWXd4IN+BDKViaL+SNKiRvG5iHFMqhl9/UmhgjcKj
	btxzWzdTpcu9BEqA4gaY51DP9U3iJGHQADqBnrv9WRQC0pHQCUJ7/jI60+YwEtdLCliG5SLHbVM
	l/TNcA5PaTaqZt9qykrDFtRB4gCPJWJj41EgbLJd16oC7hMzPASmQG6rFC0UjauSdY4wjJZKz5y
	/KSlQLzMAO4u+Ody4dwQI4=
X-Received: by 2002:a05:690c:6213:b0:8b4:dd2b:10dd with SMTP id 00721157ae682-8b52050f0demr78249287b3.64.1795890473377;
        Sat, 28 Nov 2026 10:27:53 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202f90casm107671227b3.28.2026.11.28.10.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:27:52 -0800 (PST)
Date: Sat, 28 Nov 2026 10:27:51 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Alexander Graf <graf@amazon.com>,
	Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, kexec@lists.infradead.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/9] kho: Make bootmem reservations visible to fleet
	monitoring
In-Reply-To: <2vxz4id3wgu7.fsf@kernel.org>
References: <cover.1794383544.git.chris@chrisdown.name>
	<c41c639fc5f453d60a265ba42a233f2ea5b48319.1794383544.git.chris@chrisdown.name>
	<179443886218.2329176.10742245280418377061.b4-review@b4>
	<20261113003059.056dd036a6546756@chrisdown.name>
	<2vxz4id3wgu7.fsf@kernel.org>
Message-ID: <awsdJ3sKM6Kq28Yi@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pratyush,

Pratyush Yadav writes:
>I have a internal bug assigned to me to fix this. It would be great if
>you could fix it for me. I'd owe you a beer ;-)

Deal :-) I'll send it separately from this series.

>Is it really that hard for your collector to sum up the areas. I don't
>mind this change since it is in debugfs and very simple, but I'm curious
>if you really need it.

No, summing them is easy. The point in v1 was that the collector wouldn't
need debugfs at all, and once the total is in debugfs next to bootmem_len,
all it saves is a loop. I'll drop this patch and its selftest from v2, and
we can come back to it once bootmem has settled down enough for sysfs.

Thanks!

Chris
