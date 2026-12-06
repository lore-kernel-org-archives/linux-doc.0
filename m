Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796582597;
	b=F0ihX5/uhIADxeyQwuUfCUGZFe/eaqF9y+m7j+LpRlW2CvnRpOn+dDxUeIuVkrWpj3He
	 ZJOE/+i+H3iRwrjrKKSd8Vyysfi1ULPjXgnzSGxmhqQVw1dOMQSeE8jhvpBEnW88JBg7q
	 AI13jHNWkIMtAXUYwChFO9oDs+DkjQ0MhqmLPeDpd+XwFv3a+SaEbCxO2PFpHz/t1T0Sg
	 0T2hs0+2v2edl4x1DFBPlgNP+9wsu4qrJT/i1D3cinq6BLaSV51LK8C+0d8IWP5Y3aJOH
	 BF9FKMvibczi1EGMC7lCOyFnR2oECR+qmWdnxTSweUK/Ok2vKV4lCA1Nh1n24Y+P3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796582597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
	b=K/WqKlpGkvXFTWm9RHHtP9rmjtAYGcAvLIJBNRW1FM/CIFC5TySRTyq2DAc0NGca+M/3
	 qFNdn2xlmQ3jdEa6DKhLue/2PXsSBNADhvZIcL4d0p+Z1DCDAglsp56qHbXhAvJcT2YS/
	 c3gjauOA0jTI0ITgu5a+uIo3QbF91Fc5ARCrm9vlnCBeSqDgTXbCopoZVC8ZUaEnPOEnI
	 KRijvt8jp/VYL+1rSD3b9mhAHaVhytMhxI4gclmyTAQM4UhIvYPOvxbwF890TIBs2ff3R
	 1RibA5DsMZVF7DBYq7AVmVipMNsNq7s1TR4GhgwxMS8xS7BAxv3/APOLEKgbHoZt8Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50470606A31F
	for <linux-doc@vger.kernel.org>; Sun,  6 Dec 2026 18:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50470606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f034f191cbso395388e0c.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 10:43:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796582596; x=1797187396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SarUQKYdiAptZreLSab2/l/5gmpEC3sBuP1bqmrHsIU=;
        b=CpgPVEDtb8011k/1aXXv8ZxRdyBueSPEvqW+kUIKvVFNLjKM5hdG51ZJqrmMgOPUQk
         cD1DeLGx53+l0u5CiYahQxJXo1lXr9fQ3AopIOWKwFOYE0LSoOhmONqZj8bt9zrj3cXt
         6s5Yo3oYHKXfNrWa9lZN8N2eAveW2OPiqKvgU+qRVkMrjmbmJ8Hypte6ZH089f2kzuxt
         sCSVRCNjAeYTVXJZJkiC9iaIgHSxktF3cs9M52zQOBrDMCwAoXY/UUL8nj0vP6cnfRB2
         ZeYFfuHjeXFXxRrmIM+z/LYT0Y/WbCR6L79pcV0v3VXYXG2rTfmvt+gCQ0ZRb+a96UW2
         jaAA==
X-Forwarded-Encrypted: i=1; AL+hErHsvGiWaQRWCQDJl5JPq7FpNSXFx2wu90P/ozplRzGS5Fh/6QdNbqws6yNXxv5RzKfLlU+XhkhQ1lc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjS7IWTRtzJTdZ1GEckoXP9y3/tp4yyJ7OZujqlbTI/vdYfSV+
	jSD/ZyuD+NEIivCrHAmudA/VFIPniIfvbACBN0o+iGueKpY55aK+RUhGoigoz72s
