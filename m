Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595265;
	b=uqCdMHbi3t10IAylOS8zDDe6DpoP984z/VoU5ypPwwVC0W1NkZYIpgaceXM/KRwGULNm
	 h01GEHd/lO+Ham+/GyXoWsgzPQognMPjeG74ilhT790fJgvZSq1IYQieky+e3KC2bfZE6
	 205FWTgV8D/TqN5US1I6JkjRylv4GWGyfgpZSsOAR2ngtvYEFerJyGc5bNobImTTQmUUL
	 K9EOjNVz8wkAqRDHnMPwnT/oej+/WK0owMXt8muYwYrphygzqhBn6PFIuhIr6UouSzDMZ
	 R8Xndd30+qwMK2+e6byCJCCyipMCgzQyktJRRKSB+jm7vOkAA4lDtvocUKtu740FzLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595265;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
	b=TJiQwTUxF9ZorkmuujnimvCyu4BHIfm+J0KInOSQ+ZerAKAGgqzIkGTJHd+2XE+sEruz
	 2KIf2giXq8EVX1jYWB4n2rv/XAXwMU4NOdFD7zdHMf3bF3LaE3v0d4dcPfmAoaJLvExM4
	 cKPU0YsmHwOhcRUjP4bPdlQCE4gQDjwEtJtoVs3T8eD/HpgLQIVLbtesn+3tOXA6NmeOa
	 p0tDj7nB+SCTdIZm7gqyM+L6eEYsrWX6MOjMaOLADHtYBNkQBb3oXHPjKead7ipRK0WrT
	 UMzX9wzLNi0LwYAwdYz1v1DU4jNJl8HSzl6LQNONC5EoNi2VwY8gXOJlbsvpGzPqrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="e4qxDVP/";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C44606A32E
	for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 12:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C44606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4qxDVP/
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so4630131eec.0
        for <linux-doc@vger.kernel.org>; Fri, 18 Dec 2026 04:01:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595265; x=1798200065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=e4qxDVP/9Aoebma8qEqC2KYLjLIdtIqWDhz8ewrEDAm62BpFuhaMzsv2d/MDTCvsFO
         y8DEMceLi1AauEIbBlwabw+5i/ncCefzq053qw/XNivNpjmwMsWovE4VlP087aPucpxL
         Y3DJbER3w06GaEFFr2usBfeYJ6oMFClZua6EYr/Ca3zEVIb9osreqMqfmf6lFvSzyRB9
         BgrLBouiT+ObBqMGuKqFUFTKZhTwzeAB9kiCvgT0nAbN/+tfgsjOedtEjZI5V6X5uGTM
         Zn5KZxodHgeEIu2AhJKGOEAirsEM+97XyaCSceHsSZFgIz3EB47ZmzMO07c5vNXqnETU
         1NKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595265; x=1798200065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wao1lDLNbUFd8H98o11hNOXj6BtvvuLII7zQ8aDHCoA=;
        b=KV573Vrq8NwjeYymV5nDbOUbwhc6NCqvd3DABPdJdAnhfrkrVKhQpd7+NZdTjXtR4M
         2e40UeRLXiIennp1bLhjBbTbNDvc0VpnCWogwVWFzPdk4SQCK9g3ypHlUFMWz9e6emqZ
         Vx70BI37O4POvkK5uDNyv5plez5pvjfJ0cUYD+a4+7yDh4ipTujLuJ5FC9G9OCxNsFTW
         XEsLc7SyJ5VQJmF2kgPPKu6B8CZD71Z2nOZruzstAU8y6gPDhkOvd1/MLYUS+dDSoanX
         2AeNrHj4NFxNH16l4kIeYi38BUFOVouMckSFG61X9v8EDqNOJiSBA2gANjZ/hgXfWDPB
         SaiA==
X-Forwarded-Encrypted: i=1; AL+hErF77+pkbZgyw0OsOy9bP7MRjNrG7Lf1xSQS9Z2PDnEBBerc2DHynYBix/n/MrTI1LYF+GOHj6VRfHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/KllXajSdm2Wix2wKaCRpc9iBlHtHhmVXrAsihsWqESee75DJ
	3iPedFYHvEr5fWI2mhvReTfDtK7e0j98RmBMXOmPp7VQLWRl28n0CEZK9kKWH09Vg5GN
