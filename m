Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797174309;
	b=0AWRUaqGBQ+G6U3XphB1Zssf76RX4CJOpj6Smu9zG8OrdvoUqdNAOxHUaq6ht4e2BijX
	 Xp1Gds3a+MIbPBb4Ss+/kvsrwf0xvLwEqu5LEbmR1+UvvD3/TYbqg9RcTZENGSf1fBiIj
	 g3NCMuCR6Ol86QUbY63poVIOWnMJjI10rh9N6+oZgdgBQTXU7HKMC9MPyYuOBEmJeu/lo
	 RoASjwpzlq8xuD2NE/VFb2klnGUuBMN/m07FxvTkZ4reOzeziMunf348Ur8SJ1sbqZdmD
	 i8Y4W+2DLeaOtLeBjEhQGCvq26q4hZBmAe5Oe1r5LB68mYzvV8sCxlYwRIDy4SvzAxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797174309;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
	b=lgwC/AbyjdcJ6qWkQYnn0xsZk4lbMEEWzuL6qha+oKTTDmdDXgYK2W8xckcEQ+YGNA1q
	 D8FXIxZatf5og6eceykQvAS2UWOW3W15n3ZzganihANNV+katoAuAS87x/cg/7OI2FLni
	 cUQkmyX4A/jkLv4NcMukhBgfHZcSDARW36lfoiDqJW0ZSxzBuoF0729ziaEyLfmzNGiyz
	 dBBphouvX5m35mR1p8IbQpHZxI4GErPz4L6g7dq3w3lgB3giK0zQv8r4HWsUYGa4qz1Q0
	 SEYBJT6SXRWGQo4bc4N6IqVcjd25UWLM/0DXRsdFPtxKy/CSs+23XuUkcGaub1FRqpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5781F606A32C
	for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 15:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5781F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLwGaz46
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-57309bd40b1so1292144b6e.3
        for <linux-doc@vger.kernel.org>; Sun, 13 Dec 2026 07:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797174308; x=1797779108; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=wLwGaz46OOM6iL1Quf8+oN+BMekXcRUZsNhnEZ3H0GLTUKskW0ssSh2zG9+f3bgyOq
         UtHJJOIcz9b3lkZ7Brx4U0UgQGr2PpXhxuuvz7mGQlrQfS8bOEysCSoxnq2ii1Mnqavy
         q5SSilEU6JxotvjxEr9/vmO51BaeoxF4mPi6deDOY5OFs/pH/GoMHL0tTiJn03VPPXDM
         82EuEFb/vtKuq96n8A3W55qu6DkDDIm2jsbo1VLeqYLB6JvN+7Mg3bMp32p4eIXtCxHp
         uiI7vtrHjfqSMXsprmhYNcTg8eqLrnwuhWSGdNZ0wP//NKLHQOS0zEDqxDg3X04Ps2Hs
         6qiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797174308; x=1797779108;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qeydwywymwsm79gprZwKF63atlqXOTvPE5A5ASVaoRE=;
        b=qCMyi0upyvKfXC0csj5GiWZ9WvZ5SPrdLzPolg+YSAEtBg6iPWvYeaVNUqySgnqrL6
         as9IUEtK2LHVdcm3BIHSGXlO3ByrcjVzdsoIk9zFjHVn6H3yLxY9bD60jSavwaTrg5CA
         HJ4LV/upcAOMJqE9M3+YYJCP8CPN8pTXn9kbC/69CQX+zNjko0ZHZPWIRoJgktuNHFoT
         rf4cCiLVOtBfvN0iEHOacjGbgjDHH0XD9EjOo1PQBE+S8seflHG3cEMqInZPxaAniQQJ
         egQMjp/DBarPeKKJv3VuNS97iEyQqxYqlakeoYSQSi1K4THuL9la5Ve60BlwNhbP67Bf
         ymMw==
