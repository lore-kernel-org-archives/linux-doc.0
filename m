Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281297;
	b=KLmdnim9u4Owjv3DMW1ASlGq61T9VVssfgNAOw/vaOejR1zapHAgMWLwb+cVVCNi3JIJ
	 GVMqW+/lkUrWHMP2hYO5QfU5Owwqgq0XQacT61RsulgNf1hwEm6F1JT3xkADduDQ5KDez
	 mcZSj56YRSKrYtbkIJILJc87d3kRV50dZSS9lmiVWEWyPGQ7xjIV5ymAfEB9eFI3WEheJ
	 K9eFtQUvGA+M7mhAKxbUdw5yzvEW7EBR+RjZ4hg+O7X8n9eOEzGZMBvoeLHQvjO+imrow
	 e/Fu4l+1tD8NqviKwPHgQMxZ5nzavSmanH2dKo3SwtVwClfCIsU2ogQRfs6kEHMSMrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281297;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4YKCJtI0Gkm43ixam/yNSk8ptMd0E93lJxhXM5kzWbc=;
	b=NdZww55bbHPPI2uFBEqAyxOlGxNw7B9WWbJeHtv8c1ajbwHUM2mbMB2GS4FCfFJLICGO
	 YGmbEhB1+uTldWWeemCwkmcJsyzfD1zd2fZ8dO1h7ypxzYffidhfUIahhhQ67agxVUu4b
	 ytHM8pLOYRWdneaVHylx39irBS7crejRxlTtjEGrTk6Yb+b5iYAR3Rpev7398+/QpCnZ9
	 854u4hNVuGqEDWOTuM3O7w0EEuvvQikWlP4ytKwPDhmV4yebflKxKPYzWvzOf1U9WSCEl
	 M1g5jcTJSerKyUxbPOkYbkNSDrarHxjISNzmLxYTscYQxyCtcdX/AoKyzM3nrNWuUSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYao1fGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AC606A33E
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 20:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TYao1fGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 711551F0156B
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 20:48:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281297;
	bh=4YKCJtI0Gkm43ixam/yNSk8ptMd0E93lJxhXM5kzWbc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=TYao1fGyDDhXxj94SF6XQES2xp+Ah3HPWlHU5PBYUIPKET8mWtkLNNIkemiWtX9Qk
	 3H0fZnLR1wpSycRYtcl5DvqlNWygpRfBk1fTVYfLgVBlQwnvn3mOMkwLk62lvi12Uu
	 VTW8T55dnRztLBuIYSufSNlIaELzeWnacldyCDxjhrWj1QFLc1Jb9F8e9bx86xT4v5
	 Wqdby1m0zBlw82LIb72ZkicyG84J4audlzaELUG4nSN5LBHMMgoLB7+3ajcArqku+E
	 fDAVWMZCQuEm8v8xG3745J0bLFNQEiseCLwGMc4nB1wRWcbUbMRkiDyiW/bcmOxjSo
	 rHZo8dEIb/VEg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c3a5476ed9so3137041e87.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 12:48:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEP/yAwf4NIFRUYcqHTCQE5fJ5erIb0WdAzE1d0+SjKEVsgwXMMfUdhewQfoJx5ZLT4t8MU9opuqTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEE1r+2hfYJZNRe8P1cCuqzyvxW8BQ6xHmEBl/95ptOXZXKitmz
	/Kefm6SusuqnuI61diViQ5YfSOvkdYY3C1ONbZyfN2LWt23r4NrCUs9Psf5reXRTzdoPY7uf4FA
	94dxrtE0tmzqdn6id4tgMdgZTS08nBmY=
X-Received: by 2002:a05:6512:10d2:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c518968a4cmr2314424e87.42.1797281296260; Mon, 14 Dec 2026
 12:48:16 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-cs75xx-gpio-parent-irq-v1-0-3df4e9476594@gmail.com> <20261213-cs75xx-gpio-parent-irq-v1-1-3df4e9476594@gmail.com>
In-Reply-To: <20261213-cs75xx-gpio-parent-irq-v1-1-3df4e9476594@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:48:01 +0100
X-Gmail-Original-Message-ID: <CAD++jLmgt+Eh+rsN8U2O37vZHDK=ppfsrb9L6VzHOram4nM+jw@mail.gmail.com>
X-Gm-Features: Aa3M54qixfFgPOSkGyEGcNJfcp4wyxUDbjxnCUu2Z9pvsT38cTCLxMt__ZOKS4g
Message-ID: <CAD++jLmgt+Eh+rsN8U2O37vZHDK=ppfsrb9L6VzHOram4nM+jw@mail.gmail.com>
Subject: Re: [PATCH RFC 1/2] gpio: Allow gpiolib to request a dedicated
 cascade IRQ
To: filipp.dunsky@gmail.com
Cc: Bartosz Golaszewski <brgl@kernel.org>, linux-gpio@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Fil,

thanks for your patch!

On Sun, Dec 13, 2026 at 8:42=E2=80=AFPM Fil Dunsky via B4 Relay
<devnull+filipp.dunsky.gmail.com@kernel.org> wrote:

> +       if (gc->can_sleep || girq->threaded || girq->parent_handler ||
> +           girq->per_parent_data || girq->parent_handler_data ||
> +           girq->num_parents !=3D 1 || !girq->parents || !girq->parents[=
0] ||
> +           girq->first || gpiochip_hierarchy_is_hierarchical(gc) ||
> +           !(girq->chip->flags & IRQCHIP_IMMUTABLE))
> +               return ERR_PTR(-EINVAL);

All other things aside this if-clause is completely unreadable, create a st=
atic
bool helper function that check all conditions one at a time, with
explanations about each bail-out criteria.

This code is supposed to be read by humans and this isn't human-readable.

Yours,
Linus Walleij
