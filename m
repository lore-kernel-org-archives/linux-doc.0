Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969716;
	b=gAzSvA7DjXxXNv4+ftYFL4lHB2tCDDIclZvVqRb48zlXycB+NDLrIX9pTxV7hh5JTz+0
	 NmS7YVqaMDc9bpHPUPlIUYtiFzH2AneBI0L1uTC8rT7rpVMXmLMWJDdZiGfUvmVkDyqp+
	 rfI19HmLVaHtoMBU8nv/Pq056uejzLOkVJYSbRur03ocnQ1BFsPlgLRuP3glHEwSJNKhc
	 19GA1hLmOgeXNE5tE8HOWyEaPy4xl1sQlBycdGDDdKFHDOw1A+AM9Q64bh80BwjPnZOkj
	 xEe3IaPfOecHTW41nLyyFK+DsW9CdRhbwYhhxvQiPIjml77FLh1W3Z78QbMVa2A298A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
	b=HEYauciKDGugCokg64I0qkRXhcLFBeqqfIzXr41g8BTdmpdJML133LIteUI1xv6hIgSO
	 jPvGVGM0WjaD887zezM3rMjnSCYSXpCqmccsq0oKO8/p6lJSwMqUlo1CBEOH5x/bo6cR6
	 uCFAFpzXgEf+sJaZVtsLnrScmgN9ma3aetxjNg6SPrXBI1qF1aU929+NQ9+n9NVzBTkFi
	 NuaqcV6PuA5V+A/BIbc/JkNrANQdNoJVJrBaBl/aHNAttvcUW4vynThKyGdSSpCjt8cFx
	 r3Ad2KFLMujB8tr9z3w+dkOSjOKQ0Ta0CUc/fgMs6M6d4aSBsHJGeQ1bnORkNJhzHug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdBmtu+7;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B3E60A260F
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 20:01:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B3E60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdBmtu+7
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so893586c88.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 12:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969714; x=1798574514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
        b=jdBmtu+7vOZ2XDpw5WGJkVjqvTnYrTpx9Cq/R74y8mZz4Pc2grKi9Jrmz5j6Za2B+q
         uLRnut/kgHa2JJRvibbZFLMJuRkFfEOLfw7w7R41cNGWSny8kSZPNEMymWbGrE078AG6
         MYyTP4ZdUo9LxGbb1oQSZAXXb7d0JCUcthi2qOqJderRPaOqLjCtFHNUMZ2VG2s6If+D
         TtPd3pF5Cm9ABUVVKHVHXIbWqGlaq/7x4hcZK+kk9rMweNQky/ct5aQAkUmqn2MhiLQ+
         5ZB+ds66/VxyGwZb1jswhaIbG2FoKe2AU3iOxxPUNGf24tsNYSHI5rIFGjnOpjK01iQy
         LnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969714; x=1798574514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a0Y8YN2m0EGentE+5SzLWTzzXJph/cI8OQRoAsSXn/g=;
        b=V692fWVRLI8s1uA/Xsv/C64fd8WT5w6pRpuoBPVudNtLvGgdNXiFr3FkrTBCTAUO7a
         C+eHtKIH3HvK7nnzlLgupompdBWy4kuawXW7+DGHltc+hRzwpBj472KHHSjHMJYOJqLy
         Y1ZH9EtplelrMN235YO91VtuPVDb9uRLQLewjVGeKBbTf6ZY4pBoIyR7QilWmAvvMSPc
         FMEon+FeSmWGEis4lTTCAzkvP5dQtuucscxGkhZcPuPBszzek8fYlQS1bQNmlnScSxNE
         7bWZqJhShx/g55xdNTXP2FxvYmp8vGjqx35d91qFqkv91siFOQrC9BjifmYgH4+9Jacg
         kbMQ==
X-Forwarded-Encrypted: i=1; AL+hErGGPA0rd2nv2gEi+GIhKhy4qnaY8s80X3u0UaX1JochgMIBsMFRAoq0JyzJJ6aRlME/qbQa/ic9LDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFp7UsMs193puXpCffaO882WFFrJNiJrYr5WRu/hQSzidjHQD4G
	V6xnZq8El0PT0l6aYH+NX6xplcpVhHq6petTw21J4OAAjTt0Fa1HAaiG
X-Gm-Gg: AZFdTZcu3ZHbHRGbOEGhuZimSsFXYYYbDgI5HhHeSGRZtybrSJSd0MltanF/88vBV9A
	HSDt2oY6WxFBklBQGCmrPEzZgREQSKKQt3wxxBuetbtN9tMa8tZgK2SV2QEdNyNLKzzJp6Y0gyG
	VonxQEFUOrqYGqF7M8pe/tDwtu0D0IyiW4UwYfj5jxL915F1C1j+1OHetwgtp82QjDHDrmHrIKw
	opFmnkjvU40MsT+qJ+qhj7U4wX76B+CbPQZPbc7gz23ooUgBfv3GCLuo+STCotDc6cOWn22HBsw
	zPVlq9NVk4sJj8yESdob6O5vMo/fd4tHPSD+qoyFpRwt4RR20AgWbNjc3RaI7itExCY5YPVMgNF
	yIswHE76Gi/JRKa6fRNnwTjRfPtoWiLZiI6yGufscHaYCEfhJNoTQd9CbgUsaXHWe+5tac1id/7
	eeNnX93N1c0Vfebi+SuJeCegzX3hAmmUm4rOPnGKzUTEqiVcrLU27y5c+FE+A1UgqRDoek8R+Lb
	Qlncfnxv72cd4ZKD57dCijrjbKCrAaztVqUPiBh+9yaZo+mEaD/iH5FM9J2iX7P/MrxLOei+j4a
	OtXnIp+kr9bASUfxSrcq9/tZacweUWXvl/kcgQbA2hp/XFRgdPBc1nz6K+h51pof9v8nMEf7Rpe
	0XT6cpCXk7WmcPlxV5f5gbIoRyaSU0RKSY2qeyXpZ4dvw2rsdr3rv3jtJs5jjnrdI49Q=
