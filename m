Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674488;
	b=1B7+0rejAFSWmuS27ysJe0ea0/mvDvcVbPbOHC+lI+FU8gLf0IdToHRUntRNzvXg73qE
	 DGiKqvKwp53klyY1K0rSoELd524kuvJQAN26kbIhyc4Bs6YhsAcPOXcAVnRI2I7WMDZ0T
	 WNzTidEJ6e4gWknpgtrWyGlF40VgatiueHbghfw9jfsWn3fGi30XMv5mOKYQchR+SY7e+
	 BpOCIPm6jdC1bjAa1DZ51o/dJY1IEKEgM/EOpxyK4EsiwOIaPW9zp5JCZEJDKIoxY5sQH
	 UpkvafQ4JtWcoVhw8gop0Ca3VH6wsqbw42nHisSARy3WoNupXHQrDU9+wGesecIoZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
	b=RYmHVH2SXy7oRvAqKVGoHJBsuMBG4fSZyVRyhjZse8fflcw8G3oN0O916U1T4qz3pIDp
	 Okik23OTQVcY0ynDeVXUzbsv4e80Cy3e5tKalzKTNCg//cSAW3Pm0J0qsNotoSBo8mIWt
	 4xx8kN+PLxN2kY7fGnKtnmclj21iaknJLKa3+3arpjswTi5jurm7l9jc3ac1D0ZTgEzKK
	 QHYvi8hJ0djaSJyTlFhv/cFw8oUAfFTBajd4cwD9Sb7Wwlh0MLemYpQU9gpm4zTEvSrW7
	 TjYoGGVNW1YidqMqdZB08GwSEyYPVn8anCtdl7Qnw45EGjtvtB8xkhvjgTWZ+FwthAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gLBOCf;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C98606A32F
	for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 10:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C98606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h9gLBOCf
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so1238650a12.3
        for <linux-doc@vger.kernel.org>; Sat, 19 Dec 2026 02:01:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797674487; x=1798279287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
        b=h9gLBOCfujLw6GKVKuE76MMgoIbGX4X/6mwCSEKfMNOuSSxauS0sPOPmp2NEeZnwaT
         thGCsa78pBswKP3IHVmU2SsBTvpWqKbQnQRmFdYTtLLy+wKE4w1D/PRlP+LYuFUJLrMC
         /EJJsVYmwvtYnHhLeJSDb93XsSI9yfLpSvGUFAf7DoLTerj0L4VEkr6sAXFBR97L5pzP
         nDASw4T87/wU+zubXwtYoe9Vx2oXw+1xofcSFPoSY9TcD3/DVR35tt3XA5CfmMHuru/O
         g3tmNx6iZ7bCxdst3pFr6NV4ATNCoza7V8bhUGnAch63qXjRpc5YJmPvKWFHUKndpX5Y
         Upcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797674487; x=1798279287;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VeSC+egPZjziEF2ghTptLCQE3zhA4v2qP2kg0/YgBUU=;
        b=jhIWs+R5TAZBMUGErEjTzemLul2nao3OaHL5fl+UiHgnaSKzOQE05dCxffX5P9923R
         jhRo3J9xJqDjMszVTnyCHThly7QIaIWVWVHHJKXh6ViNKjASOflueFSwWOXDUC5OSvc5
         V4+KrPbU+2b4XSa1NVpX6UWM4p8o4zAOtmcCC7Akq4tox9js2vrIabUSk2v2tMWZm3mE
         Wjxqg/Va8wW3Amq2dQ2B7u8PtLGSI7YFKFmYLapW8WkoT5gla2SnIJYzSruUAz/n1WRW
         i0BdMDsn5eSNZKS2L8xCNz39drlv6njDEktyWQZ88GX/A836+HOcCZ3rPWoM6vnp5OfC
         oMwQ==
X-Forwarded-Encrypted: i=1; AL+hErHHvdVu7EnelcaD1Br2kLQItX7XGsZhZDGEXewlvjXGiVs83muN2YBNX7xbF6L/2R9RGmkypLReEOg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEARo4NYb25DUZFe1fVGb/Gn3Pu8nHM3FIL66DeNAbJ36vgMIz9
	SFxCsuZwcJZokWRH66UA0VxJhkc4OwApkaFnpm4ngo7X4keUt76wbLb8
