Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308377;
	b=RQcbJvqsrTVh++yP+RjkcM3ffip/Tk0wy5Q7jIGB4IV0BoUZomgfhkcAhwTBLzhFxu/r
	 6etOLs3l26AeNO0kz8yBEuZCnpEINDvr1OojWNZwUzVJFEjz1e60LGxXyF2sJuR59wViE
	 KGxyBC2O3552k++ySptDNaMHd4OcM/Ybh7oc4N+IG/BLZIwM8ASyPpnl/5B6Z2X228T8q
	 N3PpTzIOMWJ5Hvir1c/hDIfryKr0RAWoGCmx1gLVvdOBeEIhhaj/asIFr56jVfrMsXUEH
	 V3Dj5jc4Pu16BxM6mpLdoGe1LLW90OuwJRMvpmtzsKR+B2DE7Ksw+W7Dh6/Q004qtiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
	b=oDmUhHHIV0DQlfgLtJlxCppKh6krPzmhXef4cEBuIc3XqZjL1ziwRFNFtQINN4zgfLOq
	 qZpyfyHiu60+y3ktXu2ehYeLiJ/d2YftfuEZs7BK+AdGFxGL84ziNdZAn9VnuaQuq2RyQ
	 f10I8Bw3qOIsInSL4yOEsMwsH/HjnQAc0VyosSgwPEoFhg9riDcLN3ka1cA99NQP5rwG1
	 Sbqr7902hTqAdxmpnL8bm5w7PJYeyQ9ebWnH5/F9Lt0mmcwxCR1bP8qDGisZGpC9vaYxo
	 Y40gQ1U8goCkXGVGWHqAp2JUGapgcwuSSh0A+G5ptWeKPIbUE1n2RAVHygThtngwfoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1681E606A32D
	for <linux-doc@vger.kernel.org>; Thu,  3 Dec 2026 14:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1681E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cp307wkO
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3aff85737d8so478691fa.0
        for <linux-doc@vger.kernel.org>; Thu, 03 Dec 2026 06:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308375; cv=none;
        d=google.com; s=arc-20260327;
        b=N671Zh9d2w9Y/5yDkpzFglIqeQsMBIxaH1ww937USwS7ke8140cCcdQvhc7opaXTHs
         6Vaqi78i6gLOUOP3CIjUC8iRPNtdtuWN1FDK/wfkiOfyWDp8PKEuGhY8+8nfBLbgEps9
         UPaSQvmaJ9d5Q5Ami4uBMmtfJv7EseqOyEC/qXP8ht99W9tEE9jIPDPr/7npXfz0uFSS
         PZdiaf657AouuaXt9LlF3/vhtS00L9wR90Hwa6xhHYv54QtNR1AscABW68ZpX0/FB2qn
         SO2ygE5VNEMzj/wNT8RhEZ65o236Ep/Kkn6/Ax5RrLCngFA25+VQTFlAtOVjiohY7hpX
         +IGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        fh=reGmJYha7u2Yk4PQ4mFZSEjCBTZsuET/+7wXwZJR3Ac=;
        b=Du0a2VKjKAd+1VnFsRcgGjsWOiA8ZhnQ26lbRPnlbDEfFur56Mf5ZCm6/d/viqNKi9
         IkNf2wVfC5Se5yqSBNBSDbzc77VHde1rk16f3IVmUjRDmY3oSbvCTJinLxd7F8oCN2e/
         wEmYS7awS9YbsHcnV4zl0jaTfClYM+oX1lExlUxSGVYEhAghyPRDnp/dWxKb+Rps/pwh
         LxUGASnc/MolvC6bIOYPQ0C47WBDMpFeLx24KbWUBnMoHEQgv5EqvPXX7hV+/Aj6Ib3e
         E8B5NkiTlOgiUcUxWe2UojMCMk78U07VD3sI5EUZlqDwyWNM4QL70jPn/O1RBAz4UQlv
         jajQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308375; x=1796913175; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=cp307wkOrWgOqdkBwpKJcbELSesNa28RyoIBcFgweAURa23MnbJlXE9cY1IPa2RYyC
         6jGJT7r+rLVqUTJ8881Rm1ufgaHP0qICz4px/OpYYZ3ytVweX8JNlJHQGe7PaM7u0w/j
         Fp24lPuqMqMS45ekOgsWhDVqPmntYI1vkviyn5uL8d2VQFzrVzaxhSvSq4P1UxCDIMaY
         ceyODUXVJXYfYc1K49siLYd/A0AkwOyAZ+O7EMeZz/uRVGAVH0kW/d52/A74b9UpgJb4
         5Pq6dq84cuTNYuV2LLx4uo3jHMVpZ8L92wZMnDCfrX2oBPg8X4Zcsin7orHN+GqPHx+d
         Eu9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308375; x=1796913175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=k/86vXhmff3NNAG6yd/AQ4VKz7KT3L+M7AQOpE0+Tt+EUboSVNYeuTe1mBsxDkonfo
         SbZS64PS3A1PpOJogFC4QLLTfTDt55UUhQwPkrgCrMme8PQqZ/Dz/EUcg/K4XjDEtFiA
         qZUGTU29uNyCr8AZKpwAeEOyv6CqvsbALNt16XC9u3H4ZSsKYGzwDyeExgyTyBRhDFca
         j8dS0YiLUcIH0LjIj92N37DGDSQuBkkoivkQtZ3eZ1CLP2fbSkKMlSUXUsvoT5j7/giU
         RUsmeO9tLZf/YGmRFAzQA+lwgyyo5GELdRkdEED+0rQuKdmPgBXdxZtSpRR5fTC+Hhix
         76Lw==
