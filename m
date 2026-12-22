Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969710;
	b=AP0DPWxmrgu9ymYxOJwdJCMhmmcu1UUnOIsjGuY+E10GlrRd4DbGooWic7xRstWsJl7f
	 zoLQfIPRp1tJlXh5NoEFQ8/5TqIvJOMvrAIZMcDo2e7QPZLWgfdqWHbQ4XUDBl3GbB1LV
	 gCghz0zJb3YfaDrm9BaUQN5BnOBoMxzzhCiLnAdIZF+EaBZ3tw8oBWQwjdEnDULi4C1Ys
	 yDfIU9WuxWfTZQkQtJ8LP8TzOlnAl0zURo3Rxwu0yhXJTqSqOOY10GEohJbaGqRmtWxde
	 7xY+BLV7zbxOPSmU9xeirP5l7e/JG7gcHwgvdRFqp1M168qA9LCoRtmefPQbKB4XQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LV9x6BbEUFR1vKTsw+0NuLzaMo41G1sMZRjX42eElRw=;
	b=ZoYe/fH7Sg3LsVptHFys70YU9LsyLL+3AbrCpsxwpIQIS2emtS7MD2/sIM+H83R1dSJ5
	 KUZsLMgVP2dVIBTF+Ie1P+4R+fQwAKBjt3EPjpYPtKl90F+tLoX/CRwHen3rGy0s4UqZe
	 m6W52pIo1Yo1oKEu5bCK5F97QuebFSRwjLB9Q3TdSQcUUjhSzZEpXQA9E0euFP9ZiXuvX
	 pK5KtoXbYWHJl5IQy6S3hmnoync5Xq5ZkZH8P6qCV+J654tFGduFC81kHySX6s+gcJGRL
	 rr9otawyR5flRi9ivZRqCWKwAE3wmQKpqERHhfxVBMJ4/XLe8xofadrXd/YrSs6ShPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Ug7bEh;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC3B606A336
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 20:01:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC3B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a2Ug7bEh
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b546061d58so2491247c88.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 12:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969709; x=1798574509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LV9x6BbEUFR1vKTsw+0NuLzaMo41G1sMZRjX42eElRw=;
        b=a2Ug7bEh9B4l/kYt9a7U25G1bF6hkLtAgF59J9iGZwL7dNDFCoXOFAa85sebIrf1AG
         I6mMcKSrw2n0Xi6t1Xktznnu5QRUvGojeg9+myVsiM87gIYgLAf2iW8LYUsdjDDtcRU4
         sqHng8+Ifuu3OU2MYqeGCMp/z/+ANJKOTg9Tfj/ItNqQod6TFGGJINnekyR/z3EE/UZ4
         q7QV2RJp3JrIZ8TI6rJflFvhXKVNiB4MYvvOr5g5U0O/j9DSoBe5yLiaOhSjKhzRiq3F
         skx+RL/GtMuHj9vyjESOrDnKLrmE+SUKH66kpuw/vJ6/xjf+KYIDbkVLCIzZcKtRR2e9
         LHoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969709; x=1798574509;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LV9x6BbEUFR1vKTsw+0NuLzaMo41G1sMZRjX42eElRw=;
        b=0QT9LfjY2GFJRVfSnm8AgGJocRO2oOoa/LaykfdT5Y7yqAquJauufHLSjUkMsrgg5P
         bnVr/TGiAOZNp7dDY0nVCBn4XlsUYEWMhxUTV1Cw0kAszelCGeHJ+Uxl40rxAK57LNdV
         VEygKATinmakCmP3RzIDLJwyq5A1eKzlDGMz56fFu8tCMLjirlD597CLY6KCBOZh+/FT
         3QP1C3d7UzaSP5BVlLqazFhHZ2sEiZmk/OoobSr6jMj3W3V3m+mt0nC40MReuGIkaKCE
         zCby79fZZUKz1X+b/sdHPa+8iAhd2c/fpnSEL5NUMIaEum+nxbAPG3L7EH8TgPrVY5Vy
         2d3A==
X-Forwarded-Encrypted: i=1; AL+hErEqMCZZjqqIjXsx1s30B0BWh6KyN7LYZPpZ0IHWwLAGf0KaYYV7UQFCumBi8XH4oNfbfuNQAVISgLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2C4BiJMirH+5n1lDINIEfq6/cXqcsxpajSSGyZLh7fLHXRMDV
	l7TG2agV8UaULopnj4ilSL6tG8PAzPmQYyNq4dupDHFx9f3qQ57+Fj7g
