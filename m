Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648792;
	b=gW2cxQsHrJ347PwWH0FX7w4Somn68X79Wb1LKV+KHn+WSrduheBvYmrytAM2ND6dHeB/
	 8h6ZF01nTedsB8tqzrTZOLDJCCp/deGe82vQIpwAbSisPrg33zIbe9CGNTfoQVtAWGANN
	 OBPwXTZ6CuRTKeLaUa9kOYmx00f8B1WnUQ7/yUTb9tj3+5/w4YLeF9XIbsAS/b7wOT7sr
	 eETjzcuwWIV3OioQMCSJojY0LuYzcTDxrmcvZ+JkIEJYt8cDIquzuGsLErjJxi+Rz20sx
	 PnvnPmTeF1OrzGlWI6UpagGwD1S0FrnEv7L5rSLV/X95lVdV2BOx7lRLb9pYc2rdCTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648792;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=oF1Q/eZVWFv32MwdnmPfRvkWAmWB400yf66szCTL7ow=;
	b=U6oOl1AF1bQIA/81bwBU28dZn2WSLyd4VxBNhNukUeidl6aZHiLeJ0LesJIY6pLa6dkK
	 G7FN3zbSvKokAVmao2WDNaiMJgjALlgUybe7p7nkS73Ekzh2bUH2MuXNdVDOm3VbfoZrT
	 redvQzRiPKIvPOdzaDn+XaoAXFQDHhnYe/Nf5yaw4te6Mhqriii2a1XtF7NPsI9AJqkhP
	 DBRxBL3IXZiPrI2/S2VDxcMEVXmhGbLIZTOVHLLOklCMo8Zd6PHUjeiCAz+NyFZ9lxKSe
	 TQSN9dMIYutr/R4G1Ok7/++O5wrQnMKso48ZXFSLahQU1cYtgzQ394HwE/PQhrVQ1qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b="FNluD/X8";
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB04606A31F
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 13:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=FNluD/X8
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=D1pooTxqyYkhI/boAZ8yux13+ZdYZjC9h4YD2vhX4QA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796648789; v=1; x=1797253589;
 b=FNluD/X8+g6X8dm6munkfbhvW1+yg05TABNYyiK/VKMxQ4IwSeZioImZdpm2LuzlIKycUIRb
 6TXmHUGw8GNI3KZrs30H73In9gHjigBNFZ1EY4ZlQiEQaSNnBdFrkiCzAYzXopXadjtjOyCkfj/
 vW5iqjpDTEwzv4e+T9Ve3WkeYpuziwKMLBojzT6OMgGw2Spff/BxtXKAayiB5lihNM7yQIGOaKA
 lAIwyGG2OPuZEGhWmiIdabUANj2z7cTHXwGBuSjyCgTx8UjUF0EKg1zXi/1wXD5M2pkejEYpZ5J
 6nCovcGaAYmPrkQ/omxo4xvWSqbKGY3goJuHH19TkpJkw==
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c0e57f45a8c80769;
	Mon, 07 Dec 2026 13:06:29 +0000
X-Mizu-Trace-ID: c0e57f45a8c80769
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 21:06:25 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Bruce Song <xiongwei.song@linux.dev>
Cc: Boqun Feng <boqun@kernel.org>, alexs@kernel.org, si.yanteng@linux.dev,
	dzm91@hust.edu.cn, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org, paulmck@kernel.org,
	linux-doc@vger.kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] docs/zh_CN: Add RCU/whatisRCU.rst Chinese
 translation
Message-ID: <axavUfM1wwneirw5@wyuan.org>
References: <20261126132802.6627-1-xiongwei.song@linux.dev>
 <20261126132802.6627-3-xiongwei.song@linux.dev>
 <axL7XucP1RB7eOAR@tardis.local>
 <f604be9c-829c-403c-a6de-53bbbf4a7da4@linux.dev>
 <axZaronCRlHyYms3@wyuan.org>
 <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b52d9a07-0781-4d8a-a849-2654abd11b5d@linux.dev>

On Mon, Dec 07, 2026 at 08:57:56PM +0800, Bruce Song wrote:

> > By the way, please remove the following part below while at it, see
> > commit 644fa4ac4115 ("docs/zh_CN: remove Translator field in header
> > template") as per guidance from Jon Corbet.
> 
> Thank you for sharing this. But I can't find the commit number from
> upstream, am I missing somthing?

Ah, it's temporarily only in Alex's tree now:

https://git.kernel.org/pub/scm/linux/kernel/git/alexs/linux.git/commit/?h=docs-next&id=644fa4ac41156cd9724363974bd96f8040dbdd67

We try to make the Chinese-doc related work be based on Alex's tree,
to prevent conflicts. Because we usually pass them to Jon Corbet every
merge window. So there's some delay compared with mainline, but I think
linux-next would include those newly added commits in Alex's tree
regularly.

> > | +:翻译:
> > | +
> > | + 宋雄微 Xiongwei Song <xiongwei.song@linux.dev>
> > | +
> > | +:校译:
> > 
> > And it seems that Sashiko has a few comments. Although I only took a
> > quick look, it doesn't seem to be any major issue. So maybe we could
> > just ignore..
> > 
> > https://sashiko.dev/#/patchset/20261126132802.6627-1-xiongwei.song%40linux.dev
> 
> Yes, looks not so important comments in it. I will ignore.

Alright,

Thanks.
