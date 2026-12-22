Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962772;
	b=WEjzHubkRvYAd+6Acx4SGcEcrbrMWJJqA4ore6+kgVR/+nV2nNjw1TuiCdW7cLImofjf
	 Jyd1d4M7yrVz4b5mEFplYmRuearUy7kCR8zq350otMlBOF0yPpbZ9buTsiAfPOxF8l47Y
	 uvmHZeUMNnxrWRUEjoiQOWK26Q8qmzs+ALd/QqAXx37N4WIB/L4qgoESkR/ovXx3i+Ccu
	 BROxDaG2W+bu4X0FjpjA6KaA2vMpYBjzXJjAg0np86qUd2FT+z2u48xB3MS2IWjOTOR+4
	 GBIzX8u5dw9KVREz+OZdZ3DZe6cwAcghyD09LDOOWhrvckEPOVsOKhT8WA+F9dWYj8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962772;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
	b=EF5CbjO+2fq+Kn1bmJZBGAqBjXgv1EaFFkkCz/KqyHSudvxnFIEOcP0IGSBtCFcZwnnh
	 gY5a/b/4JyFwafZe1FK/6qoNGZCuITosG6MxKfbC13At1wEgSY1xWxQ069S5N9NYqaV/L
	 VJ9BkrygCDS9FC8DaAjJ0Z5Dr67NYOYF2pyGUEVVwIZ85zGUYIoR5DCyFRK1qAEU5r764
	 ovcAhn/V74nzOLU3xCGftirgg8+LISv4pfV4Tnm4wsfKBjqYETFtTZ3wipLjL2ABtFfjT
	 sQDOOefmLgoZ8ntaeVf/9AtX3VGsDWlv2WbinIKGQu2pOpQLkO9odvtphoXaO/Yi2Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBcf7DEl;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C30606A333
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 18:06:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C30606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RBcf7DEl
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2eba2b74aso547492137.2
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 10:06:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962771; x=1798567571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
        b=RBcf7DElyprgbcnZ+js9ZeeMzf7B5Z9WzGb3Rau1pAM3sDCQxEeWH4Z0J6wra6PR/l
         mPuFu7wGqc36UbIzbb8ALZN1ZnSkWHrC4NvzNS16aVdaXJs6lxFFfke1fm+QpcPJrpcj
         bgRwvXseg9lMbnpuZxJStQzjaZa9P6IR97bjTZANqChK0EroRZXjRVfYXcQ7cv/AdcDq
         yIeHrA9zvwQp9vK7M03Tr0WvLFmt/s3eeo7bXAmM5il7Uq7atPzH6q0mBSjApCKhNDrJ
         lhRwx2iwHyk/tJXVimQJmY4y799s0cGqjeM6slwZ4UV8j2uPVxRJqjsSCcoXxvlu33QO
         IDaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962771; x=1798567571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z5aeGfH3IYtHUR76crsDqU24js/dKxA3t9XzUnDpHNI=;
        b=APTd+t/Z7Uh9mpHm68vy0rEaGRmTGPV+kDaVEiKZ/YM72dFz+GigE9JFUtOTY5Uspz
         LIzTbITIKmle2Q+DoDF7t01us4A5xZwdFOkzqy0R4Rdk5eFduyzOQ2jIfd4BwhvxhUtY
         E+Z4zE147r63MBqtLnhvgorQYFRRAKpcW9dKmDhltx8I2JLRePujDfLcQVTMUAqb1VJ1
         /2jlvA4Ei5O+Wniicn1LCJDiguMhH2u+64/7/OjupHdqLFaTRMea6EzDJiQaamizTRVE
         AuIKIOQTOkraWXi7OE+rX8cVifwEU7ueK8rp2gTfjhNETXbuVg3lyek5yoNSjEJxOL9f
         QGZQ==
X-Forwarded-Encrypted: i=1; AL+hErFf+YCbUA03/x/OpdKx8amTWMMbmDf/ovXcJNcIEfT9z6jUGuN5tQPXLp8CxBE9xWRm3bL+9iUufo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNMBmv4Z0hG+jh1v3ysBTZzyxRXyMU1rI4OGuRW7OlJw1xBPGe
	D8C0mBdMA7hOma8x+oGxnHH6ZKGQE7/MGmwjooEWVhYMzRZm3gyKDBrE
X-Gm-Gg: AZFdTZfPi1SWklEGmy8Tl6dVCdrWjVUElEOnLz9P92bcowMwl9zj3wWglsYJFZ7TSTr
	Ur6cmwFngfnW4HG8Nz41+QFOsCc1D9kBBKB0Q6TnGr7l4ULfK0agXlewkW/VjpvANaCatjB86WU
	dQiEF0Xo9hSlNpZXYp9xayEDaSryb8r1L+K+mBKq0nXF1R7AIfdpe0y0N2Y3OKnhk0joyRP4H+3
	OZUhGz6yLqLdP+kRVhrkrngFQd82ZOtOfTFmgB1jczwu7rLc/UwJ7vSY7mUTSe3Z7rdxrKkUPiD
	ktHvo5sN7rywkARXd6TUPKmAuyUkSEOXKsLFusGbTavsdHMxRDEST6hKo2/RGQl0jum/nNu5XNE
	KLaTrMEzEcydd/sgTleChGvb4iWil6gQJZj4p2TuVgiwsT6wZvfoStdRsk7/t1p4SYbAlDWNlCO
	J/JC2eLsilp4U49Amocy25dzOSv3o+KfoOf27efeoZewV2jRpgVEnrt80/6XmBleK2wZ3nTSS1T
	DKa6UhHDnga+IIPWknwMbzNrZXFcX2hICgyJugANZtMFLVILVHvfHcyHzKBduUNe/N0zkwSUaHD
	AOoRj7LsnPpn0J/n17wg/d2se37qpYDfoePej4cI+b7lM8W3tWJBS1q/8jJnBkkVmRZMPCa0gcy
	16tBljJPSSY/c+TJP0Ld5QrGwUAIhACSETynixyKD6HF95Vdz96Zi9YZ7Hbh3wpQ08vk=
X-Received: by 2002:a05:6102:5345:b0:7db:806c:39de with SMTP id ada2fe7eead31-7ddc003a146mr1171530137.25.1797962771445;
        Tue, 22 Dec 2026 10:06:11 -0800 (PST)
Received: from localhost.localdomain (c-69-141-67-19.hsd1.nj.comcast.net. [69.141.67.19])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm86691166d6.41.2026.12.22.10.06.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 10:06:10 -0800 (PST)
From: Aditya Tipre <tipreaditya@gmail.com>
To: ssaha2000@gmail.com
Cc: louis.chauvet@bootlin.com,
	dri-devel@lists.freedesktop.org,
	oaroraetimis@gmail.com,
	hamohammed.sa@gmail.com,
	simona@ffwll.ch,
	melissa.srw@gmail.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tipreaditya@gmail.com
Subject: Re: [PATCH v2] drm/vkms: Keep composition enabled for concurrent users
Date: Tue, 22 Dec 2026 13:06:05 -0500
Message-ID: <20261222180605.1922-1-tipreaditya@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
References: <c5957e58-802d-4a4a-9808-7f043e36ebda@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Sidharth,

Thanks for testing and for identifying the writeback-only case.

I've rebased the patch onto drm-misc-next, included your Tested-by,
and updated the commit message to describe both failure scenarios.

I also reproduced the writeback fence timeout on ARM64 QEMU.

v3 is available here:
https://lore.kernel.org/all/20261222175926.99863-1-tipreaditya@gmail.com/

Thanks,
Aditya
