Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796499612;
	b=nPTJcjuj0DGbXO3AVnMkPo6IGEtKybXIpldUBGwixESgHjIWdG/GxcJ4GPY8vicxiwUQ
	 xBKw3CKmpfmo0hzYDw/FyoIb52Npfj1Wvla81xHWHwc32KVPqR72MrlFn9AYE++dSVX2t
	 WI0/RICkuXwkjBk9E5c5cD/kCOEY+ewY/X+wv5XmJHHsp9JS8VPQbvYypf2uI85Kquo3k
	 SaG1r0ymQhrrf4eSTd136ge6/q0z5cT7oZwxFFjx9aMBkKQvluQ3Y4XwBRWbUcxYcZF/W
	 tsZLdhBKR3dLSVE8z9zFQEbBi5vSF5zsWj/5NWmtAYrBQnlnAchu8HdIC2g+jpXdXPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
	b=Pkp3xIGCvklGujicUItcbP8dL6jlRH7Pngxp1Vo2NGsOe79ajJS6TKCN7sJl445xpkTT
	 qg6lvsSP4nKBL7ZZKFBtijU9lX671+zpxTE1qI8AtEbAJDwe/1UE964BMciCFe8+/RGw2
	 Fr55fR9M3VLOaD1DqeEIIHqN/QfgwF/0WY52g/6tkpeh+uinDq9H1iHXVnpekgXmv+TO4
	 vrixxEyxSx1q5n92Ob8HYKfqfg3nuoMgQVWAKfdVCX5lNvijLs2inHlcYV515Za+fEidh
	 nGHaWZTp8dJqRHQuoSXdxQNnSzpiQ4XSsdYqfzS5A/hKy0i8VFQqHJOS5eDUp/qlzAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9OoRNQA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB0A606A322
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 19:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB0A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9OoRNQA
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921e822b7f1so20842576d6.3
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 11:40:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796499611; cv=none;
        d=google.com; s=arc-20260327;
        b=k+qzaRm8ml/M1oVRljuz1k87ybaOMfr4+L7b/+Lm4l5Eaoq0e+O1QhaySmaswXcaG5
         oPO/tfodhZGZLSMVgCgg36jK3KI2wrSv/yHqYHMXwfbR06Nmt01DT6S42VywE9VOmTwJ
         /z9/y6//USWcifDF7TbK3uJXFsOUWEymJtSTUgJ+g1r9EjNrL48HNDwe/tHvGghrT9e/
         z6LFT8chyg6mVOba66YnRX20x/7GNKy5mp9PNmxGPv30oUcS2BOH2iB1hreRlDMT7OEA
         umOG+VD+s+pBEf7wNSAuq25/E6WDxQhBwLkXoU66bM9+o6fVs/oSCZAFp/kkoHxlUDAX
         romw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        fh=/W4sB+pHxdfLlVUzqyavH/oOv1j2xSMqBXg/srDN4is=;
        b=SnpyQcye636CIKO6IvclSwRd1hKB5DxkHebe2QJrkGINVHTmL2PdyXG+dHXG8JpWzV
         eAklXmn0ehfrGx3h+ADZa0zqmnCwvGiThz+F1dwI4pc65K/zk8g8/VeA6A5ZpFYkjr+2
         f2Ylw9NtBnzk3ZMxdfs/iPTVqFCI9rE4KQduN5+i32BhpxyvKgCm5BYb96NGX/huB+Te
         7MIvXc2es/oCe7U2Nvah27N/Qht0zNz8c+0Fdo9/qYsZl8T7OCmezRFlazusTTTFcNWK
         avFsFcDOHNvsX90EqWOp67+DcIt29AWeebzz8bvNHoYbFwA3cEwfOMtFhDdRD8fqxxV1
         80Jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796499611; x=1797104411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        b=A9OoRNQALcC+wWzM/fQTVS2IepKnWAMnSlk5OQb9cEXfLEd1ZADiO8I+BY6IgXMax2
         qxFu17ykJPElKl+TlRzowO65/Ydfdp4VP23NQB9VlblDhsmsXpZ1spqUvBWEzgBEOLt1
         T9YvzRG8mxkeseThRS3UigwqUJ5BuUpW5B/yckGskMfHT1NtcSI9mR+WHXY7dtEhRLtP
         q7mQWNHU0LtlylGfxXZyE6qLQXjR5FfksNvt1RtF2doJCqgGWf884TxWs88OiITN9ZMt
         dWOytomDFEbZ+NeMPhhQc/bwFzwGIVoeb8QAgSttHln0Vk+3i7z1JveyFlt7Me5J77ks
         SDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796499611; x=1797104411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mWY30EM+Vh4p5RrO1pEeviHtScwEMu47+RcWZd79q6s=;
        b=FHby+r8r5GnhoO0neP6xQENPWuqumJZEK4r60cxKBTTGjnaMxitbt7mv0+jtK8ICkk
         r4IVUXt0Knk5X5LmoifQKKb4MJnm7bnkJwKtck8L67tP13qYOaXU4roOwLRzSPuzP8Hl
         3UX5+MtHphX90qZ2+aCG9WJV+hDl8uzgFXInV11aPP9TytYO+mDFJZHpzF5QOs8oUq0c
         NTjrcMF288QmHRHFk0GbLQdMMDDD5GDdwKSCpxYBk80JDdpJv/WCfLlOPEqHlAcPk3wH
         4/1r9BADnpTBVAG46OBPbiYpAA5Pi/9IZ32d9jYngxAutoL7dqp195CxkiXv+Ig1IpKC
         6soQ==
