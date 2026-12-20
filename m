Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797776902;
	b=LKt0nTCFGlK2/X9mTYe2fFJLoHZFjQBInKyaIIZW3mXDojBKh3NHLYCKWmC9oMTLpBJ5
	 IOQKuFjUCpJjHjj+TqvuWwfXs00BjzWbtEibdGXuo9Ngv4BT7bf7TOCMYYfcHnPc/G+So
	 zwQD+hJfMCgP8rMbjg2JlNROKuNhQdE9K4K7r006Va0OFZUKhYTWrBYHYkW3rY4k+H4GC
	 LQYKJZZPLQyztpt8WrobwK4Uzp0hsRTmX9wBF0j8lkxmhjxV2OPZxQfVi6GEUoLduqsxW
	 58B+/a6OdDaEofuThs8r7/vkmVeQLVcv+RfzbN2xGlyesZQVYDxPhrB0lWyvSp0CSjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797776902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5X1NgDhwpUY7Jgi5x/vckkwg06ZyjYO0HmtbV9u8Wp8=;
	b=TYV1wjgxZAgsgM1d4HbA5SFfHePUgGu1D0Tq6zcIIHtKYI+BMggrsaCCO6Q19vJ8/QUY
	 MsiWd4L7btMya9kvHkH7TjQr0SBW62LPKLDlc4f5n1pVRuzOjk6qD8CY91UmuWaWSw1Hs
	 gXxk8pSz+MefmKLJ5krXnOW7Gq1flgE0XgmHgChHIAzoYbOypkiMqTt0jiIYzb4JyXBOp
	 ds8JX4zUwSQ4jC0z+fYIXYEIp8d0PVh5jy1msuUpC/tTHhlUbmqfN+Czvd04evUU1wjDL
	 LZpVGUc+AMH1qFC0qLKzzC/KNJ1xvhUNN9Da25M3nRSCzdxJJajyPcRoSjCJVimPzJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uWq/Ln/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5012606A31A
	for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 14:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5012606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWq/Ln/x
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55f5dd35dd8so35378721cf.2
        for <linux-doc@vger.kernel.org>; Sun, 20 Dec 2026 06:28:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797776901; cv=none;
        d=google.com; s=arc-20260327;
        b=CbXui7CKdDJ1Qsg6HyqbOAwrpvDOFhFvUv70IeXLlKJK5RKCaWxmX/0nM8ZMksykYh
         crciFk/pJQv9ASoTtjqFcT6lrpbseQudnJekuG79MKHHaF3rgA05aaNU+VNGC1yuSuZm
         t6UOOIIadJS38Rk5zw+IK+xfrNIXAd4E899wdjw7vwzZh+y0jt6O9j0MPo8u5UTXRL/Y
         jcx6+PoawfRt7dYq9IHcXuclPL1YWqCmbFgjQf7qfVrcei51AWxROvfzxzktWDHh8iU1
         GzClUFRoOdmOjv8HBP7kh29iZtcLcjdgGdJUuRJTbDTJbHUxYaUlUuT2KLTHdJP9ZuM1
         POvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5X1NgDhwpUY7Jgi5x/vckkwg06ZyjYO0HmtbV9u8Wp8=;
        fh=t/oUUzJfFxHhOK6YDkoThWljW3IgZWFfjM5hJA5AaTs=;
        b=DV1CrMWW/WoR+saC6uhXIfe1iTqMrYlEqbYlxbY9+sF5w0BPAmcoTydjzVIJZXE/gd
         ykLig1oYKQNJB7QnkJ+rz8+J/JyCVpbg5a9OHe1BJyFZoSZtmjdwalmZK3CxzTjNpzsP
         o2tsSq1VdDrwlAe8pkw6NrU0d4SFvGmD5ukfoJHuwDVQKUhDSaE4r0nuyEKLvbvec9DP
         ku3o9K4M/CDJKPzh3kwdz8iHt2jy/nfLBBsqyU+Sr0G2GsyGpIbne6syJtSnzbPDJwxA
         I/mwIf+F8oE1/FtqCmUOXxpTddMz46iV37KmpztgW0GOEQnHxjwO+1s/YFqvoPBy0NSZ
         ryLg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797776901; x=1798381701; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5X1NgDhwpUY7Jgi5x/vckkwg06ZyjYO0HmtbV9u8Wp8=;
        b=uWq/Ln/x0PhRpQnk+yr2Ldlt1hVY6WQKQ2brrfYlWXP02mrKQ4kIbi14i4Ed5HZDNA
         YiBfNQlKRuVXIvztzUejWhx41LIauggB0Az3KsfV98OYp6wDhVJLXlSDqh2BLXqIfyn7
         Gt6KWBTTMTppPTnjlS8B/sM8It3DjdtuX9EA7mz5VAY0kf+AeFL7CP+F1p9n4FZs0RTO
         q8i+m1Pyh0RZ3xLT+YlVMmRlYYkCR2Ryqbpxm1+fPwobbFRLi4EwJzM0pwFta+tkIjzN
         pWIBVj3lGAHqFxt9SoI9y8kUKIk398mm/GbdEcqcq68+k+5jfeiWBl38VdvWPmLIrb62
         3dQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797776901; x=1798381701;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5X1NgDhwpUY7Jgi5x/vckkwg06ZyjYO0HmtbV9u8Wp8=;
        b=XN+OB119ZqPp0C9k4cGgzUdBsM4XLlYBaVB49vFX2cYwdCraT6ua5jkK+HT+k4ovrF
         9yDrBAERi+DN2HYHEOPD6aQJswj9brXfnwJuGcmYym5ZKRLxZMlG1Bf4TdHnYeiMq0Qd
         oxnpk39MA5+8J0kutZjayXa0BSqrRyRIMJCdTI+6m3EF6A2TYcurOMl1eit0m8eP5+iC
         vWa9nC7q2G+GfWbP/nE7YiRhWB31cXA85rCi/Uu8Kc3ZfrIauKxrHUvsSyjT6beJi60F
         zFRZr36jFu18zo5hGleFkiZgbv+lXclTWD/owrnS5x1ixBlsoCKmQFaoh6RNC/ZSAMYI
         siaQ==
