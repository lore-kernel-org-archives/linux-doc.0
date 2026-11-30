Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796008088;
	b=tAE6rMHRtfIxee7LFTFildwiRW0cv02xO6zDI5XFNi9NmEEMveZVjrZ0y+OM95VlX27c
	 vW2oC+myUWb/xG54R11hCNWPOQavZMosNqM6Ztk/PiHUuDZmgLxvxuXBjlfNciVPVFB+h
	 dKvQ1JTKqsGJdWxPmdoDLHphzlDIwuHzWgBR+osqd9DYb1Krit6Re1eGcblHTN/LnKkZv
	 4KVaHYULkElIIjeVF8vo/rDxsQa2XsdDOQ5HxGMOeg4w56YtR+vgRIXge4Rdr9hlX1uNT
	 qYtia43uf3uxopOWp2vX7fA05+w/rLs9holjzQFHfgT9DCRfensnFjHtOv7PlDJcZPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dQeFmi0t1YJGZZ4epSXZh1vby+Kmi6dkxa/0SWWgbGo=;
	b=gsVcaMmDJasfjMJPkuivDctIBTn3xQ7TqeNeNXuODGvj92GJ8gW6976PMHDJXo/qeiaj
	 3ru6Y1y+esZXRs3L9Js7faEKOBSpIEJthql11mmBI9PILAuUJmiyYjhhEtPS4EpjiXZZ5
	 WwxPREToXmw0S47JPXDDeMyj07on7w4lGhX/9j57/mlc/4n+iscuJbbSMNdGPg7FQoujP
	 MJ3zQro9P/QDTWZ5RhI7ZAtIE/x6DzQzp/KSdzgURQ7JeMrE7RTHTjRdkvbGedaRKqFvh
	 7n+rZgm2ICB2EcXcRqqUddDLqDYxIWo/hocJdWOQxB19tz5VcnLFxvCZ4pwc+BxGsHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNHpes86;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 245C6606A6AD
	for <linux-doc@vger.kernel.org>; Mon, 30 Nov 2026 03:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNHpes86
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796008087;
	b=z1IKGm9qGQEjqehocycO+PXyJtteaTCv2+XTQ+156c2y5+1PJnyX3lfKJPUYOcx/N9go
	 PLFL+SDCscOBMELR8gQ0uGEcjnRYZt9cC3rBkB+FUunuS6x0tbyn0Q+Ap10lXhDz2c3zm
	 7XHKbJgn/GRu//wq2NoFNRieiygMn2BYcp17yNM+XqzV2qfvd0Zgj6qF01LI4pKODikDo
	 3rGHl6i96nTpkchYcv2rBvFtig88oyUOSTmh5whX9MJ3dne9yr5oIJ4A3a9Ql4Au2hlEs
	 jxukFHNRVwpjeGn4IwBNz2qpn+AKRh25EcGveXR2tBAOeND/bf+eIEkYyHrYDQHmGNg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796008087;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dQeFmi0t1YJGZZ4epSXZh1vby+Kmi6dkxa/0SWWgbGo=;
	b=vbttf69rvjsDR9AcCD4OWo+JQb7y7aKpH6ZtW40NjNAeX/j5AUs40IgvwsMjSGEZqCCt
	 xvYY3seEAMvjOV8ecgx7q4Kv3U8SblRe1oQhv1gZYgbPJroQjI4pqj12KrAOWKVF9IMHV
	 ahOhjql1qUTon39tOFBThmzBeNxhRcCi9hHjT1DMVCTASxtAxCZ90ZNwbqge9o4hRezwf
	 q8sq3/m1D0C7oVS6xdf7QYZ+S8f6pf+1fvNhtKOhXnldy2p5jHN4scEagagDMpVqt1mU4
	 f8S1M0Sy8rYCVuxm2jSmxKqJiQkEwVUJg1R7XiNjMToopEsQUGbODMkmSSJkdx2qBzw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A78A61F00898;
	Mon, 30 Nov 2026 03:08:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008087;
	bh=dQeFmi0t1YJGZZ4epSXZh1vby+Kmi6dkxa/0SWWgbGo=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lNHpes86CoJL898yYnT/lHcb6p704/dQOdV+S/9kFC9pr6o7Orr+vBevUgHbCo+Au
	 AK2kvYnhb2juxkMvdIqfLvdCRGGpvS+gdzJFdVbu6fEcFtRqLmjjFU3Hck+Y4jZ7y9
	 gJzM8UnA8eQhwOn3omjEVEQZjjA95eR1qexs/qvFbF2JRJJhbwi6y86dQmySkqYmbv
	 xSSRLOqn4eDj8n8r/h4i6OjbxKEr4F/QVdh4P++UpEktWvS8WivuLh82DjXbQt6IzA
	 C1Q2uj8FjOvC2CI0o/h8NBf/jPjStd5vsVGrRBxWXFvvE/OJ9H0guqrG8a0sRWWZkK
	 TQrb+AXf7okqg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E41D4E65E;
	Mon, 30 Nov 2026 03:08:02 +0000 (UTC)
