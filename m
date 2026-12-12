Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053264;
	b=VGCy7ysFh0bgEUT6R+DMpbVo/+WdfpR03EwewmuO9rS8cOgSBtnKbWEqzZjhUDUCyIdV
	 WrWhLiirupbCfCcRPYm5+pFJDCDsfKoseSnbsTkEQF+MoBs+Ca9KFv9xFz9HmdX/yFI1X
	 DKb+alU7Jf5i6PaKi7iyh93M0cSgX0O0hHLnFM+Mbj3/sGCbVYxo22okBCv9/lAOeZqdj
	 HPidDCkhJv6jWFCR/+ubeLzBI/Jg9Sks9KTYsLOCakE4OjiF9qA0BPL5MDS9NpCbiEHg1
	 ly0S1/UXLBwONEnYcGMgd/W48q2/CVvGALChSKj4zl8TBIqVR1JrbviJ3lOHO0f38gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
	b=hmpVeBJ3nt4T9N1ttsC54ze0LrEmtpqeWZWps/mNZN+K3MUV/KTv4nkDBDTb6+xQ85w9
	 r4gIqVKRxfW06fF99WqyFrXpkL0tIXiLTTwXxLDgrQ9LzGIZuoITdQqTCWX4w6d/OnRXj
	 D8cIVq/sGyeuBnwolAOtMp3snQlIwZVpCz2pixAL6MJrotg+bhevc5coWiwsLl8j7fBVY
	 kufJ7X8Qc+UJWeRiYkoKFZ7bkQfZKPXzMsLv1y4IIntDYuGyrxTyb+SrEUndPqW2nzXqq
	 FHh8xJnsCt0PI6U3JEMAUtIsqSdpYcAnrGdlUYUC3OUp7lJkLVO3IYquqIC1p54/NRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35019606A329
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 05:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35019606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bb9oEZCz
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-990703f817fso921618241.1
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 21:27:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053263; x=1797658063; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=Bb9oEZCzCeeGW4clIevc/mUBb+0HgnQDzj9t3EwtLqM73vpohP2LJcetCp91n+1BXi
         7hMhXzCy4TKmhW38YzIHGUMmfXRO70HBbe/clHA8Dt7bKD3upay9oNO9NVvJbA2ikwX6
         OLv1N3inJS8bE02c1GUihBfJhjnEuaNuJXR8nrZ2KPzRIbK/kUuEhpqxA+mOZNZrTYpJ
         Kei2V0hGq5rujpsdSZOj82JrpBtOAfofy5zmFXLoVPTEpykDGCxUKjc1xmyBB8mmuPX/
         UcfhG2mZZQcssiKCg0pW1foV9RkKxCsuhMcw0XoeFfLiMze1javIsl0pXI4ThLUlEnIc
         w1tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053263; x=1797658063;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAsxX/oaRrVTQAPDuQVJ83SpdVl0/FnbWu1rvWG/O98=;
        b=WvX6KMMZ9xFANCqg9WFcmqofLMH/lxfkuS3aF0jcGgo6usOEDcWSBqAp4BY4vjYisO
         armLiRfl1Zz3+IACuVbrN2XUxzez6lNd9XgjRQyQLNpAFUbGOHiJsd6N4K7OPYJuZXld
         xK7ndWP076TklrRIeiyqLNZCZ3r5BvBps6Od37T9pYpkp2nnnPiA3qfKfRHfpKE8zkqM
         ul7hGq+3iBwpNA26g/8tUZ+mAk6a3KjUElHd5InwFMz7xYVCk2IU+A5BVqVaw8D7Npa4
         hw8GKParn3jIMA9VwL66orgfi5ahnz5F87eHfMvfO/YQeEkBat0kw1PYzaTgowr9FLqH
         opzA==
X-Forwarded-Encrypted: i=1; AL+hErG6E5P1TWNXm3LyIPsOCN8x3xGGMR/FVQDGkRzOlEK7CTY9qhOij/yB6gvNHfMCuItxEsahg75ZGp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdRVKpick7OJ0o4QFcOiFKUqG847skuCHB4P4I/cAUPqy74d02
	SeXJ3cqPIM5Vq/GpsVNzTp/8FhSfO1CmFbSBmVyxATPNu3V5jVQFoSpN
X-Gm-Gg: AZFdTZf08Jg2M4+hGoXVq/6IfVeOPgAw6Q/7A5W0idiZ7s6VV6gkKJNi4JySdc6eloB
	qwog3HP2vFLShde4cIAvvd1L4tRLn0j/8vqpLfFVnYjP3GRMce/nsMRITvxgkBE2vgqLnrpEIfY
	PoAJjEZF2RbpfwgsL2ZzhNobS8UzzIeqmgDlClefrk624GsZfshTOudeYfjZvRzZcxuVSeH5BqM
	3/053yhRWSPVBWOvUn4dQrUkx4rOeHLrNfaXQ/jmA+LzpTka4F4iExQMVAkouXhxWVKEKfrDqhv
	pVIPO307yY9eZSS/tE/t2TAhhUUHSIj27oFoW4otHQUtnvzo57UbFe1pGtGvhNqJLymWFJYnkZ9
	pJL8IPIHRPg0Ocosac78w6wkrXmYu0t5IhfExb9bR668w+/Wqxd49t7NOF11jElPG2TvXiQM7A+
	d2Enlgu8d9jJgouJedpSm6Pvq+P1vLbNhgmKKTJ5WkLV9jhL7xa1PvaESJ11lpBzWBvo1oRwt+F
	yERunj889PPxaJ1DkhReMFE2Tms25p+AptdnIiTrRPsIoV/x/BNeXKHSfHCTrRuoQDtI7yNqSki
	dv67bVs2iFHmsvvJX5cgeSkBNNQVY3N3+223xVvPL+Txuyn/aCpi8ygEVn4daFpdmUUGJVu2CMu
	zp7JlcW6FxUk0rZ3pvo82fCUOmnbCZbVYzQ==
X-Received: by 2002:a05:6102:c13:b0:7cc:2712:caf2 with SMTP id ada2fe7eead31-7db8e17bc10mr88975137.23.1797053262967;
        Fri, 11 Dec 2026 21:27:42 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72d5b1adsm1837449137.4.2026.12.11.21.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:27:41 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 21:27:39 -0800
Message-Id: <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
In-Reply-To: <875wwz4oxu.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 11:06 AM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> This was my approach last year. At the time, the concensus[1]
> seemed to be that adding global variables to the core BTF would
> be too large for some consumers, and the extra ".ko" approach was
> brought up to solve that.

> If the concensus has shifted, and we think it belongs in core (with the
> option for embedded use cases, e.g. Openwrt, to disable), then I'm even
> happier with that. (Ccing Tony from that discussion since he had chimed
> in regarding Openwrt).

I'd go with base btf.
keep the kconfig default n. Then nothing changes for Openwrt.
