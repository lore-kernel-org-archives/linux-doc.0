Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969711;
	b=Lmuo2Nx6K3wFIxj4J4LKZAjhVun6S8Md8Te0Z/qbSuZIyCg4MZxWccfElH+vsDdde5en
	 7i7kqZIcJbtCbHjCWnjsd7ItY5x2NUbYg5KjeGOuaU7aM7tPCKr0DdPAE67UzNyRZ2glN
	 BzwLAcjqDjQBgJAu03Pfl0uryMjqsAwF7DJZaWd2pHFsIfnsygByoTWnVI85/LSR722wi
	 V4SPjuHKwOVY/9hHdg/tyW604SYozeea1RQ8FOejDU/JQwcxn8VX9ppJAuVSWuVsPuPYY
	 qtN40/+uHvUeSuIW5X8H9u1GwqRPZuPLO+iE4wF029cC4FnG31d1X0UyXtq+pXcVyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
	b=LenTf8nc348dL8c/bDDQc7Vsay3yAULekk9ScPW9hLYTQb/jRCSjDkOwPAHZO/8g/CBR
	 Q1sHHBq+pQ9ha3z4swralUXw+hpsQt1b6Y+H+vr7GosiB6je8zmYoFvXy/7ZIKlA96dkI
	 uKM+ha74sx1/6t3t8jhySkMWkL14ZangxOlCvHAmoNAA3t3wHuEbtZ8SyClPNe+OnXj6N
	 4Uvm79E+SL3rYiYgHWuDP17RFz2/nREo/6VH55zpdGr9Yn9tUpgeDSe4rer6axaWae2go
	 0tAsfmNIqiVK7N0p9eZ7DyJLyD8IjMvUhXUTuf2Pqw9knVvsgAJhOe8AwmAZqkc+ggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A50606A33B
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 20:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A50606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtQYGHer
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so893541c88.1
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 12:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969710; x=1798574510; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=qtQYGHerZ5Ei065p7j1dG9YNEn8L8a6GM7MCZYBqsojdacQ4Dmpnn0rFjjA81I9bm8
         /9j8W7Qb41yNUB7df9MATAR/2EGSxs0VWEvc7e2oK1F9fhhF/t6mYNwt8r9SYxWVtRmS
         12TKgvXnAqD+YtcvH9FlWNP/l31ZmtzHRkMO20kCcSjE4DJ5eRPAyuwbxml273O4gIHZ
         F9nEUsFoFfIv7+ihq+ssfGE7EDCHlwYQgYgkBQ9uurMkkM8xrA+H9vk+3v4vc6+0/lad
         1vT1w3/I681JNlF32+NIoXVBxkbQdEdBOhnOlxpMpXSbOLbSQvkkwN3pFTDMvb313lgR
         mSIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969710; x=1798574510;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VOjdG/rXnZxmKU2KcnqjOsgIMa99URT7tsyM1mV2Pic=;
        b=vTFvsMz8ULpmvzMkvoutpdkvaUWPUAZ4acA6nTdiZwYUKh1hh3Dto69wY1XdxQTgjW
         uN54T0DeAHvU1LTDNvxh2DJYKqlFqH6DzcrZk1+ALKUvpdwKB99QoXBqFkX5T/Er1NgG
         O3dMNhFw+4v6iJoVbxDFoveyj52F1NGa0ldeGsiWlD34HmjZF1Pn3hzEG4G3HngM/Fnu
         E8n/JepIqm2DxJAT+FeUw6p1yjVqn0a/DT8z9Q5AQd6Uzy7vLrA6tzIeJ5Yb6TIZjPOt
         5g4it/aDitZMRF0c1DRKMvIMIXRGeu89h9+kaXnTwua5+/vN7IBBZhIbnZY3VlktDkGU
         SWOg==
X-Forwarded-Encrypted: i=1; AL+hErHUpOBf/Bbjt32mjaqz5cJU5wcqZ6wSUSzjcvypgwMN/+sc6oxhsonWnWNy4iJvUbmo87S33xphQx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu7lNEffaGM0gq5BpJrlIqgFhIqfERvNHtGCKvT0zTA+mXSCnr
	u4GVfOr3z37hgGyDe+n3EtrIy8GImRZc//2WKl+mBx+BHIqKsimqqIff
