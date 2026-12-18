Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615873;
	b=NIthTpS4NArPh1n9CoTksrXMXLH/Lif//7CBiF0uosDd8HkPpgrcKJ+bnEfo5pqUrU5W
	 n6mhmkbfNt744GcsxWtka1kn56k0ffxqSYnhehgma8mgvfO9K1RfSc/B2xRXqf00O0Exs
	 pmahLrhGEdnhvadSk0rIAqGSB9lDfVSaR13g8GneS30dJ2pcD1k/wjockf2HWGICwixXC
	 82ju8guZkvbq3M5FkLrjOAX+vQfmJDqpv5kM820zKX6ASjgTZR8CjGJ3i8m6SBDZftvX/
	 K66YkAr/BpZC+Shm9kZEViq20lHaO3hiOnZWQ/0vw4pmrEM/h8aGhxuWsvunwEs/8yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
	b=V+oCjHEdkKm1FsHx7+08nOMRU7dCOvxKFTSsSKn/Hs1l3HV5mfjJFnhu/R1osnFp5pdt
	 hFpA1vimObmytQEEUi/QrHBzfbY70gawK+qolHbZc9WOsYqQXWZsxRcigqnx97wABd7Wi
	 1FyU01ykZKwbTS+cr7FEWZr/AEdi16m6K6FxlM9ZvcbU4sK/5Vwq97jxgeZgy0OTk0L6f
	 M7/VN17wCP2hBAzxmLzPXPlvzv1rhKu7ThRRk+f8R1GO9w76soDTZFvr2gf8sYs1lS/0V
	 KTRUiuKpAGzPjve0c4SIjpvq1GFg/Z3QNON4zjb7mS4MtJyhHPJGzhWldXsK4RiSd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=sdxbhr3G;
	arc=none smtp.remote-ip=209.85.215.225
Received: from mail-pg1-f225.google.com (mail-pg1-f225.google.com [209.85.215.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35153606A32D
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35153606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=sdxbhr3G
Received: by mail-pg1-f225.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1025374a12.3
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615872; x=1798220672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
        b=sdxbhr3GUNQC36WIAjmsknuVKR3tCCqrOVKNTYvEznEyguXzIJ8AbsqgvQRZZ+mK62
         uryJrVOGBzmsbAiERPnxvF6DeslowCRD3D8WiWujUeUSQ2VGHiG2cu0Ip/UMRWAwn0Ol
         HpA8ZbwJ6LZg63a6nnD4G0efiyafySVRZhQx+oBS9BkgpITesDQm/oIrG1RLkrlZZK6b
         8eu+5jPdDGAFm4n89w1d3oHf2U1+L0ip+mj88d0H6PJKhn46wH4kE+xQdOpVo3g/jPZJ
         UXXC6A2s2kfL2+tRGj92VwdEGw3UMWRqZIWNpuCke9EItUpgfsdBxz3UFO5vhwn7I/UC
         Vlpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615872; x=1798220672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TGUEzFalzgj8p0M28IfJ77ec9213Hh7CuOMFDgQtdUc=;
        b=abUOOlhcRgDoujqixG5KOxYOjr18+XmbIAbrNs/x8UbYUJ5oAM6sm4RW2XbkMcxdVt
         e8pUAhcRJvG+kU2NRxvIzYp0xHgm5n21iNuwYz0AaooRWe6zoNsNsphyPncwdEx1GU7R
         0kHIxA/YyoyGY687nOEz5O0QUrWg5BjxIvU7IZrA4v/vXlpBalLRMm0H1PuY5aLq0QJh
         Z/tx9mNnaFWy0VdajdR1V24wSy5la5kaT8evgwHFYKVLY9MOz0IVfdsK9Ede9X+h+Z45
         mhLpKYI4TAk2DFOgR4cdY3fl9z7Af8P3PY1CwbTWa/LPYW67W3MuvrtONGl4FALjrkGz
         InsA==
X-Forwarded-Encrypted: i=1; AL+hErF0LPNupEL2YvKu1yPwc+qLQ5PssUl3w+kiT3LJtGGa5NdViid7isSP3VkCWvcoNoufEfap1SjMaF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6iaPJ31RZbys3mYgNGOdQdwfDRbhwkW+84j9iTD+e5rD/gq7l
	A5w+lOQuPFYzSPf/T7glYUN7HFbE6cGBjeyBC/ZHFoJ0z7/CKDNKA1Dxag0Pzo25n7a1sGSB99A
	DaphSzKAMv8NWXnHC68WGXF4bjtfeTjn5JTW5
X-Gm-Gg: AZFdTZcOonyvWX0/u+eKYsDHvilMSquABXtHTbCw4HUar4Z+n/ukPkeW0zEw/1Zoeny
	xH2m7W4eX+CYmZt0RgHADOun/h4eoVc8BrvSnNDWpHYNXDMhCYmfFwhYQinte8IQCiOs0yxXXTl
	HeoiQbKAXgxeHQyyvRdVhVk0M5TEMUXFgHrdBE8NVSwaqP8qFt4uYebtD1aukYRZign9x/x0E6K
	99BkKSKFd7W0Qpggm6oQVvS6OXnD1R8gUeRuoEmnec2GybwnN1CIbu1w0A6R359ZFudW7iKL4g/
	cOAalH9R3O/mK6H745cO4GcbRDS/bUApNtlkOfvcR65WROmt7K12bUxY6MnvHVWEYA1IMgYnJf8
	qRDVILRNnKp2Kx0MLdqMjE3qH3wLFSGYLDrtpRg2mulpYREbEPg==
X-Received: by 2002:a17:90b:39a5:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b98f6ad5d7mr2354838a91.37.1797615872440;
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b98910dea7sm549640a91.0.2026.12.18.09.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 9E663340213;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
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
Subject: Re: [PATCH v3 04/26] NFS: move write congestion state to struct
 nfs_client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-4-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-4-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583895.1466430.10325004154898303589.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=784;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=71+YQ9E1FZvZTHp55fo7kPLvOtlyuX+NVKlMlf9K5c4=;
 b=f5tjv7xqpWQ8xz6xgj6mvg1nf1pWUKvsrUvRK3RJtJdf4twpegjiwOWY3SwBMiJKTN/smRLSv
 sIaciKyECDFBGQ/qZNLlKYRPFh8ehRmdlNU57y6PIqjFXER4KkYS7r6
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 18 Dec 2026 07:46:13 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> The write congestion count, flag and waitqueue live in struct
> nfs_server, one per superblock. Two mounts of the same server get
> separate nfs_server structs that share one nfs_client and one RPC
> transport, yet each gets a full nfs_congestion_kb budget, so the
> effective limit on a server grows with the number of mounts.
> 
> Move the state into a struct nfs_write_congestion embedded in struct
> nfs_client, so that every mount sharing a client shares the budget.
> This also gives pNFS data server clients a place for their own state,
> which a later patch uses.
> 
> [...]

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
