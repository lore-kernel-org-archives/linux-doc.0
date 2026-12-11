Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952822;
	b=ewf2uMAS3zLmx1DDfpiMIO3CRr60TsJmAj+pibvSkSN8GxQdrgb0HVKMvrMsB5wFRBHl
	 tE/s8nOM3rDwsP/j3A5F80DwOoeplIOS+pOy2c+U/IFMPymYTZC3M4uEtd5amXBQ9eyY0
	 l8F9pCCFpKvtSGiqGQ/MTte1X+0K4PK6DKIx3ZST/AeqnrxzI/9er2tpaFNkuk0RMT4cE
	 FT5CZDN7oaKT3QFLdWjxL3Yx20R48OKwChSyCoAWoGHFgFgu8MLhtXcqqr3pgZph0m0NS
	 YB95Kq+5vNw9TrxoxeiM9kbXqcG1Mf14WvlnuHHenC7QqSaZ1a0/Iy1mS0cAaLPGkZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
	b=16mVc2Oi5oD2PQEE+iQjNRwK0hLbKlMPzOffSUf+5TiMmVm9Cmipxb2rYCoDEFWBSw0t
	 yQlJWRt457+D17hjvLWllLqw3kPJUD8bNEcP/RcBgdHoiM+p4SWJZAcRtSDXz46DD//r1
	 d3doj70i7GAWb5k8U0QConVJ27GSWIN2S+u1uBHMX1B+DYVMx0HhyDQ7HHUinqOBS6lh5
	 ghwrHn+WSjKK3qkOY8VfLd5kyULSO/sbUw5h/uuo73sEOURLmF6AJaSL42jt4UNZ9TPJj
	 E+nxFohhhJKN9O0pwxNObqct/nPJnAkKUI2wwHT0pj6E0hJDWN7No9u9Gum3lpIMjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5868606A31D
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 01:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5868606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86444ed2eb4so311021a34.3
        for <linux-doc@vger.kernel.org>; Thu, 10 Dec 2026 17:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952821; x=1797557621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=gVwfyV759yjniNvE8EpawJkwFJnTvdLUJnFdEKWN9HFrKlLWScuTxBBm87sD9w6DYZ
         dHEgoGzNx2VR3OR/7NeKaEDVUEPJFDDEkRhMJSndbZ04uEz5rrPb8KIrpQUNynMhI5Hb
         D7+FLtPEFk9sU5XenyuWGS65sZjSxVa/TzFVKBJ7llmhNTvCnK1/c8HbJGa+aSoWc/gH
         llVNXuGizMfReZMm2x8iZ76sqwrOtNrGnSGOJ3Z/HbWIUGZV7MeIMWs+R6sc6lRaPIsd
         NUt+ZhZqChygdpNFu3PT2JhZyvrtZdxyjcQPmYQmNtV7iRC3+hg/CLaoPgPu4lRjnYTT
         BtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952821; x=1797557621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=cf1zM1T9u0FFG9gg35wk36jKkCV0bSPS9ACSOmdwn5llLTJ59drW8vS4XDSUH5n8Qu
         IDsANB3VHZCHqxmUOQo1BXJpE6aXoI1zaW2sjrXqZgate9EGp5P/fMkinFnsehANEH3C
         aIDJ+7YXDPh+WyRQyxZRruHY/AfdWwP++JauBm/lNTsWTXbrr47lUnO9mQAb6pq/IFhu
         RMmK5BAeAShnXi5panlW+XhB0J0frXw+1kenPe7Hl2ZPYxHtHHWD3dcJfzhDt+Av078h
         19oFsAAcWunV7AjC8Rd86tQ7DdklEKWPu07Rtbej09OnJZsOInsv0/I6A/03aidB8MBc
         HObA==
X-Forwarded-Encrypted: i=1; AL+hErETdLaNVG6qL7nSTqChx5WcmZLYavZfmpx2xd/7NsKTXDaFpmkG83LoHc3ysQ/hl4gs2Q6m31ArBmQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9uJpqWaUx9IrUfoAa0vK/Nj2hNbWq0oxEJA7MbLsM/MNcJZ2Ng
	M/kwlFKbWzb12nCeNQfHp2chvdjY36l5HX1qY+UHvXd3tlCY2lnZwOtvi12X5TdObHg/k6sKKII
	0clldPesV/f7U0w==
X-Received: from oarb10-n1.prod.google.com ([2002:a05:6870:c04a:10b0:494:a4d4:8e0b])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:e90e:0:b0:6f5:a96d:cbb with SMTP id 006d021491bc7-71c4cf2f912mr857988eaf.45.1796952820732;
 Thu, 10 Dec 2026 17:33:40 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:13 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-11-wusamuel@google.com>
Subject: [PATCH v5 1/8] Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC
 range 0x10-0x11
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.987.g2ec0ab4260-goog

