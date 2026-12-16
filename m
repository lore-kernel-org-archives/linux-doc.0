Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797406356;
	b=pCqZrvCOFuPNKdgB+k31wKvhXwjgw+vQztuRQW1BlY75/VrxTTSZzcNDc5dbTkSRPyu5
	 ZYEpV61l24yz1fER5APJpk16vJgP8WOH/zYG46H6+bK8pKhF0jJfUs+SVvHbFWa4bIYDn
	 KGFtoEu0SnSyH3cICCJxru1gDw0Yaqjx/ITfH9iCUbVHim2vCugUT1JyauxWd1ghC6Nfe
	 PcIyGETl/yuwf6h4bcJjpAKnqaccxdJymUG3AJOiz++FwaXlyVVr1zfCWx4mFm4Q7V6Th
	 vXbGA99uiBFqAe6WJDIyBZAnX4Iu+aCvdkbpQvPswAm+0PhR7ZiGAi0wWWD2wrO1vmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797406356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
	b=TjNOMxih+ubzpwxizAcL6B2duw0I9OpyxiXmMHVwqFPAPkmzUFKH/MnmwSw0xpt+VsMk
	 d+Wsk5OubMh74sYs1D7F3XWRFJO+of5Uvi6aTshgBXkYUMPyUd+zQqFwVbQi71tyBJG0g
	 3CkYkFz+/rhojOR+Qx2hEIKPyrBUgdwtOKPePP7UKj68xLvJ0mLbUHwvd0cEpw9SzRSvr
	 asrUM1N5d90pCO2LUgBPzZUkCew0RqMw3Zjc9Re/ZDVS1o68ASsmGpKwFqtkHPl5IPR9i
	 Fi1M0tMzwKkROt5NkEyKpaP/EXieKsLYzfuwezLTXygM/+A4UwDkU+wplnH5mnb9olg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="hoqD/NZz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38E82606A31F
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 07:32:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38E82606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hoqD/NZz
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d60183f9so1744412c88.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 23:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797406355; cv=none;
        d=google.com; s=arc-20260327;
        b=mC5+pEUs2J1BlCU44TefKzuGEaxHfRraUGAxu3Aa34oGFfB+OxoA3b681EzYftot2F
         id/kzGWIgv9a5vGYKKBPpA26D+VoqfPIIvnRSCv4AMUVF3L51R8QDffVYGDlVOM83+5P
         NdMr8QWXfFcUnwj2X1EvVHFuRD9YwKUHsny2hJnFndiKdSr0Mk/QSvA6YQXnobHYf7Tw
         MY8e1XQmeZVTKAvw9OyOeK/wWrhcmRXvDgyI8Sb7+o8nuFygiSvXCbR+adMXoJxh0Mwz
         /RB4qMaEimc2FsU2XioStA7vCXK4fijYeF0wBTA0Oa7OSGIFTpYMnobfAbBXe4FspzQC
         Iygw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        fh=guNFdVg05yI+amjwc0kAZElVWEmiJWt6QDkGPhD+zIs=;
        b=qXEaN2MmFK25W/5fhOqmRvrZb/nJvri/tsNBp3NL4wLbpR8a4zbctFLCH6s6JoL+HX
         skeul7S11p8+w2gfqodbRJHPEMu6Cbb8dq8FUz+1W1jkDV1KsM8Q2hxcAu/Irq4WuzOg
         7KeaXlm2EZiqewo5m4DtOMI/0K/cXgxHHrUbECpcVdDxFXY9IaNtDGxZgMg9e6FbSny6
         BAbu3f+/dMYSQsv4wl5En6Pz0TQ4qYgbcJJ18aLuEoNF8BVOmLVo+1dWruUAvLLIvXl8
         tfXIFGyEl4X8f+bV3lFFZmftUerNAkpXgBaaEFntZ16U8Ew97Tc64IVJZew7oY8pHuaM
         aXww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797406355; x=1798011155; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=hoqD/NZz2yFTXJ8Yfwq4GgT0s7YFPc/USZ2885mCAwhF/z3I0/SbL4YeqC7rqBO+76
         Q4ENz7Nh9GQRCGnP8twGhMdVJskAq+lN0lLUCJFxeUWVnp3HEgFbchlTJ3Alv59Dcgrh
         uVQkvPn1L5xcvC91iJwDaI1HHqb/d0urocUTvtO//GNNhd6z6Pm/NLmysKB2Bfi81tvw
         DJBljgSMITx9QPd84EUhTOFZCTFH5dqjnQyBVpx8cpcZGnNYi32KWwKAjbfW2HllE/xt
         jSHpz81Dcb8I3NTi79QkA6rJiyXQpZRAyKecpHC9qm/l05aYEZWJItJc3Wd2aJ5niDXO
         tyRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797406355; x=1798011155;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+ojAVdtn76t+OWyvwjnChOph43WH/LuPXEvjelwB/8=;
        b=rIsBoUiZbExfGkGT0CyCZ9PYwsdpl5ibfpUUaaKTVK/XvpmaDv3kF7dSNrYtKZLY/X
         4E//NnQRFKhcddfH/9An0yTjcn+Dui8+gfAGpNSD8+pSXqrjyocpp4EbMq5Qg/YggA3D
         CETDMWZIYVEjizGnkz6tFLq771PSNGHFVvkdaMztaWcU5TEB7WwqTjqNqce2BAnyz7ZI
         s60bQAD0TIQHccNn0/c6JHw+iAKmns70hJAnI9Irux6Scc1cKMRB+07gE+b+tUnxYOuA
         VQHBDNM9TkhpfilHkm3O90Yd+L6OAl8Hwq6nhQxudSSkA0J900GihU87ExbJBSdFi+F8
         5rNg==
