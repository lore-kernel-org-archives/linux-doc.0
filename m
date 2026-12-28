Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499771;
	b=3adI70VUdQddnmOkDM94lIFFpyRWMnGJdgZ0NTraJBaAvby/g4yUdlOzVNW7dgsBZC9t
	 FwBy/fjn+/dMiknbcJ0Rwq/x5Jk5dznJtOGTwY5LTe1G0sPzGOswexCs5Io+9sZfuz4ys
	 8vB69rw+g5nDwDxSkBzBfyBKG8Rayy4nHELDo5rTY2DO8LIit65IJVLws+2TaFtjP373V
	 lPdg6N3IrPLTY6AE2vLmFlbr39S7xeGeG9xYFoB37njY63PFqrWZbKX9dUTUi5V/HG9E6
	 6of+GuHCo+yrqKmXf9qHZ1DxNwgqakrmHu4kBkUeJl5wlD8QVQxA5lvppI+WuTZnTdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
	b=mG9W5YF30qX2P97po8QXf6OSN8tO1ouLCErlUvVXy54DOeMm1K+haCrTxIBVNzNbE04Y
	 v/ctLW9b2WPAQWSeq+ICZyIYAonsSq2I941la33dOUFX60snRpHyr2r3Ma+fq1gmtZlkT
	 DUjvFpW0pkYr/Nn6iTHFx3YGAtDyyEiWrzWF06WosOBJi7AKwdS1McoLRM4WI7eA42tIs
	 qnT/nJsWE6FHw03WO0rgEHZVB/zBqzgXc+brvyxAtJ56YjW1UDwguRaFilaX4x20EzbT3
	 k5G5ZdZBN/lq3jDOPD+LSG9srq0vM+in5Qf0BMgH4r3ZAqI0iU/W7sINmDkfiuQyviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Hc3KoKDg;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA41E606A330
	for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 23:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA41E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=Hc3KoKDg
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8686f509cc1so170321a34.0
        for <linux-doc@vger.kernel.org>; Mon, 28 Dec 2026 15:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798499770; x=1799104570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
        b=Hc3KoKDgPoE3v5rE2quItevDyKk5cLynsJBprX3gm0A9wiPLJlSTILL8JrdP+86BC3
         5ubRHJIQGZHBoL4uzceJsgMd7NBjOrbPe0r/suIOv8IOnidseidgH5Y9CgpyAIBQVnzI
         X8pE9LyJNXjRYxKdJst0zwG02iE887nkmEwgE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499770; x=1799104570;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VBhUS+IH4a8KP3syfv03cvn2tw5HAT3Z+1OwiG7NyAY=;
        b=ArnBXdoUzFl0gwkdWvW70DjqnhdFfYj5rStgXYnoOv39+ik/TT/Ut8/nyg1nWxFyDR
         U6RB/Lg+xIeoQijDAcWDq1LWZ+KZ3u+hpS7oKjUGlq7W90upkZYG/wQBGNovoPupUaD/
         OE06Ebo3cUxUug7vCWOOzaE4Jp/9LZS3Q/hYhimvP905DIi+vwHMTA+EBGyTTQWsUXef
         kJBjjPM6QItoecDNLvcp8Q8Q4G2lt+tcYudGqIraUlS/EXQf6xoxtkepVZwiM9laeHVM
         XxkqukI9r2Sf/Pfr6xeQLzlhJo6gJ376wJV9UxQFFnpccAYYH7nzIpTekGZc+vVucgVR
         8Tvg==
X-Forwarded-Encrypted: i=1; AL+hErFwS8C7dMHIPJwu2lcTpVIILPSqxqMgX1I1x/NytG+gmzrWZt3t5j+cz54dJxjbynnxGZUDWByHDbo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBb3jpqgJZNf+uNwErxo4yl3xIDixsCjJ6EU1O60qM1Qrrq+7N
	dFew2gcprBVnpWUxILFycpxb2hizqCe36QfR6zf1/ydgJ/R6nlvPuYCWHZhfdCLYhvgSSoSxesH
	8429q4hY=
