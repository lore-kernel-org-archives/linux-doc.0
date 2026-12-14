Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282104;
	b=V4ZGbd6bKlU19W7byvkG7z2ey/IzhRcZaQzYyI663d9uSqoE7IdSJod4/fRCKaKHPcuK
	 n9UhLmdP+CK/GLxoRtCt7UdByeHSHOburRFUtSmA5Sl+oIMjOdKxQc66Y0+PO+NVDKNUy
	 Dohj4QyN55pCKcjGNMk0SOreOC+cihf5WcjXjeuJfMam8MwCpMIknBKgT7nJGviy51mEm
	 /EHpM7bQnBZ091cTB+BIXNgTzuidnp1KhLeWFlD7milVSP3c/6Gtt82lJ0g0EY5uvsjm/
	 WYc1eXI0pEyyURGzaB2d7aIY0Hokq1uhY7mz9J4wI65fNnl3mL0HgzhGrwRsX7X+Icw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
	b=h5Ou+2HSj5VKOD69GzTUidsGjrQmapipubPTHbYRp0gTYDpFTqtX33trUi6RlckBbvdp
	 UAK/v/p5JqC141opjA66D9wXmLsT64KfV14eqmdKmPpI08DO35zPMQXs5nTHVr/B9CmpN
	 z9YGVljv+cy+6DrqJGk81ZwoPOkAGxclTc4EchBv9lKQddXwxsk2glUN/MlML7vceIGXP
	 PI3hUa0UlIDrDPWIewQCnsKpNOkRZAJFD2l62uPhOHfpEzISaqbw7QBtV6G9RtagpX2tn
	 4H9LAGbECXzRPWQXAY7+onnfIxz9OaTL4KS3o0c3p9dS1q7xRdGM8XssH5n+B77Y2sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="fx/7MKkn";
	arc=none smtp.remote-ip=74.125.82.98
Received: from mail-dl1-f98.google.com (mail-dl1-f98.google.com [74.125.82.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41033606A321
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41033606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=fx/7MKkn
Received: by mail-dl1-f98.google.com with SMTP id a92af1059eb24-1b5d5f9938cso29903c88.1
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282103; x=1797886903; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
        b=fx/7MKknIyAIaSof1Gnhb2dfvLPuc7OXgDou9EtXzrHUzP9Uyvw3Nh7AdyNKgaCq8k
         mFKEIPC+qyYD5+IKOr8+ZuRKaOwpWECZojQpJUH8kTmrGghGC0otL96qyO/6G+VTTDjV
         jcvvsCyEopE3wnLF7SPeDQ96oMm1vmX1ozhfFoTqmUIm9TqGdPNcpVNhLqHXu1+PAtdx
         W/r+Q7oofUQAbDJ/aOGmE+n/m1B0gAnfLWqaCF7SMSxRKDCEeu+h+FgHrk95pvPbOk8p
         9R8CTSlSQKP/3EWuZ0zv9i4IRbWmVaZn7z+FqjqOmX3YOqFdymnHxi6yN1rwSfGboC4r
         iSBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282103; x=1797886903;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1byu9qOvQKrch6mpfeU+FE0TJsSYnb3xnNrwjlB5fk=;
        b=0UAZ4KWW0K4c6/+pms7D1C0TwPwQSo5JrVxZoBfdvsNG17G8ZXu7v2eT3H8fcYHElk
         rF8mYVPAwY9t/M2e+XS7GJBJRory4k9PAkHJfIOuhgRYy+eG+vMTYM0xbQh+wEQJSLIC
         ogJBDlOp2Q3CS2MPdpyNeXqvzH47xWlAf10+hK+sf0L1Gy47KATojJ4awrEzz16sx6/F
         SzmGxAy82o/L6QDbOoOWBksKWax/JI2RexmrlxGX2OPJ7VvqXVm3YTBtCvVKTRzqrd7X
         JqH6k9L6umHZQrlzX8O3IOonVKi/UDUuE0mq9Tx1AlnPjBE6liMPwwvWRrEBO1pubW89
         O8lg==
X-Forwarded-Encrypted: i=1; AL+hErGZL0cgAbXAIqt1IdqI6dRdGU0FVsCTk8aE319qgPxAamzZdu09IMZMJp++R6kmCR+uwKMML/WFxjU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlF+UBPKCovV+y1uHejoRNVo3EpZXr7Ab/UDVNY9kSYccTfd5V
	FROQDACEcvJ36zYjUJk3MhkKhN9reDbisv7nJpeTRq3zE+h75pq3U5ZxROl78JM6As+6JQ7AM3Z
	g+ChLfli4H4Prfj+TFio5G0UZO7msdd0Thj5q
X-Gm-Gg: AZFdTZfCyJ9uGtea695ykltY5KbxObqQPrvi72OHGn6ecy+Bj/OrKTaUHFV1KhcoiFn
	oQLp1JbN1canUBblt8NBnGUsx/Kp47ADxIGHrZtW4hrvcAbgwTT2KYI/Zox7RNDfvP3skPN+b8B
	RS2y35yHqLaO9qmemu3pqPO3+CGSjyQPKt26NU/qN4REzus5XxCt0l3cZJZpmZkz9Uja3C1syWH
	u9hjhblRbceDO0+CLQD1Upkq6lzhwRcmFQALilH+gP+CnG82XfD7ONtRrHPgyUQLnwYv3W9kGOL
	Fi8o1TgyU5i9TQFWROBurPJvk3/7O1UWzaRX4ihOCZulqoAsK3HpDbVydfZthGeoPpKC2+MwUJx
	dJuz3TL+spB4nrgHB5Zzx7PyOrnhSLYetyFwcieI=
X-Received: by 2002:a05:7300:7f9f:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-389f643ff62mr9379087eec.37.1797282102989;
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76ae556sm1038756eec.13.2026.12.14.13.01.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:42 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 3AC923417DC;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 18/23] NFS: start writeback when a write delegation
 is returned
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-18-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-18-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209143.3021263.14807579057421281637.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=597;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=ePVJ6A31aJaygDC7YRU0p70p5hryDuIOLflQS9BDubs=;
 b=dM+j3X3Br9M993P4siKGUkBT8HPnCbNyH82kkhJY/ozwpP2s0N6yOisq63TeY80O9xuNp+ni3
 ztT9ScO8bNLBRRQdc8uxI/pHS9+NbBJ1/5VSQXkc4RHI6I963SB2kit
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:24 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> CB_RECALL only kicks the state manager, which sends DELEGRETURN without
> touching the page cache, and since commit 4816fdadab9f ("NFSv4: Don't
> use synchronous delegation recall in exception handling") no
> asynchronous return waits for writeback. Data left dirty under the
> delegation then waits for the flusher, while another client can
> already open the file and read stale data.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
