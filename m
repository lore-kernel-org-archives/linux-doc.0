Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326454;
	b=3u4YAq/2lhqkw0sJOzR0H6+Qz4E3CD3Tle7GTIuakMTAYGv2LiIyU2FJuuiPbPZSx4G8
	 A0GbBHUxqvt/jBQECUl+nc0EKLsnMgErT69rTAVHnn//sx7lisYJ9E4smXNkDgdIKWRxA
	 8TIfGh4ByUKRSM2CPTFi1x4/kMAm2xHO6EyB4vhHovUrZUYj+4wJh0u57ZZeL34a5OVzW
	 4mmX9ZgncElV7poY8O1RGdusShAL0EOwwPJdrmeL1DBOF9mpi+e4NLwT/HZa0HXg6jewi
	 VjAniYtpmkPb9LvnycJK9MXF5NGZ+HCiwwpvZLVcKUafbRSjbvjJnC9Fgepsy7PWsrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
	b=Jhxv6HSjHNEX4SEKnB+BaPgRNOyRVeW9AeElOo5kl72OHYAMx9zxKcJIL3NAsmAIfPHa
	 KHWwYTLJPu9Y2ztrkHUSl7hk8A6UfORd7bEFbWJJie9WScZu0QwclBxGF1y1uJza6PY24
	 s2kJ2XbC9z2wr572rCzxHwL8FaoXcaY92DPGh25VCZovVc6fx01Bxu7gd0iR2ce5lUiVx
	 KzEu6cQw4qhkkT7yXCZj8Y7/mrv1xm76J9P8H3ZdTL1Au7Hksiat6Hh+eIYd7uT5Xys+7
	 F2Jxqk9NZEetPMzu9P2L5i80b246kfn6Zcd4nzM0VlpDm5NvpuHfR+uBzNUh+yrUStw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sebastiandrazsky.com;
	spf=pass smtp.mailfrom=sebastiandrazsky.com;
	dkim=pass header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Nh0UywBp;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7F55606A31F
	for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 23:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7F55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sebastiandrazsky.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sebastiandrazsky.com header.i=@sebastiandrazsky.com header.a=rsa-sha256 header.s=google header.b=Nh0UywBp
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1699860f8f.3
        for <linux-doc@vger.kernel.org>; Sat, 26 Dec 2026 15:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sebastiandrazsky.com; s=google; t=1798326452; x=1798931252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
        b=Nh0UywBp2eeZXt9eKr/B3WdI6WFzr53ab90cqTBdo/kGjYCn8adMAn6cW3lCE8miD7
         zfpoH8n2N8lAG9UVzEtC20VuVulYq0Z1Ej8DKjSxPUrviN/KuM/hum4hD9B+5hG7hl2O
         t2/fhmOXeNYpHLkyLbqUTJwSKwC7nCxORPCjZ8sCsfHa/mv+EW4Rw13SbXDLw4+ei689
         NFAUlpcPTRqA7g3TUWZSClsGlZ/cdVSagixqM2WNEX/TMwJmWYiSDnU0V6kjEzg01beB
         dxIZJ8yu7Jwl4J580P+tPKfGI8Wws0MhpERRo9h1V8Mdfe665dkmhT+yQVJMu/hs4l63
         F5VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326452; x=1798931252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oDUCwuZbSxHRgYEFAGY9g5ni8/zlMJkTzXtpWbMcNko=;
        b=ypkEELp5mJhmk2eEBAs7wkpoDLRJ2hKrUYnb88DUwt71w83VI2W55k/4WPtd4k5EKA
         iVPg9S81V+WCHI13+ZZ+qBlHvjMmsJVFSdyfJz0PVlqDbEisKS5vk19PNKRZFxAY+uwE
         Uq3vzZNToryiXYbJRAE9PPPpEmCEL0/sLFum5tB+BRD1LnKwdL//+YjV/jjBUlPNsiFn
         /T5ajeDwWM0UN1aUIL6M2kW45t5vpNLwC2LqjGq0lGw3yyqjPbhg0PS6fIxtevYW/fak
         VBRaYrCLF6Gr5t/TIvUfITK6ipU4RX1tfFHIs+YTiBqD3pXv7dqRprd0bODG5abYpUQ3
         R68Q==
