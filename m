Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877100;
	b=eUlaEo2gBWqI+AwFqjwhsSHkvnWx4rgp2suhjrT8pYYL0bdkxBXdf5qxVSjCx4tMhMnU
	 rcdczbzDrN/uz2wTGHmyw/LjCnjs1RPVlXF0SyKcRlT2koEEJsp689SIP4zuNgxsDzuvB
	 rzGkc+POD3bdaM/td3bnirtuWyQyPxsy759/vLe8HyOzrB4OHwR1ks+bRYa1gXTwBGRbM
	 laiDRRoEt/cLKYvCrDagayZeDxTVPlOAWfQCoyNrnas6RzOV85ThXBco6E5NFLp3TkMeG
	 iiGMY4Sha0j4ruGaZpTu/QnelBn576NTolulG6x4E/58fVq0uueWNDRMUK97Dznvwcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
	b=TezdXufGNU5XXNpB92ZuF6rTnw2YvPhTwnhdP21ItZYg+xANrxKeP9TJXvronH/pbOj6
	 irPbk72//RsYh5hmm1O5CmOMfFrAiV+y4OP2gQUT+KNAtAGPpev03OT1l71DNoO25wLrF
	 1sLN4XMEqJ25b+lgR+sS+ZA1SuR9z9FmFm9Le/1Q+I/7BG09xRBJuaCShjRY2gPiAuRkG
	 HKO0JLh2Jq8hX1jw9G0bK4ZBdXzObD4g1QeU1+mW8nZNChFCqeACGERvIlqglInsolf69
	 nKJkwXE9TMd/9OtJlB4bzg1NGQdBuYXtPC9eViKjkkQdiY6KOUr3/GE1iNs2K8M1K7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvniuMoZ;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8E3606A31D
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 04:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F8E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvniuMoZ
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so9199045ad.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 20:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796877099; x=1797481899; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=kvniuMoZByMWt0CH/XNU6xpPZa3eVaA+5K+5IC2Cd8oTo5/o5xMeu4RcBfkDRNBlNQ
         NCHJLdiaf8nNeO8LFgS0Ig82Z9+SHAdotDkLX2JPh/JgDh4QEERbvESNAzCZn7WIrMlV
         kk6tmoCn/uBHjyIraaUrHfoAeMj/KUXxdLpMKVRt1/JrnT5OQkLGf5Qw+zjOfoKrs+4E
         wPbCYHNxsXWVN+rP6gibRyo3r1r9n8qYOjXu3+C9zGvS9vgdyYisJwdCyLjVpnhEYa2R
         576nph59E475ETdv7RIEEOHnX0P0Fhuh5KLRXJxKiMadIIK2ePT7zS2AVW2+Ll5PYgay
         1a7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796877099; x=1797481899;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AB9iu/Sp6o5O+pQ7VG+tC1W7f70M82tt1FIMQFtQrVY=;
        b=m9z77a36mNwWIqE1gR4RZ66nGGYrPXPTIGOLPjUc2kA7kP+P890am9YyViVVUVqLQQ
         /bT+z7U1uzKy4w401hCzLlF6l6vocKGrpjw+BHD7bL1HHyJ0nAmHbDJILGmVz5LHBpLm
         DYCwI6/CnGTorbzgxiygPs3uJNbYn99PqCSVG6C53R1cnELDhVHRntZJolRXQQgtImma
         HG/HK6fHa5Y13E4s5pYaKqz/kz0gDTFVx7DR2vpuL7NHEXQEHzZE1GLBkNqZx13dd4zP
         7ybRGRXu+l5YnEcoYY6EOAgBternWBq8hPN7wgxoHx+fjicalAkNs2yDSpaTgNfH36lQ
         T4mA==
X-Forwarded-Encrypted: i=1; AL+hErHOH7PiSyEAjd+q5IE4Abp7uMENZqHqbNleVtjO5t11cfPoX36j8EPG8ME3rmE8aAykg35gBp4VU7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OVaFQ8ruDwpHGQNTbm+B+9PiFKtgNUAC+6n9jZr7CyaY+c5uu
	93BDJfjrFgTp4XQlsiqBzsIj2DPVlOGh30K7qvUjpuOnblLY7+ngmmxE
