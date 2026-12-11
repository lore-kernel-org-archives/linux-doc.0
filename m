Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977307;
	b=Vhwr6eY9oiqYd0guhZfpb7tvJfftTc42YXe2Y2e8UiJw+K7Yv1YKZy8kjBVPR9goYPSR
	 keraUKK+8Q4YdGR9TaLkdxd0tbuwzulMum9MxsRVg1Eg5xgM7LGSyfrLHwN70fjMXDr0F
	 nav9UMR6G0rzqRSCdttB/dRkGtWN4g3fOw0UkD0qvy6eMPybdFOcQcfykR1g1vdQhVBFF
	 xtpbK8POSLm1XSxxV7eY4Hj3T/bEJtCMmGiBE1uDw1OAJDxS8sBDoaMqr9j5veFfJRz3J
	 HEhOKgB07ZHorZVmxOg/Q40zghimHKD4Bf0Kl/TSD2eEw7+xqkPVrUT2D+olVbUaTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
	b=zXqNQw8zvHwFo4r09NeqkZ8O9TLbRPJDAiruHmrahbI4r3mMlizbDe+tIFpE4wEbac2R
	 wZIiyEoojGBOBLK+p7wLkJTIUNskupHFb9DpKf/30VOu0GsPuALZqZrBNrDwKRWgQhCoD
	 U1qBFmIv8dDJPoN7s27GyrfDBktbyV/X8o44B44IfwR2fUZ376GgwuM4YGPlPinNcXGIe
	 nVXdHqvObFpWY7oowkVXsdC+noA6+NfSmAirFBDCe0366IvF4wi4LmlBrW13WynnCBzhX
	 7XNlFdQE6ATd5toioV/Qh2TPHch8RtILWo5cIfIyx/ttW6KEVqPgtnky5GsPvYgbj4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIrHbKEq;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16EB60A2615
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 08:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16EB60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RIrHbKEq
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so4977665e9.0
        for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 00:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796977305; x=1797582105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=RIrHbKEqh2a64QrhiwQVnbUeUxpXrvEPH3q+Vtk7rBWRsxcLH/heoM0TYeq+GmS82s
         BK2OeBN8MLLGO09lfjZ5H7pNngjeB1pf9zXzhpJxFU5Rt0ahycRclop1DqiPQfIf2eWQ
         SGg2TldzqqQuvkPZCnHEGESl5xDtwwXDEbwtbpkNacubHUApKPxLppI/mNNTqGbr9rPT
         WV/NZ7zxZVqTuS6sbly4s+I/8msv6wJAIauUrhmg0IV5W8bc6TE4t5jlXe+LL/Az9Diw
         2So8CqNa+rMAvB3Pkh5ulsEpA2eHCjaMBXU++txzFAz+v7oFXAalKCFG8j/CW+iWm/+6
         Q5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977305; x=1797582105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mts7UyztGUZX2ILvzrxZKdtvqw0WxKHhl1T4GPt7OEg=;
        b=n9Eqj5k0Jmk9acxqAykYtBvtrTsLedI5VMiy8iHSROIn/ZiVG8VfNg7AE3ytXiLSN+
         iit6CkzxXu5Cyj+gD8y+HhtEe/7gN7YecC0llofn+/LgFHaJCx0lbC3NN8e1MJ40QB5w
         Dz//wfLIYuEMaVMJjvVhCIwC8Cbid0I7rqjRhknmI5O+K+FfwF6KGwKPsBWkQyHDN97a
         m9bqx2msFdqgkUQnKZ9PZWCoJpP+C6irfkDiNEraooxVjtyGzG8TCIAyPubed1thTBsL
         aAKhygXbeEa+w3fMAztJ5YwL8oHatR2rVrZoS77wDaGY2xoWxqRTACY/yAY6bdGAMJ1p
         gIJw==
X-Forwarded-Encrypted: i=1; AL+hErHnnkHohkozg8MfBMPTPze7w5OV7nxTQ5ZbgIYiaBV7bUrgFST11ZJR7LqIlZQY2cqw4gCd/G3uajQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9caxTrE/cm/xjRb2ZndPWqWcJJLL1T0WxljARU3JrAr5FCD6jU
	5ZiBfmb/GAdx6L0BNXQFfbBYIxfi3Y5egfmyMhGqz3FF//eq8qUOefdO
X-Gm-Gg: AZFdTZfpItW0M4EaNhe061UqgHSLo8nLIeyS11xvicZ7Q86Axf3XdE/Tu6nGbu6FrnB
	eHCfRu/fJZnOST3v0k7NRbIB2LesIO9VOmB19/rbARJ8Y7uOlnRlkFBtxGGxbz70XOocAxbV2dY
	rb5HEJlm7tHtEFJgGAmr0T8J7UjSq93nKoKqE5fBeJq0Q0sbU4Yvwa4glAt7hc2TKvuU9oxSSoK
	/8bwiutwaPFEV1oKyD3t/+CHrdqoL1nsUmQlqP8gcAPzoQCRVPnsZTSDE6sCHLm+Xp1DC3zPy6d
	GQ+TaiRjFR1yq3Uu3gUiNuJ8IL75RN0FeXhoAxp7eA7CrFBiHPinG2TNvujpIl1N3DHuKxSYgS6
	TaG9dg5x/sUwHgrsbmYFnnurTEMNvVzEaCoQ38mmfTFP2Z71lRZzteJgLWdVFoym1YXYrUpWVwj
	wsplqCBdTWmKKO+ZrhrjEr+/Q1NfD1Hk8nI+MgcyjESNcjgVttWo2rV4OMJFPxNFzEf3ghLsBBq
	m57HdCi4jlLdWmWb+MXt8YttRoO4D/bGwbLp2p/6rpK7r6e6f9AJ3XhJnxYrhrrupRLs37LU+Ad
	cvXi6EtAFl8BESjykr6Xi3AsEttxt45jEzlaLX/0X2BnPTzUhllzHWqHEzeaamhG7WsmMYtlVaM
	v8Q==
X-Received: by 2002:a05:600c:350c:b0:4bc:2534:2e09 with SMTP id 5b1f17b1804b1-4bc27a2e38bmr29609865e9.19.1796977305107;
        Fri, 11 Dec 2026 00:21:45 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b118dasm27289815e9.2.2026.12.11.00.21.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 00:21:44 -0800 (PST)
Message-ID: <89b3b0ca-2f15-4434-8501-6d53d0c8ce76@gmail.com>
Date: Fri, 11 Dec 2026 09:21:43 +0100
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
Subject: Re: [PATCH] kho: clarify that KHO is an expert feature
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>, kexec@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org
Cc: Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav
 <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>,
 Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>
References: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261210-kho-expert-docs-v1-1-5dc14bb88f7a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:13 PM, Mike Rapoport (Microsoft) wrote:
> KHO can affect workloads even when no KHO kexec is performed, but the
> documentation and Kconfig help do not warn against enabling it by default
> on general-purpose systems.
> 
> Make it explicit that KHO is an expert feature for controlled environments
> where its impact on the system and workloads is understood and tested.
> 
> Link: https://lore.kernel.org/all/CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com/
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
