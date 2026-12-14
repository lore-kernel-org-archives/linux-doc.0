Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281795;
	b=OxrHIPayOc6pL0MH0/DsXIIVcl85wgjdRZ21fHbe8n5Rk0llqu2qJc5KApggbTQkJ51u
	 j7IKhupQSqk8YIuCYRZE7ndfVH1K+wuGiJi1NsiDV0Mjy4oVsGPugV14CdDm7S7WQoRmr
	 k+np7/gYZ9H8atxswHVizoxaeRdHApuBFItc4Z1dKSALrwNo156reRWPENxJivN3vtroC
	 8Zc4rJ0Hik0bFBDnjuwigqZnCOOj37AUhonho6nqfO7WhZCKwGYTfd4EOckln2p4guj0C
	 kL0Flyl5LiGNGl/qs+06HLa9xzpL/dvx/Qb4TUtYiiInOM4ZvQRrLaMMQzYdOnnqTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
	b=pc/59UvQzB4dWo6m1TN1MVU5WZZDpFg2C8X27ec0y7bmTDI8nMpxPczfr9hyv/qPKzHx
	 V6sLb2dACUmpM1AcUCPEL5ysUnl7gW+0mMmv4XCq68dm4agnNUQIbZHlmyL7xAXIPg2+d
	 NwSunhktu1M1q/kOZEt8L3KDZORHpOkeXC/N4S/7+tIUKb9umI44qJL1VlKcv+tizLBQz
	 KWqYbbMWQ50dSvaH0bEiKkTbLjArZjS4OxW+ELTcl53lJVJTtO98Qme3MVvyWvqnba8QD
	 n6PQs8F789nYz17xsEIyo0sbM5mOFVB+o5H2ELnRltuk5hx4rkHtZmM2cHsLzXjYGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F2A1606A326
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 20:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F2A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3EAuxBj
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so476235e9.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 12:56:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281793; x=1797886593; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=X3EAuxBjDuTCMUF1UmsYQx6zBGBoBrVPX7OZ0mi7hCIZo6TruI0Qo4SIMKz2Rsq72j
         gsOIUQWa8vZbz+mNaQ9UlxNGOmZN2ZQiR4NvJBSUioKjNb+oejroUT/mOIM7PKswm7F6
         Kywv30R86JaBQjnZLE8PKtjrFo00PHpSg/ETdAkjUlyE8PWtLbGIY/z2Ue4JpW4YxZH5
         iO5bO5+yRuEDwf873yN6L2ud1V3lAOB6rsFVz2bCWgvVTUegyTes/2r8Rtf0l0xT2RbA
         ssjGkon3ot3yB94cHFrDtmvwIOsvc7l3MrvxbTN80N5BkciYQ/pa1iUN9m5Go71HX7s/
         EYIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281793; x=1797886593;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XkbeacOAWc1AFSp5b0casAhCvG+NpbVnrv6k1B32L8k=;
        b=bSA4tD1MhTh8fLhrVqVYIXXFlgiA4jhN4u9KdKac/C8tlHAt5iv2QQSQ/mKtL82zBK
         IAtm3JCgVYcH9rd03F7q8ofswEa99srZX+drQyGnSeySJJRixgTkH7PHMOBopkqtCVM+
         l/tIAa3+3TbiP8TEbBtQKzXS17LYrn8vLIeURhE22ThzkYypHjhI5P+ydn/dgU8xSBZB
         75GdbLWKjEE8jZQ2cVD+9n8WNOH6REcl3VLhcVqQPUtMaZrDXCIc3U9NIw6SxufAwuOs
         fLCTy1squOo9IbVTvt8uW3ogvmo4EaAcXdCCLci9ogGzlgDryP5ItGLrAljQ13XoPv2k
         xpaw==
