Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635194;
	b=snIj/OdQh3pcGFTD+l1wUCCfn8KpEhO4NaZVXkV+XGiJbjg/mZD2b3s3MNXIKrQWtqQX
	 ipQSpnisC7qGaR36bnUSTrVpO9kTLRNGAjrTONH2Do76n9YuhmThzK9StLLbwlvN3Qhth
	 NB/cq2BVoj53NOKD2ZAYlVYG117bLgA4IfzwOcG61NvN8H+7nUyQIftJcP9GlzTzsLABH
	 cbZLU+eSzlgRfrVROg+e+QI5gusHPavbF4fzXLtgIIWnHXVMm6ZaitaglNAyxBL65RGs2
	 XLjfQ2d03jXSqEcWGGaS6uc9FDTYiEK5WkdiM6AoMa4KoifhvIZtZe8cB8QsYeWakAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635194;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruloBguCZpFQZdxskItqocpZ67NeMHuZBdyauFx3r0o=;
	b=myStmb1kU0cFM/KVvu+Be/xGsMKQHyQwJzEkpaGbxLcGoZDvctN66CZkdJ3XfaFhynVA
	 wzj7lSstclvUWYoICKAQ98GguEyPs/COxUrxO+jrNEfoV7WosWpBBKxuQ33EBKB6Aj7k6
	 DDxpL/+UIWRjGpYtd9TsHCDonIpLc47uB5mBlXVfpVDHbKbZZMKQQS+YD1Ey1CYDsMDOc
	 yoAWnVwIJ9aARgUeEdPOfOfseh2mIKKIiVpkMFB4he2ZqIk5VyOSxCSxCggtrNHRApSTk
	 UbnDYBcwOu39TAIULacUVT4/a+l12L3thDshflvf73TomwkgKKGDHFin3P8hXdVyjUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redadmin.org;
	spf=pass smtp.mailfrom=redadmin.org;
	dkim=pass header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b="azCVA/B1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=222.228.43.154
