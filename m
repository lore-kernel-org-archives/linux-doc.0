Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370818;
	b=K3rLEsVTDE7p6ezH5w3yyxw5PIl/fOj18Y4x8pEywChrdIj3UDuvfHc63wbc50eeoxzh
	 RYDru78Lpsfbe9kU9GlixjDdZPHLu3Lmdd4CkWUOap8OmGCQeferUKVq9L6+jQR3+rtNJ
	 vL00cgEGm5bcWom1XbVtC8drg6ensmdqupT4m8O7aTMmvt0w+ElkPRWlueG9VWapmn0t9
	 tldGjmgnIrRRaAxzXBDS69aYEgzgrTwpe9JNZtoWlCHmcwaK2BVpS+GXJnTOgtBAdAq5N
	 /ygPeqynsBXpwzSSUOpBpXxWyrECsdALbW/FrI7hyB5bW81BPqt4BXnTEWoZ6FkFBlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ZCtt71p+8pmBPXcBcxlt30k1r0i6tCmp8avkc6I61Oo=;
	b=3vnR6QoBklw4iBH0ImtalS4LU+M5xv6jqZxlyiqoXS4t6B50IN32Kf9wfLzeTg+SUznj
	 zn/saXsZjQR/yDm8PplaZFhBL0x7y4/Cjs34WjP2kDiBGb7grmcarIF2y+doJeabtMX47
	 G5SP40Pu6Z5NDallizQx5U2pN6UpLf9vuRFRehuAYu7mTi4PJVXhjHpXY1LAsX7xPMNTd
	 eyksHpLjurygJMsL782U3gqKWu8/0Q4L92jt0ZHJG4HP+KPUPEGHrj2a6Ui8BHOlbNogT
	 /rOZEhqEvBCBTsWjK8l//jgW6eOkakoeM+i66p0UGJPlWRTJvuiSHG64ExlCINH756Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIisdaUn;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5593E606A32D
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 07:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5593E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DIisdaUn
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f06ff94acfso4979825ad.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 23:53:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796370817; x=1796975617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCtt71p+8pmBPXcBcxlt30k1r0i6tCmp8avkc6I61Oo=;
        b=DIisdaUn5cmdRc774HybMAqbUdLD/L7Gb5CBA97itBS5ApQEjFgrmfm22jAARjC5sK
         VIkvD6Zzgb+6ywm0WzyOtWd2c9Pdd6cxbciSLZBiIMSX38NygKhCaMBYBx9bFCTWFDod
         F+4hmdmWosr9L/nLTiVmSKKirzF7kW6qBeM1QvO5tCaWySq6IpPdPJ4MioolekzyNt//
         B9Wcx1KSGmLGhVJelfRgFQdCqfYeqBED0+zhet8X3DTFE3GjvRogvzYo3Vk/1xZozaJ2
         G1wPZZzUJuMVGq7fXLw9J/yB1W15ZshHhDEgVss78fX9BYXtH4tempdxnJTk2LQzMkfj
         1VlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370817; x=1796975617;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCtt71p+8pmBPXcBcxlt30k1r0i6tCmp8avkc6I61Oo=;
        b=VdA4ZL0qJ0qkAhT5J8ss2A00ALQZiJSCCbcASBSL80Oo9Hk01PIwyeuQ9rN/DLLqTI
         JdBitHXktlg0fxQofrZid7N2PINpqaH81ofXzQ5alxfgjZoCG0D6PhqiVOEkSRGLcrvU
         GTUbLZA5Jx3RU0njxc8fwEewgtHY8IG+mLcqFLIRQxRv1KU7kTWcKYaRsPPK6TqNrMJt
         U/VLLcIAv1aiySPhCAqa5nw/pewCknCnEKdquyL8bj+WYFYj+CeKxUhMowualTRgKMue
         mabQ6s91NjP1gBLedVISVIi1ySvvNcOAL24syNZoUmWck902SK5yGjydXjbjyA0HiW2d
         QNqA==
X-Forwarded-Encrypted: i=1; AL+hErF8/z/eNIOnAtXTdEpFyixsKEG4vjKEV6qd70guM3WuUeDDUumsVqGUAlMksxoag0rLGXsP8ByzMF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gwGxn/mCVHCTQGFlA6EGCJ/y8hFeIZmyZBXzrKzbO+CC15g3k
	yxaHvhY2lvedONmyXvD2yfmUU7SgpsENUy+iFrouC8Nnj5UeZlxQFhr8
X-Gm-Gg: AZFdTZfPOWTvpvZxsVdMLeTpUaztVqYYcM4mrBoVe9ll0v97hTOTHiynOEaDscNk+yG
	zdK1Whfw+o4qZRc2u+iiYX4TQE6lQ4/DsM4BazgZ9XBrOHFmk5N9S+9a9Pf2gMq9Gu1slWxuB9M
	zPJzZOcIMzB2IWHfksBdW+iI8fVBGYWHHFg/G/GvNdNiKKu6wshqP9sGronvAZd0Y52hRCmNbrj
	7p3ZmB+xy9ajCqgIF07UgGTGs2V+poMnY/YwKpVHLWOqFJnoTVtiujZ4Cld8ueaLh4+fD3+dVRz
	8rvc1OAaxQs+V3snRru1jmU42jyMaWJCeKwRmogmrEVb3qCRk4znDbleddkKIGNvVBd5qURsaKU
	uVJJSCYaWHoxd7zDwryw+yFFU+6zqpJS2mT3MDr8W5sVxkVT43DwYLuQOP9NvHRxWo4hyjgmSQJ
	okJDhArun3pCGS3OmjyKX52Df5inx2RtT5cOi+VwjbRKn8/no7v+f+uOdJJLI0s+O6vyFJQ7PyD
	blldlfaXx0CXeHjR9FFw9fFmUOxqn6dliter2BYdS/iBiEVIDvh8c8bXQd2HyEU1+o6X5nDSMzz
	q8zFqsZKpBmob8wOEnxZ/UvbaItWrLEMya1CQ9aUzOk+PlgsMQ==
X-Received: by 2002:a17:902:fc50:b0:2f0:3123:8990 with SMTP id d9443c01a7336-2f1ba2250e5mr10308505ad.50.1796370817486;
        Thu, 03 Dec 2026 23:53:37 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm6981285ad.64.2026.12.03.23.53.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:53:36 -0800 (PST)
Message-ID: <bfc6a022-a6d7-414a-8095-cecb4bb0ec49@gmail.com>
Date: Fri, 4 Dec 2026 15:53:32 +0800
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
Subject: Re: [PATCH v3] docs/zh_CN: sync process/cve.rst with upstream
To: pavee.zheng@gmail.com, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>, Dongliang Mu <dzm91@hust.edu.cn>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>
Cc: Weijie Yuan <wy@wyuan.org>, linux-doc@vger.kernel.org
References: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261204-patch-zh-cn-cve-sync-v3-1-8491e53df59b@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Applied, thanks!

On 2026/12/4 11:33, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng<pavee.zheng@gmail.com>
>
> Translate the newly added "Getting security fixes" section of
> Documentation/process/cve.rst into Simplified Chinese, preserving the
> upstream :ref: cross-reference targets to process/security-bugs.rst.
>
> Update the translation through commit a0062a099c40
> ("docs: cve: Describe how security fixes reach users")
>
> Reviewed-by: Dongliang Mu<dzm91@hust.edu.cn>
> Signed-off-by: Pavee Zheng<pavee.zheng@gmail.com>

