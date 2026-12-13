Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797142266;
	b=HOoJYAvMg5eJDKXjOPZ0IijzkNCWawKoZrjwblB6VsbHtvjKELAnqYdohY+68K1jSbAn
	 MrxiUxbuhUlT0hxWr5SP1e+T+pSWoelmehfOIYFsU9geV/kri1oipzSfoZhydCzwmfFUq
	 Mfa2gL4PTkaM/81/5WuMacnTMgAa4qSRElFICP+XplVUePfewg6k/Nhpf+ES943CGgFO4
	 UPn1tGGcasSqUtN+PH7eZXB+P/XUB8A7bYl6988WauXegMi0r7WaAuflrX18WfXvwCvlU
	 SfSPPTS5prgrVQs7MFvnCpgV/XUjIov3lP+sQHdU5br486J6i4IGBOPKzqfSXkgXmAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
	b=3YfyPbMtJn2VJOcnTwR7d4p4PzmZCCt0++nKHyeuTCKBY2dA/rebMQpoRb/oAZrx5Juj
	 AW/XdkfLBRWn/dR6AStz3NEmdtFZLzmCqeDqz615o8WM9dYn0AoVaeIhy17B7ZG5M5tnp
	 YhORgJpGeizO3dbaFKtYkOClC6axFm9ZUq6gZ86kMUexe/69zZjfYGCwmMaaC6I6u2GpM
	 gEaR0nPI9rpZSv88sDXFeJLhax9bsDFLixtpTax2Oe1qjmKhuNSt36+4InQ3o1sBRM/43
	 KUdqn7ZKiJmpAI52OqDEfXGTdhrrIHIdVkysjugWoaEX0hQitDITwlP/GPKOfZBVCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6020606A32D
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 06:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6020606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xBN3mMCp
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf7625cso2415123eec.0
        for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 22:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142265; x=1797747065; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=xBN3mMCpGh294+0X47Mdo0xONF+boqQbWBqg1xCOmiHdMUyLT5zGgGxC8jq8BsSLYo
         YryeOvN2/DxndcfoSdzZeOZuuZ2dNnfe0pgGqEDNA+gvKi+t6t+Pp81uFcPhCZzmzvc7
         sb29puQx7pCISFJwXUiVitTetNh7ZumGoj0fH7eQkPsVGpd1TbVNEPZkcgx4BK4UdVaQ
         pDO0rVTVvFhDT8sYcfOiN+0XT6eD/hRtpZ5eWDst3a1V0ilHDXRa7er3heZOA7Ld+uiR
         2/ueiZM6fA0OiM6Fbz8npUs/Hz8evOtZHCF4VztTHqhLfBEnH9xrf188ZtBdN04RvnzE
         JxeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142265; x=1797747065;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/7rLCGzxZAEWnKDDGdjuwEg4CS0WCfbi6uret2fbG0g=;
        b=DySe68diCpjp9j8jL7vVn7bFTQq89oHmJY2X6Fktza2Pwaf0sP7mFjA11+cOuHmgzf
         CmB3/FIy+touSoGvneWkW3zss6nMONM5AlTurc2KZ2t/1+dHwILjkED9mhuyOHnMxS8Y
         Pg5k88gEdkgbmIRaTfaW8Az2LrtS2CPkOnfj0SFjRgnMqbWji1U3J0C92nzsLhCkheVs
         QATh0mzNuia45hX2njg1R4+SiEElosS1Os9+fFoYT5F7PbocHfFuAOvQO7dMEsIAthkA
         /xPd7bCQtXlsfxJhQCCT3YHCmOXccUArBuCdPzyTqTwfkY2k1mfJ/COVdt03yYVV3smh
         W3ew==
X-Forwarded-Encrypted: i=1; AL+hErFyDDU+yBMXB2CGEcqJNrMZtOdOuiXcdJGJeoQzlfNFLVrJWPOtkthMHE8ylbpf6dnzJR4m8VOKLnM=@vger.kernel.org
X-Gm-Message-State: AB4q+uER5cAvveUOtaxomP45hCmIt+oyhRwtqYnDMvPHpZf2uZNN4jX5
	60EMQNJWh75gTmjuSW8MvhnJrGxdf0+x0ti9GPvYeeFWdUsIjoIImAPl