X-Gm-Gg: AZFdTZfKj84py7RJ6coZDVncKeRUysY8YKrC3Dhs55eXlJkG5mkX08+DXIyqqaUehc3
	oXNnbDrNmWKMJg0WW40uEesYe+R924dhZProdI8cgv1DbXpv6MuQ8RdhlLxS2DKVn1nI8L+WcSp
	U4Y2ED5dr+nbECtJISVUbZ1kCoUKRiAmHw97BstfszUc8PgEIK6poywtrbfSSlNL/tpMpRDmWbj
	qH6q2tOwroE5MD7mfBNdMDV37LmBnSVeX2YT6rSIYJgN0bwdMobFJ5+Hc08kzZxPH0BO4wyHM4i
	93I12xaa7K27sZg/MecZCCQyJ/sOZnwBS0HCD6e6VZldhrRyLKX9JKXCu77l8td+9SWNRMcPjDo
	GHXtAUxTHhujlrqnHOuqR7v3yCq9MkypH/gbIzFTgWxBrYy8gDP8foi/MsqT3BGihlrK6iISgQA
	yO8BukW787ocbZR78hyS0Anh1Xo6I3Wuc1lQ6NQ8Q40mvJnWhEcB9u9ClYqSnzxIYkIYudcXt4M
	S+xUqlpBIReNTGWkr/ipNWQnU/CzFx+z2gBgpo6X6EzaoXCbpFaNAw73rQJjtoVQPu2BVNAd7PT
	WNPFuNbsjIMio38opwE7kYfxtPr3kwMMQ0GOnTKG1A7P056G47060BShTMET+8szkXyboSgxvdm
	KSHGzkKRNwe7qrJ6XrwAMcKF6wsn0nhGJ8xVsZS7kdGc/w6N7yhGQH07W4gNB8k+TabsOmYzJCJ
	9OFBMjOr7Bel4pz0HpkBUa9Zg9rKkhFlzET1yMvgdBFdZz30IWPK873BPf
X-Received: by 2002:a05:7300:80d0:b0:36a:1709:458 with SMTP id 5a478bee46e88-38a7262b5bbmr6787353eec.27.1797595264358;
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:04 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 5/6] kernel: add KAP checks for unshare and setns
Date: Fri, 18 Dec 2026 17:29:46 +0530
Message-ID: <20261218115947.11385-6-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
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

Check unshare and setns against the bound task's authority. Neither
has an LSM hook, so they call KAP directly. Every namespace type is
checked, and setns checks the type of the namespace it is given.

Unbound tasks are not checked.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 kernel/fork.c    | 4 ++++
 kernel/nsproxy.c | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/kernel/fork.c b/kernel/fork.c
index eb198c8df..4216a2de3 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -52,6 +52,7 @@
 #include <linux/cpu.h>
 #include <linux/cgroup.h>
 #include <linux/security.h>
+#include <linux/kap.h>
 #include <linux/hugetlb.h>
 #include <linux/seccomp.h>
 #include <linux/swap.h>
@@ -3276,6 +3277,9 @@ int ksys_unshare(unsigned long unshare_flags)
 			 current->fs != current->real_fs);
 
 	err = check_unshare_flags(unshare_flags);
+	if (err)
+		goto bad_unshare_out;
+	err = kap_check_namespace_flags(unshare_flags, "unshare");
 	if (err)
 		goto bad_unshare_out;
 	/*
diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
index 3fb1595a4..d41d7f5e9 100644
--- a/kernel/nsproxy.c
+++ b/kernel/nsproxy.c
@@ -25,6 +25,7 @@
 #include <linux/proc_ns.h>
 #include <linux/file.h>
 #include <linux/syscalls.h>
+#include <linux/kap.h>
 #include <linux/cgroup.h>
 #include <linux/perf_event.h>
 #include <linux/nstree.h>
@@ -589,6 +590,10 @@ SYSCALL_DEFINE2(setns, int, fd, int, flags)
 	if (err)
 		goto out;
 
+	err = kap_check_namespace_flags(flags, "setns");
+	if (err)
+		goto out;
+
 	err = prepare_nsset(flags, &nsset);
 	if (err)
 		goto out;
-- 
2.43.0

