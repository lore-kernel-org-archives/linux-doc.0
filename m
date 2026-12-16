Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397219;
	b=T84MTgtTV3N9KmQg61tqVdAIoT0ilE4N5iOrBd9cyPHB30CJ8GVCTzP0qn/fTdWeFvMJ
	 K52wmA1XxFdFyJkAHm5qIslp4Z0Ws8yzknhLMG3Sg+2MF2V/Kd+UEFrSPS/s3+aLvLA+l
	 Hvt+ve/5wb1JoSbeeBj22u6NfbVan4kj1lUSmNyh4N/s//hVSJ3gmBHLheqlOrjLW18cf
	 nlsKHFpq0AeGfV0Bz2zUEyVlKpOHzggM/71seUOf1TmPqltWk+ipuzfSGi8ODEntsoEo5
	 tHlOHtphMgeRnfj94YN2p28D3xmdTl1pusW6fmBn05DeLfnC0AVDMm3T2J8dqJst1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=1UbNB6sUiBOkBFvJa3t0bGiDmkUcKcfsEsmvH3prxte3/Q2v6w2uDuVy+64XZBNWCDjk
	 UV//R999vgy2jVrebyO1xxU+LryE5LPZ+tSDa81Xvr3HihKcx62EK2dxqDJQSEj5ThfBF
	 toSKk46BIt6PVHSMtZKevSCYHb0i7BuQ2dJi10VFKo8kjyoUYunYCE18kXBdllUqkV+xK
	 Lbg54Yp/H/0KD4bLSGfmy6z22Gj9++t6NL/kjRHK/doJEAWSMJ+x81pcMZaVvsJt3d7J3
	 DKuqQOCX8gnJ6fvCeB2fhd7npVyLc/f3i6uS8Cnp161/jwF5c+7fWCKK8UsEFOkIv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC23606A326
	for <linux-doc@vger.kernel.org>; Wed, 16 Dec 2026 05:00:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC23606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hZ2txz7s
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f04b691931so526893e0c.1
        for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 21:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397218; x=1798002018; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=hZ2txz7ssUGDxfNsebWB55qH6uelE3Pr9UTivW6+KVHAcDdluitCVFbr6C4b9OzXns
         ir01wZwajVLgio8hYV8cVXKqDRBIo5fUDd9RekoHjOt7TJSVP0+PoO61KE/FzyKMUdl+
         r9hod+RB1gXhCJVmEivR9FMgce0UJ7Y9gAL/XJuA3wmn8iEBadWYK3YL4+B6DTX+zIct
         Av5KGu7xqmI2vBz9P8oePeuSmG0GxjHKxT7f7uKenJyaMew/R8XkikiN6ge0qK42MVs6
         2Yts77iOnoqUAWLyhJRTgjyulI8RYcvXTSEIgd/xEqPDrgwYfYfMtDFfrmpxoidi/8rh
         9TlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397218; x=1798002018;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=rmI9kn5xZiqPLoAoXyhTBbGG3VwLEFMzDTsaAnC4oPYB0Jksba2t1nUH3j2C4W0u2u
         YA5jg3Es4J1j69FqmSYmPQKHG3a5/NdQvsgYCZlb9ioqMQ/FrYnWnfHKyc2MPTsAeMWf
         ByZHN8JZBU9PsSQZo4D2XvN8QBCRIeQBtL2W9Aoaau4ReMXJ8dB6G86vnQB57iUX8ozy
         gL60XJVHqAqj9S/HseWtp3N7Egr7P+LSPNDH+AeE3Bi+A5SLREDzX5BxlhX2Sn+KGWuU
         kLf0dFgdPo53kup6aKjUXqEhi5wCb5aRvbBV+SFELo1SJCcTrsnCAds6jcKQYE7o8g2n
         kiVg==
X-Forwarded-Encrypted: i=1; AL+hErG8x+cZk4nAYCLTLq65glCPwlgntIZmwtC6JPGtgm6LV3b8+M5yXRHwFikm2UShg1RnGIVL7aqOhkI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDN724g9gFitKH5tbX5ec6wrCYSKhSMO4lo22xYm1apGW2mCkD
	AaIhVlDgkBkp/QTauC2A8n/Oi1HMTnuOsK7Tm0rW3s9W/CbQ01XjsKQV
X-Gm-Gg: AZFdTZf4qBNJmDF98dyPJ4Vl+JFxoptSyXGrqrQVZKMZqsVCGKbryL8x9XknPs7/aRs
	yvlVo+Q3Eotbcb3H6sYm/MUdn5qwWJg9NsQvFxZASa8sq8vZSILnaK2Z0OV4ypsS2CtEPaEKVaI
	PgZkWut8FZ698XBZD/lzuJeShlO0RKrE90D+5UzBvXscIun8UbwjuzHGWXzS7qIQwAjFfe2TLHv
	N5CoVba1oeRPkljwU/Fniv+gUN80j1YVUpbWxz40qbpyyb7+WaRq8gZCN4LdPksFX4bREIuluhn
	XtweLalt3cko8cQ1IWVYspNIhjs5yLwEc4Y4C1xYp/IAzkL1Pk0xrnLPi5eIkqv4X1My/4NviEn
	txgtsjFQLLM2rFfAe/BmwaVIIo092+CvAM+R+yEavGWiQjspCRWKkCJA37c030iVMR+sksWZOuv
	gqLJ4lmxdcWaCAULUmPP2NZhX8P6SE+CzE4lfQhg28HFlWs4dmSrW4dbg/l9HO8PrvItx0ayc/t
	sh6arhX4SViqGpguNul9t47QebBMbL8W8EO2iZfUzIU7/UbKetX7JLC7OSqN8FK9kl7IZ41m2eT
	emhyv50RoiD586cCULv83kj4GUkyW+SvHHk9ROTHdm9vHliSehwIpYZSRbf/Z+mxHaDB+wJoo6y
	N9Kyy/3QzDPyHU3+rvNobzd3Q3rRj/6/bZPDHndO0AoX+6Xt25qS/cag3
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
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
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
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

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
