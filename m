Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796163479;
	b=Lh3EXSDZxV3z6tfnndFNafsYVXNDXglb9bTSdUFEzzDzBUrqVgBdibwWyRmT5sxVd10X
	 ZwP+L/NQFGp37B4GeBPZixLW/a3GB0lr2boNI8hZa/f4WMMgqjmtTIx/kRs9IQ51cGdUU
	 fCehmz0ElcjyiFLuWl1t7aHRx8KJlGw5oCIDZ4+aiePkChyeYXQjRSbdHOL39WDDgXgWm
	 /NzCCbJcIGJDH804GwUs3IEPwbj0NsczIhzZnR1XFAOlunOg8ZpikWI0isKv3xMWN06BF
	 JrTFZOpdhIJAsLkmnXZB9VRaMY9Pv/NBaIzrr0/IFrxER4kuxfU3rXK9ysH2rKKLneA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
	b=qRR7BnjkYA8+d0ucysNKXt/7MWEKN0IhRFdOjGCBwpeqi7nsYerO/eP02oHuyHmNnPWX
	 acoebu8pc2fnlgW+mP3mEtS64TdRuxy38WjYLu+0S9TUOcskGqTPbz5+PBO2wVV7wamps
	 QsqHj9vkRLX6lArdNSvKjyF+R/4RbT+ynTpkn8vUSWOTD9D2wL052du9eM9VFjAjyl2DD
	 D6qkq2tUjUYc1Y53iVVZfglPq9zjbzYCmIxjF0qdHGjrhVAPiUvVanhsRF6HyygaSLxDj
	 IlLF2HRY0+2fx/GM9ze4bzaJ3lv+mAx64DtybSTOeWpYfsZ74yzGJWa+D3MrOvlgOvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK;
	arc=fail smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B01C606A32C
	for <linux-doc@vger.kernel.org>; Tue,  1 Dec 2026 22:17:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B01C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K9BFnPDK
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso123259481fa.0
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 14:17:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796163477; cv=none;
        d=google.com; s=arc-20260327;
        b=jIYFS0UCtn6If7iLN9St5gL9Sl8a8k466Ty1SVWG7hiYmMrg08IcP8qiujhcujImUe
         m8AiXjVYQ4Ta6wRuiy0vVPsB0f1ICeQ9jbwLOpjUl1OpBr4wqWzHkjCX/M3EuDlnnN+x
         g3Be1qFqLkwhrA2jW7EDa993p1YZv8A7SHVOUtrX3d8lXViflEXXuhhcHOB/NqnsuPps
         NvqQG/1j+jkmfs6y+spHQG7B9wGMPp3SL2CrjPyQYf6tFuIY8cQK2ysp5baqVpGrOafY
         Yo+paH/D+n20uGQlZO2PcmS1olUj2PwjSUgfDquZUMShlONjVJ7QjaBT9FF12iNhPjgs
         a6Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        fh=q/qSx9tm0/S/zzphwWfEM3Xn8Fa0zypdw6XlJfr698E=;
        b=lIbOQfH/PA/doa+QxSfadXI2gYLYLFD+BSHiOuPJ4k0pH3wGCgvzykrS01Pdif9rBS
         ueDZtWBe0N5chyNaCKXjNYjIJjnsq0hMXPqEXPiukebJ3f0TZBxuxArCqqPp0Km3BlPp
         fgLQMqscWLFBV0Nf9gZA3/oseZ8WIBdv45PIEcbzepjkVxeFU+p7Eco6vPr+MO/TGflx
         gBPW2XDfRPmYTllG1ZPR/FG/a1a0pS64SyDwoqOS7alL6IOCkVLqgSZjoeNmc/F308ww
         szGYRtmymR7tTeCF6VzMXRufbLpWniIsQ14pulzdTxKhXSd5mNeYp0TcNrDPXheVW2NN
         I+Yw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1796163477; x=1796768277; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=K9BFnPDKGjZK0Y6i8iZXxMvtRBcumVRnYNPOkmZKNsYgXssNteIQPNXksdjUzSFTkp
         QGMkyCALqUyRbOLTFImHFSFytZzRl7cX+VLV609lfbN8HNB1p83Wu6V5o1gU1B0e38GJ
         3r1tuH8K7W6bkPOLhGFeabYI9wm+fRq/wCnq/cyRZ9Sad+rRUjYgOFTwr84PlK4VdKAs
         X+CH1B+khviEE6EfkDfkj2MGWzhMg0n6SnzDIIGYdRX9Jk5vaI6kHYXknkPrQwNYTd68
         6/N7AR5wXol0wjb9gTpOu74XB40pPfXxtn0fTl8Cd+p2i3nYcBaJfcVD3GdmejXN8a/e
         kRTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796163477; x=1796768277;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yRiyfFtsmdBqUM5HEfOZbSXrGdfx5XpTVa9En4NiiNo=;
        b=ulnldKhhkSU4aQWFymKcRhJI6ZckAP8G0V3LiUh+Z44+LwLgEsbzwtl4gLV3farUX0
         jZ0SZj0IW0ffPx7e+Fl2pz4ZPTnV5I5B+Y3Zh0EOJjDlUh3bF/zFgsq1iUI1TSrIiWSA
         HeuEfJUzaETC0QI3dnX4hH900y6X7CyCG1XwtriCIsyEwEaHrE208keF5ywbtIi/667V
         C9yoI/Yy1otbsRlqWwJgRyeCJQFTh+LFuHNhpZwTvCfjz4tk+FpN8qmLtb63tMlr7/ub
         AcPuwjbwbTnMvqvONv8ikXuyKhIzeLuN0UV9isRz9q6fIvoJDt2PSHvWPhpFbBDSLW6a
         OW1g==
