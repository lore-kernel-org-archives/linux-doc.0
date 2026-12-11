Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018149;
	b=C6jmxvnD6AkQrO7OkppkGjJDOoR36+U/XCYzm1KHZOoA+GNk9OcISRIh9TKoIY2hxBfI
	 gJAYyUYVjqcs5JmOVo0zJd8/WfJJXxkq/HsIHBVUUprxxnovLn1abCr6btau0KQ8K08vY
	 Q7guEnexSWL1U+0TlQ+Xe4nA+106dNWjVVsXrxxjkZGsjZvn2rQrl2yj61Or97DG37Ubr
	 hU+Hgz62SxTfnGZIE2jtTwQXf5pcR/cXDe0FQAmVipGqksAfmsIC8EX0YwJurXHMHr0kt
	 A7fw4WiCT93i21eyxysPVeu2hTZu2TwPF/sR0pWfh7jkiaFqcXC2DADtV5aAl3LHSGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
	b=yzV9fjtC32jlcCkcwn4mcOEjeGf70raYtBuCIw/KPUm+TylNvyb82+b6996BY0dAy3jA
	 w/1tRfIa0xeo97vwCd8zr/nlQSDz/E5o+JW+Yam8lR611SlYk6DhXhiguMXUTjfT1K28K
	 a1IOZDcX8D7KwZXH3DByqMrFNZxaLFbIna8ZO+bHEhPb/m7feaFi9s27CGk8hvVLkXR5P
	 99jfXc1vjcX08OAeHoF6C95n261B8Xd5/BLvGrX9kennYxrRSbwLlFPlNN9i9fy/hKIEA
	 ysCRz9XOMEeErkB03XgydbyR554ED/Yl/qLuvV6TbE82d4XxCu9gatD/z65v95WpTIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC543606A693
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC543606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qAgAtOhr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso6267485e9.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 11:42:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797018147; x=1797622947; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=qAgAtOhrY8XkvtGIKUADJm2VXKwQbcdhiR4DZofVTC9uwRk5xNnLeuyReLnxGxJyBw
         jlRNc4dHqtKjfQTvAWisEIOXhAvABidIU9RAA7dFTz4lS2LJkQqquBLX1ed3Q0ksWUGf
         I90CKsKKBV4CTrts3CIQrCIi7/zpERrMf5zzcO+bVVUCLVjrIGw1SOH8oXWNZeDf5M0j
         Vd2Od3+0awKBRhrzmPp/DQdgSc5qXUh5JZ/f1v63rFB1u3YXLsA+A9YW+Lwy7P+YiKmP
         H7T3cMG2MKAjVmdWor8XGwPZOqISGHMv6tCzx4aqOV9eJaJvUuRQKIBrZygnA86uMRZM
         H72A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797018147; x=1797622947;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cA4SJFhrxV/RrPuyXLjudqRdXEZxTb3Et1xMGpiForo=;
        b=kZCoZ+07ZXpo0XmCs9CFUNwgE7iKHkxyH84w+a7Ym46TZjjVKoB/l7hrw7nTwyLyEx
         KQv/b56WqqlR+KGKidtDTRVTpuc1TGQQgK6iXxHy3/4yDmAFe5MR4ZnyaciDSksU4Myj
         VbOLn1ZCFSEpXmO6udY9yMEZe6wO2L9l/9XVq5jKbcWOhKKPQk0f1fRrP2zvsEPVtYGF
         WJJSDmxTC9vZbm8mYXaNISuVZWCDxq2OtTZsuzFuqDBUFFJHmAYDtaR/QCkzYcCYlyFN
         WanrXkOtheOJv/FmhQ11XnIYkWMhp+iIF/w1oahFSzRBVDckfZdCxgnxble9mJPytSZq
         v6PA==
X-Forwarded-Encrypted: i=1; AL+hErGPWmbvcZZxRY7DstXGr2a5ESQJdQvGIvruSOxMr7HgPJCkvI81c65x9XrsR9OE45iSJICMFCn/Mo4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kHMsRLygmA9NKBlINvJ2t4Xi3cDIOHW9i2tm6brujRXFK1/rt
	Caq241f9iCshYLmJWpfdzzL9lzhxd18DRVOlFmHHtEEPfuJXexwDP/oD
X-Gm-Gg: AZFdTZe6sVQWJf8vUAcHtCvNKOvt5Rg8YiT1VUUAu1CEd1OqcboxqYYL3VTzIv4XPS3
	OIb1afHGnH3gCpdhpJP0meAmI+cImhr+ldoJRUXWLKXhLpEs1JjIYFmVRLpsKWrPVmasdXLgJu1
	ZNvxS+h9n/Ykeysx8QocAULvMNswW671cxdJ34QyKQUOYN1spBLbIYe8Sny1YNKV/WHQHsS6HXB
	K7OJ6xPxb8RiqVUQQdZ7TtW/ovQH2cdk5SlcAwOXvNweBp3tFMl0iyao6ns0JX/GArwgv94k9eD
	Sr77Jas++kALESY0VXZay23vwlNXaUOH4fB3VRFcpztrZa3kR9q3+cgFnRXIAH+zrKSO9hvZ88m
	g3qQ1z0g+jB2i8NeeYF/zaZFSbRYvB8mC8EnXGlJaNMob32bYFJpcyyVPumEz38urbBDLIdyj9U
	Kv6jPnjm0K7DJBYGdnD5Dn+SPB+w9tkxcn6pih1fsipIbF3RbWJPMWmOQYjBv2emWYeGHXR3D1W
	kSwPpVgK2WlRf6/pmW+obbhsocEK+3C+cVcA5BkCF5uNGgOtpj53FMgtjlCnlQNlAvf755rNSqH
	ZI6cIRYLM+KCe68M9WppxyD+W/U8KTO9RNmUo82aXkOYlrgiuoE2/OXHVp5QhtZZ5iYCYXVhJ7x
	07esI2m7hfVv61aoD5uIW3ZVtHOkMUUGwv6QIC7lGTjU0oKPCICK3R/Spznpw4ylgpIq1CnARPX
	BBlAFbQnvYEYkVwIla2dgSSM865ab3viQuI4NJLN4OJIBngcEGfGuX+oZhsbMP25G4Pw==
