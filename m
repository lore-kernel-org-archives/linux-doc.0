Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696629;
	b=42p/Hp3vDQDqA3WguO35b5XmJsjVhMQaD/wRmWYBlWSh+HA1W5ydDl59j9TnEKp4OPz7
	 /DkXqvc/FeVpzjAUCbFlyOmW1CJEppVbtzg7QP/7NG63RCNkUNM6W/xPYmBx4XVNWIWs4
	 +EKwRqWORnl9ff7uIBp1Q/nCSxWAM2lQZVcjxOZpci0tXltRkg92YZyuXvmTb30mhu1hl
	 nbEfP3PIN/JKXzleQCqcHbHBXTl2u/m8KS5DubOz3pTtUJzKEPRZwcR1QY0+mM4VGI/Dc
	 JfhxEmckpl3Lp5nShJwO+OJy0OCKD9EyIgj/lxHlU5CtSbX7Qs2bq3qTl20LIVVx45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
	b=wmfcpWRxqnGVCosyPBJWQbVhj1W6ZmxhO70GRppcDYC7t47QtEJeM267RXyl70hWsdxH
	 MyGohNq4FXEiJcna9twg/zg9XZVie6J1g31LmY2mW2lSfuYS4S9uGClmt75yg4K418vN9
	 RaWrlW7oQP1oiN0An+6eqVVG2uO79mIANm0L7O4rMDBOeTeM5/gBQL9VjMxxfUGEOL+CE
	 g0j2z9mKvqAtYgYNguKDtDiCYjYGtIP2skjDRoLdGnix+uEx/erUDyyNBfE7osAzNJQUM
	 IS5AVWhMTLWsMxSCTpKg7CFoftaAPi1NIc5HiOTlfZRpUv+Nt1XVeri8lODygDWooYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKGWZhCb;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC8E606A683
	for <linux-doc@vger.kernel.org>; Thu, 31 Dec 2026 05:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AC8E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MKGWZhCb
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-386bd881d39so12933780eec.1
        for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 21:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798696628; x=1799301428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
        b=MKGWZhCbR8ZabnFxn4x9by27QUZBqU6QVK8UqXN0XYZTM3298bFpftVDFXXqUyjj6d
         r2Q5fASAdCHiVqKV9KVSsdw7nmRDaNv7yjx+VVLqX1HrNGydaeorvuXVqlKyQuiRvKNL
         nqXXnn2Z1zQaDACUqcVbZut1M9+VJP7EhiE+tZdkingj6t01SjJ0rlTWWaD9VA3LCH84
         ycPP1YkwnM48X6VGzXWh8auVDKv7KDOuY0TjtotoUxJB952mrUU0/+l2a7c/59cHzN8M
         LeVCaqctjVosSg2LL/0xy2f96ILIpIe520qmj8Wu6WiWo2nynRn1CaY4EZysUzEfxgmV
         lM4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798696628; x=1799301428;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uSWh/UPmUzsj0EPUGB3QhbmeFZU1tnxAmet928okpMI=;
        b=GrX1h/2Vivo/jfrKg+sKiZhJTPNr0iHdi+dBSOBODjxEyhOo9QLg8yOH/qqlqvCNF4
         X2Y+b9KxEXdrQyrcB8q0LMxpWJbFDFxMKgNzamB2uoJTpPBgj6yU1DpDl0l/rrFS7f1d
         Yg/KC9U5raeSY/IXMg6RarKpYLnjRVLx4vyMryhWWFDjLNSVHrXvuVKWlWVaGLdqAcxN
         ax8b3011OZwOg5+Y2WyJwKDiU9TDrOlAwqmBfWemG/U/tAISD0lq6pJ7l8n4AvkFR0NV
         bNPg/VizUvxNtyuUqJ1nGKTLp/s0JPDplwWXmiCGYqZH6GjUqYOEK3UQ7bgJ7qdtNDOw
         8KSg==
X-Forwarded-Encrypted: i=1; AL+hErEzpXeHL8AYpLJKkXHR0rZVX03gxPfGd+gM9dOTV/DJwMYuuK+ZF+Mzp+t7k3q2PM+N2oU9eEZ3GYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8CyzWq9NywDnnf44GA138EXM1z7K8Zvd6JOKl+EVQqYVNgXlH
	2IU8/Ye+BBE8ajn9QsiFGGw8HO1H26H4ZXyI1rjtN6ho9pvgQRVm6SFd
X-Gm-Gg: AZFdTZcOfuuXp5VWt5ctyj0lcrMpaj7irFk9oWJTpx4tRCFMZ5lw2+BQ5gXYSQIcZAk
	0G26BKWqYW50MKh5v43bE4/ii2p6y043RctLCAp8ouXJsZRx2Brbo5R/mcdFdSEYQbWPWhLVKF7
	jNK4SkYkH+gm33/NoOzvK2Ar9dSnwxr0FzE7wV+uLy+AwXItiCkGPdBABd/t8loRlNWqvTrkirK
	cL//6oyZulXk9S3T3gZk0EWYdF/2YC/0XQrcVibudJE9W/lGmqluOp9tsSOvqhD7IIZy/ek53w3
	L26wk1Zu1GLGdWZChYdSAWsLw01HOM41ngXiCMT8K7xCCTIjeotjpYX/BenXHr3+/hbINnvM8y+
	W1fFWOCJboniJzqwFqDhRE3VviEGbH+26netpNxGPMSvVMoWyoes58bJjDpXpPr5iew+AnzPY8N
	3/6AWIaTD2YPA61qUAoS3YlcmYw8K5021PtRvvfsmqiu6hum1YVyAm/gJoxps5B2EzZWT6cDx/i
	SDUKgO9BleF7eacy1Fs9PrjFMnu9ZubZ+21l8Fbgt5JdkiBt6TZvtR4ZW8Qwk+yMSaDWgiNQApM
	uZ5q//8JoCS3fqVdKkJlRZRJ8oJVOIc82slerMjUjwMswmps3nUtv45gtzvJSs9sZewYFaz8CBM
	Nuq6gohZqKSbsaBzTTpw0TMyyU3uW
X-Received: by 2002:a05:7301:4181:b0:38a:3d57:ad5 with SMTP id 5a478bee46e88-38b2785b111mr44700467eec.11.1798696628531;
        Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:4170:27d3:67b4:3067? ([2600:8800:1aa1:b100:4170:27d3:67b4:3067])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm89406646eec.0.2026.12.30.21.57.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 21:57:08 -0800 (PST)
Message-ID: <44e09d15-935e-484d-a18b-75be549b0012@gmail.com>
Date: Wed, 30 Dec 2026 22:57:07 -0700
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
Subject: Re: [PATCH v4] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261229163921.55589-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/2026 9:39 AM, Aditya Tipre wrote: 
> Writeback alone can trigger the same bug. DRM signals a job's fence
> before scheduling cleanup. Even if userspace waits for that fence,
> the next job can enable composition before the first job's cleanup
> disables it. Userspace can then time out waiting for the second fence.
Hi Aditya,

I tested v4 on drm-misc-next faad4f9ccddb with the same IGT runs as for
v3, against an unpatched build from the same base:

- writeback-fb-id,writeback-check-output on a fresh load: stock fails
  3/3 and stays broken until reload; v4 passes 3/3.
- full kms_writeback, 3 runs: stock fails writeback-check-output every
  time; v4 passes all 4 subtests (the 2 XRGB2101010 ones skip).
- CRC capture still works after writeback, and vkms unloads cleanly.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
