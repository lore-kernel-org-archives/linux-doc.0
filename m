Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576160;
	b=xjU6+jeNz9bmY3E21o09OvFD07kA9fkWfpXi3lb6lNnk6qFuJXmFVpaK2besjLVSaet3
	 EXxety/4G6LODFidg6fY/cN+ILitBDmUke2DrG+dTsGdDwRpnLYvKU6uIfPEQhGP09Jk9
	 doTewDbe5KbXO22aXPMfE/SH0XfyWN9/gdF1dxlUG1KyqLh2Iyre+pDI2y7qSvveuyTY9
	 EUzlzYK0r3E3t7hHKOzZqfwzRS2C5SKdtncwMT8MNAifS+Bq51Df4abDPBuD9hYUnJ4N7
	 NGJom11cmPzAV0ILc1c26Jn/tdtOJoM3luk75fIdVF0xFSZjnJf+absAzbtCX+bKdag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
	b=HhDXYkqoyNM+W2Pxa/sqTt6ueQ/liWuDMX5psH23zY5ExAxcBOVtPURFRO9Z7QUxhQp2
	 3IDast868iWPfkd6xQ6OzJjg+qFbLzgsG64269MmVWTO3SFKuEqbTZI/3zrnl9WfwOp4U
	 gbao6LIKhHLO5UXrMbvqdB21AO+oMJi2/QX2U90GM1DH00UFgN4vanNehicLzNflWjBZP
	 jYLXDAvbFV2P6EWtoOjfLiiGRu+a4wmPQjrHDgLPRpzquB/chl6cxM0MNLG2219RGPeFr
	 L9m1dlJZ3z7/KDAWK4qxv6Kw5p7srnkhMMZ7K5YhJgODwM7Y6hSWrG40iPNxfK2dSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7f8+jQ;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E30606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 06:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk7f8+jQ
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-50a68a295c2so1202732fac.1
        for <linux-doc@vger.kernel.org>; Thu, 17 Dec 2026 22:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576159; x=1798180959; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
        b=Sk7f8+jQbt+a6ExTa+559HPUdHYTPECa0rrHFcsSIgB0Sc9pI//zEZuWzGGvgJn0nn
         p8DAeXd8DlJeC2PVYObOqL/yRup7+UN0Z8CgC9tq0v7Hxqs5ihOMLI3HzQKibNLsoovo
         q/+4Vmq5hlSn+ysdAqwpCVDMLtm5esH4pJg2Vn53IHVbyCEIg6IC8Z//oxDuVARwgmut
         /dxZBTkO6ZEjz6JRWhaFnuF9HvKDtAv8VxP/0zC0wAGOZmidPVJfpb5NOmNRULTVteei
         PEALHb620AWwAWaAV454xfYEzP4Ki10cvsyoRabwED4aQwRsPSeOO0LAPFfC8tArnYwf
         d7aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576159; x=1798180959;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdG0nYDlsFtvq3MYBOKj0/XF9djRgRce/r7xAihzu7c=;
        b=UtKXFlzhSHyDHrrUvk2LwtAgM9jcC/NrkMhh0fGqYf3pxCwxpKdlNLvKr5LUPUJw6u
         fiXHnni08DcH209jQQLkHFO6NrO1p2lMPgktLdXzfdMmuQZ0ptEaUfuDSfnUBUY77RZW
         apEUgNXbCtUSVhUn+ixY76v0IC3utzMjMjQwRV/McxAEmXYP36oNTdpej2bxP9sqE4op
         AMd+3t94+YgBBRXUsTioURCE0gwmCJrwdYgjAfIwRBxDLs5R9GVBlU3iLeo2KlZcM0db
         AYX4R6HP/lkbvbV4wtDpigNIXHsXLkoXgcW97UuqTBHR2nhHyDN8J1EQFM2aN8JuNkqE
         8nqQ==
X-Forwarded-Encrypted: i=1; AL+hErEN421OTtGtGUZkfdzWLPz1xnkSQIT66sPmtuf67cR+eU1ktjTVBiv4Q+3dAjKyPuWzBfSQuSr04o4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi3CiW6JP5ilAeYU1gbTZcLs/9vPVUnSzxeFuSfYwG9e1rJA/6
	mwWhR/3sSz/eSRNjo9Yx2FEl6uXt/wWFAPClJYPkw1WaDYKAMGeXx4CJs1uHNXn83O8=
