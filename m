Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385081;
	b=fkbVZya9/1uSZWHZJaXHQd23+c89gTTBeiFQBnrL8MUdzYx3fdvDztBqdFq83ofpj7SD
	 n/AxqZwe2mSizT5ZBVU9SQWoiQRGqV9FHsQixX0R/CobI0YCpyrcEB0EB0aP2/iaX+V9G
	 4Imw0tMVxS9O4r/4YwkAmHedXCg1zAgQ0X7l3ugguu5uujTUt/3kebcOOEbATjuDAC8Ad
	 4o+orzeKWOuZMMxVPVB0iMjewHl2MsZeaUBsNoqDqlA4cinO/jY3+PvJ2C6Miv8n3t5AN
	 csgk0vuLWeAjFW7qwVR0EMoLnr8kzpv/ulMhaK5q95msub90mjdxLSUJBKKwjZwMIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
	b=l01BRSjECItOcACWYyrLdCBpQwrEppZKrwz83OF0tzSZe074+fx/PwjLmvsnxjG9bFeJ
	 aRv/IBBNQKN/TvzEH6g4On8Usl9g8+RZ7kW4z14FIPn2hh/n2paCdU+qCoUTQLBYWvruW
	 AzZL0xAxOpz1Bqi4ZwfCrNuBgJx7ayLgQxY5TwuKAgpYavSoeI4MQWav7t6/Zeq7jyczL
	 Twke8jpqHI+BxgK64dMhZiEsKbxxTHtxlG/zmaTfq/uqMq8OwSSOGvDwKFP97vpePb54X
	 hHw6ZNYGuSQ8uzjiPWBTmKadIjVIdALRE5RQFipqumFeVUljDecYwxr0fc9hlcQplmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReufuurL;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3276606A33B
	for <linux-doc@vger.kernel.org>; Fri,  4 Dec 2026 11:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3276606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ReufuurL
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so735731f8f.1
        for <linux-doc@vger.kernel.org>; Fri, 04 Dec 2026 03:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385079; x=1796989879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=ReufuurLJy424kC23ACOjmBc0keZYMv24ehOKAooStNeySPcHrwY0mDiEq7brKb7UW
         67sMOvRcNr2d7/woUXt6u8806QBGmNptVFG3t0k29HDjmuN/+cUzTt/SdhCsenBBohjb
         cj0iet71ZH+vauRLf828XSdULHK6VscihzxE74I63N3rcX79lJonfKartGe2I45S36j9
         uuZPY7cV+yH9cRxCvycEtQfDoUwXUh7ngc9H7ucLjDdma3fNIt5FXg2zQ28t/2YJAqWg
         bksYvcPTxYkOxn9E+HsB7tRi3NzQuw+vriMl7OieHn/wIh+ClE90SrJsYAK7z/2AhOM1
         8TGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385079; x=1796989879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fzi3W1QG29xwoicRqlho2V1KF2anH/E+2/cMojGG1qo=;
        b=Pd4SvrwC/+mg3JAiCUIenhbSG2n6AkRaWprSo8PFZV8nJzL0/C3xtBUqRIr876Q9/8
         qfNxTPWPyUj3CFDHpwBW+QbL9nlGCLzH+y6UkMhr8ihhyealAOtx0vjU/IKMQHICd5NB
         sNlUTsKDhLFhH6P0hQ5B5DivE6nT+nG8GCM89+Q5waoA31QqSZyKLO4jec+IGukXQejg
         rGbtnrFAhQZcT6hBKRGC9gCqjUjfkuVejDSlRTYYAnLmP5fI0R4AQc7Jrx3ZQHxZOlGi
         XKcpa02jde5QAVuVbQqvLmiSGSw8uRDQ+dH9KMatUtJ1RnV4DDTr9hIGMIhOBHElwG05
         escg==
X-Forwarded-Encrypted: i=1; AL+hErHCkrZLNtGiYfdxaA0MZilD8PGAaOeQeIvfyasc/+dv2HeRZ3ARjj0Y+gmxd342QhyIHok1x298qVk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iBonkz6USkgmsv/kNSFp9jhcl5FaEpbSVn0gR/4TfOD56Sal2
	zX25VC7BERzY+ubGTjruh77dUvaLB4008PW/lzgIjUD0oOxkZdhh5iME
X-Gm-Gg: AZFdTZfBVVqHRbY0ly+SoLH/yR6EWjOkJA9j+NOdB+3lHBcYWkUH6q3N5oDXj8SUnKm
	kr6Ug3miDwYpPC6UcTQ/n1z5ow58RhDWrk3rEDxnqzBBEAAB9LNlPAZ7UDTALfCOGHE/itm7wcF
	3wG8HCp1cd8MQyr0fM4PgR5gfplkaeMuf3/LrWcBaxx7JbAlv31aG3m5bmDeAsdncRBinwYROZw
	fECPlt78XK4QjC0cE1aTuo+YT2cHN5gfSG1NBpLb7bbogpGA7s1o8JkFse+sqbmY2FrlXOTlvOJ
	X1sIVtaMuZ5IwFU9iZjwL04JCxDK3uZn29VvkhCPA68i3NW3+earEPPkpkw2PKC6//BQyvQxGb2
	2qMbZAKxtnb0zagg97ab5pmYDN5LnxL0xLZfIqMP65ZGb1j2ayMSvJEJ/81R/zCKectG10ZWmlx
	NHwXKFbyo4XABnsh7ZQbNtchBw0YG1FPajfMnaLdnkl8mOV/s4HQAAHFEPK6ztrC6n9H6EecQEV
	aU3e30ck3x+ggp+XNoRX8uyTsaXtq4ba01bsfYna6yEvxM740AkS1TaxeWO+D/dceGLpmKLEixt
	r/hsEfZN1jIKuoZKqHkgwmeZwWbzWzdE4rBXGv3VkKTZa9cS5qhN2z8=
X-Received: by 2002:adf:e010:0:10b0:48c:58d5:30fb with SMTP id ffacd0b85a97d-4d1e2a13060mr2590800f8f.5.1796385079112;
        Fri, 04 Dec 2026 03:51:19 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b54sm4331826f8f.17.2026.12.04.03.51.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 03:51:18 -0800 (PST)
Message-ID: <d270348b-23ea-4f5f-80fb-b77ff8b81e10@gmail.com>
Date: Fri, 4 Dec 2026 12:51:15 +0100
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
Subject: Re: [PATCH v2 32/35] mm/hugetlb: stop accounting HugetlbPages once
 PMD tables were shared
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-32-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> Sharing hugetlb PMD tables can leave HugetlbPages in /proc/<pid>/status
> too low or too high, or make it underflow: when (un)mapping a folio in a
> shared PMD table, we only adjust mm->hugetlb_usage of the MM we process,
> not of the other sharers.
> 
> Accounting this precisely is not worth it for a statistic, so let's just
> give up: once an MM shares a PMD table, set mm->hugetlb_usage of both
> MMs to LONG_MIN / 2, and report negative values as 0. Later updates
> cannot realistically make it positive again, as PMD table sharing is
> 64-bit only.
> 
> Document that HugetlbPages is 0 once a process shared hugetlb PMD page
> tables.
> 
> This has low urgency, as it only affects a statistic. Let's not CC
> stable.
> 
> Fixes: 5d317b2b6536 ("mm: hugetlb: proc: add HugetlbPages field to /proc/PID/status")
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
