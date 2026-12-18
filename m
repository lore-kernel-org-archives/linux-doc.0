Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611031;
	b=WkSeWPJGKQGkXbQPdy3GuuVqWBDSt2BuVOZO/UPDKWubyCgYRsg+rvqgYs9QBBiV7VDN
	 z1Nzrwo3NEcGzKRbvRswRlOmzgyGG85zr+H/+1fVe5Ql9tTGHLn04R7CLfxj9zBsRs4lV
	 YkIBHYUukFQ4eZdfvZaSXDTNxJeJjz1kNAgJXwjJw8nX2e1SEvcwQkLbTUB1H8RM37u5K
	 so7BM8AXINM7ikInTHncmEzakSKOFXGH2wN4amJg+1t6h8y4fIdwlxMmwM1WzBtp71diR
	 j0CQZT6Nuvftts5XvL2qsoOBT3RhEGKh2SyjXZ6zCdoiDNkDlWkxFPIG6Ow55Mc3DSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=hP7RxjJ8o3wKGguPobYUVC6OXNSv+w9FeQ7NBP6faCyDbt8pKlyfJMv7i74oA0BGak++
	 T//T1WwuWwsbsHiwoYQBzz6GcxatZQXe7S+7uptndHHJ6pMA/Mm/gSJZ+7YLqDMVgPBZv
	 o0eTO/KB8Q661MUQf1WUu7VKBCFfIzSkCeAS4Dfq4G3+AJB78mKmmO/2aUNnOjWJjB7w8
	 9eDPSpjVkWbGgR3MWmWchjd4MWFKBHomwaRUKkDCZfPLAZP7/QJa/SsLB4ACHrqGeeMxi
	 UpprEP4SL4JsYhrwfG4jIAFkx6iXm5JqIoVdQqDY+9ZGg8TeoMdeV79lt1c2JPuAI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.222.48
Received: from mail-ua1-f48.google.com (mail-ua1-f48.google.com [209.85.222.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35422606A690
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35422606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-ua1-f48.google.com with SMTP id a1e0cc1a2514c-990a39ba4fbso527352241.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 08:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=tGgYSCBLaCJp45XEyPIajbWO+LDNGzBAAreVekJegKNYaP6esvC80G4pUaVkjp3xyL
         VYH9yxtwla2KH8B1Bd78tqOID4l1MdBfekZC6t680bL0B5f6FVwjz2VeuyYb3rXrZZJV
         zHCvG0yjeAhChIQsdaX8tNDnlArOzm1OzgbqKUVhx9qdjOuyziUAfel4QlEvhKuawstN
         HMmfBRSQ8NEDY2greAYn38EKp+Efym2N+3qeiDH1RKKuq/RNzJAv1KjnnJ8pPNW8tE+X
         bkI/ujqSSmkEuvClSXNm3IVXVGKJEwYwEmBc3GzMoTwFEUlGwHmpQgOwajqlzxbjH9nQ
         ZzPQ==
X-Forwarded-Encrypted: i=1; AL+hErF5jXqRvy7/Z93/LqZgRadiKHuO8q4a0hRNDUPgXgUFT8HQde301cr8EEzpwnibtG0UjSPGUfBbBwo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFal1Vy0HSoUbf3lEdEameltgooPLf97q8jZCgkjmydjgg2JgCj
	9ZedFbyrst/YPpjMOK/v3YRhifkmObf/qrPGs/L9bpTtmbBDlT9PK0M9
X-Gm-Gg: AZFdTZdyCjxcLfLSxX9I3YdyEcoSNI+kO82qBv0WsEvZKqSmc/M2VshjpcObn4o4Hq3
	cgg18BR2VDsmp+P2Zwyme6OeOhIMO6b8R2roPJX6dPE3XTT8Ym+9mEPdm6pKeMbvswwJ3u+6dN2
	TWJ6ft2zDon9Wu1a49sIddRaJNo92IlyboKDfNIdBp9wcRVcI22DV5hrkJ3td2XJ6vnySd5602E
	RemSK6fUvddUIHVDrbDT7Wsg21/WoEnCtWhx07HDjmgfj4VhLHQcLuLqu1SOSKWwQdqaKjyhcOw
	aiE+uVaHXXYe2M5jkVKepLUQvubNoHceM5Y9OpLWJVddiExSs6gICki5rYjhgV9ZUr6ZhlgMyv4
	OGJrrboqa57f9yH3kBlffnL9/LAVuvykbZmpYTx0WEU1aQ5DtfVqoclGQTrDfvuswdf+n25JNrW
	a8tQEGxi9COaSQBPJcn6eVepKFHd1Um+Sv0dmp2/Y0uhv/dyvPoAfsefBFNsWYmiz/Pd8JYd9Kg
	9Xa2zcJzjv25PkvJ/wuhfaeVGY/VRZ0UnYNQGEFP0wp7irb6ykXqnBiDuyqVotZXJjagUMH8WYO
	DCZ2rWjs5HL4cLogw2nINYigRu+F1Sve07jp6pj6AVbTJjarVysazjs7LCC62KK13UROZV8ia/R
	5Q/ZoekLLOjbFqchfbMa+64qubfRyZX0EBuGvob+bAq3KeyWqwt4X7bk=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.
