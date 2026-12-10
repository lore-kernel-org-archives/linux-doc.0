Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869407;
	b=2hJ2PjuuyVM+wF7OrU3ACH2Y9Oel3bppFv89aCdUtXuUBCdQFRUJpH/Rqz8szqxUIuYg
	 +ZWcBwfww3uIiGONAP4ZBsfuGxDDgjVBDLkmYglSvPm5liUi1FxxJCtCd1ANuyZl4yQRo
	 tTMLYRTWLF57CIGJjSydNnm75UkY9Mrttr3UHPoVIZ7hF1NaH1xXS4iPwRUlj8jgzjsYU
	 d37P/dbg2Q5Zv0AQaJ1/62fCOL/NncMr4GrxpDgKHF/CJ2UyZKF9R9nSy1sQHap0kKtqf
	 THHLo/QIUG1ozxRkr9f5pqfHiv7D5/6N+Z0GqhndX6P/KJhlkAB0NRS8eaHaSgahdLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
	b=Bq4+0D03f2FwHS0cqM6JD1JrRQ6kbNzvqhiAiEjrnrH2Bgqnr4h/oCic92dRESaIV6E3
	 1+sPpAwrChtvtKrYmvYiihDWK0uKb7A2ijrjAaoqRiLs1N3/lK58osh6sWO7BbAnsI1op
	 XR38/P0dDuGibknzWSr1CPZUZcXI6GnC5mA2iDxyNv0y8v5NdrWbH6ZoNnppnaMpadnov
	 nA83pnbQdBuE4N1znZXbxi0gDWedQDYMpJP50SSs0DwxCw0FNpCNJQN4VuwZoycz2Qykm
	 LoUpSs4QGpFTVdjVp5LITpxT8/i5MJxITmaktLJWav1klSaJLDNLrPKlUNPPulZbPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF7A606A325
	for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 02:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF7A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CfXYx3UP
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0414c1062so10896905ad.2
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 18:23:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869407; x=1797474207; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=CfXYx3UPW7jaUMua71x774VQTIRXDa4u4KhiEMtPOXXVCy+lBPo0nxzTdN+i/s5jo4
         IBcq4szqANYQ4ryuDpNM31FQTLLLCIAB+AbIwEfF2SQAPU6h2IpfE0n2bANhrM5RDtRx
         lFUkl0JOiVz0P+kZMY6vnr291sYt7W5vFtsfntqLCDSpgHNTC7bSygrmu8EkYTqJTZ9n
         SgUKKCb4uPeluvJ8lnzyPYGD+BRz4+tesykzlO2iN00Je5FVP2l1yn5TuVE3oRNflTjV
         +1IH8sWFGTCrWmIbh+fzrBetLNOT0SdsG/j9pta8ylvcAAoplo2NCfO+qqiu+YI8pBiA
         Hqaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869407; x=1797474207;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8TI0QD9dSSCcUmWgxet9eNzdAimTLM49RdeBsDJcMlo=;
        b=pTVZW+0ocD6d6wCnMRwKMreDiy2oHlC5qYu9EH/bVz0gShbb2hr75xsDKe/sqTiHzh
         d8AUrDDNp9sNA0YX9VFS5qPRlfbwYQIbnxOOp63vAqSuGyQGdGEtKM9Bvp7q+aO/sKbM
         /HK6Dx2V+n6wA0T4HAIXrLBhMFoYYM6fgVX7KvOVpeaNKDbnIW7I8iqtFawdKFqUAD1J
         MKX+r1xHij9X5pKhCi3fA2nNQ6sy8heAvS3viS3iVORjmcmGZCpMx5TvKiNDRAFYE8i7
         6aFINrGQLh3+vB3nM8sOnqUzexg8m3apt7JJeT7c2iZfvhrMvzrE0r+Ky7aS2phj2WLP
         EuWw==
X-Forwarded-Encrypted: i=1; AL+hErGJzPSnwIu4RuepeJ+zPDz5TVPcy0DPXQ255Vr9oybbFUFK0vnUhQYUN6qqNZVkhpltFdTRirQVyDc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7lHZCZevsotwf3t+3vhrqaHS2PHBCvpfd1waKfTe+lVXd27Fn
	LbKpZnnIvaPVkB6br/sHK0we0gNDXvG4/7rW9wOOevkHCkGAjp3ojqmN
X-Gm-Gg: AZFdTZfUTxnz2umRQhIZQXPT5HpYTDz/Jb5jvUuK+x9KR0oDGRoND6qV1AoqCrkj/sG
	WkKZbdnQ+PHoPD5vUVhQxyRcvAKh/bne7Qn1UGJc03CELon1GbmE5B2bpY+wqoJKkim2fb4BCw7
	boCjdRtNf/0S5oX+rZpySIzQFuTQvMnfVj8ZQzN+lST6IiC6qPwNlUBz6/WwKZn3cQghgRm8DkI
	DAdYmT9TfNQOfcEm+zzhUC4y4x9ylzfqmNqj+cVmgpZsMma+6p7Z7ElaRjoKa6tYxMjXfnqX2zG
	g44tQocFS4MWU1kMLMmGKL7KS416Tt9c0xLIcUtc+Rkg8Mj8L+EagooTJ6oUppXe3fBltRUWIVt
	SI55vHFlxjUqmTSWZLr8hEYfejmKpqhlG+WMySPN6LYgnNpNDM/CMTeuHBOdqlBaFGcyKT9nyup
	AdxilMiGh1uQWg8kkNmliH5ykD3naLRtwCSSPphB++2C2sxfS/r7WJikvRCDCHjsCo/nzu8sEqb
	YRpqqOGMnD0hdAgOJXJRuKzBXDAxIvyF1um3MMfw3WHgmqTmUDFYr1dEZTKdCUPNxajihkxDC/W
	PSoaQjiXj9L8WOG7L2s0vDrubzQwo14Ke/FEIha4HKzAWUbOLoWV20J2cFpco85ZWAAJPGvEt7Y
	i089HNqdVYx2Zuo4sgcWmY+688FY76eNAQTs=
X-Received: by 2002:a17:902:cecd:b0:2f0:e66c:4c3a with SMTP id d9443c01a7336-2f42c43549bmr44803245ad.48.1796869406684;
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f7610sm27787805ad.63.2026.12.09.18.23.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:23:26 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:23:25 +0000
Message-Id: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
In-Reply-To: <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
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

On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
>> Let's put the VARs into .BTF.inline instead.
>
> two different data sets for two different use cases, is it really a
> good idea to lump them together? I'm trying to understand what's the
> really disadvantage to separate vmlinux.global set of BTFs, and I
> don't see much. why not?

In my mind BTF for inline and for globals is for user space debuggers
or in case of inline for libbpf re: Jiri's series.

The kernel doesn't use them.
So I don't buy size concern of combining two together.
2Mbyte or 13Mbyte mmaped is the same thing for user space.

Also if we start forking such inline vs global now it won't scale.
resolve_btfid, sysfs, build system even packaing would need
to be aware of such things.
Then CI test matrix and kconfig multipliers
I'd rather rename vmlinux.inline to .extra of whatever name
and keep adding all future things to it.


>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
>
> for static globals name is not unique, so having offset/address would
> allow to disambiguate them, no?

idead of encoding file/CU in BTF makes sense to me.

I mainly didn't like datasec because of dedup special cases.
If you feel dedup concerns are overblown, then sure.

but vmlinux.global, vmlinux.macros (I'd love if we could store
#defines into BTF somehow), and all other future BTF extensions
for debugging and for userspace should go into one.

