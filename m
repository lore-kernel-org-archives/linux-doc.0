Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240209;
	b=h/zJ0yqEzkPpSh/QnXEwy8A7U0gKOPzxPl92oP+wfusH36iT0JhfonI0ltJZsoLsq764
	 Xd8NSrefM6Rm2vHlx8zmbiOiduT4O9FiWiNFUkWgb3vrHF3sv+eQBcfq+hesDS3/2napL
	 JTKj7M0/9mFQ2QyMSLTUt5GDEXf6Vf39if56o4MouFicyWat/ZLfDwZR3/9TlHt71Aqv6
	 4I7fycY6MoKA+icivE8GWjwFZnwwrz6ma9UTo5OUyKLti/Eysqy7pn7Ug0564+dEqMN/N
	 GNKKoE/dwBP66sGPL07c3SiDm5Cmx+S7X++sjwm3ZRoevKyua416aloV5tUWdsthB3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
	b=DLv3YZRIbkt4DwKq5xdUTQfEd8uSHFyopjepRmWJwBi1Aetoia3zen9keLmYFVOUnw+Y
	 QCh50YZYweMcRzrnRR3yFgxG1a8VZPzEfdebnI+x2HIIkhQ9vtSkDsIQcOhSS/miHiI0t
	 UK5QpTNlLfabQJ76bGHnqK+iVuuRMv+xjbwgjepWpSwkHRApW8K4ntRPssQNBCHSyb6o+
	 MnwHZ+6Y75T56v9B8y2G8DX3KhBPEoP7RUEyPd/JqXmHDRWcgx6K0lsA03zirbcnGTnph
	 LDq+WLeqd6d+aOKvHlRQYfJyZtHV5+TgPuDhsTIjzwQRE/TwA/lpu9gDZZXB7lIp62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB430606A32C
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB430606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=dI8g7+IP
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc22955e6cso33274155e9.0
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797240207; x=1797845007; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=dI8g7+IP1nXzln2W8j3XPBY+6tJpRhc5QU41jEqE/9y2KBgC45g6ic7ccagFIdnpbY
         aMvt+uv4VowMNuu9ZXVQKmloH9nRudLOdrxQRWwa00VjHkfx0leYGac9GarR4AmalX7K
         if2vwpjg6VaiHhA25szY9Q/dhHNs4SZQJ7JxDwjv+5HrnM1+rZE+Tsqnp7kDwf/f+Gs6
         ksWCtHr60sVChRi/YiFYZ7m77CaIppN838WRo3790cQwn8M4NLOhCKZd3bWFjaSXko3g
         VhyiKiBry+n/Vn1kKWzo6uXP8T4SztODqll4XoVKGo11+4y2jwkUw+MCk6djPf/aEPHO
         E7Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240207; x=1797845007;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3OWmVZQ+QI7XJ7f7X2wglhW7ONgjsZgfVVdaQ3Mfs8=;
        b=Dd+4h6bljGya8EnF5X8/ApXo2JEpg1v0/pAEDkW3d5+KAZ9/x1rsNOfZzg2Sd+9KCb
         mRTeBfQirmMLjtSVSAq1fqeKH3Zyx8mm/Hjxn2VbDw4kMJHp5pZo9atQY32OUuyEZtnp
         AHFiUR2cto7HoiVwMw9jFPd7+2bP6kLTnHPzh5lFQ3j2l6QnkMjUXDnjmpgJKOlptwRf
         qr0NzO8OyqHrokKnNcXbon7qNWzQO8QB34VPMNDkGfyBGJwBni5hYGPJwzjmoCk95iwB
         H3uQKKOx6UIbnqyF55gYwb9VQeQpYnYvuVIdbZkGEXy+dw05WPRnWKgM1YcrC26ZZ9nm
         MqDQ==
X-Forwarded-Encrypted: i=1; AL+hErEWFj/t8RcExzjKUPt9t/xS0US4SaIukTwKHdW95YxBMAqfU3Pr1QL6j4OTCCq6zy7XV3kzS0rdzMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EVZp6fY12KBSiE0ughhZt8d5700Sy7PReOQx8yASbscZm//QS
	3xEl0Bw82UN5JdVgidnxTONPy9NzMp+AZp7SGTyMmJ5bxUWHBYOicjzrU2o59KiSvRU=
X-Gm-Gg: AZFdTZd2j9JPr0R3PQoeC0N6vI1mbGmtxiYeCbWvmSEiFRSQsxS873Yrr2vaLea8m15
	As3Lf5h/dKl72lEgvsOnjXhduOMFDOUPOzgNJTAH0tZzPiBuic+OTlGZj8oC1Fn3h++Mhn5QMjB
	zg5VsUD1qHrQsfbtxbmi0FJMxCM9/hVedLM/CagJNH53pBxsfpuDXCQj4EAyqNR+kova8hA5ldy
	zc2DZRI7dHQQ0mljRPuHjEdWKTY/3Cvya0o9VfZKNEBBh1xJyAtP9zaHix/u7/fekY2vi51yth+
	4h6q1/D1TgO3eo1P8y6+D1AvIvsVr27BJii9KORZekev2Z2knUTyH96Jy3k4a2+F2qx74U58l2+
	FByY3URQ6512jFS003l1Gi88iExfE86e0CwM0WWOJmw1ycixGl6Y6/HwdySDYGjkOpBdZ1b5vlc
	iyp/vzvsKsA29Dg3YsEmX6AMQ98LGfvd+AabUSBkyCPLqd4qPFJuF5OINEoYe34N5gaZZnXgDyZ
	g+ehkPqYRrtG050pKRLsGXrWUxNWdtjmpBc+zKpKX+Bq+MqwaadB6DiSI1jSrBNKKL1WcEks1l7
	TAzFu2ntLOe48KZUjsrr
X-Received: by 2002:a05:600c:3b9c:b0:49f:e772:6ddf with SMTP id 5b1f17b1804b1-4bc368b2c7cmr119433245e9.32.1797240207239;
        Mon, 14 Dec 2026 01:23:27 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm8640285f8f.59.2026.12.14.01.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:23:26 -0800 (PST)
Date: Mon, 14 Dec 2026 10:23:24 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag
 in /proc/consoles
Message-ID: <ax-1jNwX3AfIjHtz@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:14, Chris Down wrote:
> Document the N flag in /proc/consoles, and while there, fix the example
> output and the description of p, as John asked.
> 
> v2:
> 
> - Take the example from a boot without an early console, so ttyS0 keeps
>   its p flag (John, Petr)
> - Add a patch rewording the description of p (John, Randy)
> 
> v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name
> 
> Chris Down (2):
>   docs: filesystems: proc: Document the nbcon flag in /proc/consoles
>   docs: filesystems: proc: Clarify the p flag in /proc/consoles
> 
>  Documentation/filesystems/proc.rst | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)

JFYI, the patchset has been committed into printk/linux.git,
branch for-7.5-trivial.

Best Regards,
Petr
