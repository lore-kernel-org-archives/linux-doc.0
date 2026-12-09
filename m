Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834888;
	b=czeX90IjA1U1X+IlkOFuon+UJZfrC5xq5OoI6QPrLbyns/81Tj3escFPeGiA+h1Bkm3x
	 pgK5snEE+O2RHwEuvj79JVHE+ofQsNAxNtAi4snUE65eZQOBJ3+0qfMt92P1fVrjnr09D
	 857EJ1jOcGUaf+i1/NENfsCfc7ZXa+IUx7NOpHnYg2P0zaALiS1fZ0SBmmp0REEuu4JC/
	 Q9JauHyeuuex9Nj4RgxT+uTQiFK9wNHefWegYfcy+fSWYWRR3VRX5WKQvpbq64x0nsDN+
	 6QOJSb+2vowfZL6UwjQGp9gFgHi4P/WYtTvaAKG1zVmB4T5YF6+0nFYkJjCbFD8xrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834888;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=j64E9qRAJI3gsz3xPv7epQEFcVrPAGdz6a/LG3y3K/7NigSfIggX3cTV/XvtgXw+ANuU
	 DjJQTp9WQcP9H3b8PuxnOd+avU0Blo2Ivl1leaTDucspC+wK/mPBjgho/xx/S4QdKzN1Y
	 iwYRhbxoU7/YM9s8BWCsyxt6DETvIcxKmpbrPjMxRML5Lpi4bAXAlgEHlaRFnmbB5UT9g
	 B9nrdiuL4VL8O3JCJyf3rbVTrYMsvRvUpMlYgtDFDi96AcQ6vgJGPh3UqGgZXgjUCjBQ1
	 j0VzGhaI29cec3+4puJYh2SmDqSVQuepto4GPtro4RMUOIyMZbANYYRVFnNVNObliTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47150606A335
	for <linux-doc@vger.kernel.org>; Wed,  9 Dec 2026 16:48:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47150606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VAEoeGJ5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rtrxL2jj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796834888;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
	b=VAEoeGJ5uQihwUHKv5ctXUaXYTxySQy9RZnCNfngJYRf5pcyVE9noNXz2FepBr/s5I+eLw
	bxSks4RX3Uuhcu/zQHg8D94++0USNsrOJsq6ZRRTKOsLaThGWF9gDm3mUrF2mLSHNUbT1V
	In5LqHpec9+LR313rEPcPLSlIvqETR4=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-440-0bIFzyhUNJuPhort7i8KVA-1; Wed, 9 Dec 2026 16:48:05 +0000
X-MC-Unique: 0bIFzyhUNJuPhort7i8KVA-1
X-Mimecast-MFC-AGG-ID: 0bIFzyhUNJuPhort7i8KVA_1796834885
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93909014c85so272966885a.0
        for <linux-doc@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796834885; x=1797439685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=rtrxL2jjl2OyMgTkzCoKUpS9AgEA7NkPz9Jb+5+UVFBn6fpGatEkGZxZmeStKvjvpl
         e5RQRHBuCWEk97HgoZEeRW3DwFnJQUztjMcaVZhDI8GbGBmlO4hBD1BVqqsJe8MpeLmi
         BkaYFGW3UeU9PCyEEHB5+DeYwYO3vdd52bZmjzSbwsEXQzh9Vrvca1dGiJ5tcpf7EVc2
         vuX5Fspu+1ERe4iVTS5AYNPaPE/n/Ha6Uhvi0Y9HDcPzm74W4UJ6X/H/S3tg2wyGHr46
         bRJtd52j1qlrkJR+DlIgsyVyGy2pw0TkOzXO5DMO73yr2sY8gbq5JEZjvdcNoZ+yP1gs
         fCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834885; x=1797439685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1muEb9jZpNTo8dFO5JS6oCR4KfzMZPmYULWXwleLTfA=;
        b=mh87BGTnjlibfGt3Tu1rypizR5qSUk+mqb3h1pH2WJvfRG57tsTHctccfdgIclyZ93
         LMOxAtSmcUKPToKKcCq97Y94YaWxXTOuhJDMJASxURoGtDV24oC6O2wUJoD6BccG+lJq
         +Dwgcm53SDbokfqynZsz9crMBOFIKxIFczJnW3czMr749Rpwb/ZButH4eXWop2k1cRZZ
         x7NROfQ2jZ85kET0SfZ71oB/55sQnTa7K0qxpBqL/mYjjxKE/2nlKMusXfkxtVfZsyDB
         f824aWalmJ9KtHo81+xEPmmc7YfJb4LoyPC4rjZu10oKhiqimhjNHIZwiq9aBhrfDWoM
         P79g==
X-Forwarded-Encrypted: i=1; AL+hErEz1ZsX+54DKjW858oymJTbf8Bgd58nqRioJC9yuE8j1T1wna2wLE2RU/qQIbg7Irh94w8nU8QhDTE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SU5ZGoBOY394zm8qR+rPG6WhcVdKDN938aDh2OmgwJI7Ix1r1
	bva3kk8pA+bSrfzE+H6N+O2dsRvV5bCX5+LJUrdbWHWdlCDJBDNaGkx2t91NnyFZeyy/zeL/dzW
	E6v1QnGJ00nWGENzwriJ8f+cjWg3zw+RG0nDPwJySiB64i35LwELRFeGhLt9mbw==
X-Gm-Gg: AZFdTZdfJ82BDp10sMFfJs3cix3DQZne17G6pn5sV/ikRqXppv4oisbbnzHPCCXpRqF
	DZ2uT9uayvbXJmnPWtIiNMAQQqYA49oEuCdsDZ+QFGiyCSZcRyuGRAZrBYHq5+tjxPly+BMcPUP
	nAvHRCWXq8LSvN3XmGF7X5lVFmepZ/cfWdNxgqWyu4Yq+KmYsJYTre6ETwRrfPJ9YRP1YapB2gN
	hGOHm7KCI9b2OVfVX5Wd5Gx/pZkPNeDM+ztMT2QQOp5tiAjgzU0H73AhM6pbT+XGQmxDSwUAxTr
	1Q86f7/ID7zpLbSuO7trpPkP8M7CKTc/bm3+6ktI0vWWAVMtsxkfNUrSaCeRYy0uVDU3GPEiHV+
	RMMdizlyduCOIMvGc7lInRCzzOZtCUK6HPVA1C9E/KvrbTAPDQxQssVUI6vKGyW0lXd3poVs9Af
	wApZR3sn36quRq5uXB6Jyl23Zjsu6nmN5YwybhS4FLHM4gmZ4mKt9/1Wx293zf4hVrTLfgx+2gR
	D075Pf0+n+jrYd5v+Gmy7oOXJTjlr/6Muc+dXCT2pHr1lU4oQi7
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540444985a.62.1796834885073;
        Wed, 09 Dec 2026 08:48:05 -0800 (PST)
X-Received: by 2002:a05:620a:6606:b0:93f:334e:df21 with SMTP id af79cd13be357-94ac2f66da3mr540439285a.62.1796834884562;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43ebecesm219439385a.13.2026.12.09.08.48.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 0/2] ceph: add compression_hint mount option
Date: Wed,  9 Dec 2026 16:48:00 +0000
Message-Id: <20261209164800.2765796-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
References: <1796267904.6B10DF80.000.4jg0FX1Yylz4cZV@fangwg01>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Acked-by: Alex Markuze <amarkuze@redhat.com>