X-Forwarded-Encrypted: i=1; AL+hErH5rzfKiDdIxPWgU/sDtzh2q+y+aypX+yo8pfsTkVjduoKY1FKN6fFsORC8ziefldozea23RvMcnE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+teothESmAiwQowBo9WO7HU+ZdwYaNEeBLipCyPZqwAwarrmx
	o/pAFRWQ6oTN4NHWVLdfcGFX0b1SeRIYtHyjb9nP2Fq0nphW+nEqMkTTbqY9ogiGCeu7T08XR58
	LVAwaFDXs3YpRiguWCv0Ov8GfXIavty4=
X-Gm-Gg: AZFdTZfQrTd06cgIiXGulJ197CmlmN+AYDlRjulhUn7G3p/w2xTfk7O5qR5RT5UytJr
	1IRnQJXndudEOQALa73gzIKpp8Shw9AQS8t2jKjnBSO8pvOdJ1MASKmDuoFuem1yFGLhFjFKi/c
	RgNfZJaKq1lINqJv84+6Olelxws17fgdAYAArM3TSD4yinPwKD7BEJcVAKVHww/2fhoQlBfqCyJ
	uCkrZ9no3dH87KgTupPfq0B7huOIwJy5r9bMIFc2pxaEISrNUUuxPoX20HUJPjwr8HwOnZM+38g
	MLQzRqyup1DCYCmlOxhiocWzXYB/Jtmit817kkzH4YTfU88CdZ3zC+8vjLpMp5JJZeVbo0h7XC1
	zeLcPhCjcr9rrJmsYtVgjHyXUG9cuYXBrw7qrOuPuG9VPSZZxfwJgBVyi8OZzZ7QXx9C5o1wxkM
	p2Fpk/7yWk1YpOWEwqdWme01exD5EVRZoW1+7t1wmb1+4gB5vnLykK4yFcdjQNHMaa4VebZB+cm
	akuL59EEnnhVKeGh+l06NAvvOjoodo2ojBQ/HVjwzQUrS+vm0zul6pcauXifQmfbUIsd8qfySXt
	cnWcE3YxFMKywQ56QPD5
X-Received: by 2002:a05:622a:1901:b0:560:565a:6edb with SMTP id
 d75a77b69052e-5606a505a14mr78780571cf.13.1797776900682; Sun, 20 Dec 2026
 06:28:20 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034300.12813-1-matheuslinuxdeb@gmail.com>
In-Reply-To: <20261217034300.12813-1-matheuslinuxdeb@gmail.com>
From: Daniel Pereira <danielmaraboo@gmail.com>
Date: Sun, 20 Dec 2026 11:28:09 -0300
X-Gm-Features: Aa3M54rKJsyEwrG_uj2XbEkorMVoJTG6DFc4ka7DONTGSzggeOUOLbAvaE-bKp4
Message-ID: <CAMAsx6dfXmzAv6gEYoPP-8RcGohqG4adCVqZ3BtwkSQcVP6s_g@mail.gmail.com>
Subject: Re: [PATCH] docs: pt_BR: translate process/stable-kernel-rules.rst
To: Matheus Patriota <matheuslinuxdeb@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Daniel.pereira@linux.dev, linux-doc@vger.kernel.org, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Em qui., 17 de dez. de 2026 =C3=A0s 00:43, Matheus Patriota
<matheuslinuxdeb@gmail.com> escreveu:
>
> Translate Documentation/process/stable-kernel-rules.rst into Brazilian
> Portuguese and add it to the pt_BR process index.
>
Hi Matheus,

Lucas and Gabriel already have a v4 of this translation, and I've
reviewed it, so I'm going with theirs:

  [PATCH v4] docs: translations: pt_BR: translate stable-kernel-rules.rst

I know you sent this one first, back in July. If you can, take a look at
their v4 and send your Reviewed-by if it's fine.

Next time, ping me before starting a file so we don't duplicate work.

Thanks,
Daniel
