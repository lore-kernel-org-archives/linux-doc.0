Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508006;
	b=WnJtMTiCzsNRo133Ewxm3Ep3HKSbEBTRXt9NaWPuIf2BSEZ+kxsjv3mk5AcpVQuxR9Fj
	 RWvJoepVEkeTZoNDrbNuiChCp9nqMktkutPPujciDQdfobWaVJYvrg6LnIs6w3+qz3J23
	 PqKpO7/vvpYPC/21ysbsTEonqI2dlyG5EujcFZSTbqVYzHqgZV+OemPianyidrO4IZ6Zp
	 wTZG7cnhkUgJBoXyYmqC0hL7ir5pi0AMFif2diZ1O9ko9AetEGLN9PWTa6F2XY3WZYpQR
	 wCkrAuX7zRp0ZMXbgFmRqSHXbuBFpBRi+9MvwOZ2YqpaVejPcJcLswDDBASGRxJac2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
	b=rxLDT3KKO3fnFgYBMf3TiUDgqTBpihtZpA4+mJ00CiIjxdDZvDLfM1020TCeVtUtxdr7
	 R7z0enR/D5yhsKI83FdyPVpdUMGU/NsIMl+O9ZL02PZxCgfHz2VyqKUi5PtLE/+XFaGED
	 wwDnc37xc0/klNwQoShgWydM7yYPsMy4Rx1NXzokggf7WOeQtu+ztTng76rnBAbX9WxCJ
	 60tqLoaXSLcZsWB+gW//9GbnlOcyNe2TBLuX23aTqIUrPMLnwjbuCV9hZLgvSee1B3WpQ
	 wjRSb5W29IUv9cal3BTjbjCgIdxfeL+SilN70EpYDY/yibvdLZgGRpWSC2HJjwsGrUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuw4QLyB;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A470606A339
	for <linux-doc@vger.kernel.org>; Sat,  5 Dec 2026 22:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A470606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uuw4QLyB
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so23003545e9.1
        for <linux-doc@vger.kernel.org>; Sat, 05 Dec 2026 14:00:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508004; x=1797112804; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
        b=uuw4QLyBWznshgztagvcxKQbJc4xXf1jIl0HOMmMMp3qwiuWjUo3LpulL6xkbyYl+i
         Ub1Z8JCtFnGhtTEI0FkWp5JdXlqTkZgT50slrBHzBbrzuLgGqGL0IcT0B+3cjdsMjGO8
         ehOtLm2HozxU0FvZVzRe07n63kHs1xazAjfX63rGMbxIMJqSgkf4bisZR3IWZsIZosq3
         0DBQq4pySHgVkVbcIXwQsB4Zm7WrKd/AX01FU3sXVhpTQBFEB+6iuvtnNpAAaEZ+znJH
         NYSpGv6oIXZmRPbFeu93NbDjJTJvPKCE9OXg5GUvuRAXjpSkq2H6IQkxl9C+hdkSdiRE
         b+Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508004; x=1797112804;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/GTEyZNVdHgsJCFgcOT2w1vv221Iie2WuLvj4ujym+g=;
        b=Czwcq9KgZUcgoD2y8mjQgLgtOss/zs5cgeD8YVaks7eIXMETo3T6jmKgTtDeF3bc7U
         JcCRJdkiP0hhOSebhTUKyRsQtyNFChnYLpwT2l0o+3BmS4IcgmkaP4Kl7LhqO6kuvuul
         asXJYDkar+JPITpxXuGXJZ6xXx01xQfOdi97IQJ56r63de7rA4i8ISMcynrRJMV5Hu8R
         bArZE9CLyZvRi/snqc2TyjWQGYz+OnjVCQmWPw0I0l4EnPYID6HDFtW3li89hq6CW697
         fgEeE2ubnJNL0NELniFgasUE8QhqKIbIEHxn0oNZE5KEuGwDMbqkEbjcsVh4qiPn+EcK
         c5fQ==
X-Forwarded-Encrypted: i=1; AL+hErG3n2QY4th8IHDItHzXs+WuHXgJ3vrwovA7glZr14GmnjF3eKpo3EQszxrmvJ9+J1sJte5BVOsWruE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YFhZP2NNWKLoI1zff73LhMLdjwBifGN9ygXlRf27hupJqrPeI
	w2mLAPb/pcMQgX/LaX0I6EvNE0pWQT2axoO1+mMOo3+BdFdTPkpij9Dy