X-Received: by 2002:a05:600c:a5a6:b0:4bb:643e:3b8a with SMTP id 5b1f17b1804b1-4bc31993405mr6880395e9.17.1797018147256;
        Fri, 11 Dec 2026 11:42:27 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa (adijon-651-1-102-98.w86-204.abo.wanadoo.fr. [86.204.145.98])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b366csm7909878f8f.16.2026.12.11.11.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 11:42:26 -0800 (PST)
From: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
Date: Fri, 11 Dec 2026 20:40:09 +0100
Subject: [RFC PATCH 3/3] Documentation: virtiofs: describe the connection
 inode watermark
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
Message-Id: <20261211-inode-budget-send-v1-3-9558180a3c8e@gmail.com>
References: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
In-Reply-To: <20261211-inode-budget-send-v1-0-9558180a3c8e@gmail.com>
To: Miklos Szeredi <miklos@szeredi.hu>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, virtualization@lists.linux.dev, 
 linux-doc@vger.kernel.org, 
 Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>, 
 virtio-fs@lists.linux.dev
X-Mailer: b4 0.16.0

Document the two device attributes, the budget range, and how the
first mount selects a value. Explain how subsequent mounts share the
connection and how the live setting interacts with objects in use.

Signed-off-by: Lachlan MacKenzie <lachlanmackenzie1234@gmail.com>
---
 Documentation/ABI/testing/sysfs-fs-virtiofs | 22 ++++++++++++++++++++++
 Documentation/filesystems/virtiofs.rst      | 27 +++++++++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-fs-virtiofs b/Documentation/ABI/testing/sysfs-fs-virtiofs
index 4839dbce997e..fbe51a2ed3bf 100644
--- a/Documentation/ABI/testing/sysfs-fs-virtiofs
+++ b/Documentation/ABI/testing/sysfs-fs-virtiofs
@@ -9,3 +9,25 @@ Date:		Feb 2024
 Contact:	virtio-fs@lists.linux.dev
 Description:
 		Symlink to the virtio device that exports this filesystem.
+
+What:		/sys/fs/virtiofs/<n>/inodes
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RO] Number of live guest inode objects on the mounted
+		connection. Reads as 0 when the device is unmounted.
+
+What:		/sys/fs/virtiofs/<n>/inode_budget
+Date:		Dec 2026
+Contact:	virtio-fs@lists.linux.dev
+Description:
+		[RW] Soft reclaim watermark for the mounted connection, in
+		guest inode objects. The range is 0 through 4294967295. Zero
+		disables budget-triggered reclaim and is the default.
+
+		The first mount takes its inode_budget= option or the value of
+		the inode_budget module parameter. A write updates the shared
+		connection and queues reclaim if its inode count exceeds the
+		new nonzero value. Inodes in use can keep the count above the
+		watermark. Reads return 0 and writes fail with ENODEV when
+		the device is unmounted. See Documentation/filesystems/virtiofs.rst.
diff --git a/Documentation/filesystems/virtiofs.rst b/Documentation/filesystems/virtiofs.rst
index fd4d2484e949..e0bb752d327b 100644
--- a/Documentation/filesystems/virtiofs.rst
+++ b/Documentation/filesystems/virtiofs.rst
@@ -53,6 +53,33 @@ are ignored. The atime behavior for virtiofs is the same as the
 underlying filesystem of the directory that has been exported
 on the host.
 
+Inode budget
+~~~~~~~~~~~~
+
+A virtiofs server can retain host resources while the guest caches inodes.
+The guest can start reclaim even when guest memory is plentiful by choosing
+an inode watermark for the connection.
+
+The first mount can set the watermark with the ``inode_budget=<n>`` option.
+Otherwise it takes the current value of the ``inode_budget`` module parameter.
+Both accept unsigned 32-bit values. The default of zero disables this
+reclaim policy. For example::
+
+  mount -t virtiofs -o inode_budget=20000 myfs /mnt
+
+Allocation above a nonzero watermark schedules asynchronous reclaim of
+unused cache objects. A pass aims for one eighth below the watermark and
+backs off when the count stays high. Inodes in use remain live. A later
+lookup of a reclaimed inode can require another request to the server.
+
+Mounts that share a connection share this policy. A subsequent mount can
+omit the option or specify the connection's current value. An explicit
+conflicting value is rejected on a repeated mount or remount. To change
+the mounted connection, write
+the new value to ``/sys/fs/virtiofs/<n>/inode_budget``. The adjacent
+``inodes`` file reports the guest inode count with the policy enabled or
+disabled. The device's own resource use can be measured on the host.
+
 Internals
 =========
 Since the virtio-fs device uses the FUSE protocol for file system requests, the

-- 
2.48.1