X-Gm-Gg: AZFdTZcvX+x/VUSncWkVZ+ahh49LkClgrpKmg6b47g3whSq/EJu+7lrOifZd8zSqLzJ
	0ZSo9PM6AZ5gov0v2ZD5AK1DyUB9w+XlnFuAu7PBfredCX7TKuymwsbTJ8ePsOj3bDrh5iQS2sZ
	mwiM/NFSvkZCqk6g8ptrVzDXxrxd1rgiwG4VCDX30uGn50ZAIL0UgK36lPgcGXDshKI/+1Kn9sB
	iK/tLXcCUeaBogOUBzBXzucvJ8peRzU+Kw21teE5Z9yskTkDcNpadajSMy6IiipZyT2T8cNyrK/
	zSw7lgdKwokGpgh6eFPKuM2P7ksILE5tO+ln6s7rHs/FgvxzKxfTepzQ/sfcoytwOPulb5BKqHu
	UiZxRtLXwYihaJy6T64+rupYZ3F5Uot34r33aeFn5LlY5MDCCfga6fgDUUUC4N4DBxRNU+uPTDu
	tgjyE8hG3FOcG3u8DoZl90Szx8CCzF7E6fPsnEWlx19SVvkfxDC9l2fZt/kXJ6/KuVYowTj892z
	i/sCYS2+ZH90CD+oH+/XnyR9wqyEvTwIZzY3QNipJG0bdwwcLCO6zUuxtMD6z3XjnHqmKS+FAA1
	0zd8NOAKmcY94NN560OpzRnMewP0YnbruoWFCNr34fs1Vhr71/NxSGMAhSOuJ3xOhw==
X-Received: by 2002:ac5:c00c:0:10b0:5ed:fbbd:7ee3 with SMTP id 71dfb90a1353d-5f00dc65022mr5650878e0c.2.1796582596297;
        Sun, 06 Dec 2026 10:43:16 -0800 (PST)
Received: from mail-vs1-f45.google.com (mail-vs1-f45.google.com. [209.85.217.45])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf3dasm4808309e0c.7.2026.12.06.10.43.15
        for <linux-doc@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 10:43:15 -0800 (PST)
Received: by mail-vs1-f45.google.com with SMTP id ada2fe7eead31-7d2e1abf3eeso2389642137.1
        for <linux-doc@vger.kernel.org>; Sun, 06 Dec 2026 10:43:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFN1Q34CFThN6VJBhnl7QLR8uVKlE89h7DmhtPhk4aQOeRjzKlvZ+VeMpOiMgiSui01eshO/4ReZm8=@vger.kernel.org
X-Received: by 2002:a05:6102:a53:b0:7db:1b97:9798 with SMTP id
 ada2fe7eead31-7db1b97a77dmr567029137.16.1796582595429; Sun, 06 Dec 2026
 10:43:15 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126170538.3471057-1-visitorckw@gmail.com>
 <0eb06d3a00f2e4d56c2f25db16eb8b02160387281fe455b0e0e5d7466492657e@mail.kernel.org>
 <awiK1SMNCNxNipjQ@google.com>
In-Reply-To: <awiK1SMNCNxNipjQ@google.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 19:43:04 +0100
X-Gmail-Original-Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
X-Gm-Features: Aa3M54p6MFU_fbn5bOnMqFEnKqVIMZcfoK_OXhhOrL-7YHLKS_r_OdKwk9TGTOU
Message-ID: <CAMuHMdWH6W3czaAkrfrQ-3A3bYB3u2V-JNZj80+jd0CEVvD3DA@mail.gmail.com>
Subject: Re: [PATCH v12] m68k, bpf: Add initial BPF JIT compiler support
To: Kuan-Wei Chiu <visitorckw@gmail.com>
Cc: bot+bpf-ci@kernel.org, corbet@lwn.net, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	gerg@linux-m68k.org, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	marscheng@google.com, eleanor15x@gmail.com, jserv@ccns.ncku.edu.tw, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, bpf@vger.kernel.org, daniel@thingy.jp, 
	martin.lau@kernel.org, mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 20:39, Kuan-Wei Chiu <visitorckw@gmail.com> wrote:
> On Thu, Nov 26, 2026 at 05:45:05PM +0000, bot+bpf-ci@kernel.org wrote:
> > > m68k, bpf: Add initial BPF JIT compiler support
> >
> > TL;DR: Nits only, no bug found: the m68k JIT hardcodes the tail-call limit
> > (0x7021) and the 44/48-byte prologue jump offset; suggests named constants and
> > a check so later edits don't quietly break tail calls.
>
> I'll hold off on respinning just for these nits and fold them in if a
> v13 is needed.

Thanks, will queue in the m68k tree for v7.5, with the hardcoded
0x21/33 replaced by MAX_TAIL_CALL_CNT.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
