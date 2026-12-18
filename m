Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576051;
	b=hAS34aH4KFTVlfxH921XTmCMCeFgkiHPwOVyOQM4VzvDrEr62BwKTPdny0njlnG9ZuE8
	 9+tuFMBLNN1BleiJQq31DwJuJZv5ZqyE9JX8GKc/rEilnAsfMR+KKHbodnz3RXSxKIUMS
	 1TYr6YsIyhYTIMpIgZHIqUiftcOu8mO79kOsCA9u1/ra1e0kGyKYTJDAUIUPHp39aaYeX
	 OnIIicM5ldDJxeUpFfFzE4y4iMtpUKMknMbFWyDw620hkUZuTf8V7CLDAiWFk+rh/+7o/
	 YFsyeZQNbzrxpbLYoXXXb9VLQfEUVvk3xeWqphAYN+fpIFnulQUBx12uWf/b1ty5eVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
	b=fwPLf5l3UP6sRsFpRWZYzUBrP77MaItYydS2RuB8/PKDhoJ6G7mPjfkK7zEU4baSTsLQ
	 nk4fLUaafoURroG5Olg5jHX/LLaZKiWjuIGdxYaqIt3uMR7HPAfiQ1t3MtVxMWQ8yMXKd
	 unTy9LOXMOrf/nsUPz9CFcNFh+PnwfZzi/r0ijjIUnbLG9nFOeLI6OCS8CYySMVPynCuk
	 bZAMYlIjnovaoO725CjQLH1zOdRvFOHcewjlz0zrOJLnUBL9VbMtApMfhHpvbTC3Do9dj
	 WP1hvfac5VN3d42o1b/XlE03Qt6FPmYcy8CwXZ5YfWrRZVRI9jket+l6n10NHhK+8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNMj6p6V;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3E8606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 06:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3E8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNMj6p6V
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86621a2b50bso995150a34.2
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 22:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576050; x=1798180850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
        b=TNMj6p6VsJe88YMIRzJHgQL3CP5ZWMim/56V1LqMNv01xNx1DDST/UBBPw1Aeume2J
         OSDsKO1EkWSHLkvIDokbuO6SEivwFxZFKorlOV3tKu6ncyNZYy2E1ZLK4Ng2ebp0eIU9
         tsRZ1h7+XLbC3WFVXRg1nRGLXAIplWrGi2oQ9Q/XbkN7hXLM+ydcnlVRoZn40Gtz5qoU
         dXrA91q3ONE0pfIku0y6u3sZwUalskK6fbeY4zEQCGBWPf4WgSgKohDOAdQwCMS/0SOP
         E3SLs4DjAkhs3lfiJd0sG2fCAX/9Qpvq6BdnP/YiEQRHIO9dyeb8IeLCu9glCGzYg+1n
         xJhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576050; x=1798180850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXGNWN/If4L6N1vTP2ifMhu1spixsLqaZPLP6YSITSc=;
        b=E8JcP4Ua5GW0gIa2B24MmKnrqAdlwRxonS8dT52XyIATQdNj2oIfQ3+T86biZipdFx
         I6lCMwG5ucuewfWg2RR6OpGcfJypYbJRIyYKSNM/F8A7vrXUtFjhY4kd4BfGP8EYj6ft
         aTZWAB/n1EFrCP4S45DsIyhQ3PBCO64asgxwlxITC+UAYOw6dRSGjlHCy9y3K6ugCtqT
         vvUW1K/oJUsU5yqKZZ8Re9QB5UqI+KLqV0n442RNDgTQuVHXPr6eK3z5WM1soC8bWQj/
         tithy2DAaUp5gd7XeLDgyFaoh/GHY5s8wtJ1DeFruICLdWpP1/TQVyb7pV0wsD9RECE8
         Wn8Q==
X-Forwarded-Encrypted: i=1; AL+hErEb8LFYTDd92pLhmbLkI9GRbnQUFDxC6bR4JWnU5qjSSV1HB/DoMvyHPl2XFvv4w1SUW/s8hvfRMyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5kS1yQvPR9cqAfUQLnGhLvsUkUSKhwXjuDZhWwbLBEWf4N3ER
	3Q1VTMj7U6ej1F+D++ZR4/TtxHJZgUutotvZLWEEsIAQaRphK31adPnS
X-Gm-Gg: AZFdTZdfcW5YnsNwK2LK4qqMvxqRULyd3f9AzqMeqbkAuf/V4d8akQso0kg+rK89M88
	fL2O5BG+eBKzGor3V9p++aJ899Xwmku1pcSsUMcDGBFzGULnv1OoG8sxk9Rfq/6LoF2BZHs47eH
	cvGRBI111P42/+jmjHsBqIQbdilzj7nobpDgpDKXIwUAOdI8fdJ4DS6t6O+1ElZ9n0hKgxQtL+e
	bOmHovGwZl9Q3to4QTGm6eRepPvmnZloQOv00iybbd0W8cxrrfZ549JrosXe0NOWGyAAprPiZB3
	5ggGvuQfVSjXVcYzLPu2Bq0Ry2PKcS0UfiYIDqbxFyK+B7ysqaZ1TRQPPEamTYlVQkwMmRUukCE
	x4oqePY1TrdWGFxqRfDzkXt9OU9zXR3MgOI+8uH5vz5Asbrs7T/MNVPSY/2j8sP6DUXuWleQcE+
	Z2DW2eG0MAw8dYx87YgkiBHqUWOF20R7aZHFuVqrX+xqnOTqaDKGofmiDie2yLI+LYbvIUpSLmT
	1olqe3DPd0lOpmdwmRURipy+t3AIFU2QWgYYpBSUtTSYA3aWl8wyCbi2lYOlW7kxpCNgi3BgHeQ
	mD6aalzoBUtMTKf+SHmn19ngUZaBOpdkC9JfROvSu287Av5C3iTofz2yD2lHbRKOQu95ZkdaF/E
	Z6/Rc4LroV+kY7U+aSoafWG3Mx0mQ
X-Received: by 2002:a05:6830:2641:b0:862:8364:7962 with SMTP id 46e09a7af769-866304c123cmr3505815a34.23.1797576049893;
        Thu, 17 Dec 2026 22:40:49 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8? ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659614673bsm10821745a34.6.2026.12.17.22.40.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:40:48 -0800 (PST)
Message-ID: <00e941be-1610-4357-92e9-4f481da0f603@gmail.com>
Date: Thu, 17 Dec 2026 23:40:46 -0700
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
Subject: Re: [PATCH v4 0/2] drm/vkms: give every composer user its own switch
To: Oarora Etimis <oaroraetimis@gmail.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Liviu Dudau <liviu.dudau@arm.com>,
 Rodrigo Siqueira <siqueira@igalia.com>
Cc: dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261119-composer-v4-0-5973fc9296ee@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Oarora,

On Thu, Nov 19, 2026 at 03:49:06PM +0100, Oarora Etimis wrote:
 > The composer has one switch, shared by the CRC reader and the writeback
 > jobs, so either of them turns it off for the other.

Thanks for pointing me to this series. It also fixes the bug I reported
in the other thread: kms_writeback@writeback-check-output timing out
when writeback-fb-id ran before it in the same IGT process. There, the
previous job's deferred cleanup turns the composer off while the next
job is pending; with a count per job, that can't happen anymore.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without the series:

                                          stock      with v4
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v4 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v4 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the series no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Aditya's patch for the same TODO item, with the
same results:
https://lore.kernel.org/dri-devel/20261129210542.53757-1-tipreaditya@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
