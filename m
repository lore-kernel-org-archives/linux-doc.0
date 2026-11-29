Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960656;
	b=H4eLGEeoQF2Bg4kID28wwNwme0+Wud0+nx06RS17vNkPjxzRvZ4mLsovs0MErBj2nCm5
	 Yib9rJ5VzYCLyfqZ+GRQvRnjdXLjwH8OcfoBPgH4250kvzKItB2xanBiC7QuWSNfBb9qv
	 pZ4z0RtgnO0+9R5d/x6ut2OgP0reCA5YScbnDV1JU2aVVwE7EtNYzHENOixaizXDE8vY0
	 eB0FEiCG58poDKfzQj7TyfEpAATWkEuBSuOLl7EdnJqrBHnzes2gVAYcR+dQ0UyBdOYhy
	 cr1SpUaq4UdpX++OeTlN8mOoeDIlJ42jvHKrf4jSuoo8yQFjp82k1zNMpFxqVY8+a5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
	b=sVSxlL2GAVcrWwjMBfD1unmSD200rwB5SRXLtUBIScGZNvteySHS0soSLr8JIQoNslMs
	 /5bctcsymbn+IEkVatyKETzkHyF6RCEwkIMiFZt2h/ZihBBc0yAl7PYNaMa5n0WclMfej
	 a/TV8FqtrV53MO5IQFD//1YR7lWlzIAo6igoKa8plCKXw1hGLofapgEz1d2lN9OD6/5Zp
	 7VmFRqOTgG80qoIaB7Xs8qgDVb38x86DwvpTHcWU+YzRGosocR3e7OXggo4xAzLOc/M4/
	 yIVtH1Vf/JvIRyD6qxMh0v6KXKoNPl9YKV2uy1leM4nnOQeVK6DYzClBzUSISTNR/iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frMxa6Q7;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F83E606A323
	for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 13:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F83E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frMxa6Q7
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386bd881d39so1571906eec.1
        for <linux-doc@vger.kernel.org>; Sun, 29 Nov 2026 05:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960655; x=1796565455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
        b=frMxa6Q7oExky/i4FVa4b++Bca1VNmFizhXrT2IolPGoX5gSqxYW0pA2CBwbXen2Ak
         Nci+uyJgiIIkyRmnql+10nTijami1Ux/XVysvVbuSXZ7eLoSPJGqa9hZouzkU0PXzvvP
         2Ksblp1wCHUnDkvWFeXfyoEneMk2c5sa70sIhu29nO4ujxaZRcBXTfqZ2Nb/1C3dHpZm
         ZcHWDTGtcvCW1t/2oaWzEGqDpQL4ek+MdS1T1oTWmYuVzSR/Y3F+rjj5hNIUSEZhA9aA
         QsQkxn6E49p0h0nH+kpNliowx5wjOptTZ2dou8niok8dbA5iQ/LoTmqdKZMDzuk6QBis
         Ag7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960655; x=1796565455;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/faUI1zJ0Euu6DL/5yF2O2KF7pndPoR6MrCmbloBLUQ=;
        b=vkuPfAlojp4gn2PV37A43r5xTVjUZiDSViR7KZgZYcQR6q5eszBJ2J5t8VvnWkRYkE
         AL3xBmxrUDRv1StVZczw3VTbe9Y1iqoiFINp4rj1ns7fzSKYnzUX0QW+VqFPAxnBX+cq
         wJ5HyyZIm6jM73GLJhmSiiVQBLBECAEVzwbscMxaz3SthISiqGU6dTHQcKmEv0Ef23p/
         a66iaIH7V0uAcMlWkyyLVnX+mVV/hOUoEFdp15EZby3dpeYS0M3FPkvyxHciSygS8beQ
         kjTW6QPtSapzPcGeuR1fUuZ1v0nrbnjp93pMNpz03dR4yA2/p09fuaJ4ztCe7cFPs4xP
         ZMOg==
X-Forwarded-Encrypted: i=1; AL+hErGe1J7HSAOSMgPMEZluJzixl3o2F7c/DU2IPEPojV8GVnhJam9RCmdKX7vUajcqxb09Futp90zJre4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QYetwKGiXBOdaRqlW8dmVyPKwpXL1nV0qD8nJ0xOc+Cv6VtUl
	fMdawIb+DQVKRe1ooQLoGPQ7PlFlySefpTDbhcbhFMGj8JO15KgS+xiv
X-Gm-Gg: AZFdTZf33Ee2Xx6JX8M2wXUjEDQbpM17GkGz3XBMCyjso82Nc8l/sRT4FFXgYQgcuCx
	G7IMwWFOtMcV0I17c+pbGzLjPZgQlK3yabA4g4tqdQ4vZFQ147nbsMArDVvtf12DR+AQRmYlA7c
	LcUg399Lpd5SobRuEE/nWJeGm+9Al7vwau5Ob+c8jV9vKn6lVC90cEetCb5goXy3xBWdeeEnXUF
	NeVjltaJKsPb+cIthmnKxudXJKwxek8qbM9ntlGrCIdKVL1+xDFYBv9Sqb9NHt6lWBA8Hs6dx5j
	Wb2+Ae/gwAXBQ2o13S7gijcgxnHHoVBnIJeGbNonXOjMLii/JQtzChyGCcRumXSG6TcelfuFt71
	0JfRKLp7YkuufDlnaFx3sJ4CQwe7Qr94peYt8rQpWclW1hjuRPo+qhcvP0bFcZf34oNu+2n2o0h
	d1IU2XU4XM3HaMrxCOGK84mH+W9Nd6lYMXi9x7m4YUrc+fO15TvlWYeDvy4NTcPVraU1WZtj45f
	hdE1Zbe/lC2h6BAnmJ4t7Kq7YuVFCfKYsWQ3BlrpCCkOjmAJhRFxwGvtaaw6AWn2Jx25SRw+uP6
	2CTJ7g9L4i88Dkat7OiY6w58YxlAm0h2lcqUsxNd4wsS0ea0PUo=
X-Received: by 2002:a05:7301:550e:b0:386:e952:3455 with SMTP id 5a478bee46e88-386e952358cmr8695160eec.34.1795960655111;
        Sun, 29 Nov 2026 05:57:35 -0800 (PST)
Received: from [198.18.0.1] (104.194.78.75.16clouds.com. [104.194.78.75])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385f68bc0adsm85803428eec.13.2026.11.29.05.57.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 05:57:34 -0800 (PST)
Message-ID: <ef211224-f9fc-44fb-ae35-a17366f43816@gmail.com>
Date: Sun, 29 Nov 2026 21:57:29 +0800
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] docs/zh_CN: add clang-format guide translation
To: Dongliang Mu <dzm91@hust.edu.cn>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261108070826.2000511-1-dzm91@hust.edu.cn>
From: Alex Shi <seakeel@gmail.com>
Content-Language: en-US
In-Reply-To: <20261108070826.2000511-1-dzm91@hust.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 2026/11/8 15:08, Dongliang Mu wrote:
> Add the Chinese clang-format guide to the dev-tools index and point the
> coding guide at the translated version.
>
> Update the translation through commit faa395bcda43
> ("docs: fix typo in clang-format documentation")
>
> Signed-off-by: Dongliang Mu <dzm91@hust.edu.cn>

Applied, thanks!