X-Forwarded-Encrypted: i=1; AL+hErG8BCSaH7RzqXdwIyld6VVvqO1EL/8TXQBB/Y/unXr8RhLUl00v5YF/VUHdWKuvyVjIDPIwZGoXBPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGF9UQr6OOmHRNJLcb3Gjy8nq1xppnHv1NTANd0KqgZoSEkzZTu
	Zd0GXGdqnW5fMUrrQoqYB4nKzGE+qNk32EhwFswyCEvQdeoeZqoKZ78oxznVeZlFpw+r
X-Gm-Gg: AZFdTZdjWAGSRZbXxHfo7E0aSrC0Yp4auPfDjoT9Cv10Nw8ERCX1XsmdOWQhybMEAzP
	66MC5UtWbNPBXYriFpN+UajAmG6LTIGU8c6EWq9v3ZL92yfkkRHI/lPNHvmgyDB+UeUKxD46hsB
	DcwuYGa/TJ9O7lCX/NbUxwCGNT0s7prkaT0Y3CIkkl44+ViYqgm2fue9Er55nlelE3fLk3Mp0dx
	PSAuiunk4Z+4akCDT8h8C9mFTyvCkkWpWF+WCh1QtA7Ue1nqL5mJ3JpYV4UUys+xwxE9ILMo/Km
	xv0k32DdvTlqSfjLOSdMFX2FpW/+5g44DJNvYlZRskT7wHjpUhAzEF1LUgeQfuoK9osLyeJPqCe
	+EhRfCpbvcBwxMLm1o6m4nV/gHB9jADl9SDJaiZ3nQe4X4ToU+DzpVBjSDcUOzbskKBU4v57n5X
	l8in6gYAMcmOijObbO1jJtxYU3ZEe023dvmyeCqaem/rg+0nOUPWrS8KB+HrvWLpcq/AZVOxn56
	Kozv5mc8iLcwGwmd6d3NkDSc1umRUvYunadAcWNizVJ0bD5a7xekdDWInhwJXaEnXG0mCGNExCN
	Jja8Q5qqbFcYCmmY4g5LPC6zz2LScNZ0e4lE0g71Q3KMgn8QItOoMcMYBdhU4Q/w2/SHscetroM
	VIuUEEICd9+7pDSIJbMXYJzdyeye3TY63luk2HpctB0fzrZ7104ZzeHfC8ukMWc1iEvxpERvn2s
	q2ZoD+cchXwTFCB7fXRmka7t+devtLNN14BYooH0GtyUA57O4XaDnkmnegjagETs488Y3YzJ7WW
	Nsd8vjWxay7jOat684npgskrQFKJcAU1IEGDKDsGklKI6ww
X-Received: by 2002:a5d:5f83:0:b0:4eb:b329:ea72 with SMTP id ffacd0b85a97d-4f00ddf4d7fmr27441108f8f.21.1798326452169;
        Sat, 26 Dec 2026 15:07:32 -0800 (PST)
Received: from localhost.localdomain (h082218055176.host.wavenet.at. [82.218.55.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm35564898f8f.54.2026.12.26.15.07.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 15:07:31 -0800 (PST)
From: Sebastian Drazsky <sebastian@sebastiandrazsky.com>
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	martin.lau@kernel.org,
	mason@kernel.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH bpf-next v2 15/15] bpf, docs: Describe the length of the packet in the equations
Date: Sun, 27 Dec 2026 00:07:28 +0100
Message-ID: <20261226230728.42052-1-sebastian@sebastiandrazsky.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <0a976276ba7dddc61b5276e1808e76636764fa843ca5fda423cb53432223890f@mail.kernel.org>
References: <20261226132126.95296-1-sebastian@sebastiandrazsky.com> <20261226132126.95296-16-sebastian@sebastiandrazsky.com> <0a976276ba7dddc61b5276e1808e76636764fa843ca5fda423cb53432223890f@mail.kernel.org>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sat, 26 Dec 2026, bot+bpf-ci@kernel.org wrote:
> Is this limit unconditional?  bpf_pkt_len_is_tracked() only tracks the
> length when one allocation cannot exceed MAX_PKT_LEN:

It is not, and the text should say so. The code is right: if the length is
not tracked, nothing relies on the limit. v3 will add this to the paragraph:

	If ``KMALLOC_MAX_SIZE`` is above 2^29, a packet can be longer, and
	the verifier does not track the length.

The table "Other limits" has the same gap, and v3 will correct it too.