Received: from www.redadmin.org (bc043154.ppp.asahi-net.or.jp [222.228.43.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FECB606A31D
	for <linux-doc@vger.kernel.org>; Mon,  7 Dec 2026 09:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FECB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=redadmin.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redadmin.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redadmin.org header.i=@redadmin.org header.a=rsa-sha256 header.s=20231208space header.b=azCVA/B1
Received: from localhost (localhost [127.0.0.1])
	by www.redadmin.org (Postfix) with ESMTP id E4B7C1070EFD5;
	Mon,  7 Dec 2026 18:19:42 +0900 (JST)
X-Virus-Scanned: amavis at redadmin.org
Received: from www.redadmin.org ([127.0.0.1])
 by localhost (redadmin.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 49KPmhXRqty3; Mon,  7 Dec 2026 18:19:37 +0900 (JST)
Authentication-Results: www.redadmin.org; arc=none smtp.remote-ip=127.0.0.1
ARC-Seal: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256; cv=none;
	t=1796635177;
	b=wy+sIYH/V6GT8e/+gZXU5vo1kphCtj3Im1TnclVz5oAdBrTq+6XZD4AK36CTwDb1XYxY
	 6irrQPzNlvenIRjbS914CtuW2Fp0jzdzRouEvsu/sjZKiHg1LAVd6iOzKxbL8iFdS3VZU
	 GsB23xTNWrdAisMf+/4m333psBnL631PEM=
ARC-Message-Signature: i=1; d=redadmin.org; s=20231208space; a=rsa-sha256;
	c=relaxed/relaxed; t=1796635177;
	h=DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruloBguCZpFQZdxskItqocpZ67NeMHuZBdyauFx3r0o=;
	b=k6Qbd3ZvrPq1IO3CZwpPexIqia9x/utFsoWWsW7AjEA1jmPp7kIA1V998X60MXSJkJm1
	 h+N2D46pAokLi5bmmUtKgg6q64mrF/Ai8/+zCxlfVQFfT+sqEei/8kRRiZHn+b7OZWxQH
	 g6q5MBWWqd+lcMx8clZWF4F81Jjf4MfsFY=
ARC-Authentication-Results: i=1; www.redadmin.org; 
	arc=none smtp.remote-ip=127.0.0.1
Received: by www.redadmin.org (Postfix, from userid 1000)
	id ECF561070EFD3; Mon,  7 Dec 2026 18:19:36 +0900 (JST)
DKIM-Filter: OpenDKIM Filter v2.11.0 www.redadmin.org ECF561070EFD3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redadmin.org;
	s=20231208space; t=1796635176;
	bh=ruloBguCZpFQZdxskItqocpZ67NeMHuZBdyauFx3r0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=azCVA/B1VpfNH1upFbarJF5JDoNQDjpoSn3u/HyW+tJGEvf+hw0CrlFbZxPTbWX3e
	 3S9mo+LzlrpxM2xZyspmVpdZkZ/bBxMEIYElhkbnpC8mP8ynt1cOqTcys9eemD9Z/H
	 KM6EnYuz4DLE2mXTjMxSYmRVMf3+nNyCPbbqtipg=
From: Akiyoshi Kurita <weibu@redadmin.org>
To: Jonathan Corbet <corbet@lwn.net>
Cc: Akira Yokosawa <akiyks@gmail.com>,
	linux-doc@vger.kernel.org,
	Akiyoshi Kurita <weibu@redadmin.org>
Subject: [PATCH v2] docs/ja_JP: translate submitting-patches.rst (base tree)
Date: Mon,  7 Dec 2026 18:19:33 +0900
Message-ID: <20261207091933.321041-1-weibu@redadmin.org>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261204122459.372971-1-weibu@redadmin.org>
References: <20261204122459.372971-1-weibu@redadmin.org>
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

Translate the sections on explicit In-Reply-To headers
and providing base tree information into Japanese.

Preserve the original command examples and reStructuredText markup.

Signed-off-by: Akiyoshi Kurita <weibu@redadmin.org>
---
Changes in v2:
- Reword the base commit/branch explanation as suggested
  by Akira Yokosawa.
- Clarify the description of automated CI processes.
- Update git checkout examples to git switch, following
  upstream commit aec75188eb36.

 .../ja_JP/process/submitting-patches.rst      | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)

diff --git a/Documentation/translations/ja_JP/process/submitting-patches.rs=
t b/Documentation/translations/ja_JP/process/submitting-patches.rst
index c98ef4b5b527..073d337af007 100644
--- a/Documentation/translations/ja_JP/process/submitting-patches.rst
+++ b/Documentation/translations/ja_JP/process/submitting-patches.rst
@@ -892,3 +892,87 @@ From =E8=A1=8C
   ...
=20
 =E9=81=A9=E5=88=87=E3=81=AA=E3=83=91=E3=83=83=E3=83=81=E5=BD=A2=E5=BC=8F=
=E3=81=AE=E8=A9=B3=E7=B4=B0=E3=81=AB=E3=81=A4=E3=81=84=E3=81=A6=E3=81=AF=E3=
=80=81=E4=BB=A5=E4=B8=8B=E3=81=AE=E8=B3=87=E6=96=99=E3=82=92=E5=8F=82=E7=85=
=A7=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=E3=80=82
+
+.. _jp_explicit_in_reply_to:
+
+=E6=98=8E=E7=A4=BA=E7=9A=84=E3=81=AA In-Reply-To =E3=83=98=E3=83=83=E3=83=
=80=E3=83=BC
+------------------------------
+
+=E3=83=91=E3=83=83=E3=83=81=E3=82=92=E4=BB=A5=E5=89=8D=E3=81=AE=E9=96=A2=
=E9=80=A3=E3=81=99=E3=82=8B=E8=AD=B0=E8=AB=96=E3=81=A8=E7=B5=90=E3=81=B3=E4=
=BB=98=E3=81=91=E3=82=8B=E3=81=9F=E3=82=81=E3=81=AB=E3=80=81
+``git send-email`` =E3=81=AA=E3=81=A9=E3=82=92=E4=BD=BF=E7=94=A8=E3=81=97=
=E3=81=A6=E3=80=81``In-Reply-To:`` =E3=83=98=E3=83=83=E3=83=80=E3=83=BC=E3=
=82=92
+=E6=89=8B=E5=8B=95=E3=81=A7=E8=BF=BD=E5=8A=A0=E3=81=99=E3=82=8B=E3=81=A8=
=E5=BD=B9=E7=AB=8B=E3=81=A4=E5=A0=B4=E5=90=88=E3=81=8C=E3=81=82=E3=82=8A=E3=
=81=BE=E3=81=99=E3=80=82=E4=BE=8B=E3=81=88=E3=81=B0=E3=80=81=E3=83=90=E3=82=
=B0=E4=BF=AE=E6=AD=A3=E3=83=91=E3=83=83=E3=83=81=E3=82=92
+=E3=81=9D=E3=81=AE=E3=83=90=E3=82=B0=E3=81=AE=E5=A0=B1=E5=91=8A=E3=83=A1=
=E3=83=BC=E3=83=AB=E3=81=AB=E9=96=A2=E9=80=A3=E4=BB=98=E3=81=91=E3=82=8B=E5=
=A0=B4=E5=90=88=E3=81=A7=E3=81=99=E3=80=82
+
+=E3=81=9F=E3=81=A0=E3=81=97=E3=80=81=E8=A4=87=E6=95=B0=E3=81=AE=E3=83=91=
=E3=83=83=E3=83=81=E3=81=8B=E3=82=89=E3=81=AA=E3=82=8B=E3=82=B7=E3=83=AA=E3=
=83=BC=E3=82=BA=E3=81=A7=E3=81=AF=E3=80=81=E9=80=9A=E5=B8=B8=E3=80=81=E5=8F=
=A4=E3=81=84=E3=83=90=E3=83=BC=E3=82=B8=E3=83=A7=E3=83=B3=E3=81=AE
+=E3=82=B7=E3=83=AA=E3=83=BC=E3=82=BA=E3=81=AB=E9=96=A2=E9=80=A3=E4=BB=98=
=E3=81=91=E3=82=8B=E3=81=9F=E3=82=81=E3=81=AB ``In-Reply-To:`` =E3=82=92=E4=
=BD=BF=E7=94=A8=E3=81=99=E3=82=8B=E3=81=93=E3=81=A8=E3=81=AF
+=E9=81=BF=E3=81=91=E3=81=9F=E6=96=B9=E3=81=8C=E3=82=88=E3=81=84=E3=81=A7=
=E3=81=97=E3=82=87=E3=81=86=E3=80=82=E3=81=93=E3=82=8C=E3=81=AB=E3=82=88=E3=
=82=8A=E3=80=81=E8=A4=87=E6=95=B0=E3=81=AE=E3=83=90=E3=83=BC=E3=82=B8=E3=83=
=A7=E3=83=B3=E3=81=AE=E3=83=91=E3=83=83=E3=83=81=E3=81=8C
+=E3=83=A1=E3=83=BC=E3=83=AB=E3=82=BD=E3=83=95=E3=83=88=E4=B8=8A=E3=81=A7=
=E7=AE=A1=E7=90=86=E3=81=97=E3=81=8D=E3=82=8C=E3=81=AA=E3=81=84=E3=81=BB=E3=
=81=A9=E8=A4=87=E9=9B=91=E3=81=AA=E5=8F=82=E7=85=A7=E9=96=A2=E4=BF=82=E3=82=
=92=E5=BD=A2=E6=88=90=E3=81=99=E3=82=8B=E3=81=93=E3=81=A8=E3=82=92
+=E9=98=B2=E3=81=92=E3=81=BE=E3=81=99=E3=80=82
+
+=E4=BB=A5=E5=89=8D=E3=81=AE=E3=83=91=E3=83=83=E3=83=81=E3=82=B7=E3=83=AA=
=E3=83=BC=E3=82=BA=E3=81=B8=E3=81=AE=E3=83=AA=E3=83=B3=E3=82=AF=E3=81=8C=E5=
=BD=B9=E7=AB=8B=E3=81=A4=E5=A0=B4=E5=90=88=E3=81=AF=E3=80=81
+https://lore.kernel.org/ =E3=81=AE=E3=83=AA=E3=83=80=E3=82=A4=E3=83=AC=E3=
=82=AF=E3=82=BF=E3=83=BC=E3=82=92=E4=BD=BF=E7=94=A8=E3=81=A7=E3=81=8D=E3=81=
=BE=E3=81=99=E3=80=82
+=E4=BE=8B=E3=81=88=E3=81=B0=E3=80=81=E3=82=AB=E3=83=90=E3=83=BC=E3=83=AC=
=E3=82=BF=E3=83=BC=E3=81=AE=E6=9C=AC=E6=96=87=E3=81=AB=E4=BB=A5=E5=89=8D=E3=
=81=AE=E3=83=90=E3=83=BC=E3=82=B8=E3=83=A7=E3=83=B3=E3=81=B8=E3=81=AE=E3=83=
=AA=E3=83=B3=E3=82=AF=E3=82=92
+=E8=A8=98=E8=BC=89=E3=81=99=E3=82=8B=E3=81=93=E3=81=A8=E3=81=8C=E3=81=A7=
=E3=81=8D=E3=81=BE=E3=81=99=E3=80=82
+
+
+=E3=83=99=E3=83=BC=E3=82=B9=E3=83=84=E3=83=AA=E3=83=BC=E6=83=85=E5=A0=B1=
=E3=81=AE=E6=8F=90=E4=BE=9B
+----------------------
+
+=E4=BB=96=E3=81=AE=E9=96=8B=E7=99=BA=E8=80=85=E3=81=8C=E3=83=91=E3=83=83=
=E3=83=81=E3=82=92=E5=8F=97=E3=81=91=E5=8F=96=E3=82=8A=E3=80=81=E3=83=AC=E3=
=83=93=E3=83=A5=E3=83=BC=E3=82=92=E9=96=8B=E5=A7=8B=E3=81=99=E3=82=8B=E9=9A=
=9B=E3=81=AB=E3=81=AF=E3=80=81
+=E3=81=9D=E3=81=AE=E3=83=91=E3=83=83=E3=83=81=E3=81=AE=E5=9F=BA=E7=82=B9=
=E3=81=A8=E3=81=AA=E3=82=8B=E3=82=B3=E3=83=9F=E3=83=83=E3=83=88=EF=BC=8F=E3=
=83=96=E3=83=A9=E3=83=B3=E3=83=81=E3=81=8C=E3=81=A9=E3=82=8C=E3=81=AA=E3=81=
=AE=E3=81=8B=E3=82=92
+=E6=8A=8A=E6=8F=A1=E3=81=A7=E3=81=8D=E3=82=8B=E3=81=93=E3=81=A8=E3=81=8C=
=E4=B8=8D=E5=8F=AF=E6=AC=A0=E3=81=A7=E3=81=99=E3=80=82=E7=8F=BE=E5=9C=A8=E3=
=81=AF=E5=A4=9A=E6=95=B0=E3=81=AE=E3=83=A1=E3=83=B3=E3=83=86=E3=83=8A=E3=83=
=BC=E3=83=84=E3=83=AA=E3=83=BC=E3=81=8C
+=E5=AD=98=E5=9C=A8=E3=81=99=E3=82=8B=E3=81=9F=E3=82=81=E3=80=81=E3=81=93=
=E3=81=AE=E6=83=85=E5=A0=B1=E3=81=AF=E7=89=B9=E3=81=AB=E9=87=8D=E8=A6=81=E3=
=81=A7=E3=81=99=E3=80=82=E5=89=8D=E8=BF=B0=E3=81=97=E3=81=9F
+MAINTAINERS =E3=83=95=E3=82=A1=E3=82=A4=E3=83=AB=E3=81=AE **T:** =E3=82=A8=
=E3=83=B3=E3=83=88=E3=83=AA=E3=81=AB=E3=81=A4=E3=81=84=E3=81=A6=E3=82=82
+=E5=86=8D=E5=BA=A6=E7=A2=BA=E8=AA=8D=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=
=E3=81=95=E3=81=84=E3=80=82
+
+=E8=87=AA=E5=8B=95 CI =E3=83=97=E3=83=AD=E3=82=BB=E3=82=B9=EF=BC=88=E3=83=
=A1=E3=83=B3=E3=83=86=E3=83=8A=E3=83=BC=E3=81=AB=E3=82=88=E3=82=8B=E3=83=AC=
=E3=83=93=E3=83=A5=E3=83=BC=E5=89=8D=E3=81=AB=E6=8F=90=E5=87=BA=E3=81=95=E3=
=82=8C=E3=81=9F=E3=83=91=E3=83=83=E3=83=81=E3=81=AE=E5=93=81=E8=B3=AA=E3=82=
=92
+=E7=A2=BA=E8=AA=8D=E3=81=99=E3=82=8B=E3=81=9F=E3=82=81=E3=81=AE=E4=B8=80=
=E9=80=A3=E3=81=AE=E3=83=86=E3=82=B9=E3=83=88=E3=82=92=E5=AE=9F=E8=A1=8C=E3=
=81=97=E3=82=88=E3=81=86=E3=81=A8=E3=81=99=E3=82=8B=EF=BC=89=E3=81=AB=E3=81=
=A8=E3=81=A3=E3=81=A6=E3=80=81
+=E3=81=93=E3=82=8C=E3=81=AF=E3=81=95=E3=82=89=E3=81=AB=E9=87=8D=E8=A6=81=
=E3=81=A7=E3=81=99=E3=80=82
+
+``git format-patch`` =E3=82=92=E4=BD=BF=E7=94=A8=E3=81=97=E3=81=A6=E3=83=
=91=E3=83=83=E3=83=81=E3=82=92=E7=94=9F=E6=88=90=E3=81=99=E3=82=8B=E5=A0=B4=
=E5=90=88=E3=81=AF=E3=80=81
+``--base`` =E3=82=AA=E3=83=97=E3=82=B7=E3=83=A7=E3=83=B3=E3=82=92=E6=8C=87=
=E5=AE=9A=E3=81=99=E3=82=8B=E3=81=93=E3=81=A8=E3=81=A7=E3=80=81=E3=83=99=E3=
=83=BC=E3=82=B9=E3=83=84=E3=83=AA=E3=83=BC=E6=83=85=E5=A0=B1=E3=82=92
+=E6=8F=90=E5=87=BA=E3=81=99=E3=82=8B=E3=83=91=E3=83=83=E3=83=81=E3=81=AB=
=E8=87=AA=E5=8B=95=E7=9A=84=E3=81=AB=E5=90=AB=E3=82=81=E3=82=8B=E3=81=93=E3=
=81=A8=E3=81=8C=E3=81=A7=E3=81=8D=E3=81=BE=E3=81=99=E3=80=82
+=E3=81=93=E3=81=AE=E3=82=AA=E3=83=97=E3=82=B7=E3=83=A7=E3=83=B3=E3=82=92=
=E6=9C=80=E3=82=82=E7=B0=A1=E5=8D=98=E3=81=8B=E3=81=A4=E4=BE=BF=E5=88=A9=E3=
=81=AB=E4=BD=BF=E7=94=A8=E3=81=99=E3=82=8B=E6=96=B9=E6=B3=95=E3=81=AF=E3=80=
=81
+=E7=89=B9=E5=AE=9A=E3=81=AE=E4=BD=9C=E6=A5=AD=E7=94=A8=E3=83=96=E3=83=A9=
=E3=83=B3=E3=83=81=E3=82=92=E5=88=A9=E7=94=A8=E3=81=99=E3=82=8B=E3=81=93=E3=
=81=A8=E3=81=A7=E3=81=99::
+
+    $ git switch -t -c my-topical-branch master
+    Branch 'my-topical-branch' set up to track local branch 'master'.
+    Switched to a new branch 'my-topical-branch'
+
+    [perform your edits and commits]
+
+    $ git format-patch --base=3Dauto --cover-letter -o outgoing/ master
+    outgoing/0000-cover-letter.patch
+    outgoing/0001-First-Commit.patch
+    outgoing/...
+
+``outgoing/0000-cover-letter.patch`` =E3=82=92=E7=B7=A8=E9=9B=86=E3=81=99=
=E3=82=8B=E3=81=9F=E3=82=81=E3=81=AB=E9=96=8B=E3=81=8F=E3=81=A8=E3=80=81
+=E6=9C=AB=E5=B0=BE=E3=81=AB ``base-commit:`` =E3=83=88=E3=83=AC=E3=83=BC=
=E3=83=A9=E3=83=BC=E3=81=8C=E8=BF=BD=E5=8A=A0=E3=81=95=E3=82=8C=E3=81=A6=E3=
=81=84=E3=82=8B=E3=81=93=E3=81=A8=E3=81=8C
+=E3=82=8F=E3=81=8B=E3=82=8A=E3=81=BE=E3=81=99=E3=80=82=E3=81=93=E3=82=8C=
=E3=81=AB=E3=82=88=E3=82=8A=E3=80=81=E3=83=AC=E3=83=93=E3=83=A5=E3=83=BC=E3=
=82=A2=E3=82=84 CI =E3=83=84=E3=83=BC=E3=83=AB=E3=81=AF=E3=80=81
+=E7=AB=B6=E5=90=88=E3=82=92=E5=BF=83=E9=85=8D=E3=81=99=E3=82=8B=E3=81=93=
=E3=81=A8=E3=81=AA=E3=81=8F ``git am`` =E3=82=92=E9=81=A9=E5=88=87=E3=81=AB=
=E5=AE=9F=E8=A1=8C=E3=81=99=E3=82=8B=E3=81=9F=E3=82=81=E3=81=AB
+=E5=BF=85=E8=A6=81=E3=81=AA=E6=83=85=E5=A0=B1=E3=82=92=E5=BE=97=E3=82=89=
=E3=82=8C=E3=81=BE=E3=81=99::
+
+    $ git switch -c patch-review [base-commit-id]
+    Switched to a new branch 'patch-review'
+    $ git am patches.mbox
+    Applying: First Commit
+    Applying: ...
+
+=E3=81=93=E3=81=AE=E3=82=AA=E3=83=97=E3=82=B7=E3=83=A7=E3=83=B3=E3=81=AE=
=E8=A9=B3=E7=B4=B0=E3=81=AB=E3=81=A4=E3=81=84=E3=81=A6=E3=81=AF=E3=80=81``m=
an git-format-patch`` =E3=82=92
+=E5=8F=82=E7=85=A7=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=
=E3=80=82
+
+.. note::
+
+    ``--base`` =E6=A9=9F=E8=83=BD=E3=81=AF git =E3=83=90=E3=83=BC=E3=82=B8=
=E3=83=A7=E3=83=B3 2.9.0 =E3=81=A7=E5=B0=8E=E5=85=A5=E3=81=95=E3=82=8C=E3=
=81=BE=E3=81=97=E3=81=9F=E3=80=82
+
+=E3=83=91=E3=83=83=E3=83=81=E3=81=AE=E7=94=9F=E6=88=90=E3=81=AB git =E3=82=
=92=E4=BD=BF=E7=94=A8=E3=81=97=E3=81=AA=E3=81=84=E5=A0=B4=E5=90=88=E3=81=A7=
=E3=82=82=E3=80=81=E4=BD=9C=E6=A5=AD=E3=81=AE=E5=9F=BA=E7=82=B9=E3=81=A8=E3=
=81=AA=E3=81=A3=E3=81=9F
+=E3=83=84=E3=83=AA=E3=83=BC=E3=81=AE=E3=82=B3=E3=83=9F=E3=83=83=E3=83=88=
=E3=83=8F=E3=83=83=E3=82=B7=E3=83=A5=E3=82=92=E7=A4=BA=E3=81=99=E3=81=9F=E3=
=82=81=E3=81=AB=E3=80=81=E5=90=8C=E3=81=98 ``base-commit``
+=E3=83=88=E3=83=AC=E3=83=BC=E3=83=A9=E3=83=BC=E3=82=92=E5=90=AB=E3=82=81=
=E3=82=8B=E3=81=93=E3=81=A8=E3=81=8C=E3=81=A7=E3=81=8D=E3=81=BE=E3=81=99=E3=
=80=82
+
+=E3=81=93=E3=81=AE=E6=83=85=E5=A0=B1=E3=81=AF=E3=80=81=E3=82=AB=E3=83=90=
=E3=83=BC=E3=83=AC=E3=82=BF=E3=83=BC=E3=81=BE=E3=81=9F=E3=81=AF=E3=83=91=E3=
=83=83=E3=83=81=E3=82=B7=E3=83=AA=E3=83=BC=E3=82=BA=E3=81=AE=E6=9C=80=E5=88=
=9D=E3=81=AE=E3=83=91=E3=83=83=E3=83=81=E3=81=AB
+=E8=BF=BD=E5=8A=A0=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=
=E3=80=82=E9=85=8D=E7=BD=AE=E3=81=99=E3=82=8B=E5=A0=B4=E6=89=80=E3=81=AF ``=
---`` =E5=8C=BA=E5=88=87=E3=82=8A=E8=A1=8C=E3=82=88=E3=82=8A=E4=B8=8B=E3=80=
=81
+=E3=81=BE=E3=81=9F=E3=81=AF=E4=BB=96=E3=81=AE=E3=81=99=E3=81=B9=E3=81=A6=
=E3=81=AE=E5=86=85=E5=AE=B9=E3=81=AE=E6=9C=AB=E5=B0=BE=E3=81=A7=E3=80=81=E3=
=83=A1=E3=83=BC=E3=83=AB=E3=81=AE=E7=BD=B2=E5=90=8D=E3=81=AE=E7=9B=B4=E5=89=
=8D=E3=81=AB=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=E3=80=82
+
+=E3=83=99=E3=83=BC=E3=82=B9=E3=82=B3=E3=83=9F=E3=83=83=E3=83=88=E3=81=AF=
=E3=80=81=E5=85=AC=E5=BC=8F=E3=81=AE=E3=83=A1=E3=83=B3=E3=83=86=E3=83=8A=E3=
=83=BC=E3=83=84=E3=83=AA=E3=83=BC=E3=81=BE=E3=81=9F=E3=81=AF mainline =E3=
=83=84=E3=83=AA=E3=83=BC=E3=81=AB
+=E5=AD=98=E5=9C=A8=E3=81=99=E3=82=8B=E3=82=82=E3=81=AE=E3=82=92=E6=8C=87=
=E5=AE=9A=E3=81=97=E3=81=A6=E3=81=8F=E3=81=A0=E3=81=95=E3=81=84=E3=80=82=E8=
=87=AA=E5=88=86=E3=81=A0=E3=81=91=E3=81=8C=E3=82=A2=E3=82=AF=E3=82=BB=E3=82=
=B9=E3=81=A7=E3=81=8D=E3=82=8B
+=E5=86=85=E9=83=A8=E3=83=84=E3=83=AA=E3=83=BC=E3=81=AE=E3=82=B3=E3=83=9F=
=E3=83=83=E3=83=88=E3=82=92=E6=8C=87=E5=AE=9A=E3=81=97=E3=81=A6=E3=82=82=E3=
=80=81=E4=BB=96=E3=81=AE=E9=96=8B=E7=99=BA=E8=80=85=E3=81=AB=E3=81=AF=E5=BD=
=B9=E7=AB=8B=E3=81=A1=E3=81=BE=E3=81=9B=E3=82=93=E3=80=82
--=20
2.52.1

