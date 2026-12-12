Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797047431;
	b=CBjq2WOTj+URwWJLTZ26e7BVtmo+MtkFeWvS2VhvXW3E8NZ8iZxz5hyhiX7J1dzz55na
	 s7lu4I+UohGE1aZA+nirYcNSTinxv8YUfjBlOH7TcD6g/kvpKptFsDt4nMk5AreyiSABL
	 87QhLCTPWW9j4cuxseDgFXsdBRYjJ3HOW4Vq8AETVStLRBVlN3w8MBhR91l/XKdw0whlI
	 i433d/DxkmJSY1SiB+gTg0eWcDfG972Xr8QiuS8BYueqXCie2t2qvJ+16dnhY86dmx2GC
	 zWWahTWL3JRMlbw0qVftlsR0iRFhmnxCfB7U/riRIRbZMiuX8N0WDAVUtqpXJGk4DCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797047431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
	b=qiivhdqa1N4aU7XCeqhb37YEGItjOOa0+L42+GDaF2s0Xkb5/FzIdAaQDL6l+pe20xws
	 trgTa33FYZMRzQ3m2KXw1j/Lpi0PcDI3xbXMZYPe4NDAcAFP3l21GHAVXwVI3v/xTGAy5
	 /+9STr/STHzfu3tifEkA5xYITB1KGVJcWK5WyChLx8LKY5mmL7e9TvmQwJ2AQiwfs/I6e
	 F6Ibj/Q6WPyx81BzF00hfEiavY77R+Jw8ux/X8OCxON/OOuYJfiefcpi8xnXtHkWQVeOd
	 79CSmqtahoWAKyyy43okY83xvp6ZbIIE4Aj85ca04KUFIq+p2N4rAQflK/C8s+JgG7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR991b0f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD29606A325
	for <linux-doc@vger.kernel.org>; Sat, 12 Dec 2026 03:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AD29606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XR991b0f
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8a1f59d5eso1757021a12.3
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797047430; cv=none;
        d=google.com; s=arc-20260327;
        b=JqCkFGS8pekc6IxdMVLmJt93cNN3Iv+P7eZ5hk3ZISkGutnjGF5s0apmMILY0v6YU0
         xQPuy88RDm88+DMc7aBBSsHLMcSSDQXJWZcuLOX0zoJl1gQYABuhUeQ3JI5vmpffKXl1
         dNcxiEa70H6VOXFSwrJqVq2g6Pz7IoM6rUccpGRdYiFjhBbw+nwMqfVlA4fYyNosDWoy
         9W5SAaVJs6v2VvNkGr4BeIQcfrzDsYMOFIDzFIHft68TQyQWNZfmQvLmS7nDJ1sha19q
         3QIRJJRFZlK4uCbN8T5qz/yYQAdjxF+tlwMrD5ImBPHDTdPZREB+ORje5f2/hIXmFFPB
         9J3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        fh=7xwjrRwgNCjQw4PUJdlcke+mH3N7lkvTNHR5ti3nSHE=;
        b=MT+FEtAiv9A9PcR09EL8KxLYZalqXlf4KkRUvKNHYgIkMRXty2Grs07uhgWQ4grNBM
         iU5K3750m0crTAbS7R/KuHaUmjOT26qIg1ZaCQMn/BX+Z44ahww1f4hmYUHJmWoJ/1lB
         mG3SRQdHkJ8ru9GqOod96jPdAWOaYlSlXhV+SWmyTy/U+QBwqdzNr1w9alTzyE5tmq8U
         T6mk+cMKqsWLkdoILDL1u1rdO4a+CVDCX/2MJ7cWIxTwH7YQfW0Ia0oZqxV9Y9YtjxDo
         vpfIkjIhYzy82OJxD45r8/mLunRcFKK7RSLUJBW0jnAmwTax3LhPQVZAVYzs9pgDrZlA
         ff5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797047430; x=1797652230; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        b=XR991b0fPoDTBZU1gk/IdG7k6+BTNAit/zHm/EKqECX8AxD3yENQmD+Ieazar2UyD+
         7uc2CiagoqS1pgnBE/e9VjC8nhmiOqYvIYlQXRbfPvQKRP6eoERNCaljEfvjL6xmLBbl
         jr7KZUL58xAtOAcGpkfAL3SuEJaMhzmu8eLnuRXjZuk2xWVH7emwAcfCViDdVuXBSxXU
         izYItDgGmii9ss5osmr84ftoa6/rK3RNswp+t7/lTfJa//AIjMCxlXdAqfMwsuDqg9AT
         IH/YdzrKTd/p9/ftIXCWj8ZdyIejzlMQc7V/LRTdEUC6p2vgWl6aEyeBQ4EEsUjBRXfM
         6WNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797047430; x=1797652230;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HWThkMJdqecBfz79agMRDfC6SDCKKWx+PH9FMLzmHTc=;
        b=U5CIqyoPgpZwh4X1lQE1G+PyxX3uwOCbHQmsz9LK1e6f6rdUHDOBEYbs3d3JvazFAW
         FAmsGO4j2jsvtCqdZwchVQJsKkSRtWrfGM5XxBJps4pmncIi+P/yQRdDp9Ocq93xStS0
         D/GjP/1rQSfpSCJm9RerpKX6T7jtXH8gWAFWFtxWTxkB1D5jRIGks49ksZpHnuUFfUuR
         d10T3nQCMfqB+SK9XVjVPvEBg80qmhS70a02Thq7rx093ucm3toNIFit1tbs+ylvXjNv
         ZwSixCZhNDO6JsXxufullLC07t5bv7lt1A4/2AUxO5cmaadboqDJirMPL/PUkGaG1MB1
         duhg==
