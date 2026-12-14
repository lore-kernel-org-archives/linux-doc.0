Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282102;
	b=Ix2iYWIHMrdl2xC6f1WI42dx5t5avg81elpWNDNcQRawOoIDf+hhp8/fg4cISv8SW9h0
	 QoiKX3dkCZnyx5QgLSiEFXu1HELR5QBALpSrmqXcseIXEGO5M3TbbIyrmymf9u9lzHlAs
	 //Hz57motFa8TDD3HfxHet+89ldjigwMjJBufk1WWVaM04Uc5Ni0Q5rkHk3dEc6GwdtT0
	 yZ4zL6TQH/zCWUPzoT927jR6QONrZOXxKqBsm03gNjlZOMhX/Rrw2JjLwYXBaUDxweWIG
	 YEDanUoeMLZ2pqfhatoCg/s5TAyDV/5sCi2Uk8c8fBH+uV2FN7aLlOaZldMzl35vx5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
	b=PBd0CM1dm7Gwih69oh2f6Jzr7enP4rhghP1Y0M8NLplXXV17bgSziZgnMGNZNLPJKkDz
	 Xdo+qXaioE3dBoW2rDj+NfM7qYa2zrtEfuy6/LalOFosrAYChHLhbvBLSqqZbRBm458tz
	 i+ZrIAZx985FQm0hlvEmcfNRDq2+ut6R+zKirYZxSCQvqXw5E5HaD0cBCEqEP/MkdoTBh
	 gx0UcXClnz5T/eBySZAfxE87Sw/BlO3wapDKn0Eku6eFa6OK2a6TPwz2EHzcV4bGoggkP
	 PQaPm3GteaARXNVeNKaOJUP3diV+qfJe9+BudBUSfycF+Ixfsxf+/sQx07bBWD0CC2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=z3C6iQxg;
	arc=none smtp.remote-ip=209.85.210.97
Received: from mail-ot1-f97.google.com (mail-ot1-f97.google.com [209.85.210.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A1E6606A31F
	for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 21:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A1E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=z3C6iQxg
Received: by mail-ot1-f97.google.com with SMTP id 46e09a7af769-864b9327831so379353a34.3
        for <linux-doc@vger.kernel.org>; Mon, 14 Dec 2026 13:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282100; x=1797886900; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
        b=z3C6iQxg0TsZySoPeDlf4bMWCk3xA+SevsF9GBQOaBvqhw8FXH55gnjA+b3In6TNNx
         nw3LK6nEXv0vlG3/gRXTRqNnJlmP94JiUL0XQIolJSBmTmpOj+9K+WNvnm2au0p2To6j
         hS/mbYAkUHx11reCO48qaT8j6GR96X8KeVob4niTKXyYRvEO6nTw3jctyzW93YlzIzuR
         0VyKTQ4QzvJBxDZGERH/q7baXwyRu+pCtAC+5UvQ+DC5+xhdq73VLKyBuzbzK/pSgFEz
         3qVNOY+Vhwxq9UdKMW1A+Ixd2kTF/fZJ/RuEoX+EcOQNRw4kxq+z7xP6uQ8ZGSALKMuM
         p2aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282100; x=1797886900;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qjlyo39c62/k7s7hbj7bvRAXS3vHzJQ3tOXQ8otwXTo=;
        b=VmYg+n1zVuhsGN9AbwROs7ueSMGIOkTU9S8iP5CTJsYKkQKvHUmNWWFPKWJa7DyNH4
         KxDat/vTai7egL8QhBL41ptncI0+pRSTSuB5LYSRUf12MDXDDvSrr8Vy+ePT0wZ9qtll
         JpgzsMa23aevYlWXdoWHbAXCsu8NaZ/DGr36O/iqW2Nk/sewAbRlxH1z/XnlyRg7AA7m
         eWrtvkyEWOZdF65tm+6van6f16wL6eXIZD9k+kNRIq7bco2sLHvUrAGDVCT34JoGuLBN
         KpU019RK1/GO5mXY+oudE/8SZquzaZztZ6qfCB+uPkbniH15LORb8L46LgqQ6waACuFt
         ufzQ==
X-Forwarded-Encrypted: i=1; AL+hErEwKTff6+F9ZJRJqCTBjaNzKTU2mjLeCQ6oyaAAPKwURkAuF8EganOIX6E+1mW1caS4ZMu6lsJ2piE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q+cimV9NE5CEg3mNJVQIrX6nhz+d8ozPrOSVABdwJ/PUfXgvd
	E5/FYB4PCzqZwKkucHLxgeTtdJ2pcLGtmAVvOGxWOU9WbQzxYt+l1U73SjzZIfGlzx1eSYg8N0A
	1KW1Rf5x2a/RMDVTeIdMk/39pnY3QSrnR4UsO
X-Gm-Gg: AZFdTZcflS7Do69f5rdgddAX3iiVLvCjpoNsAhQa5iQItPZ55L7b9JkbC3SNKSMhLc0
	hfTyUJzhB+f74riVv2BdHl34k5wEId9at7Qkp5wkxiaJ1ZbHAIYdOUI5EyZlhmmmH34wSFY+o3C
	jXsvOcqSkYN8FU8EVBkWEyRKuvzabJw2OtwjUX55RoY8N+OX5SS2Of7yKr5Gj9KyCGU/gwZtTIT
	O2jTA5opCTeXp3If/ZvLyUwbyX627ZDZOQLIWuNR43tP9X98Us8qIjX3wSpQfh+BkMSfyycGFTn
	Q0r99bkDQYLVlwqjFY88c2o01b7T7H87ivr133gbBDzHMBUCaTpYehquQCW/cFz71eVBoDYYdov
	lEnP02ArqK0T1JVUw7erDp3HClPqBJ9nKSraqTuc=
X-Received: by 2002:a05:6820:60f:b0:703:38e7:c3e7 with SMTP id 006d021491bc7-71c6239c858mr7211842eaf.44.1797282099707;
        Mon, 14 Dec 2026 13:01:39 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 006d021491bc7-71c5daa8709sm92221eaf.13.2026.12.14.13.01.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id F3CB13401C9;
	Mon, 14 Dec 2026 13:01:38 -0800 (PST)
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
Subject: Re: [PATCH v2 01/23] NFSv4.2: keep the attribute barrier when
 applying a CLONE reply
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-1-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-1-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.8187600494044371008.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=602;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=Ove/mTVXAFEuaumgV+BCF3hjo755rTUEoKB08as76mw=;
 b=MDX5XdWkdYmXfqXLKVIJjlreeodc7cbjFnN+9ULt/v4vVBUjSqYOBTHCJ62dIqBcmJERYBrZm
 ZUkhz/9Y8aZDJdxP0ZfzlOFlZXUxSUMQpsph2wbSxVW0t0kOAE2vfyz
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:07 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Commit 23b9cf773211 ("NFS: stamp after the server's ctime following a
> CLONE") applies the CLONE reply with nfs_refresh_inode() instead of
> nfs_post_op_update_inode() when the client holds delegated timestamps,
> so that the reply's ctime doesn't overwrite the client's stamp. But
> nfs_post_op_update_inode() also sets an attribute barrier on the reply,
> and nfs_refresh_inode() doesn't.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
