Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132071;
	b=eJi7wRzC1J3/Fpp5DhKCwnEL0oB1igbkOjccSPh4FUv+4uGvd4D015oQQtzIhSpxIlwM
	 pfnAX1BArWmh6GD5WNndcha/4wej+Yng/04uF9rLv9OYM/KpwRZq4+x0I3WAupSnFBp0V
	 68nYJ/++YkB/4HHZNwN94cWpcTblmMZ9vVaxQ8xmIpNSdd2pcMQda6IdCjj6S+eaJioAR
	 22Iw7LSN0aCk9dKGBiNGdPrYkBCaixaFOCokCGTt8D3TF8FIFMxGpGFOhibOMnBcK8n4o
	 L8tw/LuYMCx1zH9BO8H6BT4lC4fRW+TIshuubGLiZ3Fe2ZR4OAwm+JV2uAvFpdmBLDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
	b=HjIgTM7Ip8JhnO44HF9qJwj53nlFjN6QVTT+svLgDZ6Uyy9ZVYKtH6bqYiRY7vjzvhWG
	 6FD1hLtxIY1KEMJA0pVcvJMt3MT4UXptmrKYV9OZuKU2wCAp5Cx8vvWlv7FxTFw0bg3lI
	 pCI7ubgYoPVhagGaCLHplZERU/im9InnXyaIoH/BB/hWTA45o9QDG9TtYzfJ7N84xyRrZ
	 6B3xvAY4YxECwqSCPLDFoKDDyoeZuZrg7ayS8m8ETGs0CBLTLAzVObubaQAuBF1LT7XGZ
	 XKp2JKOrFgAH/gyWyhZrcTxLk9UxjEB6uDUSpULNAgCLgpSJGKqEJViQ2Ep8+/i6MCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyY+O2Tz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADDE606A339
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 13:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADDE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jyY+O2Tz
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso5243119f8f.2
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 05:34:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132068; cv=none;
        d=google.com; s=arc-20260327;
        b=rJS++DzydiB1LERPcrkueQ8mvVIISwnkkKW6pngr/QYCwhL3+sx7M+lTp5RGVRTgBX
         J8Byh9mX1ZJ6zxj6s90DhVl/xwcPIU8pI8/fqas7Mr43E7fL0FkUOQVBAGF15a3/RNWp
         EdDG7YRUImzgBEoOth043P8Fu2or+f2aZjlcTpv2MhUCrQZkvgD0ZDqYS27Ew2vt0joD
         LQt6popVhhsh0i3iz/qEvHZ0yJQiK/mVGiz80valaoe2Cx+cLG1I4TMWpI3X5MElQmS3
         893I43etAObTWsdeZodAmhj8DLvv7LGglICFttRohznhg3HnDMh8k+ko4klXPGHmlfhE
         tlpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        fh=MfVdEy5dLrzU8C2GMiXhqNRJ2T4VTRYKJUPA9+6/Ufs=;
        b=PVCYCQ33lJ/Yl6rvbODPeFXErNRUm4apJFnUfpKrlz+5t4f2xGC5R/NU8ImdLQexcM
         ClREhJ/fQEz6UQ3gIT246RhuyDtlbtM2MycMZIMyc5LVEHl2dskPOiOyIRmWrV+oGutm
         nM4/e8JDR8+NQf1q3lP+kJaiBlvJjGRffH8+oNa+85nrm2qpGV6/lhDkaTAARNBqU9AA
         0kR2GKG0guPi6IWHrr7qxR/99+2h4gPNsPGCWbnjCnoBBiYP+fw9rXNOls7tX7KzYtfs
         ga0crhjFis88uXIJ8KtxSfhWgOArCguYWR9EvJ2B+YQftnfj0FWPA3sGU9Bp79GeO5bG
         8Kzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796132068; x=1796736868; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        b=jyY+O2TzTtA3h1kovz8VzcCCHBmvqR7ACGp8z3docITgZmK1kwyvJ4878Fs/HoZ8S9
         56WcmjP24kdBiLnG2VSyCyTkAXq8cfSpBuZLrqBFaR/67VzkXc62wPo9V4EZnRST28l7
         MGzu0okWKaRaKxLVIBN0gU83IIJwJhFDXJ+WgiOJLboylc7d/UVYQXF+clNv1OC25ggC
         4LLypzpq1BRuoZQlVb4wM03sDEritYRf7RJszu0FfYpUz5gd/9ElrL/4348yw+YjwfaR
         cCzACL2y4W80MwN41wiF2PLGmYFqB9xzZ0MY5gV+pCDmlc1NlALvXEZhIlVMc7O1sNCq
         JP4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132068; x=1796736868;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVcnD8kZvSbMlwtYrAnicd/2puslLipb/zBCTSQJCB0=;
        b=WYf5RuddouLDO/M4kzR7tNIIY7c1EDVnJj8/Cz1D1/0OmPZtZHfxWvIQXEunH/vOlw
         b4HUZgAm0vqPU8h24HlDI5mTPnt9Z5UiD5cajvnuK65IF1bWReZyowxWx4nEKMOayp4l
         /uZL7ioajPuGQV9am3ubLBaQ+PUBc/6CdifVivuK4caERkGXYErc2E2josFLo95C53Vj
         lo8u66gtTPs/+xyTZS8tLac6AlGFw6TmzqUodO590WrzYX22aOUrnoupN4J1bTARldDG
         0o/IUZQsbYkz9FpRTxUf9oWm6+gJtmWoUkDy+b18fOiVPgKpvrp1U6Ay/sF4ytUfefoZ
         8Quw==