X-Gm-Gg: AZFdTZeVgAM50QpWuLxNjfHR2sLIAHOAxHH1oPJzuigRqdXoSBU+N8nUgY3+BSVRR3+
	Vw6MNFesTxrD7RjVoXA/Lois16jV28b6IQjKqpJd0oTnRNJK75WM/8t1S1XjPIutz77MQx5lWHH
	sRIkoNoKlj3coivlALFVnuZWogFm6a6COeVqDm6/cX+Mu0mgW5tFALPlXMEyt/kxbCR9Jk4L1VQ
	Ga7oA4YPW6sNBMw+TvenBgrVfyquQxTtwc5L4F8dz4eTjoqi/F34/48zZtHWq7myl1fODHW5o7M
	Kyjjr/ECX+hgRDIGh6ymEypNYW9wqlojCWOX9LdB+P1FvwtbLHMi0xDjJ8EpsbNQtyrUQR/AkEm
	YbYXZSo3oKPhT0qPSekjRU1exYCDIRfvjvjXtWCQmNSMdI94esd2MlmuujXrspA8Fw8lEzjfwC7
	gbIFJaTbYMg+3/EkKUc8vVECfxP6JJKljM7loOmwrl6Nzgl567QeE6Rzki5eM3xG3wlvDRaV654
	DfpAZVeZrAjqznBcEB6KP0/7+zRsUkKEUoXkzfd8XkVDe5gSkHomea+VWN2CC8pV/b9P56CuXkH
	LErOQbWV337Qnt+20oSYu/w3KOLh/sMb0LaP59EAGf1pN/y8/clYeaxNCA==
X-Received: by 2002:a05:600c:6b6e:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bbeb8bb055mr93938405e9.15.1796508003992;
        Sat, 05 Dec 2026 14:00:03 -0800 (PST)