X-Received: by 2002:a05:701a:699f:10b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c9b8b31eb3mr2817685c88.19.1797969714227;
        Tue, 22 Dec 2026 12:01:54 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:53 -0800 (PST)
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
Subject: [RFC PATCH net-next 5/6] net: add a host sysctl for host-wide socket diagnostics
Date: Tue, 22 Dec 2026 12:01:46 -0800
Message-ID: <20261222200147.131735-6-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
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

Default host-wide TCP dumps to off. Check the host switch once at
admission after the credential check. Disabling it blocks new requests
and allows an admitted reader to finish. A kernel without CONFIG_SYSCTL
keeps the switch off.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 Documentation/admin-guide/sysctl/net.rst | 14 ++++++++++++++
 include/linux/sock_diag.h                |  2 ++
 net/core/sock_diag.c                     |  7 +++++++
 net/core/sysctl_net_core.c               | 10 ++++++++++
 4 files changed, 33 insertions(+)

diff --git a/Documentation/admin-guide/sysctl/net.rst b/Documentation/admin-guide/sysctl/net.rst
index fe43e8595958..24156feb0984 100644
--- a/Documentation/admin-guide/sysctl/net.rst
+++ b/Documentation/admin-guide/sysctl/net.rst
@@ -46,6 +46,20 @@ Table : Subdirectories in /proc/sys/net
 1. /proc/sys/net/core - Network core options
 ============================================
 
+sock_diag_all_netns
+-------------------
+
+Allow host-wide TCP socket dumps with SOCK_DIAG_BY_FAMILY_ALL_NETNS.
+The switch exists only in the initial network namespace. A request also
+needs a NETLINK_SOCK_DIAG socket in that namespace and CAP_NET_ADMIN in the
+initial user namespace, so enabling the switch grants nothing to a
+container's network administrator. Ordinary per-namespace dumps are not
+affected.
+
+The switch is checked when a dump starts; a dump already running completes.
+
+Default: 0 (disabled)
+
 bpf_jit_enable
 --------------
 
diff --git a/include/linux/sock_diag.h b/include/linux/sock_diag.h
index fcb6f43417bb..599057eda548 100644
--- a/include/linux/sock_diag.h
+++ b/include/linux/sock_diag.h
@@ -22,6 +22,8 @@ struct sock_diag_handler {
 	int (*destroy)(struct sk_buff *skb, struct nlmsghdr *nlh);
 };
 
+extern u8 sysctl_sock_diag_all_netns;
+
 int sock_diag_register(const struct sock_diag_handler *h);
 void sock_diag_unregister(const struct sock_diag_handler *h);
 
diff --git a/net/core/sock_diag.c b/net/core/sock_diag.c
index 3ab0266daf11..a23ada99f9e7 100644
--- a/net/core/sock_diag.c
+++ b/net/core/sock_diag.c
@@ -21,6 +21,8 @@ static const struct sock_diag_inet_compat __rcu *inet_rcv_compat;
 
 static struct workqueue_struct *broadcast_wq;
 
+u8 sysctl_sock_diag_all_netns __read_mostly;
+
 DEFINE_COOKIE(sock_cookie);
 
 u64 __sock_gen_cookie(struct sock *sk)
@@ -271,6 +273,11 @@ static int sock_diag_all_netns_check(struct sk_buff *skb,
 		return -EPERM;
 	}
 
+	if (!READ_ONCE(sysctl_sock_diag_all_netns)) {
+		NL_SET_ERR_MSG(extack, "Disabled by net.core.sock_diag_all_netns");
+		return -EACCES;
+	}
+
 	if (nlmsg_len(nlh) < sizeof(*req))
 		return -EINVAL;
 
diff --git a/net/core/sysctl_net_core.c b/net/core/sysctl_net_core.c
index 375af3bc208a..ead86fb273ec 100644
--- a/net/core/sysctl_net_core.c
+++ b/net/core/sysctl_net_core.c
@@ -11,6 +11,7 @@
 #include <linux/sysctl.h>
 #include <linux/module.h>
 #include <linux/socket.h>
+#include <linux/sock_diag.h>
 #include <linux/netdevice.h>
 #include <linux/ratelimit.h>
 #include <linux/vmalloc.h>
@@ -436,6 +437,15 @@ proc_dolongvec_minmax_bpf_restricted(const struct ctl_table *table, int write,
 #endif
 
 static struct ctl_table net_core_table[] = {
+	{
+		.procname	= "sock_diag_all_netns",
+		.data		= &sysctl_sock_diag_all_netns,
+		.maxlen		= sizeof(sysctl_sock_diag_all_netns),
+		.mode		= 0644,
+		.proc_handler	= proc_dou8vec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= SYSCTL_ONE,
+	},
 	{
 		.procname	= "mem_pcpu_rsv",
 		.data		= &net_hotdata.sysctl_mem_pcpu_rsv,