X-Forwarded-Encrypted: i=1; AL+hErE19yCyJ2/vVQsdv/kHrzeeEkfDiCmFqNIEE13RN/1yucraiFS2LpOfs0bkCKy+YhY6PwXLs5Zh6aA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKclbfUT18+C9bCic/O97sv0337N/wWw798D39zbhVWRlUV/2M
	OcrIoJv+Ve1rZhi6kJ55q101FotOHs1+qy8q/KjMT5FnyH+fHiufD631rBTP1KeO36H1mRFnjce
	eyK0X39seCRir/hiAa6WM60gWEMpBjwE=
X-Gm-Gg: AZFdTZf2o+xcNdq8BCssFrBUR1Rob8QQjP7Zs8+ycT4JiTzjl/sT/Bbygro+hft28uh
	OU3EQf8Q7eUPsRWxaDdIfVAClsnoNkN288Msb2oEdsQ27KsAaKo25GPExXvmiC/6tXMYphznl7R
	g1ncStHGgJpZFFMh1mwnTgHtsxM42jkMrxEd/u8H5J9s5/wXkDinR2PayLhSt7oCZHIdoxULFeu
	2emF36CWs9c5mOFIttUNNAI3iyD00zj5ICpFwEDciKC6CZYSwf+SlL+96RTU5CIyet32QBmcG1h
	FrgAL0ejy4Sxe+TiPiY8NhJalv9fKDAl08XPG8fN3wmcQcQSqYJSlQNxmykT321nXjGiKJEia6v
	WVuDp6AxlIvDngHlxSQ4kAN8qzNFx8Mn5DRmVHQdjJYklfBk6gj/wO+prtweoEtwgwGOUWKMBzU
	SBEEthG1eT9M9k1lHdxDi0PzNN8WmbQKgoIe0BtPjxUChZk/jr
X-Received: by 2002:aa7:d313:0:b0:6b2:2339:370d with SMTP id
 4fb4d7f45d1cf-6c16cf80560mr2064089a12.39.1797047429562; Fri, 11 Dec 2026
 19:50:29 -0800 (PST)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sat, 12 Dec 2026 12:50:15 +0900
X-Gm-Features: Aa3M54qvcYQrBDzAqdJlRBWmU_GRmLwO7QS22xlWJPWPiN3teQJHy5Kp_evwk2k
Message-ID: <CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com>
Subject: [PATCH net] docs: networking: ethtool: Fix the C33 PSE substate list
To: netdev@vger.kernel.org
Cc: Andrew Lunn <andrew@lunn.ch>, Jakub Kicinski <kuba@kernel.org>, 
	Kory Maincent <kory.maincent@bootlin.com>, Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: carson white <carsonwhite060@gmail.com>

The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE lists
class_num_events and pd_dll_power_type, which have no corresponding
substate enums in the UAPI header. It also omits mr_mps_valid, so
the generated documentation lacks the detected underload and open
connection values.

List the eight substate enums in header order and remove the repeated
introduction. This leaves the PD_DLL_POWER_TYPE state unchanged.

Coevon indexed the enums in include/uapi/linux/ethtool.h for comparison
with the directive. Running kernel-doc -Werror on the updated list
produced all eight enums, up from seven. Codex assisted with the
comparison, the edit and the commit message.

Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with
class, power and extended state")
Signed-off-by: carson white <carsonwhite060@gmail.com>
---
 Documentation/networking/ethtool-netlink.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst
b/Documentation/networking/ethtool-netlink.rst
index eba226c..81e746a 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1875,17 +1875,16 @@ the extended error state of the C33 PSE.
Possible values are:
     :identifiers: ethtool_c33_pse_ext_state

 When set, the optional ``ETHTOOL_A_C33_PSE_EXT_SUBSTATE`` attribute identifies
-the extended error state of the C33 PSE. Possible values are:
+the extended error substate of the C33 PSE.
 Possible values are:

 .. kernel-doc:: include/uapi/linux/ethtool.h
-    :identifiers: ethtool_c33_pse_ext_substate_class_num_events
+    :identifiers: ethtool_c33_pse_ext_substate_mr_mps_valid
                  ethtool_c33_pse_ext_substate_error_condition
                  ethtool_c33_pse_ext_substate_mr_pse_enable
                  ethtool_c33_pse_ext_substate_option_detect_ted
                  ethtool_c33_pse_ext_substate_option_vport_lim
                  ethtool_c33_pse_ext_substate_ovld_detected
-                 ethtool_c33_pse_ext_substate_pd_dll_power_type
                  ethtool_c33_pse_ext_substate_power_not_available
                  ethtool_c33_pse_ext_substate_short_detected