X-Gm-Gg: AZFdTZeiIChsL7nbO8kGm09QV0G9poXBee6E1vzEnLjn1uCHslwlHRCaMvmEgEvWfiw
	JuUkJfePuRmAkKYewpXVJZNZLTWREI68JPkNsmZGQEYOzexM6u1F7AyOpTrvvx1/3YbGcAgtJYG
	j9sHpYp5nvGHXviyenViUtR0qWh18Y5Jt9tOldZDEZPBPowodKk2UxKQru+qza8c9DXNa9jvP5S
	Dig4WZvqjdtlUPHeS69I6CCKMKRohj9f5VTOtdemytXuQAXgtW3Q3qZ0Xyya1pLwEcU3rKZE7n3
	gqMOrkDed/hXeXp9gZhVYXHE1nyDR8pGwGIM4pgnEcsanyLVBKg7bmYXA4Gtv3XFRC6fGYWqOIZ
	UDfr7Ot6ck9pBP2ab+ij6fEYBucrWNrvHQJKmwlFB+YssEvQF9TFHN9sfF6kTiH2mZaIP6dbLwr
	W0c3BgRcnagrnplEi5GvGfJo3Z66geFyb4Rj3RWSXPHuk42p0qG2nzIDUOc8YDVkhVs+Cc18j/g
	5h4wx6HF4r84eZrrZcGtCStqQCxAaiDLSAGCBeH5D5Id1KuArrzB2IPVXdu51Ud6SKiDIzbrkvV
	zai+JioY2Qw3BLmL47lnwIEtdrNe4k1NDMJYOmz/KqlvNy7C74n0K18cHHVsl/i6qTK38wrD5N+
	GnduEtQpJ2pe+FvKUvKGEFF2atLXAJB5OdLaayc7g7WCriUUFfQ+HQOIXxahhPTw=
X-Received: by 2002:a05:6a21:3511:b0:3fa:5900:6e44 with SMTP id adf61e73a8af0-41c5bfcd6c6mr5855674637.52.1796877099321;
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174704b96sm2614645a12.13.2026.12.09.20.31.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:31:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/damon/ops-common: make active filters follow MGLRU
 accounting
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 10 Dec 2026 15:18:18 +1100
Message-Id: <179687629864.60754.6217964265399275104.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Jonathan Corbet <corbet@lwn.net>, damon@lists.linux.dev, 
 Kairui Song <kasong@tencent.com>, Enze Li <lienze@kylinos.cn>, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 Randy Dunlap <rdunlap@infradead.org>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, Shuah Khan <skhan@linuxfoundation.org>, 
 Yu Zhao <yuzhao@google.com>
In-Reply-To: <20261210023410.94530-1-sj@kernel.org>
References: <20261210-mm-damon-active-filter-mglru-v1-1-b58d16ab3f76@gmail.com>
 <20261210023410.94530-1-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 18:34:09 -0800 SJ Park wrote:

> I feel like this is bit too much open-code of MGLRU internal.  I'm not
> sure if this is the best and recommended way, because I'm not familiar
> to MGLRU.  I'd like to hear what MGLRU maintainers think.

Makes sense. Sashiko also suggested moving the check into mm_inline.h
as a common helper, so I'll wait for Kairui and Yu before sending v2.

> Any reason to not using the simple and useful folio_test_active()
> helper for non-MGLRU case?  If there is no reason, can we check if
> MGLRU is not being used first, and just return folio_test_anon()
> output in the case?

Not a strong one. Reading flags once keeps LRU membership, generation
and refs in one snapshot, so a runtime LRU switch can't mix the two
representations (and isolated folios get skipped). Probably overkill
for a filter though, so happy to just return folio_test_active() when
MGLRU isn't in use :)

Thanks,
Aveline Noir
