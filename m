Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798610984;
	b=1AqD25WjGd+VuGV7SEyFMz1XdsGsQaM662YSt2L0tsVlAjEOnZz0XLGSbj06gK6Q29uy
	 uN/pIGYkM8SKCdXgaXBo8gsKxhJhx8FFa/I8o3kEoXgAXxo/bq9sQL0hXZA+XTkA6tp9V
	 SaC4a+4PHkM+HhBiGKTvePHJ9NIjYKwfqxUExkHIjnjuKid7NFhraw0T7kDX0qCpeKFBf
	 kjAssnmFybnv21sVICPVrkgDCDhdeKAM/iunCCKln1ckCQohNjtxKKY9TpuasqjK2ca7P
	 WJKzqNq+krAVaeXWT+LDBAQ+FRhpXJpioBMDSqRzdNNgAcINSrMG58D1CicreLT/JFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610984;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P9K0Zi8MH/r+hLLm5EzLPgXZPNTrWfw8dKeMTxhYjUM=;
	b=TlvjPe4lkeYcl8qwffOjjALSDVFr4a3TvFvv6FWAa5N3ICuX+LoOw39zHGMb1N3eFHFw
	 s3MQRqRZdbvxD3S25PArV6tJkmJRQQEvSv14s1flcDRLrrM6x3hXi44bHXUkZD5fwEazV
	 H37jC9j7Ow+AIbO16o1Lfog/074EuY787aoB8lTww2EBlL2CjtW9gwUhOS7okCuRRA8Ef
	 mGUVyDtbhiA4U7HRq+qIIzm6HJe7GXRxNTiZqOrIaB9a4aYsCFZwFockxQy7wqpVa5yDb
	 yDokbY6blPRPJ/HY3VNc1icrGrUpA0nmFJYzkefuzbhl9YOSS1MYWkihEVXWh1uQntg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redadmin.org;
	spf=pass smtp.mailfrom=redadmin.org;
	dkim=pass header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=gzwAKqu6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
