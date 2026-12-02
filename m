Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170522;
	b=s8bM7y1ov6XXefGJcXcXv7l4F3EWcDKlD0T4yzGh++HpncnsoudES5bPHg0WK/XM7fqE
	 g6wr3ik2TdjwMrmPk5s45NwfNDlOXBi/P5t2pxwf8C8LCHW9OIoZKhtQFVah23O1zTDrC
	 zahiX2zxCf4a2NDR56yOBeVqDMvEXnuhMwmcDk1f31mcHYd2j4FtFiNDpvg67/x1lAiiz
	 YgYZVa3d9Lh2C9754V1dE7t+jiRVFbz/TknOLbrughpMVq7vWJNO4zxoY1len8u5AthCQ
	 kGywFQYHGRr2kftdBT1nAEYEORKtlTvt0rKDeMKfKUw5Oi0Q7L2bc1HWL2nOl4Io6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
	b=3s3er4vQKu3hlGenRbtIuA6a+PWZTTf64TSINfznHFvYhZCTkXxnxNVdmRQB9laxkeP5
	 y0yMXj6BmoQcnr/ukf/IcOMcNwL7lxfO7VX0b5E+OYegDqSdobJk/BtpHcMjnuIpeAuwu
	 S4ADHod4dhWkyd81o3N2fi7GbqSrvgpi77pzwwRqmjJuMww6wL0wn6tHW3MBS3UC4l8Pc
	 MhWw1FTFGx6YBXf3WovEntFNP4KDBlihSW3mmZKaP2m86IU1xNDEli9Du0YO5XFxc6Wg6
	 a3qx4XgzQLbhcJISt5g/2qoFz21/LVTbAMdlGSBs5RfWqt5YFRQ3bbrb7FOovjhhU0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 276C7606A32A
	for <linux-doc@vger.kernel.org>; Wed,  2 Dec 2026 00:15:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 276C7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TiS643o0
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869accaac2so8041762eec.1
        for <linux-doc@vger.kernel.org>; Tue, 01 Dec 2026 16:15:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170520; x=1796775320; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=TiS643o0viupSzlpv2a/WDFWg9JeTox2viSWaCLwvuynWPiiGDW19A3VajU0I0FUCG
         hrREgQqYwUEK7SpewI2XiUTLSWbn9HpWdmctCnxstm3eLjC+9UjV6Ixzp6TrFZWUPJWW
         GCxgk8m2/5+gW7DgR4ADRAycyS61RXUbUQ4n4fbs0aHH9ReQ1PvFD08+t/3EcS16S+Sc
         88mJWTneXz5OvYZGNspx72GUumX6En8NBcUdf23TQH2MPM0TjPIEidN9ob10NK/bVjr8
         9sODO/oZ5K1IWJD6NESvos49gJcJqAR9HSaTdC8Vt0efyNp2fpbqHJk2olyoF2yM01jJ
         zxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170520; x=1796775320;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9XDMtap+PBf5umOm+eVMSkLyfEGfGddJidGGFzaqWB4=;
        b=LtaNw/QJQ6+di9CcnOf13gXm1q3xdSSF8H81dIKqmEQSCTGb7DQFacj41l+pyelGDX
         HNRjOrlOxevhAyqbVvPlCGxjGsmJfoR/kA5clVCVq6ESMadQ5aqnzjIQDf40lGOA059/
         YGjZP0VGoYpksfKbfKEfXWC4RwR23mWVzDeoExbDWqjqMHvO+ik80+E7nvgbnMP0IoKM
         VSff0PmK41lKRJahqvbMOwxhgekGkRd7vJu9vI6ICxjRSdxTQn4wvYXJqmsuvZ37VcGG
         1JPds95ERFHEJJM6GO5HEJKMyphHb6I08bog9VtcmkufHFTQf1QCpjJx2paxJbcRfQ0i
         zE1g==
X-Forwarded-Encrypted: i=1; AL+hErGCfEbuyQ8FdOPFhabM6lGlFcIgUqTkXibihM0juhUSPnubK/Jw/PlQfs3xxyluh0EuGIlxs33+MQU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wqFQtKv9EJUY9ZFKus+kYwfaf4t4Dh8WrmUn9rvatIqsit6yJ
	pK/+Xm4OEdtR7A6J2BhRU/aynSQ6Nx3vCNQA3sASQt/3UPadWgILNYOXP3lqibWOa1eY+z8uglt
	TzrJKbBUe2laNaw==
X-Received: from dlar3.prod.google.com ([2002:a05:701b:21c3:b0:1b5:5c81:f3f7])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:4181:b0:14a:a6dc:9cbf with SMTP id a92af1059eb24-1b5568abf0bmr51221293c88.4.1796170519327;
 Tue, 01 Dec 2026 16:15:19 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:42 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-13-wusamuel@google.com>
Subject: [PATCH bpf-next v4 01/10] Documentation: ioctl-number: Add
 PROCFS_IOCTL_MAGIC range 0x10-0x11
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
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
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
2.56.1.911.g883d8bcb20-goog