From: Gibson Bell via B4 Relay <devnull+gibson.gibsonbell.com@kernel.org>
Date: Sun, 29 Nov 2026 22:07:34 -0500
Subject: [PATCH] docs: refcheck: handle Rustdoc srctree links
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
Message-Id: <20261129-docs-refcheck-rustdoc-v1-1-09b05e09a714@gibsonbell.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQqDQAxFryJZN9AMKp1eRbrQmNa0oDIZRRDvb
 tou3+e/t4NJUjG4FzskWdV0Gh3oUgAP7fgS1N4ZwjXURCFiP7FhkicPwh9Mi2VfMFZEHOsbSRn
 B3dkfuv26zePPtnRv4fyNwXGc28xvk3kAAAA=
X-Change-ID: 20261129-docs-refcheck-rustdoc-9511c9681e49
To: Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-doc@vger.kernel.org, Gibson Bell <gibson@gibsonbell.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796008081; l=2709;
 i=gibson@gibsonbell.com; s=linux-kernel; h=from:subject:message-id;
 bh=emq3ZYKPNahT/BN0aDSDo8mEirYIq68MjZ2RbFMxejg=;
 b=x6ZwB2N7CGjVQ5A0kG6Ytly7IwB9aD+Vth6L1aa6ry6HCLpPsfqpPfxjVGWlVpuAbKMokVYFe
 5sdsA4BDNAOCAlfLPwBehe7lwckAv7kSYAYNNb31xEFOR2bvnqXquat
X-Developer-Key: i=gibson@gibsonbell.com; a=ed25519;
 pk=9ReweI7XAGgipcu8TGu8iwDZKJdI4tmRA0JeLA9jUjc=
X-Endpoint-Received: by B4 Relay for gibson@gibsonbell.com/linux-kernel
 with auth_id=1690
X-Original-From: Gibson Bell <gibson@gibsonbell.com>
Reply-To: gibson@gibsonbell.com
Content-Transfer-Encoding: 7bit

From: Gibson Bell <gibson@gibsonbell.com>

The reference checker reports a broken link in ordering.rs even
though the linked LKMM explanation exists. Rustdoc's srctree/
prefix refers to the root of the kernel source tree.

Resolve these links from the source root and exclude missing
Rustdoc targets from the auto-fix candidates.

Running the checker before and after the change removes only
the false warning in ordering.rs.

Fixes: b638c9bc4710 ("rust: sync: atomic: Add ordering annotation types")
Signed-off-by: Gibson Bell <gibson@gibsonbell.com>
---
Tested on macOS against v7.4-rc5. Only the false warning
in ordering.rs disappears.

ChatGPT helped investigate the warning, prepare the fix,
and test edge cases.
---
 tools/docs/documentation-file-ref-check | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/tools/docs/documentation-file-ref-check b/tools/docs/documentation-file-ref-check
index 93b53f3a5..57e91c0f3 100755
--- a/tools/docs/documentation-file-ref-check
+++ b/tools/docs/documentation-file-ref-check
@@ -140,15 +140,23 @@ while (<IN>) {
 		# Discard some build examples from Documentation/target/tcm_mod_builder.rst
 		next if ($fulref =~ m,mnt/sdb/lio-core-2.6.git/Documentation/target,);
 
-		# Check if exists, evaluating wildcards
-		next if (grep -e, glob("$ref $fulref"));
-
-		# Accept relative Documentation paths for tools/
-		if ($f =~ m/tools/) {
-			my $path = $f;
-			$path =~ s,(.*)/.*,$1,;
-			$path =~ s,testing/selftests/bpf,bpf/bpftool,;
-			next if (grep -e, glob("$path/$ref $path/../$ref $path/$fulref"));
+		# Rustdoc links prefixed with srctree/ start at the source root.
+		my $rustdoc = $f =~ m/\.rs$/ &&
+			      $fulref =~ m,(?:^|\]\()srctree/(.*)$,;
+		if ($rustdoc) {
+			next if (-e $1);
+			$fulref = "srctree/$1";
+		} else {
+			# Check if exists, evaluating wildcards
+			next if (grep -e, glob("$ref $fulref"));
+
+			# Accept relative Documentation paths for tools/
+			if ($f =~ m/tools/) {
+				my $path = $f;
+				$path =~ s,(.*)/.*,$1,;
+				$path =~ s,testing/selftests/bpf,bpf/bpftool,;
+				next if (grep -e, glob("$path/$ref $path/../$ref $path/$fulref"));
+			}
 		}
 
 		# Discard known false-positives
@@ -156,7 +164,8 @@ while (<IN>) {
 			next if ($false_positives{$f} eq $fulref);
 		}
 
-		if ($fix) {
+		# Auto-fixing only $ref would corrupt source-tree-relative links.
+		if ($fix && !$rustdoc) {
 			if (!($ref =~ m/(scripts|Kconfig|Kbuild)/)) {
 				$broken_ref{$ref}++;
 			}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261129-docs-refcheck-rustdoc-9511c9681e49

Best regards,
--  
Gibson Bell <gibson@gibsonbell.com>