X-Gm-Gg: AZFdTZc7r7YiED/7dLiwGVBkSgoDIRrUyE15kN+H8Iw4wEp8NkoN2/SSaeObqhB7htY
	O53++DVzlurWUkWk8UHk9U1TFBSqp84uI3QLQF/QRp97UEdrvt3biXmWiVBVXNwzRWK43PTi1QB
	fwSUTPjUjk9XceDNZg9cw7T+fSnYX8iVeE/t9F+ZcuhAZkoNPHnXgUub3T8Dj1Ty0MfdzQDKpVm
	cp/uDXYFQdmgFS6s1GZEtCvWR9C5TAhjplIJ3lXig7BmKNNaurKP4Xs26rgRRpeTD0LPc7VjPGl
	zo3JSAHqEDaD8oH8fD/xm7FJn1kMkx9eH/73F8sFxTLGLJncDQ8c5ILari7I3+7TEchlGpi1Ndd
	smssRP+iwqMvAtWNPZ6T2QnZp94LSrerfgsr/gHyI6uOkDFL/Z762ev9mTsZqEJQfdVnBqLeeX8
	Ve0LmzFAHjZmHQ80OP4LhomLNoC2TZ1MK5RKc8op04PjtgeVX3+xGeCBUKXDbuktCkF76qFc+WP
	oGr1yeirMjU+GCXBvhBlGIjdiIHButprMjD86cTR/IHKHMgEnIv7KHngPPZqFU4iNeh5B5CHqlb
	+sfl9rZB3Zpu7jDbpxbODgdZR2hy3FEbgwP09g3a1IFkYVem9fOkRUT2gqjxqDgwNgEZo+U=
X-Received: by 2002:a05:7300:2215:b0:376:37a2:87f3 with SMTP id 5a478bee46e88-389fc98155amr3236643eec.31.1797142264730;
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:97f2:a752:4e34:f621])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770695csm14592975eec.23.2026.12.12.22.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:11:04 -0800 (PST)
Date: Sat, 12 Dec 2026 22:11:00 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Jonathan Corbet <corbet@lwn.net>, Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	"Maciej W. Rozycki" <macro@orcam.me.uk>, Vladimir Oltean <vladimir.oltean@nxp.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Uwe =?utf-8?Q?Kleine-K=C3=B6nig_=28The_Capable_Hub=29?= <u.kleine-koenig@baylibre.com>, Pengpeng Hou <pengpeng@iscas.ac.cn>, 
	Takashi Iwai <tiwai@suse.de>, Len Bao <len.bao@gmx.us>, Ruoyu Wang <ruoyuw560@gmail.com>, 
	=?utf-8?Q?C=C3=A1ssio?= Gabriel <cassiogabrielcontato@gmail.com>, Jude Gyimah <jude.gyimah87@gmail.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, "Borislav Petkov (AMD)" <bp@alien8.de>, 
	Arnd Bergmann <arnd@arndb.de>, Hemanth Selam <hemanth.selam@gmail.com>, 
	Zhao Dongdong <zhaodongdong@kylinos.cn>, Andy Shevchenko <andriy.shevchenko@intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Runyu Xiao <runyu.xiao@seu.edu.cn>, linux-doc@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, linux-mips@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, cocci@inria.fr, linux-parisc@vger.kernel.org, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>, 
	Paolo Abeni <pabeni@redhat.com>, Vinod Koul <vkoul@kernel.org>, Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH 00/30] ALSA, Input: Remove obsolete gameport drivers and
 framework
Message-ID: <ax4xZnu0cN5CBRJk@google.com>
References: <20261212100235.42454-1-enelsonmoore@gmail.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212100235.42454-1-enelsonmoore@gmail.com>

Hi Ethan,

On Sat, Dec 12, 2026 at 02:02:05AM -0800, Ethan Nelson-Moore wrote:
> The gameport is an ISA-era analog controller/joystick port which last
> appeared on sound cards in the early 2000s. Its analog nature causes
> issues with accuracy and calibration which were bothersome even in its
> heyday, and it is unlikely that many people are choosing to use it over
> a modern controller. Furthermore, gameport to USB adapters are
> available which do not require specialized drivers.

This is not about availability of converters, nobody is choosing an old
ISA card for their modern computer. It is what is available in an old
box that one might want to play with.

> 
> Numerous sound drivers contain gameport support code, and the kernel
> also contains input drivers for many gameport joysticks.

Unless you are removing sound drivers as well I do not see the reason to
only remove gameport.

> There are also
> a few standalone gameport drivers that are not coupled to a sound
> driver. This adds up to almost 10,000 lines of code that likely sees
> almost no use in the real world.

That is likely true but we usually keep such old drivers anyways and
remove them when either there were extremely limited number of devices
or maintaining becomes significant burden.

> 
> Reduce future maintenance workload and eliminate this dead weight by
> removing all gameport drivers, documentation, and support code from the
> kernel.

So far the maintenance was very minimal. Maybe we should tell the agents
to avoid looking for security issues in those drivers and we can leave
them alone for few more years.

Thanks.

-- 
Dmitry
