Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977085;
	b=Klnmrk6QWUP7lAIHHUEZ0nxGOAsWc3QiTHdwgv95vZZKRGBj2MFVYs3/mvG5wSUPkLI7
	 rBnbYirIXRDtl4NOJ0QhPYt253HQ9SQ4HCcCpFxvn0lTzyb08y2/J/s6yw8FXdcWSmt/5
	 EV4AdCBhEh84iosSTtHdVgJGyvl6KUXgvmhomg63bm+hla74rbA8d657IG5BKIKX8/wta
	 Yzy8+5YYOjpBDgUYeutQLQTZdTltX73O3n5MYhtjlcL2GNkAgg/ZcSqO84sZ51otIlgYP
	 LWMQd+wgV4/b9IXhH1d4lhbP4Ai4DhRO2yjq0EKbT+qSUz9KCDDsd1VWKH4vwKkG21A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977085;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=2hadIc3Mhc4utlM0wD1eS+mcvzZA3hiYEqxwFUFG4G8=;
	b=A1TnuA6Xe0xu4vmVQSvZDnwAkhyiAageDLoXCRsGn5MuKB1uMli7jOBLM633E5KP9YUd
	 9iXAo/JqpU4D55eIwTGVO0XeZdtIUYvkg77zcvbMHNfN+QtvJJE0x86uBtoi/HSH508eC
	 PgnFxAyGEN47oUTNxceo5KWiUE9AkQbjqsMbJ65UiXyEMsemY9NIFcG8IpmSDpkHgpbKI
	 zgQgXb+h9bKOeAby9chSEYGQF13DdMiuNNOYxtUuELay3lqtkNKHieF0I9yJYqypinUEw
	 g0pw+F36u5PJZRHZcaELcEOSESTHKNXA201uxqFXkgpngqZE64YBA1oAW5YLkjog8OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X+6cm3Bf;
	arc=none smtp.remote-ip=91.218.175.101
Received: from mta0.migadu.com (out-101.mta0.migadu.com [91.218.175.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACEF606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:18:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACEF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X+6cm3Bf
X-Envelope-To: linux-doc@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/uI1eZcGAvjdchE+YfbsNGyXwZRNvZZeDR4xIYrel8E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796977081; v=1; x=1797581881;
 b=X+6cm3Bf7ojpTVT4EPj+vZiPDwbARdWs/v5ctuV7iUKbSVXJEStYJBjYMbZcTGSO6p1u0DlF
 j4hpVJuvaGMg62V9DadrDY/+GNAa7EFDneezyTKg+ss6kL1Z3c2mktBi64cA8TVJpNeOum8jJJ6
 fHCPaa98m/5LO0uLw/Tc+DjU=
X-Envelope-To: linux-doc@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5e8587b5271e33de;
	Fri, 11 Dec 2026 08:18:01 +0000
X-Mizu-Trace-ID: 5e8587b5271e33de
X-Migadu-Flow: FLOW_OUT
Message-ID: <212ed6f2-fe7d-4bb8-80ad-ce961ba8d45a@linux.dev>
Date: Fri, 11 Dec 2026 16:17:31 +0800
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
Subject: Re: [PATCH RFC 1/2] Input: introduce MSC_UNICODE character events
To: Qingyan Li <soragoto@soragoto.io>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Dexuan Cui <decui@microsoft.com>,
 Harry Cutts <hcutts@chromium.org>, Peter Hutterer
 <peter.hutterer@who-t.net>, linux-input@vger.kernel.org,
 linux-doc@vger.kernel.org, zhanjun@uniontech.com, kernel@uniontech.com
References: <20261211-input-v1-0-f241b15db982@linux.dev>
 <20261211-input-v1-1-f241b15db982@linux.dev>
 <BN8PR14MB34416B72B81F9597093D0F7ED2532@BN8PR14MB3441.namprd14.prod.outlook.com>
Content-Language: en-US
From: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
In-Reply-To: <BN8PR14MB34416B72B81F9597093D0F7ED2532@BN8PR14MB3441.namprd14.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



在 2026/12/11 15:54, Qingyan Li 写道:
>> +  - Each event represents a separate submission, even if the same value
>> +    is reported consecutively. There is no release or autorepeat state.
>> +    Consumers interpret the value without applying a keyboard layout or
>> +    modifier state. The events are delivered only to input handlers,
>> +    not to the device's event callback.
> I've been thinking a bit more about the event semantics.
> 
> Consider two hypothetical input devices:
> 
> 1. A keyboard with over a million keys, each corresponding to a Unicode
> character.
> 
> 2. A stenotype machine producing resolved text, or a virtual machine
> receiving text input from its host.
> 
> Could we reduce the second case to the first by representing each
> character submission as a pair of press and release events?
> 
> This would preserve meaningful key states when the device provides
> them, while still allowing stateless character input to be represented
> using the same interface.
> 
> The reverse transformation, however, would lose information.
> 
> I wonder whether it would make sense to model Unicode input with
> press/release semantics (conceptually like an extended key space,
> without requiring the kernel to maintain a huge key state bitmap)
> rather than as stateless character submissions.

I think you're right. A programmable keyboard with a key mapped to
a Chinese character or a mathematical symbol is a good example.
I'd expect holding that key down to allow autorepeat, and userspace
should be able to handle combinations with modifiers as well.

The HID code already receives both press and release events, so
there's little reason to throw away the latter.

The remaining question is how to deal with SYN_DROPPED without
maintaining a large key state bitmap in the kernel.

thanks,
Cryolitia PukNgae
