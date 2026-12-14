Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797283228;
	b=K1TOzmesKUzOyhS9kif9Jrp+hWXIiWAgAxWYjhR3MmRz8arPP1C9yAXtMqnuJCs3NUk3
	 0kbmZEtJB1RV5qhCvTaRdz+m83vkbSwxHRlBJ8Q0slkkPfd2ivonzpYlmQGBVTIBj+Qka
	 O/AiERtUgBo1U7O77cVmLDZeQhkP0C04+wheilJ+FdKkR0ob3w5xNCAN1zm20tbIjiMzP
	 yoX4ipYH8dd0w1FB3iWbCzPYJ10ZArnhbumO/SlvnDAALFPvT9h857NJdjWAylsAVzUNU
	 O4BlFdlgOCLHXeC7dw1stjHC7xY4YHioOCeim4c5jWdTbenT4fb9F73fclnMiIxdgpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797283228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
	b=xb+l1EyBJmcYwhtOdIS47lYxt2sZC9wiaYYadySvqc//umbGRATaO6Emd3BYwLAhP2B9
	 B3UqrcN4V7f9DxNMmhJE7kTCUROWbMRhDfEeltYKQW6iRLgyMzZzFLiEpm5Lr28dUBXDI
	 QtqAwZi2b2CZ5YI/VbmXlaA0eBbAQd+7Lw5yGLLPtnLNaaLzEF5uPi2kW3v44byMCGOsK
	 qpOmDmQsEOM5nevZ2BmgqqWYa+uvtQqLwud6ey9UBAANxTKzAMPAteIItjMHIvkrsD5Ys
	 wOESgArBztygoP/CBW6HMj4RZBvZ1xr5LalexXqQA4nkD4VAYBBOGqxhdfdjIQR9Zuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A5D606A322
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65A5D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p34jhqpg
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so1608812eec.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797283227; x=1797888027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=p34jhqpgV/UcEA8wbS5dnq2uzrcNB4qbbA4kSwLUBfAdOhVf9qD5dv3EP7BaV3SwtG
         p4ki6PWM3Xpqqlmzs/AsYUrcMzXAySLTlj+L4SGKU20gLJehcUxEwMw5ScGxjBIknl2r
         F294QrN+BIv21OgeMjNHuADDcje+t0KY0Ph2sRLiP5AwFa9mp2UOswwkM3EH7ej8Uk6w
         /iwpNT5NqERTokZvIsvapkq7b2zTcqGZhT+/Hjfg6WOMPy9RNyZkwRSTOzEE+T2j3w+D
         h3vH78Le4A+VSvyeZp/K0Rv/hcnm7i6N6Xad1i4n5P4+qeuyQcLybhWnai74U5u1aO7Y
         BFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797283227; x=1797888027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2a4+IXRjVHFTFHYdfYhSxCm1y0A4yEAQsXPJ4gdLd+Q=;
        b=ssxi7qcpd4k15xqjxdaJQDCoS0CS+M4RhRY9RJsFN7kSDWYkScGT07vW2c2JAhxRSy
         txdBoqSnNHP3rpGwx0GgE69rUCo29ERFb1GJ5RgYXR9Dfe0AfVrperswDogz0PDesT2e
         8X2xjxIi9W5nYKGcv1cV351wONY+if5XgwHByROIGh9lTrJzsmg8s+DB39FlQarzVivn
         LzofWd97HeHp9KltNhwFTnZPUtkXfVPauSIlN7rdL7iKY2gEe6XJy1RQ0NYp9HHNC5iV
         UFV/vhJUjc/EZttEI7kul3ECrj/lu8se752FY8wxAmQ6+Pt5lCmw9OBvxYA8jMTEHoc2
         6i1g==
X-Forwarded-Encrypted: i=1; AL+hErEuINtu802NDt7CvUqQl6/zD+fo0XDXL6U6Pv8VZN4CA0+sN+XdpRQQ6lrRxrRrTCoIjoxz7c7t+Sw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0TcHIVBWHjU9ykWZqzKL1kJOIGht2TdcQYvnUe90QoOWGz9Vp
	ElBGtP6sTj9XF+KayrKqkV44tMRa+CT92wbmw1hC2TfD9WS1Db79hLET
X-Gm-Gg: AZFdTZeHtJX+4MnsVhyBjVsXBzskcTeGiNfbRXTyLn4AyJCY6zR0FI0XNk0c9tS4kUX
	P2bebfRHLC1XUh0rJ2Y+dkY8rAJKXdDQDZRzLQQxL/+ds5C9/XyYDWk6ycFJyysi8xtboilBs1+
	VpiR8+UogUZMYHLkymBP2VthZ5asstXsai1JIQGlpB9XHB68j/9cS1rEK8I7MPv3WOIieGAsr4z
	dFiWey2/M3UGJ2QugwLPcvDYf00lHGl/ezS3pBiftMUMGFWmY5bsrCTER/hA7zCTNRmCEu6/bXy
	Fo3jyGtEdPDeiisf9WODkluUaSb4ovquIhF4eFDLVfLi21J4J85y1/Lj+mosh+k58k0SfSyNoe8
	RnkVH4K0MCTbE02qnSMWXr5P6JHgZJEvvO44ZeUjdwnwVZ7zw7KMQ+3phxk8f2ZN+IVkT9KUU31
	tugCvwTFMa0zLkwFUAuqCTvBIFda4KsNWi4Udsl68SIQPr+1iE4JBplXQlmhXMGX9HXXeQO5Tu5
	vejp58eiqR12Mn2PnjlFhiXQNZnilkx9/2LwXqz+UGPWJtwwo0v2hqlq1scRfW3JK0GyihofSET
	L21nae8f/lUFs9zyxdmUlAywaxJq0SKhC2H/OCMJkmkkPdmdlz3mpVcrNfFWk2tU4WeQh7QUIlV
	16YbM2ewXkNbAuppX
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr7648412eec.28.1797283227352;
        Mon, 14 Dec 2026 13:20:27 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:e2be:b9fa:5707:e0df])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f772f97asm30802649eec.28.2026.12.14.13.20.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:20:26 -0800 (PST)
Date: Mon, 14 Dec 2026 13:20:24 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Peter Hutterer <peter.hutterer@who-t.net>, 
	Siarhei Vishniakou <svv@google.com>, Benjamin Tissoires <bentiss@kernel.org>, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	Jason Gerecke <killertofu@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Henrik Rydberg <rydberg@bitmath.org>, linux-input@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] Input: add ABS_TWIST event code
Message-ID: <ayBdgcZ2RfempRQ3@google.com>
References: <20261126024337.4168845-1-svv@google.com>
 <20261126024337.4168845-2-svv@google.com>
 <awfJCmpYAxF5uUfm@google.com>
 <aw-3US5YGXayXGbj@frog>
 <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>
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
In-Reply-To: <9s067623-nn3o-2ror-10o3-9s1q50nooooo@xreary.bet>

On Mon, Dec 14, 2026 at 09:38:15PM +0100, Jiri Kosina wrote:
> On Wed, 2 Dec 2026, Peter Hutterer wrote:
> 
> > Either way, not sure we can do much about this. This patch is
> > Acked-by: Peter Hutterer <peter.hutterer@who-t.net>
> 
> Dmitry,
> 
> can you please Ack it as well if you're OK with me taking it through 
> hid.git with the rest of the series?

Yes, sure.

Acked-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>

Thanks.

-- 
Dmitry
