Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797610596;
	b=zPjxgpslKQgWqwSbIx2hryE5uMpriGd8iwkPgf6An432HW5ChCVSJ7kAjoxz2OZjIG3E
	 kHPs8P2ihqvsrA2fg3fd8XINTSc0UDhfXj8/NMgodrPk9m+e+QypkEKB4kz0mdTf01zxI
	 0ajhgfg4dR0ARktdqh5tbrDWmdmXqq7XHFYWVTWVfb5JBDyCMI1xTcTaiHewIRUtR3mnj
	 fvu8K2DIioQLrRBKzjE+JSBqPrUcRrEF/8bVdz5AadNTu8rWMPvTFrqBSeNKPlTuZigF+
	 zxrDp0SlkJ/MPDmEcM4TtvtOwsMkNsPlPtTqiIBPwntCDVc9YObVEPGMN31BU3IsKuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797610596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
	b=v+Y5fcFyl3aXrpR4B+P2+d1isbY9P75iYeC20MgY4VORfw7DthKaaErLKFkuFYSb8kAu
	 gzhSNsLO90yV94mzJOaP0731agPPV7CKteGyQwUaKgrRlFVpTF3OfXyWmPUmmhbdzwS8r
	 IQfEI3VN4uE1qH/RIbhnSNFXzXPSZnOSry6yuHrou9e7HMEJqRbDZK9hd4toJpZLL3ssW
	 RRcmNbq0iRWdRX5QGt7opSibJH/XMnizflnisQfnzgm/Eb2elDzHmS9uBtLZE92vd8iZW
	 oTWqBvUmHg1kuoEuOmvlllYpMVNOKAPeTu1khSiTo6tWyPHc+yL7+Zzz30QoiVL7qng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=amacapital.net;
	spf=pass smtp.mailfrom=amacapital.net;
	dkim=pass header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD99606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amacapital.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amacapital.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amacapital-net.20260707.gappssmtp.com header.i=@amacapital-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ob0xJXKd
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9215934a14cso22624286d6.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 08:16:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797610595; cv=none;
        d=google.com; s=arc-20260327;
        b=Ip/wJg7+fxZchJNsrgmp4YIck1xzbYX24NoF592rJ+8Ek1i/Wo00Td6wrsgYCTW7tB
         9CIqP3uPuitUbfUun3tvfRBaqNRUEaCYA6KMOzlBob1WBRp6BKgBBJWJR0ExmvZBHQSQ
         5heiYhcFwiJn58faTvGR7xx8q94i8u4Apf4iVjUFW1QGAPT9NVzdT8Co81LR+dwHAZsA
         jno20ROxj/Tx+w6EKz7yJNmsVeKKUCdeeKlJSfClKzXIObrbV6/ilDj1TFLy8rIfHN6f
         EZiFr3G8ck9GM21pkuryC5NctfoS/ZjlAidX6R/YENUWa1MOpZJKvUVxSOaq+/cMlXG2
         2vTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        fh=jOmrNSyaY5yCMdnI5csNWXYK1bLXsyxVu2fWDWzLyGA=;
        b=T0pO9rCkD3DIbQDcTVonNphrZegviztMyr+yEILrmRBB4xisTjBFepWHQ9Ch5r9gBS
         iOoVLQEEVlh3mZkCY3tt2xYPpVWmUocj4DpDha27qhMw0pRdk1MTSJk2RVyXgc1blwQj
         LKzmOBtQK6NGwc3KOhiS56PkdrssoFiIegaSn3CHj/DIYAH3Q6HQ/7nM8kyMvLRjm3Eh
         oWopUrZYwujtBWEr04yykL+EmqBS+YugB87Qby5uJZ6UelIjbVVp1NrYayc5z6vyQfwt
         L9GF5HZ3XABrZleA2cbyfkh/ClXm2gs/+L2yAcwfSFyFu53NWpK/9coZCISuMKNLN3Xd
         P0AA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amacapital-net.20260707.gappssmtp.com; s=20260707; t=1797610595; x=1798215395; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=ob0xJXKddpMMPOAF2wx17xsS0XgvVefI7a8y+PrqvkkrbXK2jsPT21GSZo69tvNaMO
         333a48Tac7QYKnOnY0XY89KvJaYxjr8NQdCyLlxvHsuWtsHMtZmGB6ClACXm8aY9Izpr
         8jTf6XLDShGTyFGB/Q08XtFxmeqtLriR1qUKQnE1Nnjhib+te/WXjgaV6rbb/FXwS2s5
         2j3tbWQFPUnju5XiMQl04tgdALtmPFfpNp1uN8PCx+wiKlPqGFnweovvYeThc9rlRAm5
         A5mVPnJHIiSgesqoopwGzYD4R25nkonfDdR2pYgQd+F/MusvOlKCc48XLEwg+q/Rl5n+
         jjtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797610595; x=1798215395;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Fg9Ny/U8Wwge/K0/bwAo5jOBKHXDvl3vXQkEsEdF70=;
        b=IpV+m4I6bQZJ0jxG83i04ke/rcHHL/qj3nVIVStmI8T/NWTws+G8vzf9DpGPFYUaT0
         GF+iUszHQUnUfcTJwLS/6EYuVutoUuQ/74xIBEql5Q8G6IzTVCwgnCECgBrBBIWRjTjc
         ZkNtS60YiU4XY2yw8Uu9NLqYZ9qjUYfYaEneVLHlm2GwNdGuzjAb6iDM/j2vWqfHk8lR
         PCirYIjxBoImQ6jUnzbPqrFSnjvVSF8Wp0TJC7mUB6LQG74VSFU3ZiuJzEzeBvLgzvdp
         d6KF1HJXh+J0AvemCRABN6+ul7Hc2ZWFA+He3ZRoBalVNpZXWJ1KsOYHBUyEV0/yy6vl
         CrdA==