X-Forwarded-Encrypted: i=1; AL+hErGYfbDVRHHq6V+J3KvAvQMKNETry/T+A5K1qL6t53tLlV6dQ9FF64AH6Xl4ueMjELbfbdgr5petswM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk0M0t//qRGTIUT7YUK7mnGVxyzDEc7quqCGCxawRp475pEfKx
	WoOrc8wZeoGbVo1BYoqpTD9i2dLJgVbMb0NGOFlXGIyqTM8Jw3fjqGy2z+mZWwUVYQ0CXjF5VgG
	Q2J+SMs7xCmZDtP0dYleWItWB+Y1VCiw=
X-Gm-Gg: AZFdTZex0r6aTZbkbWnz+rFZ2oeCLue2u0MYHB90c58mD+fuOc5kF6fPMgmHjJrb8zK
	2mWlvnkYb9anLqogdyhnR4xfa7xY6yJQJJ7DpgP/7sLUvkSf3bpP3mj0COTlR0mZANs+roxcKon
	7avFpmrJznBhYPJdOeGSCPZ9vg/ZfJg4m7NoQFF6AI+QtBjl8fiKkrVmt8VDJIUeM874N8IsE4M
	4emK0HHa1eeOldwog6oPRx72QSnvYzMqb/zHSy7kKS66BftehLNQ3erCF84sRukGJn5tTP/g3pr
	c9eOOCGzd8uCGlRzcdbNkrVNdXxBPIfTXsHHkrDuWwJf/BH708OdiB/76383eEDHGlUCb4E45Xc
	r5e3vp7erNnVfzmd81EXfiI+GXytWrElrHeJ9zK8/ZCus/BAzDuY3OU3HpMdLOfzCOAi5i2kWul
	OPazb0TM0CK3Rhf6NMaTll8+q+LbiPcxIbj+exnOMr3GTfBfUQ1lKN2vurrkanpMwv5UJqzPCD9
	Unsk4KV6HMsPQQrl9poynHA5csVB6czHL+4M/Gyc1UWR8ISZuXmM5w=
X-Received: by 2002:a05:6214:458b:b0:921:7f26:97a1 with SMTP id
 6a1803df08f44-921e24538f9mr97139496d6.16.1796499611465; Sat, 05 Dec 2026
 11:40:11 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119041009.63651-1-danielmaraboo@gmail.com> <87tskvbhsp.fsf@trenco.lwn.net>
In-Reply-To: <87tskvbhsp.fsf@trenco.lwn.net>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sat, 5 Dec 2026 16:39:58 -0300
X-Gm-Features: Aa3M54penHeCdZPrkAHTRtWSwiU_CrSnTBJ5Nuz41_MgNuFEyJouErKZIsetGRU
Message-ID: <CAMAsx6dMO+NA3uKK74ckEtnG2yfwQAWcwvMC6q8krhfMNRPtxw@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] docs: add a guide for translators
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alex Shi <alexs@kernel.org>, Yanteng Si <si.yanteng@linux.dev>, 
	Dongliang Mu <dzm91@hust.edu.cn>, Chen-Yu Yeh <chenyou910331@gmail.com>, Weijie Yuan <wy@wyuan.org>, 
	Federico Vaga <federico.vaga@vaga.pv.it>, Akira Yokosawa <akiyks@gmail.com>, 
	Carlos Bilbao <carlos.bilbao@kernel.org>, Jani Nikula <jani.nikula@linux.intel.com>, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em qua., 2 de dez. de 2026 =C3=A0s 16:31, Jonathan Corbet <corbet@lwn.net> =
escreveu:
> So, finally, I have read through all of this stuff.  Apologies for being
> so slow...life has been complicated...
>
> I could make various quibbles with it.  Some of what's there duplicates
> the process documentation that we really want people to be reading
> anyway.  But there's nothing that merits sending it for another round,
> so I have applied the patches.  Thanks for doing this.
>
> jon

Thanks, Jon. Happy to send follow-ups if needed.

Daniel
