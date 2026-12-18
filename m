Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632672;
	b=WsB/wgi268zzjiADxr3lKxdF1v8qMMDeDilRqmyl7c7hd7/ngL9WzcV/mxoL3d/+eD8N
	 h0T8nH3em82QFNI9A1Q4GuLM3psZL41u9O6R5SMjMlwsQXDruBvBN56tdpyL1QL3/AH97
	 Do8Xm1/WnVG9dUPJ8Mw4slUk29hxy8VwfQdkHed/6i+wSLz7FQf6K0CncZyGEhjQGugu9
	 /6ZaFhmSoSIwpP77OCGimCJqbvjzhoH1LwsnFOV3qygLZ8bvbRdDX5fV7zI/g30Hxl3VT
	 +a/wkSXVmcCb7SIf71UPV70XUtE/7a1K3cBDrpgFBqzbu3wLkHZqNX4Ft/G9VVomkTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
	b=qqWwKNJop6iVRw0W4NRaJuAVCKpWw6FhFhyEKX2PAOQ8JUYM9lGNoCYtcHBiyF+WeLNw
	 Fr9M402REylkpP2NjazyQzQVtPgfpuBfcIU5afvAZr7S+ySNQmh3JzaM9x+czYzN+jDpl
	 Ya3YTZnuwe2PsncghOsQQkygdSoPowJQLTIcZbQmVyAGj2qTya5B3MbU1s0L1zrjXm7Qd
	 j9jRgFRqH0ulakiOk9eenXyjaxFIaStIwHTBkEos/gI8715KI9xjH2tl7r4MjG0VkwDb0
	 oBIMad1qQexpHXqZOZqYtL7RLFXJDWIT0CVVJta1YKmYiUlSjBeFv+moe20tYkXH5og==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C74606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 22:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C74606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ggAkeaa1
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71dfe85acf8so364537eaf.2
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 14:24:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632671; cv=none;
        d=google.com; s=arc-20260327;
        b=BIYn4qmJaWNmWF7ANfbeMkp6TE/Xy4/j80wgY1o+HVzfu8tLgDiu+TIqHgB+8Em3V3
         O56+Rn0xnbMM4Yu3QYSwHiC1/FtdIGmqJVud/1ZMSaIJLlaP6o/nQJC/iCTzkSyR5GvE
         V18cPt2GZVs57zuNnAW+8WQZVED5l4pdsH8m6Oii7z6UPjaS4jhf6jNjrRqcJjUbERls
         0Wu9eHNOmJu107nVbsi2laPCwgeAiubtgVCbSvaUs1GsCXCldIf/Ez6FAlH3F+lew1oj
         7ht1uqfB+tAXV2mzZw1gRZNzafYYg4vhpv0cZhGMLf9ezMcjHeIYnAel0DFXIQIDXsHy
         sH8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        fh=yXPEvXe8QPnRevXL6c0eseImtBtckwJ8ViVoq/F0hcI=;
        b=iYZ275g8dtu8XdFXaHaVBUqH0VvQCzBoWxuyo33ZpMZ3ylCMKRkvVvSj5+dyxSCYtf
         7HbtkBx+xd7bZpnMR99ntZn9gF+i0XxWqXp0FSXZX4YBNB2Ia1HeJ5nxzLn9yvB4hfAC
         SlnhiWcyE2H/joISrLn4cq+m6RKbTHIA6xse+jNR9GmCNAPPmiOesC9g3Mx1GbUx9hqf
         nOfEr2c7ucDrmBl8ruV5LC8ScAY9rbKN8wqGMZr1rIbJK+hFrfiBXRrsvo5RA1vFmu+a
         8PQbWSYw9W2vGxKVM59ZJVH/D8kqUNku/wl23kEiyh6VfDGfeJryODbtfw/h00yrrwZD
         1UVA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632671; x=1798237471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=ggAkeaa1l6Ae64UzBaMGcm3ap2BzdSz9IO0Fb4g2cAMg8pTcJ1U3fUENO+QKYP/wuR
         S7B6Jh1vugPTmyD7anUDCoQXc/VyrPsgL6APuX7MWDng1JRh00xEzz9uOlu0XAwyKC5a
         /w+9idzQpomPYNOpDGO0yIY3Wg72NrMCYUAWMFlVG50hxolYIn1gA9u916OJz0fYT9TG
         MJUAvGJ+8trtK2Io549WPnh0wbQTDUqXAB5n2ZJMFn2FyCsofYv9tCI1k9d6F7VMPyOn
         OU9MtqEqRec2m18RjHF/t9n8Z5ljKJF0Vo/0GDuQkc07oMzkILUsy9PElaFV2zNl4jMv
         VkXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632671; x=1798237471;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aGQs8joaCTuggu+uRqTnMHibgiJbu+tX12TwpS6cD7o=;
        b=WnmoxO99/5cAN+qoXv80+l+NT+htE5gn4hFnD2gid5W25Zuw8yCip01GNQFGWUXoAl
         ineR81Jqgdb9iNcFdfLAaSVNVZR9uwqUSkdfsvcsCiU/jGwclf7IxFQbiVVh5Ew9Mx0k
         SJjF64DzixiIMVD0SmI94ekWhFRo56jLUZmko0w27nE4PxcD08Y0HRybls1dxHW9Dufk
         mZrF0T1WEZ/uIT6gCZGrT0qdDNR+nQFY++I2adnGsD8+G88sxzzqp7qA30El+/eRZ+7O
         9SXL51ThFy/lScmC4SfvwhtSTEDaHbisWhs7N7pi7aKNMnKgZhYMemZB+mqmi2T2erxG
         ZPRA==
