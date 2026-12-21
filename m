Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797846153;
	b=w8ihDfev39T8sZnfrruGImqW87XD879rmvOuYVX2Vzk6840darJibJ/YrHHDSN2UOkRC
	 aIVFE4MAvpczCFTEWgXcafgzO+IvXzHsvrzbvOq+IzY37X2o9VsamyJ0dBZ/WvwUWzSP/
	 TBHtJRnIqtoHQWJaJaCNq1XUvtcz6xgEzGsI28u6aDda88Wmxx/MXQSnXC5qQbv+lTi7N
	 WRBZq4xmhtBDuceB1+kLQ+Jwt2HP69/yFTPy1zpxjL2KLxCmmYHfXIhgZn2/hRw0l/bsc
	 nQy6jMq3AIkOCjsTpUMmZK9SYHosKzJcGxf6MgiOdmInOrtc2VXEKIPtIO333Yju39g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
	b=2CSQ+hayf/zSCpaM/yc3VU4ioLMHJs3sSKzRqTgzZIo6wYh60DSinF9zl0ktITsEPywO
	 qX60hI81CAbrnUMGiHH8FIwadiEy9cgXLUFmlOTQO7sPdg3xFCsPOXsqy25JnKGQHnOTg
	 41gidKzB0FsOTQ2TWa/FIR33z6bT4nzd37ZWZcWSCkh6mHxHgQo9Lo/uXVbNZlY9mieGP
	 zliidkQhDhQYVqspWdS41N2+E0WIWJtPzQ/jwNHEHk0KqgmAetTMfjLp1ihvAtQdWvuaV
	 yJ8uJTyr14Pnzb+mwhDLsrQd+7ehPfe9la3sRmpOkz/HnLhZQKEhmZ7CGFsUFE4ntew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdVd5fjg;
	arc=fail smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3714C606A31A
	for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 09:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3714C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UdVd5fjg
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94c91e29ebaso559796885a.0
        for <linux-doc@vger.kernel.org>; Mon, 21 Dec 2026 01:42:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797846152; cv=none;
        d=google.com; s=arc-20260327;
        b=A467KH/gSz3WoranbQzrgDQGxC8GsC7JvnqwD7LI/p6yK5/f3zxS4SbuGtVxUMobF9
         g3bv9yuviWpGI4+yZqfrY1EHBaYG4KFPL1IRO6pEBDu+Np/2eHHwGokR7vlNWmYobf72
         M5vSLQbrzGPmPZda+AvZjqfUh6wkqmfVrh4DovbrV0oOcYKqQU5PU8IOxoSnF5jlXvLV
         zd5d+dIluhERMpjLIsxpxUd5EnLl/pvkL2L4xJe+2hQZlubGzcCU/fdITyof1O0cLn9j
         6Cd7DJ3dC2S+SsXh7mQBu98Td5ZtxvF2JtSkEZrVmHq7ls9gW1dPDd++z3d4vAKDUO7E
         hdXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        fh=Fyk5hBt3BLJdSd62FXSaDwgJY8xAid9HpbSdj3Qg3mo=;
        b=XeKzeerJrqMNf1t6OgDE2KZYF0qtOQteO1Rn4X20C5z5QnPhaYdXOzgU5HgZM1WPFI
         4tNtpOwBUvP9jIlUzlXnFvse7ZW6JE56BNHFKlqbalPVywVBbolFYNDOD8V194EFGfIp
         dLud70lYJAS+mJkZoQVkhAU041410hOlHhTauAJkHHHOltYQJhyOoYTYZGBBpJTyqVc0
         4yyhtJBwe/owJKG4ljPRmdVUKy62p1HzBW7/sQY7zOwudeAiqdoDYCvhjN0VRHO38MUN
         cq46Ypmcio0jDkCQoVoUSkPxuerj2pql45xOctHJ5Kt+txkpsi/I7PaqcHn3qJjqBmAV
         IQMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846152; x=1798450952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        b=UdVd5fjgOnBckwWkcQysW7EOark3yrtLQq0+E3kvgs9h9p+oElJnchvWrMzC4y/ibo
         oug0axfaZuHXp/H9jff0WcUOgeMYVa4xhGey5FZzeK4hxpJzapzRLYPrt/aWFJTwDxHG
         1GNDXg/4i7uEm6wRENF1WL7Eu8hUmRVfqXuIwf6Qvmt4WfAlZQEvwhRrmOjbO+VZ/Wtx
         IthW5Dcl3glrShhTlIzZs7e79AHMdFLeoAQ4tNCl5eZOogtjEKq40SdcGLeeZrUkkPgQ
         LHR+a7qrw4b9d/41wcjCslWlNUAci/lMnozkTYVYytpHKjcju1Kf+Q3Yj5h5daOOuec2
         GXbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846152; x=1798450952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nbGYsOiYJDq5YvdPP5+2v4GsU6BQZ4jxu2rrvgxeMBU=;
        b=qnpnn4+kRz4cv1sNx0W8uB6JZj9545xaiNexqCHMrY9tg46JoBBXvhqhkrwGwZXbGC
         0l+NPmvwGdKK5LS88/mKMO0IhunJ5uMU1p1bJEkU4paChZNkmMW/+oMdPw9jeaNG2Fsd
         x0CsEh+Tih2kwNSVDWPTHNpeCTOySFlygvEC93uNbWfIT1fiYBUW3HRg61mT/n2T4Kpd
         VUYcGMEiKb2HFKRJQcwKLlvBobzpuLrTmOo8G3TO7RXOPW3+xdXroomTInO7WknoqnYd
         CHNSHbXOl1v+cycxXZFYS70jYVKvGJmANNIixuxWdEEu/agMyZInylbGqN+UbslM49wW
         rTcg==