X-Forwarded-Encrypted: i=1; AL+hErFiMDIRPjeNmRCAcbG/J/SY1lWkLyrf6xGifDu9qMBGhwxu+oDj/E9/MojTlLZRbfKuLh1266H44Wc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8aEAl6VtQ8t8PiAasvcmV/x+D/toUODfNv+WmECyCEnnCYuh+M
	xt47GqiI+U6SabDoezgEt6rcr51jzZH3+iOMGnnEySS1l/M4JFHUPVl60ZIhnrOOk1+WY8A5qs4
	3TvdVYE7DlskkgKcafw0EmSTt6Y3mysU=
X-Gm-Gg: AZFdTZfKuQ1EGC8kHwn1IewmWvSU4jPGmLwV/bv+fywBRZfPct3lHu+GJSRpe4unV3f
	LZQwgRyxIKO7O+1gB95P2knvJQ8oiFptRRZvVLTJoTAh+FASIMB4sgIn9Z3/IOSbGD1kxN2P3/2
	x6Pa+tHiZBk4LakpOY2rNWw0iArmx+/bD9ONDvGxCTsBAKfhJLXkFyIeEeJkICaE8jvutmvx/Ue
	8Vol18MbVZDaLbQC0U+ey3ccXFlXe4i3IKhNlbF5EQ27RiKaeVxSXKsDJoaqwlQOG1fhCseEZTn
	DJTg2U6Vd02YwT7Jm7z5XN2wcH351ypThiv9al/LjweDzThUTKT/wKAPrMEs64KVoJ/s1/g0zp3
	pKoiDMgfIT5KZGqtHnXh2ZCzypCSe0y3OClUnO7yw194TL5scuvngPZBT/eDakDgKSDCaSMl0Ny
	V/qNPXMbY5WLQ77v+Lx9IwkfB8fMjmnmJVDzJXCXUNeGObG0DjTD31z8l7psi869aiKAG7NZ7FH
	++WqFI/nHKbfq5/vebvwOOto3x0lzgdV8n4kjvn8vDRFJWP133E2Hq8WZx1iEfxBlX/c7cF
X-Received: by 2002:a05:6512:3e0e:b0:5c1:5703:46ed with SMTP id
 2adb3069b0e04-5c37b2cdca0mr680891e87.6.1796308373971; Thu, 03 Dec 2026
 06:32:53 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com> <axF2hLqWs-uJhuDb@houat>
In-Reply-To: <axF2hLqWs-uJhuDb@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 15:32:42 +0100
X-Gm-Features: Aa3M54pL8v8CjYEAmB5Y5xDEnUD4pbJZ35eYZfHQpIC6gdrtTb_jxcsN4thwm-M
Message-ID: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in GSP_INIT
To: Maxime Ripard <mripard@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, John Hubbard <jhubbard@nvidia.com>, 
	Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
	Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> It looks like you have a spurious comment here?

It is a workaround to get `rustfmt` to do what we want, which avoids
merge conflicts; please see:

  https://docs.kernel.org/rust/coding-guidelines.html#imports

(We are trying to get that feature stabilized in `rustfmt`; we may get
it for the next Debian Stable; otherwise, the next one)

I hope that helps!

Cheers,
Miguel