X-Gm-Gg: AZFdTZf7xB8mcrWv/lD1rA1wbcAHNzGeL3RAITZe5SNE6hJke7fjVfXcIoTl7KzXtNE
	fjhE43qLDwsR8eHZlqw56kDLS1su0BisY/2Mo+E8GAIb0nySObgKKqdOIDMEKCFsBDCoF/T319U
	QufrB1yZHCYrkgzUpJ9SeFY9cK6/JA3s8wUM/wHNxuR8gupzkxeG8pGT9904O1d0oEP+GXq5OQZ
	wZLK9h9X0ilpnCt81xkZu/7tIkJvWrFWAmQX6nXV2eP7b8LhMzdQkSisYGf668700ZhbZp+9kyr
	M4yCG5tCHugKLpPWNztmRM7GAbOAkUNKJcTa2MPU41huj3S6YBmWmUrjGlUFnD1hZKv6lPJd4Qv
	B3s1DZnwXg4FfJF9AEqyX5Qjb/ikDQpQ7tb1t+TQteEwnRSdic5B7W8U2MjcgkRH/fqO1ZohR60
	fTnQ2ey9y1OvmS9xrXlZ64GT6UVix9jCPna8X18coqU3lPBO7PnI2IlKwLyKEWw7sSm6WOrkVxl
	PqBhxyg1KillqbLuH/+xjNeCMrs+tdYdLMgjhCNmap5W9NXj1hAXafEl9Ym0IKTmKkwHYQbAPG1
	OaWl7BUhiNqqNf6SIPY2nM/N3m0gW8x1RM0I5AG3MF8syL4LEVzzMOJDIjlwe/qz2nXoXcRJvBn
	l7xNt5XbJ1W/UR/NVIt6SVW/yb4yj
X-Received: by 2002:a05:6870:1b05:b0:48f:e0e5:a1fe with SMTP id 586e51a60fabf-50c8e5fc151mr3132972fac.50.1797576158672;
        Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Received: from ?IPV6:2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8? ([2600:8800:1aa1:b100:e4cf:20ee:96b6:8ea8])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1810asm9481783fac.5.2026.12.17.22.42.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 22:42:38 -0800 (PST)
Message-ID: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
Date: Thu, 17 Dec 2026 23:42:36 -0700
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
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent
 users
To: Aditya Tipre <tipreaditya@gmail.com>, louis.chauvet@bootlin.com
Cc: dri-devel@lists.freedesktop.org, oaroraetimis@gmail.com,
 hamohammed.sa@gmail.com, simona@ffwll.ch, melissa.srw@gmail.com,
 corbet@lwn.net, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Language: en-US
From: Sidharth Saha <ssaha2000@gmail.com>
In-Reply-To: <20261129210542.53757-1-tipreaditya@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Aditya,

On Sun, Nov 29, 2026 at 04:05:42PM -0500, Aditya Tipre wrote:
 > CRC capture and writeback share composer_enabled. Cleaning up a writeback
 > clears this flag even when CRC capture is still active.

This also fixes a writeback-only case I ran into:
kms_writeback@writeback-check-output times out when writeback-fb-id ran
before it in the same IGT process. The previous job's deferred cleanup
turns the composer off while the next job is pending, so that job is
never composed. With a reference per job, it stays on.

Reproducer, on a freshly loaded vkms:

   kms_writeback --run-subtest writeback-fb-id,writeback-check-output

I tested on drm-misc-next (e46572d1a0d2) in an x86_64 VirtualBox VM
with IGT 45b7aef25, loading a fresh vkms for each test, with and
without your patch:

                                          stock      with v2
   reproducer (3 fresh loads)             fail 3/3   pass 3/3
   check-output again, same load          fail 3/3   pass 3/3
   full kms_writeback x3, one load        check-output fails every run;
                                          with v2 all 4 runnable subtests
                                          pass (2 XRGB2101010 skips)
   kms_pipe_crc_basic, then kms_writeback, then kms_pipe_crc_basic again:
                                          with v2 writeback passes and
                                          CRC still works afterwards
   rmmod right after writeback-fb-id x3   ok         ok

No warnings in dmesg. This also means the
kms_writeback@writeback-check-output entry in
drivers/gpu/drm/ci/xfails/vkms-none-fails.txt can go once this lands.

One note: the patch no longer applies cleanly to drm-misc-next. The
kernel-doc of struct vkms_output in vkms_drv.h conflicts with
9c01914eee08 ("drm/vkms: precompute the gamma LUT for every channel
value"). git am -3 resolves it automatically, so it's only context.

I ran the same tests on Oarora's series for the same TODO item, with
the same results:
https://lore.kernel.org/dri-devel/20261119-composer-v4-0-5973fc9296ee@gmail.com/

An AI assistant (Claude Code) helped me investigate the bug and write
the test script; I ran the tests myself.

Tested-by: Sidharth Saha <ssaha2000@gmail.com>

Thanks,
Sidharth