X-Gm-Gg: AZFdTZeK+SWi58Fyk9i9hZfThEYiau2QsUTEH718PBnnWsYWG8amPK2blc7aBysK2Yb
	N0xJGXBgrBvdew2/Jky1a2CkkLd4+DrQoYVuyI7kWGYvj86DAKlgVsxQPuXSlV8hkBQ481uwCHP
	1lgF761NvsGJnz8cqSDyWFijP5qDh2g25wkvK3Pm4PQT/fNMaUStDI+a4rvXbtrP72Ltz8Hf3hV
	9hXY9OdfFGDj9lhCNWMX8sLociS2YFIZKw0ria5eIkcQ8G0yv29xfrBJIyMjKzqdgcIQEg+De1r
	c0VZGf6tvK6/fI7ncgFlRjCxLME0snY5S+8DXIKi+N7NvFjwfAA9BDZuWZMN3W5xYgrvie6UdhP
	evRwkvO9vSqo8Cf/afS2H7Nlr/AqgT4uUid5xSQdd67Q69VJpIbS0JVQaQ1rTnYaLTSqgK/86Zm
	+8owxPEqsm19kJXprn1jYmrQyCU52AnAZpd3+ZLUrPxZqzr4ZenH88SxpvqVJXIG295T7G7pFgt
	hnmugRwwlIVLFAeAq92pHUmf3ky3XdMPsjHZEeP3j3aa3gXY+w97vjBll6xwmOXwGl+SiTmT6Bt
	VELZ7dJJEXfrV4pR+2J5rfMbipZ3phV62cXwmXRNuGw7HoXM4R6iKOY/eDr4jVEDLh+JpS1QCDI
	BTEgaYa0Jp2jO7Y6eWxHOCLHIYB1FxxonEJswNBER4q0MOIyX1vDoWLSjb6CUc2Cd084+aF4ocw
	==
X-Received: by 2002:a05:6a20:c904:b0:41a:e1d6:7f0f with SMTP id adf61e73a8af0-42cb7d85ba7mr1222693637.87.1797674486634;
        Sat, 19 Dec 2026 02:01:26 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([210.79.151.26])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1146714a12.15.2026.12.19.02.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:01:26 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew@lunn.ch,
	kuba@kernel.org,
	willemb@google.com,
	kory.maincent@bootlin.com,
	corbet@lwn.net,
	linux-doc@vger.kernel.org
Subject: [PATCH net v2] docs: networking: ethtool: Fix the C33 PSE substate list
Date: Sat, 19 Dec 2026 19:01:14 +0900
Message-ID: <20261219100114.532-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The kernel-doc directive for ETHTOOL_A_C33_PSE_EXT_SUBSTATE names
two substate enums that do not exist, class_num_events and
pd_dll_power_type. It omits mr_mps_valid, so the generated page
does not document the underload and open connection values.

List the eight substate enums in header order and remove the repeated
introduction. Leave the PD_DLL_POWER_TYPE state unchanged.

A comparison with the UAPI enums indexed by Coevon, assisted by Codex,
revealed the mismatch. Running kernel-doc -Werror on the UAPI header
with -function for each identifier in the directive produced seven
substate enums before the change and all eight afterwards. No kernel
selftests were run for this documentation-only change.

Fixes: e46296002113 ("net: ethtool: pse-pd: Expand C33 PSE status with class, power and extended state")
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
v2:
  - Regenerate the patch against the latest net tree to preserve the
    diff headers and tabs damaged by line wrapping and whitespace
    conversion in v1. No change to the intended RST edit.
  - Restore the single-line Fixes tag and add Kory's Reviewed-by.
v1: https://lore.kernel.org/netdev/CAMrKeeFe7BYfWAecjC+adkWZtB=S=N0Mvc1b_n7gerVH2Uk6zw@mail.gmail.com/

Codex assisted with the comparison, edit and commit message. AI tools
also helped check the v1 mail, regenerate v2 and test application.

 Documentation/networking/ethtool-netlink.rst | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/Documentation/networking/ethtool-netlink.rst b/Documentation/networking/ethtool-netlink.rst
index eba226c79..81e746a84 100644
--- a/Documentation/networking/ethtool-netlink.rst
+++ b/Documentation/networking/ethtool-netlink.rst
@@ -1875,17 +1875,16 @@ the extended error state of the C33 PSE. Possible values are:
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
-		  ethtool_c33_pse_ext_substate_pd_dll_power_type
 		  ethtool_c33_pse_ext_substate_power_not_available
 		  ethtool_c33_pse_ext_substate_short_detected
 

base-commit: 48a871a505d87c116a7b9d88d74b9b0cf4e9280a
