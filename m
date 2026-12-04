Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=nCIKAICN7yjXCTrbSXe6ht+vtxR7XTbhgPpXi1gMYSI9EjBEYmHkbEb5JHTx6FaDR5QC
	 d0Obz7gWZVOFF8T8/t+lZRwYuZtedWCVw1lY0Jkfpe0lZhm5ct+1xOYJ0sBLlSx2+u4b/
	 HOyZpPeG3ayALCbQKpQmkPRa9spmqawGCxQ49ZXVFSnb+f4eBcNtOukQZ+gTuU5G8YiYy
	 8MII19hFvqjItop2N0vANfkMLXxb/S+7qwf8r3USTPpC0Dtt0JeeLpES/5ys+d2GTelDL
	 KCm0j1JUTZZiH5D7Bs7bnvV7/p0ToEOgr0nPU7w6veV5CyBHdmcJuuBvDQyl1rn1nXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=0QVYoTedmWwYc5K7TcTh1g9c7NcGnwRbSiptyvIkuilrcN9qMpMSUHGSL1flzZM3PKu7
	 ym9Bp+kTw0sjVbXG9UGsUhVTYz5GiWrkZk+lQrdU5CjJAbTc7AUry8j41vW7pyNJfbWkq
	 ktpAfKW8VPyRbONHw7thSa5vCTJAg+anO9vy5N31CKHxeD1+40Kd+Eia6sAiNeTlfNlwL
	 n0EP2RJIEnsc+0p++L24xghq0H8A6/JafuBtNUONc4kyBWBYNUnKAC89E6amC1a5ffbYk
	 Prj+cppHaS6tAQWo5MVzn4Z+Ymdm5c4PDQ4TgpZfKitKe7tlJahWv/2DU9gYzuNXh2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAD7606A339
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AAD7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so834987a12.2
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=WQH0ETZ+H97XTNisRgY0SupCNjMKt+BkWac/yTWjVgmvHhN8X6+Ej5PXDAcqiRdS7J
         lUXAxIdc5WG/sNaMarWSVDBXc2vQjKzo2CpKjOIHTUn0oKKBeJbkqGPOnzj+SjlfdEYp
         qMbv0m+Cj/WQ3O91v3nHwJqDja2kkfzrj/OxSvMYPyKsOyYFfuz2SaH4gk2R+mEvBML1
         iqhF2+pGt40LyAOtnSzVsHhtrjvIRw4Z+g6Imz7tARYYfzNrH4GubVlRiDm4+ctoibDd
         gilzIw70elsG81WAXTXrMYGqGKsxuQuCQnZyiNUaZUbfwEof0oqbrdnnuXNr4U3pEMX9
         0UJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=YIeVrnY2QrQZ2cvjChuAqBQHrsCWrtB+dLeCH75F2Xw=;
        b=QHAH0x5TUh5NjDf2tVOxsTmQaHpZXaOTEzlK1qezjECWzLmWM4+r4vC/7Ibrt5ceXS
         FCCgyXDU3O0KNY6Kl8aCdA2A3i1uUCpdpQY6NshN+cwf0ubZpwPJ88d6XDmeyazrL+/2
         AudPoGX1HnjLqHPNHkq6puXD1HTo7ezn+zdFXYdiJ6erLM528irzEEEUIn1ru32OUsxc
         YtvYVtWt1acALNtXxYsgPor98ZrYdsB/wjCGPO8YeVVvmLTsA6gVhfcp0jQwOIsPzav+
         iBFAK6XUOq1wCyn08rMMjDE9+LeREpeZUev/HEeL9GR9Oel7lZTp+hGZbefQgOxewvBp
         AZPA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=i98ReM0CrVq3NnArDJe06IgSg/ipmUA0bOi1x10bDYwCy817w6pKT6hiWgmosOCV7B
         CqSErU9Kc86EuVSCr9LFpNMP3KTazXUYqpxWwJstSR1Tl25kwfAsqVtB6L/MSM8X75of
         hG8ChnlOYi8d3irAucP6j8CWzjtQUopZi99SJ23u4638fBbkLWdMKYCgfSmzd9SKynss
         3nD5MoclGrfvJPjhw3sPgoQcl/6jZ0qRp36haSRtd+BYPmFQ3iNwf1yTd/XC/STMu56y
         SQjs8za8XtsKu/tyv6RSICL8fyWH5Vn1/Pi6dxexzShLo55CFkXQ3gTgR0B8dx8Z0Bjm
         VcAw==
X-Forwarded-Encrypted: i=1; AL+hErHKjhRmFkcONtlZSwGZgKBe8TjKNfXsmsdW70QxhmnBMIpHnGzp6n8qiAnPdtiJ2G2ldpHnro/qdjU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9oyjw8zTI2yBYPRn+NlV/RdKi8GZQmu1/8f9hXN1ufwRi5mKUA
	7uBDk9VzEDejYnmJfPmCxUUj5utwdd60BQEN/Xn4RmU10NgDbJ346Ot4PxqmlTTaqIwu4Vt4b2a
	7x+Mvzqy81PYaZf1B4wp6/6DRGZK9Hio=
X-Gm-Gg: AZFdTZclZB2Qt8xe0Z5kVEZx0/rvDRErxbMkXFHsPiV+l2sRJD5Azl5epLNHwvpIxTC
	JiuXVeHrI7kMQPnkfafmhEVEs1y+QLxMRb4ktBYLMlKVZrOm2+fv5H/19c3fxw+DS2rAqLqsGiD
	JrehVgnhWEJwZpovHg4qxNa5LMkZVBshNbCJvbgeVPjGjG6e3Y763gspWxvGNEapo3JYhXi9TxT
	x4cqMcJ4DOpd+697hpUTLoMmzglAivsJ7mKBnFeubm6mX37GFXG49fsX/xaOkgA7kQvZnMUfiII
	WMBTgBbND5Z4eNV2zEE4PCSypVT1QAV82yD/+IoYE7WCsqw2RXsxH5H4NycS/1wTVJfsDK+dIdf
	RNWIyaeGtn5VaUbBWP5inxlbvZipLXO7E4L0EmY9IKP7lIcPKvY7Q6IIQYM2qTg6Jjttlvp5pZj
	zgb++mlOO8BAWwXtc=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