X-Forwarded-Encrypted: i=1; AL+hErEwg5xQnxChXzHlPgy351pVnj6pLaZ2QJVYqI5U8sDCq5PGRM7ScJHfb8j8QmaepjCEhEXc41AJmOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OI43PrJ/wM4d7WwRSaaFNUq3Rpqz9OttnNMXnJuhyDJ8XPVZO
	MoKOwHDghGxZGxz7vlWH/G4Dt6FwEpBTliq+Bx65hWa1tO0tBqUSs0WJ
X-Gm-Gg: AZFdTZf8RmCnz86veVPu1R3EEyTVMgbSEK68Adrf2A03b+K6YUudO0dnJ5KMOIBfj3s
	Ow28fqV6liAuqk2UngNWsTKCLhFQZGHggovOckWYbyyPvu+TXi3EL0uuAZCHtbySUQWQdltm+l+
	RfysGoeHKYdu7WgaK1CIpKG3tPVCslFd4rzdwikHqzGaM8WEVuoYGwRHDEFlkPb2fs2dR/Rlo6C
	8XQUR45xySljUJTxjjar5O/x8q8+GJGdgjXKTqha/TxC1VPrM4MB/mhJUGcEhqW1W7kzXzBMrAW
	Lm2QgX1aucd7qPrKSpLQyVzT7/DO4oiUJcB839tuWzqP4vSGc/QevBi9aRY4Qy4MUDRUgVHyR/j
	UEu8kkBLHW+rs5cFO9lnwa5fSPXxJ97tgrBP6Me77gGPfbvkWqXOXDZqLeQsDV5WWWlWR4P1DDW
	4KvSZrIQj7P7osPrjg4LANm+FUmPBJQS9nBTRm8Jzbh8qH9veM9MdyyKSbkayJhGJB2766QdbMQ
	PkIpn0WB3F/GS8AGxfjH+gmg471SYSZTsqXn2mw4zORt3P5Ebrxp9p+hP96/T7G77TpW1lyFrwt
	MnzjthNih9NcM6wZ087b2kwAzCzJYryVlU0vvehdKotz9I5l/TEYKUvMPwslFl2kl9ea0OS/bxq
	b8Zsw35SgKFIDCbDBm0HAXMXqsPeSr43qW9Mdqz21Ax48xIjjWgFATu8=
X-Received: by 2002:a05:6808:c234:b0:57f:a59:3db5 with SMTP id 5614622812f47-57fe9a6e78amr5818269b6e.14.1797174308200;
        Sun, 13 Dec 2026 07:05:08 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4013333b6e.1.2026.12.13.07.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 07:05:07 -0800 (PST)
Date: Sun, 13 Dec 2026 16:04:40 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] selftests: ublk: test shmem zero copy with
 NEED_GET_DATA
Message-ID: <ax60CIIRVeiMUukT@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140605.955215aed5d442f4@gmail.com>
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
In-Reply-To: <20261213140605.955215aed5d442f4@gmail.com>

On Sun, Dec 13, 2026 at 09:06:05AM -0500, Peter Graham wrote:
> +if ! _have_program fio; then
> +	echo "SKIP: fio not available"
> +	_cleanup_test
> +	_show_result "$TID" "$UBLK_SKIP_CODE"
> +fi

The EXIT trap cleans up everything, so the skip branches can just
'exit "$UBLK_SKIP_CODE"' after the echo, as test_shmemzc_01.sh does.

> +	flags=$("${UBLK_PROG}" list -n "${dev_id}" | awk '/flags 0x/ {
> +		for (i = 1; i <= NF; i++)
> +			if ($i == "flags") { print $(i + 1); exit }
> +	}')

Please make it a helper in test_common.sh, next to
_get_ublk_dev_state():

	_get_ublk_dev_flags() {
		${UBLK_PROG} list -n "$1" | grep "flags" | awk '{print $9}'
	}

Otherwise looks fine. The test fails without patch 1 and passes with it
here.

Thanks,
Ming
