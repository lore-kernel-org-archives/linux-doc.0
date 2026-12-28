Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496481;
	b=YjlHXqcRZfXhPQvptUgA/+i5cb9l60wc9j5BhYUOpRxLFC6leNfLHUwL1/N4nHdaJrQk
	 Uh7LhCR5atgyn17IWCR/0eu/hZ9aNWZYiMkOyc9aNJAg63ljlj5b+Blfn8g2gzbexHaea
	 HRJo6oLkcuUvodfjgkMbk/4leYH/m9rjWnozBTU1yEhr+KPNRbs26aYxo00OmeMgF7nlr
	 kys5/RMk3dsIHo7lizRZ+OCKxZ7zYbeci4ENraAacN3k6UjOZ2E1CRSoY8bw/yVYxT6oK
	 tfUU8BDRqX/JFBhFBucPSaBh5aThdwNCun41z/JXirfxOI+9ERl6Urv3vYUnMIWBa4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
	b=4ecEIhxlXLlJPqO4A+Op2FdFPJyat9yumw49lBoJuDUPzcSJFLc2IW9x0pv1FMd9/lie
	 +xtlqt7TH78iG61Iw3oqq9nLA/s9VrjDmPmi4WJ2GIJka0yv+T3jIW8caLJwF6+FYoBTF
	 hmkH0dLaebTGZDtXwGKsMVuCoNQD2jsLaB80q9rRGhFWB0cTxk9dumNatxlhzKUwM4qzg
	 wnjLzmCgCvHY0Bmzjbu6Pahk4Eex6CP8BWCmbPnno6IxYLTWB/u87dBmMrklt6Lw1+9/O
	 07/3DRabFfi/UcTWKSuWvVSG03tdJOvo4VqptF3hGIaBnpsuU+jzFnyqJ6Tu9YUUgOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm;
	arc=none smtp.remote-ip=209.85.160.199
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C606F606A682
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 22:21:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C606F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=qEgI35sm
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56077245121so88686541cf.3
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 14:21:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798496480; x=1799101280; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=qEgI35smBJ47hFBHKRzHRErBUkmKBal6e9PgMTWeNMlSfLx8KeKj81OVhJ2BcS8eXW
         PMmlPA40VJLc0WulNWqpVTY4PtMerFHgR0FpNc04OHeKxDugd3IxkAJpx5I8SPMdpvIR
         s/0GxwzmESza59QnwrgpuTKyXXmNZSuLIM8qmrPFbPBVxMSiLz4bEM99Jw+gz00gbzCG
         9HITl+4TzWprlQ3FfFSiXoH1OumvRfWss1KJvM21xl2x2m+Tro8vy1enRL/ZaStL+Mp1
         RbtRdtNLeFhBDvVm2XRaxB0LABRgIpMvucgoGR4fykseqZW/ArMaj/Z6qlZ7x+T6alqI
         D8wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496480; x=1799101280;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iX6qmcLt+NHv0nD9R/ANMWkywkTGJ8ckwqgXE2wOv3I=;
        b=Xiaz4asfqOjd1rqa6Q5wm579WV+ovxvdSWEQNQsjkLtZ16uCGQZRGPe1d+b7DkGOOV
         1XJ2GnQzuxzbwL4Vk2LzerDXJ1Xx6Rfza6PPp8iCVUF+2u/eukGGob+R3+Za2JiuWxI7
         EuHWHj66xntf062PnX5rvFy4a5iGjua6mZhYqOskDQ3UaFFxEMj3uMXT1tAiXqAgkY3I
         aC/geJ8FcUEktSKTrdq4yrk5b6Rl67ULZx7VoH39WiFAn4G61emdk40PirW+3zNKRW8Q
         C1eS3otEpuJX4jeFIp8BpwH/ePzeutNECSoHdjPQXlLA/Fwtrn1RCjG8KPCaaok8Bz/r
         F22Q==
X-Forwarded-Encrypted: i=1; AL+hErGFJkkyOt9vvmMMO9vyUtuoGdaKtX0hdlb3Y2CLIGV6l4lz3EFCWZ77ygPBQijdImh70ScjIxGsE84=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaQuBCMd1FfLvLqlBY4Wre6N9jng2ttCWK7mBmdgAW03ek94AE
	GbwrUkarZniE0y8GGliPbchflgMfi82iAfgmxUnJpECEE1M7INhZNYci7FEuO64p7nj8RNNqXZ0
	IDaxfv7p4GA==
X-Received: from qtqk24.prod.google.com ([2002:ac8:4798:0:b0:560:6faa:7e0e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:9010:b0:560:52f3:4892
 with SMTP id d75a77b69052e-5608f4c3dedmr292159421cf.26.1798496479395; Mon, 28
 Dec 2026 14:21:19 -0800 (PST)
Date: Mon, 28 Dec 2026 17:21:18 -0500
In-Reply-To: <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261225-auxclock_v3_netnext-v1-0-c90526c21bd4@intel.com> <20261225-auxclock_v3_netnext-v1-1-c90526c21bd4@intel.com>
Message-ID: <willemb.270d08d528564@google.com>
Subject: Re: [PATCH RFC net-next 01/10] net: skbuff: Check skb_clone() result
 in __skb_tstamp_tx()
From: Willem de Bruijn <willemb@google.com>
To: Christopher S M Hall <christopher.s.hall@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Kuniyuki Iwashima <kuniyu@google.com>, John Stultz <jstultz@google.com>, 
	Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Jason Xing <kerneljasonxing@gmail.com>, Andrew Lunn <andrew@lunn.ch>, 
	Matthieu Baerts <matttbe@kernel.org>, Mat Martineau <martineau@kernel.org>, 
	Geliang Tang <geliang@kernel.org>, Neal Cardwell <ncardwell@google.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <shuah@kernel.org>, netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, mptcp@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Christopher S M Hall <christopher.s.hall@intel.com>
Content-Type: text/plain; charset="utf-8"

Christopher S M Hall wrote:
> In __skb_tstamp_tx(), skb_clone(orig_skb, GFP_ATOMIC) can return NULL
> under memory pressure. Commit 50749f2dd685 ("tcp/udp: Fix memleaks of
> sk and zerocopy skbs with TX timestamp.") added a call to
> skb_orphan_frags_rx() immediately after skb_clone(), ahead of the
> existing NULL check. Because skb_orphan_frags_rx() dereferences skb via
> skb_zcopy(), a failed clone triggers a NULL pointer dereference.
> 
> Check that skb is non-NULL before calling skb_orphan_frags_rx().

Are you sure? skb_zcopy handles a NULL pointer correctly, after which
skb_orphan_frags_rx returns 0;

> Fixes: 50749f2dd685 ("tcp/udp: Fix memleaks of sk and zerocopy skbs with TX timestamp.")
> Signed-off-by: Christopher S M Hall <christopher.s.hall@intel.com>
> ---
>  net/core/skbuff.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index 5562950060c8..d1fb82f80bc1 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -6200,7 +6200,7 @@ void __skb_tstamp_tx(struct sk_buff *orig_skb,
>  	} else {
>  		skb = skb_clone(orig_skb, GFP_ATOMIC);
>  
> -		if (skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
> +		if (skb && skb_orphan_frags_rx(skb, GFP_ATOMIC)) {
>  			kfree_skb(skb);
>  			return;
>  		}
> 
> -- 
> 2.34.1
> 


