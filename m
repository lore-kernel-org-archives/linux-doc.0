Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738812;
	b=uH0JX2eCGK0UOLzeEE8kgmb0pmg3Tjlc89ydWlY3IFCqnejk5nq5b0W2QxLQepVlM3kz
	 jydQI1RmJxYJSIaiXyrCozP5EGwWTm+RVZqMuHpfWLmZqjWgpuZG5UXwXpPm2kgEc2VY8
	 fVvp6hZjc+aMPNm/5sB+Ds5gDEfKqrRmoaVyk6So0qU4CLNAxFfL/l5VCI/0+8pfdAy1Y
	 +ObIMVV3oe5PwUsZ6wWiqiegU/xrxsXxaffL5g7hVXZoUWfPN3N3qOmkEheuU0PS/yhJq
	 EipFwR0KVAbqEkBe5FckMJy+Y7D54sIEmiV9AWTXFoiGdUsWN2UCTTBCOTmH8SMEF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
	b=oZtiKATKBPtsIaBM90eDha8XUC11axRxkD57kYRaVocQApqIbD34T7yDJB1DnhVlxo09
	 n+OZ6Z6V7XoTe8cVcbRDsPyDODxnwJQXYwTcJjEU9G1zR3BHvZzcWYnzxyCvLwOQYyJ3y
	 /MRKrbknYPivG8I1R87UdG2IvLNp9m9K8ZzHrqVW23X024BNQCyWBeSvGgATNvWVwzSjp
	 B+RWdNzADxVOzBbL5DDWQwsVvTW5RPFz3hyoeTycnFsEgZczP8lq138LDqlYk1tI+P7qX
	 vqrdBfKRQIWSg+Tp6QptCU9SPcXMf41U4fN/yldTnQ3ICHljKKWGQ/RhmtvovwiEBCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11092606A6AE
	for <linux-doc@vger.kernel.org>; Tue,  8 Dec 2026 14:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11092606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yPi4ottM
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385c497bf94so4900784eec.1
        for <linux-doc@vger.kernel.org>; Tue, 08 Dec 2026 06:06:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796738810; x=1797343610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=yPi4ottMDisGlJtBh9dFP4qEDU/5bbMJXgDLXOTx3QA6/mb2q0A0uPzE/eNEC06m6t
         TYrWHexa6A0BwG5SUE7DbgaqG3s0M+/XPjX7cuFYlieLT5Azmu/VIT4iup+S8crocFxp
         tZt2CumVAirbnr2aPD4GtTIivdhqY4X2adnxZpzkyUP/s+HMm7kmJcROEJ1zf1Q0ltmZ
         b9EFvOuQn98ghYEBqvMhZfA8hKan5ot2JQ1YcQ+0NsuTMllu6MPKsD7hkupj7PHlvtS8
         o8P0mMplqdpIBN7XXuWqT4OZrfha+PcL/JKoZJHEsi7da6uXlBQu0PTREqhb8r0Mgsc+
         h+rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738810; x=1797343610;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BsTORcg6xy4jCqG79sYRiOqjNleUcN0eqrzvYJFacGA=;
        b=WzHqxkMHXarJA143werUqCka19Wf/S8gmom2r5SOwC/mb8qPKdB7CVjo/kXhZHal6Z
         xBcW9lxSfOIS6ViIzo04JJhmRSPm3yKksyUpn9dSaeZK3by+MGsv6iyaZ1+r0o+16luD
         YSldsp//hps/o62tUygQ+TVXit45pmYrvojChj/nyBL5TLd4rU59o0DqFRCrhgY3bDZW
         B2gO18WhptFBiZ0/LVJ/LdHshuuo2KzNfnKsDMecmCAoHNzBS1JC41PNLqYpDhtWysq0
         q/zSShT5aHHUtjPXboDJ9B95EOqb8pII6Ot3Am8e3LSbWUVqbD7ah4oTbWUevYYYK/eP
         wjrA==