X-Forwarded-Encrypted: i=1; AL+hErFEtbvwSsuVQOlcBo6+X8hso7eRFpIPzOqQOHK3+tyHxh6AOyTVL02MJBWKGuloRpsmwkabQEVTznc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQhdeAH2ccrFt9aDDW8FQiHa0KHO2ssDVXnzgQJTJr+grJ7+9e
	nlhb/2Ijx3ksHkoSCv6IHTtMRTdT3olupiMab53NlKTWsfMsszP9zyG1mGx8WZaQEgWi5ounH6l
	yENByAirW6BjqZvbBDSRFUeiRAsc97Nqp7XVpd16+
X-Gm-Gg: AZFdTZf9d8KcfeQdEP94UVx5q5DHPlqYZgkpPIp5FkS6HTQ5SgyUrrGljWYC4FtyYAv
	fa/6MgtGfV9rERu/+U4SMfFvCct3hyt1R58+R3ABZGBl+aWqRy1p6THwlTAWjMUvna15rs8xlvg
	+984BHZQlhp3oeMBr5MF/kXaCTNK18YEbQiAamXZixdPKyC+h8YK8yQpbAGyMNBeIdZfNNR6jyi
	vb4hpmZakQ2ci6bIWCi2knq/N5hJlTRhJsZe/iBASGfG8oE+HUmwlcNWMUZ55rNl1dCtJNFqzy2
	e5RrK5V+XKA9D4bVWoDtnlP/1Hc73KM7M6ivPo9JCtGBNBIAjDIqP5OPqkrBcgp7mpnqVv/jE4u
	TWdJhjmGdvrZvNrhjYk5tujC8ENx3vV4X8MOPl8GfOiRvTmVIC51D3rKb/Jqu2t6RJQ4bkhlucd
	og6BrUeC1CNL6uqY+GetACAToUzQfOjXdh8iK7+GhPTijn98xoLpOR10EIX9WWfIIkrQ+Jhsdru
	yQGI0reaK3Gjxm2O/4hG+WPAId4
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1fd3:dece with SMTP id
 a92af1059eb24-1b857c0654dmr1970430c88.7.1797406354418; Tue, 15 Dec 2026
 23:32:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-tcp-l3mdev-exempt-ports-v4-0-b2d4465a937c@nexthop.ai>
 <20261204-tcp-l3mdev-exempt-ports-v4-1-b2d4465a937c@nexthop.ai>
 <axjS0mZGabl_AzvD@google.com> <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
In-Reply-To: <CAAv61uR1oPjoUd1rM5RYcx7oPQUcXCfaJB3xb1t00yHfJTV=rw@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 23:32:23 -0800
X-Gm-Features: Aa3M54r7Fi_tUZio9TQO_MTdbJbKKE9ym2pLpqmEJ6Mq7VNc-ZfSYP433kR5eG8
Message-ID: <CAAVpQUD37tHbW-sGu+dmgRjAxdnL7R7zqL5YEmT0FQku4ZNchw@mail.gmail.com>
Subject: Re: [PATCH net-next v4 1/2] tcp: prefer a device-bound listener over
 an unbound SO_REUSEPORT one
To: Kalash Nainwal <kalash@nexthop.ai>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	Neal Cardwell <ncardwell@google.com>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:52=E2=80=AFAM Kalash Nainwal <kalash@nexthop.ai> w=
rote:
>
> On Tue, Dec 8, 2026 at 9:42=E2=80=AFPM Kuniyuki Iwashima <kuniyu@google.c=
om> wrote:
> >
> > On Fri, 04 Dec 2026 22:06:14 -0700, Kalash Nainwal wrote:
> > > compute_score() scores a listener bound to a device higher than an
> > > unbound one, but inet_lhash2_lookup() and inet6_lhash2_lookup() retur=
n
> > > the SO_REUSEPORT pick of the first socket that beats the current best
> >
> > This has been raised multiple times, and I have local
> > patches to address this and related issues more cleanly,
> > so let me post that.
> >
>
> Thanks Kuniyuki, I am fine with that. Could you please add me to your
> patch threads so that I can locally test your patches in our local enviro=
nment?

Sorry, I noticed that I forgot to CC you just after sending the series.

Please check this.
https://lore.kernel.org/netdev/20261216072809.1914227-1-kuniyu@google.com/T=
/#t