X-Gm-Gg: AZFdTZeJ/Y8us028zKtPEtKAqQqPlYqUXDlJiPUgo2eRMdZZIwWXDFa+61YIM6NyYd3
	hXIympPgIn3CNUNxk5KMTupNcunDnSBnXg4EGnjweerNEo4CS1bMEZWUZtj7OpE3+v/07iO9oSA
	7XsS7uKDFwwlPeG+9vvC0ZuPvQkotohq5h8gxpG+7lN5/OK/j1Js2qcWkag/yjKt/P1oaFO9JOl
	YjFw0LleNeUIJv4RspR0jT9xiKfm8C2BV4CsN6/lPoos9q7Z8OL2EQ/3mrFAx/zopjfsdHWmGwo
	BMEClpOCgOwc+3MtY/BIm0b42vO9vHGZJNo3wLw3es9YcShPz35JemcfP9kOr9gtg5pzdikU9ke
	TzHX71O4yJ4dTsebPojrDuV1SFynBa61VAmGdXgtMSI9OT7CnwVrVEwOE9S38cqmRxkVf2gmabf
	/npfmsIK6bw/FrvxNkeBLoxpR+q0jckkcw2AvH+nVbiOwWH7TftnOe6WN1kpQRuhWDgRxKGzEWf
	LBg8/5hQUb5z+JrKY4iWd1B6TUEfUVOdw8qk5XjsA1PIex84SFD2F/LVOsQznHbBjeYLleosQl6
	hC9zkveDYs3GdosVzrH71JDZ2t/7yWF3FW2McILJL3362atXfUs8NMUUuEzD
X-Received: by 2002:a05:6830:440d:b0:868:5a47:2665 with SMTP id 46e09a7af769-8685a472b03mr4416890a34.11.1798499769733;
        Mon, 28 Dec 2026 15:16:09 -0800 (PST)
Received: from [192.168.1.128] ([38.15.57.99])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm29367260a34.3.2026.12.28.15.16.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 15:16:09 -0800 (PST)
Message-ID: <fa3df368-bc38-4df4-953d-3aecc48086dd@linuxfoundation.org>
Date: Mon, 28 Dec 2026 16:16:06 -0700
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
Subject: Re: Acceptance criteria for documentation translations
To: Linus Torvalds <torvalds@linux-foundation.org>,
 Jonathan Corbet <corbet@lwn.net>
Cc: ksummit@lists.linux.dev, linux-doc@vger.kernel.org,
 Konstantin Ryabitsev <mricon@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <87jykt5gxw.fsf@trenco.lwn.net>
 <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Content-Language: en-US
From: Shuah Khan <skhan@linuxfoundation.org>
In-Reply-To: <CAHk-=whitYciZP__acsGft4ofZQQYQuSzt=MVwVHZgEtwwNqEA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 12:56, Linus Torvalds wrote:
> On Mon, 28 Dec 2026 at 11:44, Jonathan Corbet <corbet@lwn.net> wrote:
>>
>> Whether these new translations should be accepted, though, is not
>> entirely obvious to me.  A translation effort that brings together a
>> community that works to create high-quality documents using consistent
>> terminology in the target language brings value to the kernel.  Somebody
>> who just uses an LLM to crank out a bunch of text in a different
>> language brings little that cannot be had by anybody with a web browser
>> now.  That kind of translation just seems like a way to fill
>> Documentation/ with low-quality text that quickly goes obsolete.
> 
> Yes. I think in the current situation, we could actually go further -
> it would actually be a lot better to set up some kind of "automated
> translation" tree instead of having _any_ translations in the kernel
> and have it also exposed.
> 
> I'm not suggesting everybody would translate into their own language
> on their own - even though google will typically do it for you -
> because obviously that would be very wasteful and not everybody would
> have the resources to do a good translation anyway, but it feels
> actively silly to have multiple translations in the kernel sources at
> all given how good machine translation has become.
> 
> Adding Konstantin because docs.kernel.org would be the obvious place
> for it, and already has that language selector - but it would just be
> done slightly differently in the backend.
> 
> Creating a git tree of automated translations of our docs - perhaps by
> language, so that people could get only the version *they* care about
> and have them offline - and is incrementally updated every release
> would not seem to be overly complicated or necessarily need tons of
> token resources.

A timely thread. We have documentation in other places in the tree,
e.g: cpupower manpages tools/power/cpupower/man

I have accepted translations in the past after they have been reviewed
by native speakers. I have a patch sitting in my Inbox that adds yet
another translation. Would it make sense to expand this approach to
documentation spread across the tree?

thanks,
-- Shuah