X-Gm-Gg: AZFdTZcp1OqdKgeOLr0nzJ52wZFubxKxBBU9uLnsiayLbtmZqv7ik5cEPKZaMi4vsNy
	XvjZ4EGIxd90do00EgBZJ5n+O2832Y512KtcpPoqjBv2xK6SP49+t0YYvwqUHd037bjdteJmBUy
	VlVjoCXOa41PTMCsGVcZX8SzYhz82tNgRp/T13DvUraJmpcPKmQAJDz9yKDQWiq4gESRf8aOK5a
	TLObe1la8a828T03oPFyPhRK3VK6HLrwG9p8yHfkvZh29k8Dy4FK51o76UNlnm59eeNZMwxHwsa
	yFMNj1TLjM5lf1IWBDmsJPmc021zquqq7dhjHoTV3oLweBw1foZoMKzqjpXhgP3qvZ7rlJDJvrl
	3cWxPn70RYbibU6Pw0d3snnkWZmLYHz+cFxvIaREuSUUcAl7R98bUq7EX5aMqKeklxc3mjZzmkP
	s0/iIpnnCJTLILhIPXwWiZqAygyBEmNYKB6ZhFHtNzfeF/F7YFT9geMJ5gYdhK98bnZyQFGuBpi
	QjktD1i5QQExCVUWXZ42+qmxNCxZJacOFfAOQy6/ut5HenqGZJyHL28yZhoai/yVEeQDIZAfpjk
	wSyMWDzFSUhwfNql+pSnYEQObv3GnkAMeRx0HavmMb40D0Drpf7dBGzX61YEV/OJg4TuOwXjaKW
	ZAEAg0O/sKTkBr5NyZrNSAvL+LoKX5UG3dTTX7yzewCo/aWOU8YmKsFV9vqNp332QpJrlbzuHLH
	6FtoWF3FkWskCd
X-Received: by 2002:a05:701a:cc4b:20b0:1b3:bae1:f5f3 with SMTP id a92af1059eb24-1c9b75feff6mr2724495c88.6.1797969710131;
        Tue, 22 Dec 2026 12:01:50 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:97b3:7a8a:5d8f:b72a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm25428100c88.2.2026.12.22.12.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:01:49 -0800 (PST)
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
Subject: [RFC PATCH net-next 1/6] net: add get_net_ns_after() to walk namespaces in cookie order
Date: Tue, 22 Dec 2026 12:01:42 -0800
Message-ID: <20261222200147.131735-2-dave.seddon.ca@gmail.com>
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

A multipart dump can release its namespace reference before waiting for
userspace and use the namespace ID to resume. Expose the existing nstree
successor lookup and add a helper to read the last published ID. Bound
the successor search by this ID and skip namespaces at refcount zero.

The bound limits forward progress to a finite range of IDs. Allocation
precedes publication, so a lower ID may still become visible during
the walk. Without CONFIG_NET_NS the type-specific tree is empty.

Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>
---
 include/linux/nstree.h      |  2 ++
 include/net/net_namespace.h |  1 +
 kernel/nstree.c             | 25 +++++++++++++++++--------
 net/core/net_namespace.c    | 29 +++++++++++++++++++++++++++++
 4 files changed, 49 insertions(+), 8 deletions(-)

diff --git a/include/linux/nstree.h b/include/linux/nstree.h
index eeed713804be..ef380970adbc 100644
--- a/include/linux/nstree.h
+++ b/include/linux/nstree.h
@@ -45,6 +45,8 @@ u64 __ns_tree_gen_id(struct ns_common *ns, u64 id);
 void __ns_tree_add(struct ns_common *ns, struct ns_tree_root *ns_tree);
 void __ns_tree_remove(struct ns_common *ns, struct ns_tree_root *ns_tree);
 struct ns_common *ns_tree_lookup_rcu(u64 ns_id, int ns_type);
+u64 ns_tree_last_id(struct ns_tree_root *root);
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type);
 struct ns_common *__ns_tree_adjoined_rcu(struct ns_common *ns,
 					 struct ns_tree_root *ns_tree,
 					 bool previous);