X-Forwarded-Encrypted: i=1; AL+hErHjc0S6ctU79m0wjBFoEPCry11e4OhFHiU7Y9nLb9UCNF4as4eCS1VYKC/DSrxkDR4s/1HHBmGipd4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9iUgHoQPsqzpkkO6mtJYfJgDRpA6IEyKkEkGBkYT96GAgBFuE
	niGbGNViOmC+KehldRWyKSV58PsK2HvwiL75dq3lP5vcuQj6muzjdGeLhMUbS7hygwsb6MwoN7a
	HrV5fo8gaGEDZx0r03+5b1Z4CNk/QRoiTjt8qhLszF0Izlz0hmvxGsK0c
X-Gm-Gg: AZFdTZfZQoxQ+/jt5kRPC9ygEGnqjM4O14H176ZjN+c828aFK7VeMGI/RZ97uNtFrhS
	vjqflcm8D4DR4FFAAVpOc9RKqBrzsQIfPH/Lz0Dpghja6Bl3DCK/yvLOpit/RZADm+q8AlSxOhS
	cVEUxn3G6TMVsw2HSSHj8QdcbkQjbjD3W22dWAI3zjBO1kd78Q8nlEBS7D+FIDftn1bpR2cW5kl
	rqsMiQeeUHWC6GpyPkj9T13eacVLqLKPdewh7hB7OGrckIIPF/P5P3SMvSf843eGCFHTwv7fRX+
	AyShOXMqcnPBrQ1H9Ag0PgGI5k53cL70Cz8g6hTfmxUTgdgrVaLMd8n1dvi31B3Mu4e90q9WMPX
	lk4zISpy9YiL3jDuxgp6Ge9/KDm8WXmGikg==
X-Received: by 2002:a05:6512:3f18:b0:5c1:56a1:9549 with SMTP id
 2adb3069b0e04-5c1bc7fe767mr11593576e87.11.1796163476409; Tue, 01 Dec 2026
 14:17:56 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALCETrVHsA8uW3sPiR2x6oucq-be9eqB_QZSvK3=s8qUF2MiLg@mail.gmail.com>
 <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
In-Reply-To: <20261201-raufen-belieben-seegurke-8f2da01d79b0@brauner>
From: Andy Lutomirski <luto@amacapital.net>
Date: Tue, 1 Dec 2026 14:17:43 -0800
X-Gm-Features: Aa3M54rwqWNHHomGED6PL9OOiKf3mzRzZcduQj7JRPZu_gNsgdysdvmxFfv5SCg
Message-ID: <CALCETrUM=gdZBmVkx0T0Vf+hLmqkgPDbUTnLW17dEaiK5DhMdA@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Christian Brauner <brauner@kernel.org>
Cc: selinux@vger.kernel.org, apparmor@lists.ubuntu.com, 
	Andy Lutomirski <luto@kernel.org>, "Hallgrimur H. Gunnarsson" <halg@google.com>, Serge Hallyn <sergeh@kernel.org>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	David Howells <dhowells@redhat.com>, Jarkko Sakkinen <jarkko@kernel.org>, Kees Cook <kees@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, =?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 3:52=E2=80=AFAM Christian Brauner <brauner@kernel.or=
g> wrote:
>
> On Mon, Nov 30, 2026 at 11:31:23AM -0800, Andy Lutomirski wrote:
> > We add a new LSM hook clear_nnp.  The logic that one may only use it
> > when unsharing userns goes outside LSM (because there is nothing in
> > the hook that indicates that userns is being unshared, so it can't go
> > in commoncap).  Apparmor implements it by only allowing unconfined
> > tasks to do it (and apparmor devs are welcome to change this policy if
> > it becomes useful).  selinux adds an actual new policy
> > PROCESS2__CLEAR_NNP.
>
> Sounds decent. It's fine to add the hooks later.
> Send that soon if you can. That doesn't need to hold up the other stuff.

It's sitting here, with apparmor and selinux hooks and a test case
(AI-written) that passes:

https://github.com/amluto/linux/tree/clone_nnp

(The code is drafted partially by AI and substantially cleaned up by me.)

I'll send it out later today or tomorrow, but you're welcome to
comment even before I manage to send it.