X-Forwarded-Encrypted: i=1; AL+hErGrC221SsWoXTiNrwxY27of4HUVnSs/m141PJxiLLVk/W+G86bDvN4woOegUkbJWKxEA5Ga048VXNs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fcvFodnEJpiXLPk07m+rI1937+cRKwaHGNRfH8lPVulz+GZK2
	8dP0fCh0dQLEiio9ByG59x+1ryiVLXw6njjFpfZgIuLnOF0HqTBv5d0R
X-Gm-Gg: AZFdTZchxBaLX04d4gfSfOniCkjAupiPUg9GC3FBsI1UTN5AimGh4q83TlYRkAuc01F
	3nHp1Qz7HfpqsE5lGP2xYKebCOfRWFW5lFIxKfY9EOL123RbQRLs9Y+2xLYRQgWxAAd+ZFnYFcu
	/TUE3M1urYFZIQe0YRX2UvQpbpEae+oR3Yy2yRf1B9mWIBpFoXo8vAyyeb5zxRTrqwtQXasKUMT
	cvy+XAxPYsIM0ZAe8EqmhV4LFH7625rJOHSDEIi+NU1+lx7UeQU6rSEnh9GPV0Nv24QILbf2m2E
	UteAGWPDnj3Y0/4rS4qoJ/Me3s6yBejGbYOyS2qUklgUA02fBbqtdA2dW8VghJdUw864Y/hpKFt
	l14qDD++Z4jRJTUUCKEptritr6JY8kx9Uae1H2OXsrCLKI+yUVAJGJArTPIgPscITCxqhJrcPDU
	Qi5u96IUIVttSAHbMsfNoNOz8915JHmN/wWrlJCLcdDkkf642QvUPYp8SrURB8Z5EZM/9jG/IcF
	ti18mmY4SedKRopGhYY6Uk8F4X7+yz1Q5aO5jKTzTeQngFkxfympeHLPrsUKKZQ0vPy5nJlKi+B
	NbTLfRhmSSD0g0wKK07H+QvfotZ+O2KhcHe1ogSEsekk77uFRw9nwMDzYNP9TcXr1p4aG9B2tCH
	aQwo4B46IAl8=
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr166173725e9.15.1797281793445;
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e903826760sm388634f8f.19.2026.12.14.12.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:56:33 -0800 (PST)
Date: Mon, 14 Dec 2026 20:56:32 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de,
 wang.zhan@official-ui-1649037318.cn-north-1.elb.amazonaws.com.cn,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 bpf@vger.kernel.org
Subject: Re: [PATCH net-next v9 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261214205632.2b2cb6d3@pumpkin>
In-Reply-To: <c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
References: <20261213103051.48342-1-simon.schippers@tu-dortmund.de>
	<20261213103051.48342-5-simon.schippers@tu-dortmund.de>
	<20261213113716.51f50737@pumpkin>
	<c4e8900e-0555-4d9b-a6e6-22bfe0574de3@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 06:56:46 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> On 12/13/26 12:37, David Laight wrote:
> > On Sun, 13 Dec 2026 11:30:51 +0100
> > Simon Schippers <simon.schippers@tu-dortmund.de> wrote:
> >   
> >> +				netdev_tx_completed_queue_batched(peer_txq,
> >> +								  1, 1);  
> > 
> > With the current rules there is no need for that line break.
> > 
> > David  
> 
> Hi,
> I agree, it is a bit ugly, but the patchwork checkpatch run on v8
> warned about it:

I thought the rules had been softened a little, allowing 100 columns.
And that is exactly the sort of line where exceeding 80 makes sense.

The other option is to shorten the function name :-)

David

> 
> WARNING: line length of 82 exceeds 80 columns
> #251: FILE: drivers/net/veth.c:1024:
> +				netdev_tx_completed_queue_batched(peer_txq, 1, 1);
> 
> total: 0 errors, 1 warnings, 0 checks, 211 lines checked
> 
> https://netdev-ctrl.bots.linux.dev/logview.html?f=/logs/build/1236171/15068454/checkpatch/stdout