diff --git a/include/net/net_namespace.h b/include/net/net_namespace.h
index 4a4d72080acd..1b0466672537 100644
--- a/include/net/net_namespace.h
+++ b/include/net/net_namespace.h
@@ -464,6 +464,7 @@ int peernet2id_alloc(struct net *net, struct net *peer, gfp_t gfp);
 int peernet2id(const struct net *net, struct net *peer);
 bool peernet_has_id(const struct net *net, struct net *peer);
 struct net *get_net_ns_by_id(const struct net *net, int id);
+struct net *get_net_ns_after(u64 cookie, u64 limit);
 
 struct pernet_operations {
 	struct list_head list;
diff --git a/kernel/nstree.c b/kernel/nstree.c
index 44e07d0fa8e5..1935ddec3011 100644
--- a/kernel/nstree.c
+++ b/kernel/nstree.c
@@ -610,14 +610,23 @@ static ssize_t do_listns_userns(struct klistns *kls)
 	return ret;
 }
 
-/*
- * Lookup a namespace with id > ns_id in either the unified tree or a type-specific tree.
- * Returns the namespace with the smallest id that is > ns_id.
- *
- * No reference is taken. The caller must hold rcu_read_lock() and may only
- * use the result as the starting point of an RCU list walk.
+/* Last currently published ID in this type-specific tree. */
+u64 ns_tree_last_id(struct ns_tree_root *root)
+{
+	struct list_head *head = &root->ns_list_head;
+
+	guard(ns_tree_locked_reader)();
+	if (list_empty(head))
+		return 0;
+	return list_last_entry(head, struct ns_common,
+			       ns_tree_node.ns_list_entry)->ns_id;
+}
+EXPORT_SYMBOL_GPL(ns_tree_last_id);
+
+/* Return the first namespace after ns_id. The caller holds rcu_read_lock()
+ * and must acquire a reference before using the result outside RCU.
  */
-static struct ns_common *lookup_ns_id_after(u64 ns_id, int ns_type)
+struct ns_common *ns_tree_lookup_after_rcu(u64 ns_id, int ns_type)
 {
 	struct ns_common *ret = NULL;
 	struct ns_tree_root *ns_tree = NULL;
@@ -710,7 +719,7 @@ static ssize_t do_listns(struct klistns *kls)
 	rcu_read_lock();
 
 	if (kls->last_ns_id) {
-		first_ns = lookup_ns_id_after(kls->last_ns_id, ns_type);
+		first_ns = ns_tree_lookup_after_rcu(kls->last_ns_id, ns_type);
 		if (!first_ns) {
 			rcu_read_unlock();
 			return -ENOENT;
diff --git a/net/core/net_namespace.c b/net/core/net_namespace.c
index 217021eeab13..e4439c9dca26 100644
--- a/net/core/net_namespace.c
+++ b/net/core/net_namespace.c
@@ -392,6 +392,35 @@ struct net *get_net_ns_by_id(const struct net *net, int id)
 }
 EXPORT_SYMBOL_GPL(get_net_ns_by_id);
 
+/**
+ * get_net_ns_after - get the next live netns in cookie order
+ * @cookie: return the netns with the smallest cookie greater than this
+ * @limit: highest cookie eligible for this walk
+ *
+ * Namespaces whose refcount already dropped to zero are skipped. The caller
+ * must put_net() the result. Returns NULL when there is none, which is always
+ * the case without CONFIG_NET_NS.
+ */
+struct net *get_net_ns_after(u64 cookie, u64 limit)
+{
+	struct ns_common *ns;
+	struct net *net = NULL;
+
+	rcu_read_lock();
+	while ((ns = ns_tree_lookup_after_rcu(cookie, CLONE_NEWNET))) {
+		if (ns->ns_id > limit)
+			break;
+		net = maybe_get_net(to_net_ns(ns));
+		if (net)
+			break;
+		cookie = ns->ns_id;
+	}
+	rcu_read_unlock();
+
+	return net;
+}
+EXPORT_SYMBOL_GPL(get_net_ns_after);
+
 static __net_init void preinit_net_sysctl(struct net *net)
 {
 	net->core.sysctl_somaxconn = SOMAXCONN;