X-Gm-Gg: AZFdTZfgUwuNNBHz7cGD434iD7Uh5e9N59n07+qUAESyNNu7O7r6oXq2ICwntDUvFkN
	K4OccfeVfWH4mi8NAiIESIS/sRmbRcjbkxXdxiEK2oYuDULThGcHJqmT5ltbw6vZPoCOnbkLhXk
	jGI6Tl6DaWh/6PW3galuANWRJunbIOqwAssu/WpVrOlg/LkAX9n15CUuhmoah//wHfzQf4hBdce
	CNkBCs4nJ6+6QjspwU+0hUcqKZbqZw6DNAD5hFZjY95B1bTeLfZj4x7XExVPIaxEiDwiQmuyA/F
	uM9EsvjK5GGBGjlLvAIXFhOxq69L/vC9z3F3U+pKsZ8mV9ldHjZuknddBLg9sF8+51+dnXdu1i/
	JIu5OIRL13F7nbPtGftT8ONxomPzIlOChHjTGohNShzPGYggXSxpHzPQfw+fegxYweeisgOKPrr
	KN+GmEqSLpxCCZwghZT4qjK1prIsW/jLAYGqFBmvyvrEgNlQ+gHh8NiWO2ysLhNZs9orWIkt2aL
	3OYv5Xr18kR5b+4CzssJ5Cl/XGif5LCb4veLt1Rsv1ZoNw4LclNs+V/jmXb5uqTbR9O0NTUNWox
	B0LHgq8KVGBJ5mFMOOil/BAhqrrKB1prsD9nxiuZhXGR23lSUv+0WxThSY9nbV0t+aJG2MaPaam
	70tkpzV4khC+HYVhnNo7bNYSVXydt/GJk3Umij+66NabCX51mjD3PYT3vpvH3y0TId8o=
X-Received: by 2002:a05:701a:cb86:10b0:16d:1e24:5cc3 with SMTP id a92af1059eb24-1c9b893e7demr2812976c88.19.1797969709208;
        Tue, 22 Dec 2026 12:01:49 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:48 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Matt Mathis <matt.mathis@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Ondrej Mosnacek <omosnacek@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dave.seddon.ca@gmail.com
Subject: [RFC PATCH net-next 0/6] sock_diag: host-wide TCP socket dumps
Date: Tue, 22 Dec 2026 12:01:41 -0800
Message-ID: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Hi,

I maintain a TCP monitor that reads inet_diag for every socket on a
host. Today it finds network namespaces through /proc/<pid>/ns/net
and /run/netns, enters each one, and sends one dump request per
address family in each.

That misses a namespace which has no process and no bind mount but
still has sockets, for example after a socket was passed to another
process and the namespace's last process exited.

listns() does not list such a namespace either. As I read
kernel/nstree.c, it takes each entry with ns_get_unless_inactive(),
so a namespace without an active reference is skipped, and a socket
does not hold one. The selftest in patch 6 shows this: after
"ip netns del", with a TCP socket still open, the namespace is gone
from listns(CLONE_NEWNET). SIOCGSKNS can open the namespace of a
socket, but it needs the socket's fd, which the collector does not
have.

The loop also repeats work. When namespaces share the established
table, every per-namespace dump walks all of it. CPU time of one
IPv4 plus IPv6 poll of the host and 15 more namespaces, 512 sockets
reported (515 on the BPI-F3, which has three of its own), median of
21. Both collectors open their netlink sockets beforehand, so
entering namespaces is not timed: the loop is 32 requests on 16
sockets, the host-wide dump 2 requests on one.

    table buckets    per-namespace loop    one host-wide dump
    KVM guest on a Raspberry Pi 5 (arm64)
       16,384              6.1 ms                4.5 ms
    1,048,576             52.4 ms                7.5 ms
    Banana Pi BPI-F3 (riscv64), not a guest
       65,536              106 ms                 50 ms
    1,048,576              409 ms                 69 ms

When the 15 namespaces each have a private table of 4,096 buckets,
and only the host uses the 1,048,576-bucket table, the two are
closer: 8.3 and 7.5 ms on the Pi, 87 and 69 ms on the BPI-F3.

This RFC adds a dump that covers all namespaces with one request per
address family:

- a new message type, SOCK_DIAG_BY_FAMILY_ALL_NETNS, so that an older
  kernel rejects the request instead of answering with a local dump;
- INET_DIAG_NETNS_COOKIE on every record;
- TCP over IPv4 and IPv6 only;
- allowed only on a socket in init_net, for a sender with
  CAP_NET_ADMIN in the initial user namespace;
- off by default. The feature has its own switch,
  net.core.sock_diag_all_netns (patch 5), which exists only in
  init_net.

My question: is a host-wide dump like this acceptable, or should a
collector use listns() and per-namespace dumps, with the socket-only
case solved somewhere else?

How the walk works

- Tables shared between namespaces are walked once per request.
  Private established tables (tcp_child_ehash_entries) are walked
  one namespace at a time, found through the namespace tree under
  RCU, up to the largest namespace ID published when the dump
  started.
- No namespace reference is held while the reader is away. A
  namespace that goes away during the dump loses its remaining
  records.

What I may have wrong:

- I have no report from anyone else. The need comes from my own
  collector.
- There may be an existing way that I missed. As I read the code,
  the BPF TCP iterator only shows sockets of the namespace it was
  created in (seq_sk_match()), and sock_diag has no target-netns
  attribute.