X-Forwarded-Encrypted: i=1; AL+hErGi5/sqgcc0dYrxLiiV5cWMoZmTvF1sqzvH/q0jLThczX/LoiQb3t+kFC34eXTBsnZf+VoWHlEIhA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9b4kn/n1WGrYpbdA26EcovQ19dw7H0bCYyGPQTzTQLLeIqawY6
	9VwWGCzjGe3IYYzqV2o39y62Mtk/E7tiCzZDonwCQYqIwJmNIubxZqssTszSJlJlcLbtEGjCdEG
	1etowFFqoecdHMw9Avczl70pQkaDAwLVMP7ebz8Tr
X-Gm-Gg: AZFdTZeUqSaBo8Tl31p0ra9dRJgCGGnWy9uu+eQm0zq37eBd/l6OuLKHj9/8XFFSvjy
	KuLAJLZQ0Urk0sCWg4KpiE0gZ0qw4I2brEVRLL2qB68xqYL8/C96AzFvxGgZvsxg29zgSwZJ7zB
	w20cfPk7jHhb5WVicko0W/Rah1gTNFH4dFLM2IzalVLPi5QTc+Ql+//dsgJg9/OnfQVbj573+pY
	dV8FlXI+dNsjN5SfdpE3Nu+LBlu//04NImhNcbA1YMfJHKCumGAH0NCUviGKXZWshuMlYxiPRFR
	y0sO4om4daDNMLceAMm5NqX5I2n4Pu9fjMCyio5NMPIUa1KFgs3EOk/rMdB6DsQdpjxs2ZqV4KU
	CAeZ4H6TRWXfz2bCbWT0Svr50jVEoRxxxvXhYY9qfB5Z2/iA66nrUibKyb+KA4w4O6XU7MSwekY
	fl/o7elCgoobG4
X-Received: by 2002:a05:6000:2503:b0:4b7:8178:f7ea with SMTP id
 ffacd0b85a97d-4b78178f825mr50102631f8f.51.1796132067248; Tue, 01 Dec 2026
 05:34:27 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130234307.750295-1-tomo@flapping.org>
In-Reply-To: <20261130234307.750295-1-tomo@flapping.org>
From: Alice Ryhl <aliceryhl@google.com>
Date: Tue, 1 Dec 2026 14:34:15 +0100
X-Gm-Features: Aa3M54qNVLC3XFSZsyuYC5Ufnp0tx1EkU2e7d5sOzN-2jPSASPbYovNCaCz9MC8
Message-ID: <CAH5fLggzUw0HfPYBhvXR32VeXDYYN_mLFGTyN5XRrmbtzbNiEw@mail.gmail.com>
Subject: Re: [PATCH v2] docs: rust: add guidelines for Display and Debug
To: FUJITA Tomonori <tomo@flapping.org>
Cc: corbet@lwn.net, ojeda@kernel.org, a.hindborg@kernel.org, 
	acourbot@nvidia.com, bjorn3_gh@protonmail.com, boqun@kernel.org, 
	dakr@kernel.org, daniel.almeida@collabora.com, gary@garyguo.net, 
	lossin@kernel.org, rdunlap@infradead.org, skhan@linuxfoundation.org, 
	tamird@kernel.org, tmgross@umich.edu, work@onurozkan.dev, 
	linux-doc@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:43=E2=80=AFAM FUJITA Tomonori <tomo@flapping.org>=
 wrote:
>
> From: FUJITA Tomonori <fujita.tomonori@gmail.com>
>
> The kernel crate has no written rule about when a type should implement
> Display and when it should implement only Debug. This came up in the
> review of a patch that adds Display for Delta.
>
> Add a section that follows the usual Rust convention, with one kernel
> specific point about types that correspond to C types. Also say that
> the output of Debug may change, and that a type should provide a
> method when a stable output is needed.
>
> Link: https://lore.kernel.org/rust-for-linux/87se19qgeu.fsf@t14s.mail-hos=
t-address-is-not-set/
> Signed-off-by: FUJITA Tomonori <fujita.tomonori@gmail.com>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
