Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687009;
	b=fLgOdsyY0wxbkm6AuWainLJ6RBm3hTop2l4Ib9KMCpmDXL5jm1C5VVElw5c9KRQ37OiA
	 gfYNlBA1y3+OsV1xdDHCGFC0u5HbUfm7nN9IlvCXm7ygaTu3tK94S7NzWjzsLPijFPix8
	 KIcWPt4jbG4tYgU3Yy/gL/EmNQBLdqgsqIMxiKzGdKSWjNGQqjmY3ts7M1WNa9gbDN8B9
	 gXb28jPEXqAqLPyHHWAFi6BrHAT3Q+63xBlMctFsD1cukwV1aWRgVpcTQZ4YYe83F0CT/
	 oWAwMesY3MP/3/msLW/fC9GxgW+Qly+Vp0yY8vI+NA+tHzJ8GWW8glsKUZSiOAVCUZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687009;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=elb02EyrFznqTviYGYrlUgV9WMmhKqCushrmd/d26ZA=;
	b=bQlFwuw8BRjB8RbZanMuIfwnkjHNnqysixAGp7c+zXUcO7oN1yj/iHsY4olcRDYZ0qB9
	 T+bwhD1ArgabtSy4w0zM28Mn4QsEU+mRWYfZ/o6v/m/YD4gypYQGzuAQHzond+hEIbIMz
	 b4RIVjRl6bMn53FR7OpCuBErf0C1SkBaL2Dt9yKTYx6U+zjMN+OxAHGVbih/mcV8Sxhee
	 4sGtAPyCT8oieNhKIMdi+0O8KmtIhOhDRXH43rsaqpEpfIje2U+tcfUIjHP1mVuKnwOmI
	 /Cjh9Z5RHhQbeuUuwk+C8FK2cZgQ36J0ZzSlWphHdFighgUTKkGjwa48C9eCeOs/4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nims8XcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEED9606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nims8XcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87A681F00A06
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 23:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796687008;
	bh=elb02EyrFznqTviYGYrlUgV9WMmhKqCushrmd/d26ZA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nims8XcCVJr2zUDvN0WSHJD2KvEH/N0el61wgs0Z+kVrCCuirm1p6BleHVfVlfag0
	 BfxdH6sqHgh2BOGOirGEnK9EwIsY3KJMjMf9QZoICyX0KvdRR9XY+6TOQFgSsIIhlj
	 yrUiZMORGmWtLYBz04CnE3Zj54HmYUbXSFfEyRrVwxOo6nnrA1uGyZB0YkN93Zfxoy
	 UCHKURXb4pre64DzxJq16/mwWn4p45t2fPa1JMRnE1I+ZsiYVnlPr1bveDoP5hy7aX
	 zOQDbMirm3Yf8qMsPor0C+7FqErM3FMHWMcuKfzTmIMqbKG1v7Q+6eoLs+nCODY3Pr
	 o5lWKH9CqfIBQ==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9213f004a14so56114456d6.3
        for <linux-doc@vger.kernel.org>; Mon, 07 Dec 2026 15:43:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6QSdvjMYYQLCy0iJ2MaLUoiZH3c65bcq//39AGbX2DhUlo7vv2t55cDiugNm96DyJMM6LRGnllzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDwYEl1nI28p5+HfH3eqwtO2xwk6p38ZUYrjikbM+YOcgIcjWk
	UHTV4zPMGmAfzj8xtXhgjdtpkGcRxV0v3bXpADXfiE3gSCwGWq3wABJi5qTxOFsgM81B0wE5pQ9
	7shBPRSTapV9q6njlOaSErdoIYd4hkGI=
X-Received: by 2002:a05:6214:3006:b0:921:c671:adf3 with SMTP id
 6a1803df08f44-921e2463f9amr179060406d6.22.1796687007977; Mon, 07 Dec 2026
 15:43:27 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <f3525ca5-1037-43a1-8291-70675826d635@linux.dev>
 <20261203084013.13396-1-baohua@kernel.org> <61b3e09b-4b60-4654-b612-c8cf24b2574d@linux.dev>
In-Reply-To: <61b3e09b-4b60-4654-b612-c8cf24b2574d@linux.dev>
From: Barry Song <baohua@kernel.org>
Date: Tue, 8 Dec 2026 07:43:16 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wd+OB69qOnqozDzk8uBUPUk+15Sxw9VeqN97QJ4VSgnQ@mail.gmail.com>
X-Gm-Features: Aa3M54r3PVlNHd6hOrsbmpUPziSS1ScmuO-w4C3h-yydkNOT8bJByJWiSg6STcs
Message-ID: <CAGsJ_4wd+OB69qOnqozDzk8uBUPUk+15Sxw9VeqN97QJ4VSgnQ@mail.gmail.com>
Subject: Re: [PATCH v2] mm/mglru: fix the outdated can_swap field of the aging command
To: Qi Zheng <qi.zheng@linux.dev>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, corbet@lwn.net, 
	david@kernel.org, hanchuanhua802@gmail.com, hanchuanhua@xiaomi.com, 
	kasong@tencent.com, liam@infradead.org, linux-doc@vger.kernel.org, 
	linux-mm@kvack.org, mhocko@suse.com, rdunlap@infradead.org, rppt@kernel.org, 
	shakeel.butt@linux.dev, skhan@linuxfoundation.org, vbabka@kernel.org, 
	weixugc@google.com, yuanchu@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:08=E2=80=AFPM Qi Zheng <qi.zheng@linux.dev> wrote:
>
[...]

> > I guess we can put some words for both "Proactive reclaim" and "aging" =
path
> > with the below incremental changes?
>
> LGTM!

Thanks!

Hi Andrew,

Could you squash the incremental change [1] addressing Qi's comment
into the original patch?

[1] https://lore.kernel.org/all/20261203084013.13396-1-baohua@kernel.org/

Thanks,
Barry