X-Forwarded-Encrypted: i=1; AL+hErF+wNWaHY5MeRBEH66o4vRXy+KoJi1bYgf81YWnXaZdEyb+9VFwwfPOXmN2CDVjzpbCrpONjO2Xy5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTxyCKzcqaENiL9PS4VA5bF2q1tsiTyTe/MqSNuuda75ZU+5wo
	bauiZM2CHiXpqoVf792h8qzKtKuI9IGv4Vp6DK+rdAh37Jc+7h9O5qnOwxSa+YKdWRmXT281wTE
	6VcBW0rMdiTEbgt4bexpFJMuGBiveQmk=
X-Gm-Gg: AZFdTZfT+Vj3KJG8ihNaxxk/lR0u99UqKde7jMBcRmFQuOzKgPJfpUJSmnyfQ+IjeIR
	2cMBrXXkZ/kB4Y25Wp/s1xOZ/2lUx1sUn/NBEdvkot+zGsVg4riI86KE+/JJGcv6x63nYm2nQZT
	rA4ASDCf2gGAJaR6T1AiL+TkXCl8f0OCZZUnadmDPPbU92xF8iiG1wQuHljSabtcwfol13Yaer4
	rESiA0ziDoSf4yvwK48Df2AbJYbVHftoEaGqsN7n0qXaZcrhPPAvdhUezTM7Jc2ncDwtbf8XyCj
	ncofM13VVI88GaincQYsO1eyhiwVJvhgkeZi8q9JM/tL0PIMc0oJ9LTiVV3InE1cYYsqhLzst70
	BKFoNAibtmrXS/1FraxNnzWvCLQZfxQyVJ971ONPyT6m7Qxf/XILGMKj4hxjzod3SIGHLYX6GNQ
	==
X-Received: by 2002:a05:6808:1a0d:b0:580:be1f:2812 with SMTP id
 5614622812f47-5853b40bd2amr234929b6e.0.1797632670847; Fri, 18 Dec 2026
 14:24:30 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797363782.git.chris@chrisdown.name> <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
In-Reply-To: <9b72dfbf3f2482e0040b8a126ac51c8c0a522bab.1797363782.git.chris@chrisdown.name>
From: Gustavo Luiz Duarte <gustavold@gmail.com>
Date: Fri, 18 Dec 2026 19:24:18 -0300
X-Gm-Features: Aa3M54qVUkiIefgfVfoi90Dd1kXct0ulVmDJyYB4UqXsbVjyy74o9ZQQDo4PdMA
Message-ID: <CAGSyskWXpoKzAR_cSixf2yeGY+mrEgB_JV-qb+c9JqKJ7wvSag@mail.gmail.com>
Subject: Re: [PATCH net-next v3 3/4] docs: netconsole: document console_name
To: Chris Down <chris@chrisdown.name>
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Simon Horman <horms@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kselftest@vger.kernel.org, 
	netdev@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, pmladek@suse.com, john.ogness@linutronix.de, 
	printk@lists.linux.dev, kernel-team@meta.com, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:44=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Say that each target has a console of its own, called netcons_<index>,
> and list console_name in the target parameter table as the way to find
> the console of a target.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Gustavo Luiz Duarte <gustavold@gmail.com>
