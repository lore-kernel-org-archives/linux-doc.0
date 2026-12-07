Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=1QHLwcmG38fQNsE74qA9EA42J1k5vtUOvuXh4Jy5R5p63BE8ZL1eNIzEsjhCSt71e31+
	 f/mnl5Td2HOfy+IapGv2GOSTAxfa/+NjXmnQWwqM5rxWzbu2BWzr9mdUa6h2lLXoy/VDI
	 fLthtBaoahnoSTFzJrtqh4ixi3jsWw4eDQbZMDk3NUmgodphs7DA/xfSjruKA42TIk1PN
	 Gz/fpFn91Sfc4lK4kr8fYc1kWvMwpDQR+EX9vUc/HU94/Ar8SxX+QUN/B6f86u3MrEwMC
	 xpvg+LokPD3jH5AF8YVhltHZW7L7Sluh2EZXVuSzngfD4UG7wJBgt0MrbAlrerrIdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=LRavEL6iSPSG3KACJCJvokshG/WrrWXwMFuXtGXPpe0kh0g6EA9/g+Yt2MeTh2iZh9/Z
	 ucmCOeUQ4qpVHkb7UPLsQIMiUvnxO0J4xXrWzGrZJAhP6cqtVeoA+vsxnNG+Kfu0muIQw
	 lP1ldIv4RKYxl+mshJLDzU9jkzb0KOmttJGih4/P7RKKoxfBZNJmTdEyuF5HXSYhxPfeC
	 4AndI2hch0ZnKfuMTpKp0DmZEmJ7cvXsKe1ZDLQJYYCb0Ik1uQk3tSDtvcnIk6t3zUIOc
	 9UxqnZxdV2k4gbJCO3r2cYfJdY5WaZqPuQx51aFo16tJv+qZ9S2AuHG1roVJ0FEQJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C7E606A33F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C7E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d60183f9so3308781c88.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=o7XjAuS639tLxs+LM4eer48rPMm9X/jvQlyYiZoT6anx7765/ohBasYO2P4ZPRWuf8
         3FYsnyc0eyXk4IxOGnGgRPn4xA7dlJ27ZT1wsUXTvmJxHVywqtlcX73C+xgVPTxaENQd
         5IjeFgpzEE3oef+UlPb/0b+YP052qBCvcX+1KM55XTgXM/yX6bd0BhdYXumtu/3U8Eqs
         RT7qaLbc1fqvqz1DTtyhPA3pXGzhRFWUGVckOLFZx+NdOuxN0iOLyWsDlFWaECE2Ghmu
         IRutMgGd1TviGCU2p+13oBB+93+FvRLFtszU6h5bJILGtFrGbKf/hzxnAJiPNMwPmyjr
         dIqg==
X-Forwarded-Encrypted: i=1; AL+hErHkKrBRKOZXQs30PkEMwvaGz8ZlMKzjnU0eXTnL/D0fWmNq34X22CvnrSv+cCFr3MLrOE7btlWQXB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPnpZb6oLoUMcErU7YaJWA84b/JrmFXsuRipCb5q6wDj1F1DXi
	42D+5T0hX/qjqmYMoHOIEGiYDKlFTgf9ufvem7hTH6K2ZHZ/U/uN5ylQFXOnVNx5rQ==
X-Gm-Gg: AZFdTZdZQpeHgQybfLDldVZbPR6Tlv2kuzC0zJb+xtXkF5zbhYAYF3C5R6PlFOdRCGv
	4VekclA9wF4ur1TblbnZ3K5BvNwnVd3f0KcxLogj6YAmZACGilAtfrxixwEqukTGbC+jM08qLmv
	qvkeOzAsY/Fxb/fmJNpLd/+Y4hbJbn8CkO5VgtJE2bUsDFS6L8fIa0PauvfO+3iDCyH/1c4u5jK
	3ImGGliv6kAI24TASyIdu54fpgkIenG0nL7RSLVzq3uP67+BuR7OYWrQMPvTF2hNLO+LqyKdL5V
	bWJw5MBHHgU04Mw376qMGVbNzg7SeXUEb0CTuTTKYZfUjVSgqCCOTCq8EYtIzJwwi8iPExvRcDH
	3v/AFYCfiHtWBmLVfqwK/x8fHMOLCM5XPH68ALuXa0hwFoZlcQxyulF0Ii2qVc7J17xTgtZ2AEE
	nI+KnWNcEM7M1q1RqdMO6fVqXCIYbjEQXAm4UOOwU/ZnI2J4vBji0n8X0jqlmntJPEkOJnBEKmB
	nW+uj/uehYlcXrzGnqUkzqq1809h1ikN1VCNdcxs2l/t2dZZj1LMNKi6PC6Otq8Db7qHEEKXVfG
	t4JGWk9hFlBTq3jdzq7mGS4+XNlMZx2m4eaeou1JteuHGR63tDFnzqSQfRTprcMf+Owf9L6dL9+
	XbpnQMwgu2GpoOQ==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