Received: from www.redadmin.org (bc043154.ppp.asahi-net.or.jp [222.228.43.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3912606A31F
	for <linux-doc@vger.kernel.org>; Wed, 30 Dec 2026 06:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=redadmin.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redadmin.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=gzwAKqu6
Received: from localhost (localhost [127.0.0.1])
	by www.redadmin.org (Postfix) with ESMTP id 7B979109F1571;
	Wed, 30 Dec 2026 15:09:30 +0900 (JST)
X-Virus-Scanned: amavis at redadmin.org
Received: from www.redadmin.org ([127.0.0.1])
 by localhost (redadmin.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uOL9fuDIqV9z; Wed, 30 Dec 2026 15:09:22 +0900 (JST)
Authentication-Results: www.redadmin.org; arc=none smtp.remote-ip=127.0.0.1
ARC-Seal: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256; cv=none;
	t=1798610962;
	b=bzyivo25BoAVxHovhU33R6bL4ufyOWyM41u+104UGPmzCSoh807p71fEHINYqztOuEPi
	 pN/KG6slOsyrn/xIPUKLikB9bF5untg9XM/8TXm9e9VRr55sKYTrK6QhUG45Cahf56AOD
	 qDprQrTI+/p9YTl9fju2GM9lMIKm6tsyyM=
ARC-Message-Signature: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256;
	c=relaxed/relaxed; t=1798610962;
	h=DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P9K0Zi8MH/r+hLLm5EzLPgXZPNTrWfw8dKeMTxhYjUM=;
	b=RC+NCd0A/1GkUx1YY0HEHXbtUg54iFLLrtBKkhUu9cIXvypAH9YNiwkJhW9yvdUemEgD
	 nZmyJtrQX6AYbt7jzSuc2T2OVG24BnVSkH/Y6BiiWFcbFGCu4toDKr/GwcvdBZX103sbR
	 v5ucvJn8EERxzh0cQRvxULPKMNUDYLB4QM=
ARC-Authentication-Results: i=1; www.redadmin.org; 
	arc=none smtp.remote-ip=127.0.0.1
Received: by www.redadmin.org (Postfix, from userid 1000)
	id E73B5109F2892; Wed, 30 Dec 2026 15:09:21 +0900 (JST)
DKIM-Filter: OpenDKIM Filter v2.11.0 www.redadmin.org E73B5109F2892
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redadmin.org;
	s=20231208space; t=1798610961;
	bh=P9K0Zi8MH/r+hLLm5EzLPgXZPNTrWfw8dKeMTxhYjUM=;
	h=From:To:Cc:Subject:Date:From;
	b=gzwAKqu62XjHJuIopi1NDXGy1q/AOGD/QfEOgAUFFkUSkEL2WqTuw96FPVFvuRrh4
	 +yuswzTSD/Sp9bRLgpZ1LZOImCtWix+aadDcrtk5HE4k5IGeegsXeoZBmVbYPyxbe7
	 ZNzv/ZNt+nc3OcdroDN63XyriJ3Uw0VdVYP0DgkY=
From: Akiyoshi Kurita <weibu@redadmin.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Akira Yokosawa <akiyks@gmail.com>,
	linux-doc@vger.kernel.org,
	Akiyoshi Kurita <weibu@redadmin.org>
Subject: [PATCH v1] docs/ja_JP: complete submitting-patches.rst translation
Date: Wed, 30 Dec 2026 15:09:19 +0900
Message-ID: <20261230060919.458166-1-weibu@redadmin.org>
X-Mailer: git-send-email 2.52.1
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
Content-Transfer-Encoding: quoted-printable

Translate the Tooling and References sections into Japanese.

Preserve the original reference titles and URLs.

Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
---
 .../ja_JP/process/submitting-patches.rst      | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)

diff --git a/Documentation/translations/ja_JP/process/submitting-patches.rs=
t b/Documentation/translations/ja_JP/process/submitting-patches.rst
index 073d337af007..9de1fa0ab921 100644
--- a/Documentation/translations/ja_JP/process/submitting-patches.rst
+++ b/Documentation/translations/ja_JP/process/submitting-patches.rst
@@ -976,3 +976,49 @@ MAINTAINERS =E3=83=95=E3=82=A1=E3=82=A4=E3=83=AB=E3=81=
=AE **T:** =E3=82=A8=E3=83=B3=E3=83=88=E3=83=AA=E3=81=AB=E3=81=A4=E3=81=84=
=E3=81=A6=E3=82=82
 =E3=83=99=E3=83=BC=E3=82=B9=E3=82=B3=E3=83=9F=E3=83=83=E3=83=88=E3=81=AF=
=E3=80=81=E5=85=AC=E5=BC=8F=E3=81=AE=E3=83=A1=E3=83=B3=E3=83=86=E3=83=8A=E3=
=83=BC=E3=83=84=E3=83=AA=E3=83=BC=E3=81=BE=E3=81=9F=E3=81=AF mainline =E3=
=83=84=E3=83=AA=E3=83=BC=E3=81=AB
 =E5=AD=98=E5=9C=A8=E3=81=99=E3=82=8B=E3=82=82=E3=81=AE=E3=82=92=E6=8C=87=
=E5=AE=9A=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=E3=80=82=E8=
=87=AA=E5=88=86=E3=81=A0=E3=81=91=E3=81=8C=E3=82=A2=E3=82=AF=E3=82=BB=E3=82=
=B9=E3=81=A7=E3=81=8D=E3=82=8B
 =E5=86=85=E9=83=A8=E3=83=84=E3=83=AA=E3=83=BC=E3=81=AE=E3=82=B3=E3=83=9F=
=E3=83=83=E3=83=88=E3=82=92=E6=8C=87=E5=AE=9A=E3=81=97=E3=81=A6=E3=82=82=E3=
=80=81=E4=BB=96=E3=81=AE=E9=96=8B=E7=99=BA=E8=80=85=E3=81=AB=E3=81=AF=E5=BD=
=B9=E7=AB=8B=E3=81=A1=E3=81=BE=E3=81=9B=E3=82=93=E3=80=82
+
+=E3=83=84=E3=83=BC=E3=83=AB
+------
+
+=E3=81=93=E3=81=AE=E3=83=97=E3=83=AD=E3=82=BB=E3=82=B9=E3=81=AE=E6=8A=80=
=E8=A1=93=E7=9A=84=E3=81=AA=E4=BD=9C=E6=A5=AD=E3=81=AE=E5=A4=9A=E3=81=8F=E3=
=81=AF=E3=80=81``b4`` =E3=82=92=E4=BD=BF=E7=94=A8=E3=81=97=E3=81=A6
+=E8=87=AA=E5=8B=95=E5=8C=96=E3=81=A7=E3=81=8D=E3=81=BE=E3=81=99=E3=80=82``=
b4`` =E3=81=AB=E3=81=A4=E3=81=84=E3=81=A6=E3=81=AF=E3=80=81=E4=BB=A5=E4=B8=
=8B=E3=81=AE=E3=83=89=E3=82=AD=E3=83=A5=E3=83=A1=E3=83=B3=E3=83=88=E3=82=92
+=E5=8F=82=E7=85=A7=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=
=E3=80=82
+
+https://b4.docs.kernel.org/en/latest/
+
+``b4`` =E3=81=AF=E3=80=81=E4=BE=9D=E5=AD=98=E9=96=A2=E4=BF=82=E3=81=AE=E8=
=BF=BD=E8=B7=A1=E3=80=81``checkpatch`` =E3=81=AE=E5=AE=9F=E8=A1=8C=E3=80=81
+=E3=83=A1=E3=83=BC=E3=83=AB=E3=81=AE=E6=9B=B8=E5=BC=8F=E8=A8=AD=E5=AE=9A=
=E3=82=84=E9=80=81=E4=BF=A1=E3=81=AA=E3=81=A9=E3=81=AB=E5=BD=B9=E7=AB=8B=E3=
=81=A1=E3=81=BE=E3=81=99=E3=80=82
+
+
+=E5=8F=82=E8=80=83=E6=96=87=E7=8C=AE
+--------
+
+Andrew Morton, "The perfect patch" (tpp).
+  <https://www.ozlabs.org/~akpm/stuff/tpp.txt>
+
+Jeff Garzik, "Linux kernel patch submission format".
+  <https://web.archive.org/web/20180829112450/http://linux.yyz.us/patch-fo=
rmat.html>
+
+Greg Kroah-Hartman, "How to piss off a kernel subsystem maintainer".
+  <http://www.kroah.com/log/linux/maintainer.html>
+
+  <http://www.kroah.com/log/linux/maintainer-02.html>
+
+  <http://www.kroah.com/log/linux/maintainer-03.html>
+
+  <http://www.kroah.com/log/linux/maintainer-04.html>
+
+  <http://www.kroah.com/log/linux/maintainer-05.html>
+
+  <http://www.kroah.com/log/linux/maintainer-06.html>
+
+Kernel Documentation/process/coding-style.rst
+
+Linus Torvalds's mail on the canonical patch format:
+  <https://lore.kernel.org/r/Pine.LNX.4.58.0504071023190.28951@ppc970.osdl=
.org>
+
+Andi Kleen, "On submitting kernel patches"
+  =E9=9B=A3=E3=81=97=E3=81=84=E5=A4=89=E6=9B=B4=E3=82=84=E8=AD=B0=E8=AB=96=
=E3=82=92=E5=91=BC=E3=81=B6=E5=A4=89=E6=9B=B4=E3=82=92=E5=8F=96=E3=82=8A=E8=
=BE=BC=E3=82=93=E3=81=A7=E3=82=82=E3=82=89=E3=81=86=E3=81=9F=E3=82=81=E3=81=
=AE
+  =E3=81=84=E3=81=8F=E3=81=A4=E3=81=8B=E3=81=AE=E6=96=B9=E7=AD=96=E3=80=82
+
+  http://halobates.de/on-submitting-patches.pdf
--=20
2.52.1