X-Forwarded-Encrypted: i=1; AL+hErF7bVlODdOJeqcviW/COrtSGN5dR6U1Hy4miCNMe/eOFW3vhHzZIoWAho7+iDBit+uk6970zDgExMI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3NHcSHq0apG2/+JtHKdZb1FQFxU9jGJiq7vtrUJ6philfPBDF
	6jKaiMF+lPvB0E3+ZQvGC8u2mpv9mWCC3RrzYCeQpSP0X3rDGxEEHKdT9zOre3Lcr5E=
X-Gm-Gg: AZFdTZc492rYz0naFSmmBdosE94V+MXkRMPPrve/JuPagONU8/9/cSG3ZPYLE6dtFD9
	D8DKTDy40R2HGnrxS/3bqcB82+sOfFhcrEzM4HO0gAJi1cBxll9gQ8WEyddsUXRb3+tS2ojR+LM
	ZJqZXEHTew5cud/9IjtJOe6KgR2Mlq47YxlmtdN5OM04nw2P2R8H9dLkGexwjNMYiyW159fXzuV
	ZIVnr5QwgMQ07E8EM8I0wC1xKd/XfLFd/KkkOjWhC+gFK++m38KHP26NSpw8G+t/qhdIZ/ntb5r
	epM3QefSURBpiunCyD0Ho1VA47MM2FdCtkKUF2mcl67qvKN6MFMAdDribKp9HH3I5gLrrKu/RqJ
	bOkGeN/BWbBNVYaB2E1qck5KKTRWHd3I2ksj+I/9/lhgdlZCudodcze9biFGLPoujMIBCMG9TQl
	HJ5rvCv4QiJExq/bAcgStpfTV9N7vlx5ZzsrofnfpR2R04zX6EORv7dLJ1s8EsrIqWIowH/qbe9
	/frmeAfNRIZ3dQgTEnvFlRkjNMF23mekhH2aanb20Jn7vlxfhd/0J2pOokX8O7UKzhyZs74vWw5
	25/KYJ9YoSxGiaiLtj2PNABERp0pkVrnnh6+FzghwYxXTBkYyabK2/D5Gw9FoXYMZQcHBSZpI0t
	PHBf5LNBv3V4Ja30uZvI7eZb6A1kKXuAly5lmfbiPUlG7wGMdOG0Wpw35oMfE8vu5SqhU
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr14684551eec.11.1796738809893;
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm54974293eec.5.2026.12.08.06.06.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 06:06:49 -0800 (PST)
Message-ID: <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
Date: Tue, 8 Dec 2026 07:06:48 -0700
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <axgM71ja7qe_czQG@linbit.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 7:02 AM, Christoph B?hmwalder wrote:
> On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>>
>> On Mon, 07 Dec 2026 00:39:20 +0100, Christoph B?hmwalder wrote:
>>> As discussed in [0], this is the DRBD 9 rework series, for
>>> for-7.x/drbd and linux-next, and later the block tree.
>>>
>>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>>> replication, a transport abstraction with a TCP transport, the new
>>> state machine and meta-data format, and an optional DRBD 8.4
>>> compatibility layer. The patches are grouped by topic. Some of them are
>>> large, because they replace most of a file.
>>>
>>> [...]
>>
>> Applied, thanks!
>>
> 
> Thanks Jens!
> 
> Just to make sure we're on the same page on how to proceed: can I
> infer from the naming scheme (for-7.5/drbd) that you plan to include
> this in the 7.5 merge window? Originally, I think the plan was to only
> let these patches sit in -next for a while so they could get some
> exposure, but I'm obviously also fine with it landing in 7.5 ;)

You can't infer anything from where that goes, I just wanted it to get
some exposure in linux-next. No current plans on including it, I'm going
to let bug reports and you guys drive when it should land.

> Second question that ties into the first point: do you want fixes as
> follow-up patches with Fixes: tags for the above, or should I continue
> to send respins (v6+) if any findings show up?

Either way is fine, I'd probably prefer follow-up patches for issues in
the committed series, and then when you do v6 at some point we can
replace the series wholesale with you having folded in the fixes.


-- 
Jens Axboe
