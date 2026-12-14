Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239885;
	b=ibcS7LyJwpvoJgKCAFgxX9EvpwHv7iFXYkBEIOTQaVRUnThW0fZqzbmrNM6RmMzpK2JK
	 XE8/nM+1oZxNQPZF5OIuVEgKDyBdDF6NeudJa6F+hQIt4iCpvrCBMDeMoP8XLNmsOLTPJ
	 C5+LdHXxp8Ftvw+r9L7S+VG/ip1DQfWuidz9BBCzxbCGL3hhveqRxY86iAgtsN+OiwKaO
	 +GXCN72lx2nEcKkTDB51eYKrvSY7KWlXaEuwdnkPErVdrZXfhyaiiM4NmNe6mj64OelAc
	 x3k7TYCyTbMSURFU7TH5ShbjYHDKUvEFFmSwEzfQCO2rTfzlX+X0sw3A0zrS5KdzNPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
	b=ADGO7nAxISidf9bxlHNLuKVLN3AO0y2khbzblOwCLs8V5HDfnFM1Z+/UfAiEhQCFUx2/
	 V+aDa0PuETKXNQtkJtm1wSB4ZVnOy8ezeqIcP0neWHTa5sWb3jlG66QR+wCU5/ap5CGB0
	 XnaGC0B4GjO1yAZIqU8A5g0gkIT48Js1xMC6yMPLTeUazmx5O1qnim2BDT/9cFKgCCYCY
	 0vaQkOrYcamUxSc3ah3lBKxyXgJc/BwVs5Oew1tcjG5WLXJ9mMru0seIWs0bvONL3ZeL0
	 jQ0X42QJJYapZzICpzEcjV9CBO1eIg4GvLZmv2ASGRbWJwPkEo34lDaqzQye8aUoTkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45342606A6BE
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 09:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45342606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=aYs4Ytfm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2127236f8f.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 01:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797239883; x=1797844683; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=aYs4YtfmXVjJLkBgsB17sq8agnXmkOoXbYyJIu0OqvkJFayX3pthbmoUZdPudxgP1O
         VFYuzIbmub4KMgLghLKbstdJIDjVvQM4DLXH0OJX55ViXKQaQHUZA4Oufan5NoOoZcUu
         IZ1ujmryAMgwTOQHoTWvhJd2/LZoRqzWnCFnkwlthfcryZzWEYgf/GHzoXw+QFqdhDx5
         RX+R12XOqRPBiyKBGwiFkHsQrbYUX2cTrUoZIpMwFU1eUfTbdxP2OEQpY7q2VbUDa97r
         AgnP8DUTyM1Omm/G/Ka32Up0gA3RIcZTgKGCC8FAw2aAkcRvqFrPRA2mmE10Kov42aKN
         o6JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239883; x=1797844683;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHCqUbKNKj3Qtju1+Nvs1VP4H8Tt1dFgzWU4e2lQMek=;
        b=Z1pLbG2VUPYinXZOQ0evf/RxVnfDNezuWoTOOphA0OxPwgpIdKxLS6l/MQsMOj6kgW
         K4pSohztg+Q83AQL+PFeUhP+Wj90bpfFfvsuvg5WdKJo3WMnymLnAwIznHj1CtAWJYl7
         RZeTwA/6zlq80TOw7LB5vCILbKF9jONhmfMER27Gtdzl5ahBssHs3q+IBxAJLZQJxHgB
         wOYUDlmWYRJa0nNWr1/4itQhkLSkMk/1/Fw8YF8HoehdJThvUoKwTUZ8VtOM48LwbWZx
         5qalVIRDxJeJ/wDXvUhm4/4xLU8oFfBQrDQCpX8P99LGSooiWH2Z+XOeFWS4EFsH08l+
         BeOA==
X-Forwarded-Encrypted: i=1; AL+hErGym0v+SFQSztk7C2RLR9aaU1EM1Scp23rw+rIOt0v9Vd72B8jCQm8sf0V+ZSs6XeJGDPjWbbSSrZQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsa+HZfT0obWtw5AiwCPI/UnknR0/2ar0pmKBidUwT6ztEpbG/
	DvCRRNFCruhDa3k4KgtLZtODyzH7Efcm7i7XSKvwA20WISJHqVObQ6IkeItpl/uF6YI=
X-Gm-Gg: AZFdTZcbcdM9FlPlyJp1YYM7VOEex6wVkMCTUgbPlQ3gHHQpNF0D3/dNanUGV5egm10
	l1IISqCVvrVFjOY8uB8EUuUxx7b/cwcFF/bHm8G+Sh0mQOjNv+Ar+ctoMN91tyrFiWhxwF9W73C
	BOiAX6GQZDt4ZjNWGiemLt5V72n0qcZjncY82cH02tYmfZlgdl31Vjb7KCme3VPHYfRJmB0iE1U
	5NfNoJTq67Ztl36zIdfe6yNmRC0uWvDneZOOTZAByE2PvdyM7ge5fFrOTf77IQAokPd3wWg0pgX
	t7b5PqV2q5E15SSx3RikQdKaeTinBbCCigiahG1V86Yht1ICww6/klgVhtfRUO9yhKzAyCs8e2V
	TRMXP+Q38oek+GUzPECm9G9xKbgUH2VQIAGQJ9GCTBWwMBi7WtM23B4bRe0T3YWbrvxkX1jziJW
	MqWdoWfitSM/lXWf+k623PUcoALSqxBMA4aTC5afeZ4NvuL5z1BA76BtsDKOmMS1Y9OshlNLX6C
	bdDpN+fPpl656GBmsdn1iNaq5hxVm7XPip+Lo7T9279jYYp6D4B2v7aNJf9DogjS5jeFsaJL4BX
	nVzGsNIx8+c3c56qIh+Q
X-Received: by 2002:a05:6000:299c:20b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4e55aca4cc5mr6672796f8f.49.1797239882529;
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261738sm9121107f8f.52.2026.12.14.01.18.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:18:02 -0800 (PST)
Date: Mon, 14 Dec 2026 10:17:59 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>, printk@lists.linux.dev,
	kernel-team@meta.com, Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
 /proc/consoles
Message-ID: <ax-0R3_GTII-Jh9-@pathway>
References: <cover.1797013080.git.chris@chrisdown.name>
 <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>

On Fri 2026-12-11 13:34:17, Chris Down wrote:
> The current description doesn't say what CON_PRINTBUFFER does. The flag
> makes a console replay the existing printk backlog when it is
> registered, and register_console() clears it on the preferred console if
> a boot console was already registered, which is why p can be absent.
> Describe the behaviour instead.
> 
> Suggested-by: John Ogness <john.ogness@linutronix.de>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Reviewed-by: Petr Mladek <pmladek@suse.com>

Best Regards,
Petr