X-Forwarded-Encrypted: i=1; AL+hErGDGElbkXu0a4pHHuPyhhQWAdZ4tgCffhtvve7O2wHKIrAaAUdsMDoSaC59IXg5tXx98VQMChKOJDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBvHzefRarS5kPLLN1mcdhsxOEsny16McozjEyTxKCjbf8yD7f
	eHdb6rK14WBuh2rPh8LsVZFP9yqT+EJDKahnJ3PCWr1BZHQWUWknF+RNSdjTwdFyCOqv/T5uiSx
	6EX+Dbuo1uw2fRy6iIZRJfE7FdqyMwWY=
X-Gm-Gg: AZFdTZfq0aoeFTXyrQk2rUFpGhTV1KSH80Ho25Bm7d5+4ymGSROKe18l83BtYnamg+M
	H3VdZpgaohA3p9zLGb383dQDTRYJ9zq2w2fsh2yzJm+RSrvLMDz2At6uwaQO7D9tDC/a5PmTpKs
	R7UnNYHdUi4Z3lWahdGlYkE7nrVP4QkCreZZ+g5uF6hca2j+eDMWrLRsPfkH7ZinSo5Klnb1xtO
	qP+M/Q2YR7qQBdrop98KWSwup5TR1NwaAS4kWymZRTGUwjs+FSnKwrpGfkHW/XUH4ZifJjQfABh
	boDe5bfrcrtDMAQRDC0TMz4GeFq3yP2Ef//ZhKG7wSpE8MzeT1iVJL+hPMK/NG/LYLcAD+Jw/2i
	N4UjKEfo8LqkiX2MDEBCsw2jXwwOBobe8NCyATHuYgL/qqidYhnFpQ34QnVd8+gzXj/RmWlzkcG
	0EhGnek7V6gFuPWNkhardV7B6hNaW+hqPiJGVa/k3OtVbtTsVAQ2HIxBYDi85/C+21Ud2ZzhlYn
	VrAUL9ffYbGspusoRkhvw==
X-Received: by 2002:a05:620a:2941:b0:94e:49e3:9f26 with SMTP id
 af79cd13be357-9520c3262ffmr1112008485a.80.1797846152047; Mon, 21 Dec 2026
 01:42:32 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
 <20261217013623.622920-1-willemb@google.com>
In-Reply-To: <20261217013623.622920-1-willemb@google.com>
From: Carson White <carsonwhite060@gmail.com>
Date: Mon, 21 Dec 2026 18:42:09 +0900
X-Gm-Features: Aa3M54ogJnwSjtEagtQrVW6dguhIXEeW1B_Z6dNm2-xB_I5TKNhUEo0seMYJL0w
Message-ID: <CAMrKeeHq+zWZyTT=y=33KiR+mUjhYrQEVhvWJL4GaBc58FmeBg@mail.gmail.com>
Subject: Re: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
To: Willem de Bruijn <willemb@google.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew@lunn.ch>, 
	Jakub Kicinski <kuba@kernel.org>, Kory Maincent <kory.maincent@bootlin.com>, 
	Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Willem and Kory,

On Wed, 16 Dec 2026 20:36:23 -0500, Willem de Bruijn wrote:
> This patch does not apply cleanly to the current net tree. As a result,
> the NIPA checks could not run. Please rebase onto the latest net and
> resend as v2.

Thanks for flagging this, Willem. I reproduced the failure with the
original email. The diff --git line was split in two and the tabs
in the context lines had been expanded to spaces.

I sent v2 to myself and verified that the received message applies
cleanly with git am --whitespace=error-all to a copy of the RST file
from net at 57f37cc793dc. I'll recheck against the latest net before
resending with git send-email.

Thanks for the review, Kory. I've kept the same RST edit and
carried your Reviewed-by over to v2.

Thanks,
Carson White