Received: from localhost.localdomain ([31.205.32.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17de711sm60560625e9.4.2026.12.05.14.00.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 14:00:03 -0800 (PST)
From: Yiming Wang <yiming050305@gmail.com>
To: Alex Shi <alexs@kernel.org>
Cc: Yanteng Si <si.yanteng@linux.dev>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] docs/zh_CN: Add locking/pi-futex Chinese translation
Date: Sat,  5 Dec 2026 21:59:29 +0000
Message-ID: <20261205215929.97891-1-yiming050305@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Translate .../locking/pi-futex.rst into Chinese.

Update the translation through commit 95ca6d73a8a9
("docs: move locking-specific documents to locking/")

Signed-off-by: Yiming Wang <yiming050305@gmail.com>
---
The initial Chinese translation draft was generated with an AI
assistant (Claude) and then reviewed and revised line by line against
the English original by me. Verified with scripts/checkpatch.pl --strict
(only the MAINTAINERS warning about the new file) and htmldocs builds
via tools/docs/sphinx-build-wrapper, both full and restricted to
translations/zh_CN, with no new warnings.

 .../translations/zh_CN/locking/index.rst      |  2 +-
 .../translations/zh_CN/locking/pi-futex.rst   | 99 +++++++++++++++++++
 2 files changed, 100 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/translations/zh_CN/locking/pi-futex.rst

diff --git a/Documentation/translations/zh_CN/locking/index.rst b/Documentation/translations/zh_CN/locking/index.rst
index c3b1c9ae8..88953d234 100644
--- a/Documentation/translations/zh_CN/locking/index.rst
+++ b/Documentation/translations/zh_CN/locking/index.rst
@@ -12,6 +12,7 @@
 
     mutex-design
     spinlocks
+    pi-futex
 
 TODOList:
 
@@ -24,7 +25,6 @@ TODOList:
     * seqlock
     * ww-mutex-design
     * preempt-locking
-    * pi-futex
     * futex-requeue-pi
     * hwspinlock
     * percpu-rw-semaphore
diff --git a/Documentation/translations/zh_CN/locking/pi-futex.rst b/Documentation/translations/zh_CN/locking/pi-futex.rst
new file mode 100644
index 000000000..58f8dbb0b
--- /dev/null
+++ b/Documentation/translations/zh_CN/locking/pi-futex.rst
@@ -0,0 +1,99 @@
+.. SPDX-License-Identifier: GPL-2.0
+.. include:: ../disclaimer-zh_CN.rst
+
+:Original: Documentation/locking/pi-futex.rst
+
+===============
+轻量级 PI-futex
+===============
+
+我们称其为“轻量级”，原因有三：
+
+ - 在用户空间的快速路径中，启用了 PI 的 futex 完全不涉及内核工作（也不
+   涉及任何其他 PI 相关的复杂性）。无需注册，无需额外的内核调用——只有
+   在用户空间执行的纯粹的快速原子操作。
+
+ - 即使在慢速路径中，其系统调用和调度模式也与普通 futex 非常相似。
+
+ - 内核中的 PI 实现围绕互斥锁（mutex）这一抽象进行了精简，并通过严格的
+   规则使实现保持相对简单：一把锁只能有一个所有者（即不支持读写锁），
+   只有所有者才能解锁，不支持递归加锁，等等。
+
+为什么需要优先级继承（priority inheritance）？
+----------------------------------------------
+
+简短的回答：用户空间的 PI 有助于实现/改善用户空间应用程序的确定性。在
+最好的情况下，它可以帮助实现确定性和良好有界的延迟。即使在最坏的
+情况下，PI 也能改善应用程序中与加锁相关的延迟的统计分布。
+
+详细的回答
+----------
+
+首先，在多个任务之间共享锁是一种常见的编程技术，通常无法用无锁算法取代。
+正如我们在内核（其本身就是一个相当复杂的程序）中所看到的，无锁结构是例外
+而非常态——目前在共享数据结构中，无锁代码与有锁代码的比例大约在 1:10 到
+1:100 之间。无锁编程很难，而且无锁算法的复杂性常常会妨碍对这类代码进行
+可靠的审查。也就是说，关键的 RT 应用程序通常会选择用锁结构而不是无锁算法
+来保护关键数据结构。此外，在某些情况下（例如共享硬件或其他资源限制），
+无锁访问在数学上是不可能的。
+
+媒体播放器（例如 Jack）就是一个合理的应用程序设计示例：多个（具有多个
+优先级的）任务共享持有时间很短的锁。例如，一个高优先级的音频播放线程，
+与中优先级的音频数据构建线程以及低优先级的界面显示线程协同工作。再加上
+视频和解码，优先级层次还会更多。
+
+因此，一旦我们承认同步对象（锁）是不可避免的现实，并且承认多任务的
+用户空间应用程序完全有理由期望能够使用锁，我们就必须考虑如何让用户空间
+能够选用一种具有确定性的锁实现。
+
+大多数反对实现优先级继承的技术论点只适用于内核空间的锁。但用户空间的锁
+不同：在用户空间中，我们无法在临界区内关闭中断或使任务不可抢占，因此
+“使用自旋锁”的论点并不适用（用户空间的自旋锁与其他用户空间的加锁结构
+一样存在优先级反转问题）。事实上，目前几乎唯一能让用户空间的锁（例如基于
+futex 的 pthread 互斥锁）获得良好确定性的技术就是优先级继承：
+
+目前（在没有 PI 的情况下），如果一个高优先级任务和一个低优先级任务共享
+一把锁（这对于大多数稍具规模的 RT 应用程序来说是相当常见的场景），即使
+所有临界区都经过精心编写以保证确定性（即所有临界区的持续时间都很短，并且
+只执行有限数量的指令），内核也无法保证高优先级任务的确定性执行：在低
+优先级任务持有共享锁并执行临界区时，任何一个中优先级任务都可能抢占它，
+并可能无限期地推迟它的执行。
+
+实现
+----
+
+如前所述，启用了 PI 的 pthread 互斥锁在用户空间的快速路径中完全不涉及
+内核工作——它们的行为与普通的基于 futex 的锁非常相似：值为 0 表示未加锁，
+值等于 TID 表示已加锁。（这与基于链表的 robust futex 所用的方法相同。）
+用户空间使用原子操作来加锁/解锁这些互斥锁，而无需进入内核。
+
+为了处理慢速路径，我们新增了两个 futex 操作：
+
+  - FUTEX_LOCK_PI
+  - FUTEX_UNLOCK_PI
+
+如果加锁的快速路径失败（即从 0 到 TID 的原子转换失败），则调用
+FUTEX_LOCK_PI。剩下的工作全部由内核完成：如果该 futex 地址上尚未附加
+futex 队列，代码就会查找拥有该 futex 的任务（该任务已将自己的 TID 写入
+futex 值），并将一个“PI 状态”结构附加到该 futex 队列上。pi_state 中包含
+一个 rt-mutex，它是一种支持 PI、基于内核的同步对象。“另一个”任务被设为
+该 rt-mutex 的所有者，并且 futex 值中的 FUTEX_WAITERS 位被原子地置位。
+随后，当前任务尝试对该 rt-mutex 加锁，并阻塞在它上面。一旦返回，它就已
+获得该互斥锁，接着它将 futex 值设为自己的 TID 并返回。用户空间无需再做
+其他工作——它现在拥有这把锁，并且 futex 值为 FUTEX_WAITERS|TID。
+
+如果解锁一侧的快速路径成功（即用户空间成功地将 futex 值从 TID 原子地转换
+为 0），则不会触发任何内核工作。
+
+如果解锁的快速路径失败（因为 FUTEX_WAITERS 位已被置位），则调用
+FUTEX_UNLOCK_PI，由内核代表用户空间解锁该 futex——同时它也会解锁所附加的
+pi_state->rt_mutex，从而唤醒所有可能存在的等待者。
+
+请注意，在这种方法下，与以往的 PI-futex 方法不同，PI-futex 无需事先
+“注册”。（而由于 pthread 互斥锁现有的 ABI 特性，事先注册本来也不太
+可行。）
+
+此外，在该方案下，“健壮性”（robustness）和“PI”是 futex 的两个正交属性，
+四种组合都是可能的：futex、robust-futex、PI-futex、robust+PI-futex。
+
+有关优先级继承的更多细节，请参阅 Documentation/locking/rt-mutex.rst。
-- 
2.54.0 (Apple Git-157)