- Patch 1 exports ns_tree_lookup_after_rcu() and reads the netns
  tree from net core. Christian may prefer a different interface.
- Lifetimes. For timewait and request sockets the cookie is read
  under the bucket lock, relying on tcp_sk_exit_batch() purging them
  before the namespace is freed. For kernel sockets, which hold no
  namespace reference, the fill takes one and skips the socket if
  teardown has begun. I am not sure either is right or needed.
- Cost of empty private tables. An unprivileged user in its own user
  and network namespace can set tcp_child_ehash_entries up to 16M,
  and each empty table still has to be walked. On the BPI-F3 one
  request then spent 1.26 s in the kernel. The walk calls
  cond_resched() but does not check for a pending signal. Should it
  stop on a signal, or is this cost not acceptable at all?

  CPU time of one IPv4 request, median of ten, on 2 vCPU KVM guests
  (x86-64, and arm64 on a Pi 5) and directly on the BPI-F3:

                                   x86-64      arm64    riscv64
    16 tables x 65,536 buckets     1.7 ms     1.9 ms      11 ms
    16 tables x 1M buckets          27 ms      22 ms     159 ms
     1 table  x 16M buckets         27 ms      22 ms     159 ms
     8 tables x 16M buckets        200 ms     172 ms    1264 ms

  With the last fixture, how late a 1 ms sleeper pinned to the
  reader's CPU woke (PREEMPT_LAZY, HZ=250):

                                   x86-64      arm64    riscv64
    no reader, median             0.07 ms    0.06 ms    0.06 ms
    no reader, 99th percentile    0.10 ms    0.07 ms    0.23 ms
    reader running, median        0.40 ms     3.0 ms     2.0 ms
    reader running, 99th pct.     0.41 ms     3.0 ms     2.0 ms

  I did not measure lock hold times.
- Ordinary dumps may be slightly slower. CPU time of a local dump,
  median of ten, two boots of each kernel:

                                     unpatched       with the series
    BPI-F3, 100,008 sockets       565.2, 565.3 ms    568.7, 568.8 ms
    BPI-F3, 1,006 sockets          6.88, 6.88 ms      7.03, 7.02 ms
    Pi 5 guest, 100,003 sockets    83.7, 83.7 ms      80.6, 84.7 ms

  I have not looked for the cause.
- Nothing ran on a big-endian kernel or on a 32-bit kernel, apart
  from the 32-bit decoder check below.

Testing, on the base commit below plus this series:

- The selftest, 38 cases, with lockdep and DEBUG_NET: x86-64 and
  arm64 guests, and directly on the Pi 5 and the BPI-F3. With KASAN:
  an x86-64 guest and the BPI-F3. rds_tcp is built in, so every
  namespace has a kernel-owned listener.
- An earlier selftest with 37 cases (no listns case, same kernel
  patches), in x86-64 guests: INET_DIAG as modules, a longer stress
  run, and KCSAN. KCSAN logged 7 data-race reports, in lockdep
  against pipe_poll() and run_posix_cpu_timers(). None has a
  function of this series in its stack.
- Without CONFIG_SYSCTL the request is refused. Without
  CONFIG_NET_NS it returns the same sockets as a local dump, each
  with the cookie.
- SELinux: a policy with netlink_xperm that allows local dumps and
  denies type 22 does so.
- The selftest's reply decoder, built and run as i686.

Claude, Codex and GLM 5.3 (AI models) helped me write and test this
series.

Thanks,
Dave

Dave Seddon (6):
  net: add get_net_ns_after() to walk namespaces in cookie order
  tcp_diag: factor the hash table walk into tcp_diag_dump_table()
  inet_diag: add INET_DIAG_NETNS_COOKIE
  sock_diag: add opt-in host-wide TCP dumps
  net: add a host sysctl for host-wide socket diagnostics
  selftests: net: test host-wide TCP socket dumps

 Documentation/admin-guide/sysctl/net.rst      |  14 +
 include/linux/inet_diag.h                     |  10 +
 include/linux/nstree.h                        |   2 +
 include/linux/sock_diag.h                     |   4 +
 include/net/net_namespace.h                   |   1 +
 include/uapi/linux/inet_diag.h                |   1 +
 include/uapi/linux/sock_diag.h                |   2 +
 kernel/nstree.c                               |  25 +-
 net/core/net_namespace.c                      |  29 +
 net/core/sock_diag.c                          |  50 +-
 net/core/sysctl_net_core.c                    |  10 +
 net/ipv4/inet_diag.c                          |  70 +-
 net/ipv4/tcp_diag.c                           | 159 +++-
 security/selinux/nlmsgtab.c                   |   1 +
 tools/testing/selftests/net/Makefile          |   1 +
 .../selftests/net/inet_diag_all_netns.py      | 859 ++++++++++++++++++
 16 files changed, 1203 insertions(+), 35 deletions(-)
 create mode 100755 tools/testing/selftests/net/inet_diag_all_netns.py


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
