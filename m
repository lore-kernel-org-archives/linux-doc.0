Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966140;
	b=Xdqvc//Pj4Yz1rUiNbrfhneg6vrCr0uvcf+j5ef6t/kBptdckdpQBmV2BZP/V/7i8EJg
	 FlqKNo6HNtJgx2Z4TVE3tpq6pTonnfhBGXcO3o4S4jXMnVAO2wqmpMEa4o5abJsplooRu
	 UZjI4x1bwpuFdlFJaL/EcEh48Q4+PNLORx+atAghLXUfA8SbxLf00f4UBS+3r1dXZRhiH
	 QM6sNm9yi7GTlJDVE1JfagaU0G53d7Ew1C3VIxzjT4+78ZlYOWf7/vp4Ult1dvVSAyI+6
	 1U8GHT0v0SLe6k5BqRiExeqsfvbEkoqMHkiVYiUvQNmiPUIzHdoom6Z8WnXbwUBnOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
	b=0d5Bd8i5e5Q9BMxfFM0RECqMbLX9iFRpOZqnz/S5GgAisFAR173WJFidolnSrP67TSEI
	 3ZzoaMHqEif3e9RHeOthEYHkfRGmHYcAUtPMiOA/3DjViP5lQ0qYP2krGPSaCUYZHuId5
	 KJMKr3OCYOIT5tlU8O6pOAcZINry2Xhpe2m4HaesSHatNsFGNk4xh8FcvUR4ckQPxTSN9
	 C6+nGAvRkWEqSc4lWHPLYarosHpQ/I0GrhB04UEsjw/YmrNujl+b8yIIugJ/fpA0y+n+N
	 wundRMYWL/iO80+FtxTgvyt3PnubqxqB89ViD8rRT41kg7k2W0Dy0hUWuC5q9/59iVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="JxYzm/OQ";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CBB606A682
	for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 19:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1CBB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=JxYzm/OQ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f13c94e364so263031f8f.0
        for <linux-doc@vger.kernel.org>; Tue, 22 Dec 2026 11:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797966138; x=1798570938; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=JxYzm/OQ7r1QDIHPuCgw/Q4ROtbixAvb7AbgoUKHpjl8NATovvBLiPCKeYZUTzi1mh
         NpQFJoeRyVmOMzna5Y4wPjml3mXLtW+zyizy2dP2h4+oUwMs1khBjcn70z3s00hfKVf0
         l8gPpghswximEcedhXDpdVhr8FeYuERrOPT/E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966138; x=1798570938;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WkwAKWe23NeQjqCf/5dMGoQwdfN3UesDF1yvDUSi6A8=;
        b=HhL/EofVr7TGM1R139XaLR5HLdelVZuyQFvytfQIud4Bzjpt4tzMFOe+9BgzahmPAG
         xr9pWKdDDq1YH74SkxtpadoagctN7ppjGZAY4MqpzQuTpFBo7BwOJGm/VfhheERdsfMd
         81YDfAv3V1uvAHeQOJ2uMScvQbciYouyB7LfD4QOnTun/CJJ7J7RraCV1l+YGhuOMPeC
         0jz9Smv1a+f9DIc25Tr+uHJfXHpjzBdfkJIVBslZGcxATw1GM5kNEPmThO5e1FklbPV9
         arSOUU8Thbn4IWGKhCeKzWTjOQWKOMm4LpbKZlKHPNcM8NcxqisGYfcClX80rt2ZVSGV
         nTBQ==
X-Forwarded-Encrypted: i=1; AL+hErHcwqz1nkRm4uSfAWoB+8YPPSur4tMeH17ST0DVNCUoGZU5bJ8/uNxiZabS7XUpikWVwz9yfi5NqvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqN5/6bhx48cQZglviIdO1cqF35hAMv7IJC9j4Fvyh6O1JZ7S/
	2AtvMjyqIJ8piE+1LabH9Tl6Zy6Da1rqsAD2HBApL/z2iF1K9B4RR6VycBHmObj3Irk=
X-Gm-Gg: AZFdTZczfX9j71Wg+lZHbZoFIu1stpAuVGdlopSVL3MUERWsziIQxrDyfDS1dk1oPPf
	SO89POtHfd/M5QgyyK8qLgLzvDagONexEzn+Kf0LezDbAjdiDCs0ax+YP4UP7HyfWaiEV2L7IhD
	qdTp0bGczBxyJcWhSs2mNO33k1N1PBGz/SVbJ7vXKeyLBKAOFhv2CE0Mi0PLKR2/ZAn5yV7qtxM
	x8Q7qLEbLLdWrF0UNavweF3ZeaG28W1N/CnfYW84OAeQIiV2MYJ77M8QzwyWNC1C/nRg3AZK3fr
	ZYC22i13Hddv7/Ut2IXTXQ3BKGPsa6D5dZvp7lTtZyhJNI4zuikB/53W/0BZNURrlZ1srdpmIrA
	3IZCBP16zjktGmgWq5Aavw4fH1igTx8jVurcQkufhTY1Zr64aK6Ac16sHdr50Nw/0QpVUsO7PhU
	5Ot6SyijFE4rlco7LoP/VWAuqh+G6fNHQDWsUzE//0t+B/z6YqyvXlKtNnVXtXPuhJArA/nwn25
	NGxg6RCL14cdVVDSkgBNQptxz3NKnnXf9b4sk/EMPX71qxZJZYVcuKNzU0+REqTHJeKUg/0WZRC
	kIkXiwoUx3OUCbTuXvrhD+slwmMsVge90Xn7odqW39joU/kIVhs9w6HbbJi1emPaj5jwKlAuJE1
	sDhUty26jnJbGBzt7eTrFzuLp7eYKELGuukeE2a3FDzp1TdEeMVp+LqaJNA+jytzftmcFUCuZkh
	UxtOBFjzWC+7KzSb+esrvjN5z6CtNs3sAGl/WYLIbPAIBDJ0417+HhhJ/SH8tfZYrdPRUHTpSHU
	n7xpbEtb0Rv
X-Received: by 2002:a05:6000:2ac8:b0:4ee:af0c:4239 with SMTP id ffacd0b85a97d-4effbcc9060mr3961361f8f.33.1797966138309;
        Tue, 22 Dec 2026 11:02:18 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a01::c01])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm26453607f8f.40.2026.12.22.11.02.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:02:17 -0800 (PST)
Date: Tue, 22 Dec 2026 19:02:15 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/8] selftests/liveupdate: catch incorrect file
 accounting across kexec
Message-ID: <ayrJNwdvEp2YwKsM@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <2d32f03a657786e0bd80ac64b6723c9ec1b9a1f0.1797802756.git.chris@chrisdown.name>
 <179788894483.2551658.3863805247396681837.b4-review@b4>
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179788894483.2551658.3863805247396681837.b4-review@b4>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Pasha Tatashin writes:
>Worth also retrieving MFD_RETRIEVED_TOKEN a second time (checking
>files/retrieved stays 2) and calling luo_session_retrieve_fd() with an
>unknown token (expecting -ENOENT and files/failed staying 0), to cover
>both cases documented in patch 3.

Good idea, I'll add both.

>Calling read_luo() before luo_test() fails instead of skipping when LUO
>is disabled (or /sys is unavailable). Save any open error here and check
>it in stage 1/2 (skip if /sys/kernel is missing, fail otherwise).

Whoops, yes. I'll fix that in v4.

>With the patch 3 change, please also snapshot sessions/count and
>files/count here and check they are 0/0 in stage 1 and 3/4 before open
>in stage 2.

Will do.

Thanks!

Chris