X-Forwarded-Encrypted: i=1; AL+hErEZeYXIlPvJNvb1FGhsSiJBqfzMH9kw8cq/GgQyMSPy29vYh0w1tgS6KG/fwbZ+Yf4U9ftC5wBczRo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3tcjKBU84KOypVt6xLwet/PCMzXT7M5276A3mCS+8G70LwN55
	v+524p1oSsqe8EZGcfqcLaCm0yefMcqkveY1GzlnFKBk3OUc6zS9ck2rWXGjQ3oBZyNOEqvt13j
	J577TXVeAXNR9fUh1Jz0sTxMHw8YDQ4B3HHcqdcGm
X-Gm-Gg: AZFdTZdfeeQYZMgK6Oh9c1vGZwyT8DXQLstLgsDK/ca77SwiexOHhy/Oj2Gqg3H7ak5
	zYbFHdrAE+975Z+R8v3OYpJkMPEcihWGttb5w/TBF8/GD3T8slzGfIckl/ZZ9gzfXfrSsto2s7E
	xS0qofolHjAUfhKLYnq9rcs37WSjAEEeteGqnclLHtSdWs1kSYjJDxnIHk735HXaJkHW43aItm+
	AQlaEaYxK09GjzfvnybOjBrq/5quF+Cw/HLaIVJMISi+WW4k29QAaVXLI1ReqJffhrvtxgHaIky
	weDNa+/wltPUKrwbVK5yEgFX9pTzqJQoyq3/XvuB3F4EijGuFAH2oU3q5KWdAuny6B/ifFxnpFS
	otTMPe2diHKNg48X/UeJeVJoDaU6NaFzlXkvIdfD3XaIxQHG+4CHinWcYj6IjQr/yGwPrs6spJ6
	d8
X-Received: by 2002:a05:6214:2f0d:b0:923:c6dc:a72b with SMTP id
 6a1803df08f44-9245336d32bmr112495696d6.23.1797610594750; Fri, 18 Dec 2026
 08:16:34 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net> <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
In-Reply-To: <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
From: Andy Lutomirski <luto@amacapital.net>
Date: Fri, 18 Dec 2026 08:16:21 -0800
X-Gm-Features: Aa3M54r8ln3rUiR5g7SGgyJDSlnIjZZeYsX7UxTPt5lhegA2MZur1qhHxQlaOJY
Message-ID: <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski <luto@kernel.org>, selinux@vger.kernel.org, 
	apparmor@lists.ubuntu.com, "Hallgrimur H. Gunnarsson" <halg@google.com>, 
	Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>, 
	James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>, 
	Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	=?UTF-8?B?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, 
	Jonathan Calmels <jcalmels@3xx0.net>, Jann Horn <jannh@google.com>, 
	=?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
	Singh KP <kpsingh@kernel.org>, Casey Schaufler <casey@schaufler-ca.com>, 
	Linux FS Devel <linux-fsdevel@vger.kernel.org>, 
	LSM List <linux-security-module@vger.kernel.org>, 
	Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev, 
	keyrings@vger.kernel.org, 
	"open list:DOCUMENTATION" <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 6:53=E2=80=AFAM Kees Cook <kees@kernel.org> wrote:
>

>
> I'll go dig through the thread, but I think we don't want a way to undo N=
NP at all. The whole point was to make it permanent, and a lot of the secco=
mp and LSM logic is predicated on it being irreversible. Why is this flag n=
eeded?

The idea is that CLONE_NEWUSER | CLONE_CLEAR_NNP is both useful and safe.

It's useful because people want to run entire host systems with nnp
set but still run non-nnp containers on them.  That needs an escape
hatch.

It's safe because of the CLONE_NEWUSER.  If I'm a task (even
unprivileged) and I make a new user namespace, then I automatically
have full capabilities inside the userns, and I get to be root inside
the userns, and I even get to set the id mappings to make myself be
any uid/gid in the namespace.  So letting my children use setuid-root
programs inside the namespace doesn't do anything I couldn't do
directly,

A task in a userns is already effectively nnp relative to the outside,
and we already rely on this.  For example, a fully unprivileged task
can create a userns and thus acquire CAP_SYS_ADMIN inside, and then it
can set seccomp rules without nnp.

--Andy
