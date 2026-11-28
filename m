Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894837;
	b=XgF9uUxoEkNiki3mq1qV+m9h4qHpa2GUXoHQNAZU2Dx/aOAsXVePlDwXdMBxYtJG6Gqb
	 GuGpVAdXbG3CI8l/v8DQ5mkaNduQDIu8v1H9+HiDEOa60doZzuoznCpEMsacoxes2clIe
	 8RiNsbd/hmA6DfI3jj8+lT0Ql//J3ZoRwpVzlZZ0fGkt38OQUDYkhSZzPZnb+3K9emuAE
	 bGELPIgqrlSSvRDxDy8eyuMsb1TfOt+B+SUz25DoGJTmWZo8qP6qZRiaQioTGkvSmkq3b
	 eeXVZz06CjALTjLJDF5sNzXDXFY59SlVqQCF8NMFD/YxXhMx4uSZlPSuQvHJpmI1ziA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
	b=4FZ9u0cg01dKPLk3jvEO/Db6Og0GK0Lctk2qZVfTSEDSW7JAPb1atWSp/PtanVQbKrgI
	 Pui134bQk+P2/0P6ZuE4HyH7pci6adUKf5NMHWcN75OR9y78Zr4v1t1XRS0LcE0RmJIij
	 fH0NHMrGiHug5xbV2pJ+dJGyZQcgmOobtIMQVw6t8MCDzSPWYsXFNipsKguy12ATo6hcf
	 2UaqW1KViFAw7t+zJYEOE4d+Kp8N4IcYzSpNnGEasw3pP0X+Wzug/smRRDDIaGCMSbHQk
	 KZSn4dBNnBaRnfTA/+VGjq8Ypubkf1vSWyx660bUnvZQ2NG7DOHpMQZhG7bhjUilGOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DFE606A324
	for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89DFE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53664b4860bso99721421cf.1
        for <linux-doc@vger.kernel.org>; Sat, 28 Nov 2026 11:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1795894834; x=1796499634; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=KlZJx0UR7UGzsSH/+ATOcP/6I5FS+rIrMLoDva3ynKfPnJUvEOJFyJ1/UdISA12tTu
         8dVNpprMqPoGRT39tjfsgzQ7yWL6swgQ4NsF6YRNEi/lSo6coPxetRZhysasbZFFeu+V
         UntrAr7rG4hB+amvLjV987Ek3RveDGQTW5ZC0WQNL5tsm4VYQ4ZKInqJijyXDD4ml7Z/
         kDnBGsB6lHV0ijt7uXOBuMVJSX+bqAXa11tGGQdXjzDTr09nfZ5URPwSWez4rYgxtA02
         Clh1eLIAYIaAzujwbL+gj9oIcEbRDPrTtEnzb88cVbmL4erbM+wOafmxdtmBY4n4BSRK
         gMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795894834; x=1796499634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=Ia5AGYvTrFMg2mqPi7AFjHSLqxqe12pzyO44KeNKIjU+XTEQiFfGmljEu4OPK3M4RN
         HiRU4mZy6GrRXLUjY2sH3zI/sYD80/3/6TMtklIB4PgG9h7Ljrali7YQ7ZXEkBoAYzQe
         qVN+g+S7gsHOQreXUDp6KxHtzAvLIojyGI4iqDD4kjLPTlOAI9Hwfm7ORn6lITei0pNl
         Sx2tTk1UMCG7r2+U1RSSIJMjGJzN7rUST21WhazIiJxTN9EeEzn9Ct+PoQBg+OHrbyHC
         WYZRuta9hcVj5ZzNOWKwSLhHW9ldx9Ws1MXCmVQeIe2IUOd8gK5O1ssVHQea9p3zQtcd
         zqyg==
X-Forwarded-Encrypted: i=1; AL+hErFH56eerq5hB/8LnMwaDtgboSu6Pwnpp90T0HnipXnl+MmS6sAnzJIW2M7eBE8hcucbgF51kMETQvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZNLPcOeaR9HXQmvauXJ2FzFFuIJQm3SQqWVBiIjlSwDjT294U
	9jiftYqSiRWxM6iXNbvbnHez/5+irHR6ZgsHe2ARTF9wKHYGh7ye9d2EDxfhfyO69w==
X-Gm-Gg: AZFdTZemvsP/9zKgMRadhW1Cl6czmoZ00pI2qEsZ7yQjl0ZhSXjD1aypoK+OKWswnZM
	XDyGTbS40Z8iGBXkMm6vSMycnpDp1/81vmvsTOHXyZHPpux5qGvt/Zgal6RWjC/Eg/FOkTGEdwo
	GdFEqxmX3We95vCd93A/TQirRkzvIUaPeMEiEQUwlZveuwOuWVIjtOWCAw63hHy+M0e6Dmn8T4m
	y8B67i/XxtR0+3OYhtAvj6Bs5jjDAfMQSFDs/V3i81NJt9uFW3a1hW1mgMcmJoEvUO5ktaZedCW
	t0z8mMC82OHgmPYcxNfiB43eQPQckSzi3KMCVNeRtvqXI/I7R6UbfX1RXXTnVwHQ2ChUcyIfh6B
	Dvvw7gNharbdTY7ksMh5EK+NeDkR/zEDlrRRWtc3kQJ00wV7RAYaMWnVEPXsmOfWVqDGc9FOFBS
	fN4se3XO+MCg7E730B+5/t/s152Eg77ExEVWwFYrO16ohW8EE2N8ZzYY0mjdt5fzVho2avW2lyK
	7WluZOfYPhEqrryxlbO6SeBSDSWpcwaqNqv6PHmxCgqnq6kk9NaSv+G3lAzk677UfESkYlbU+S4
	en/b7pu3lnYOUDGrGnApErY3SZYNcodVZzY0dcqd+uwaSiFD4YeGUeYqQUdbF33MmLSKp+I=
X-Received: by 2002:a05:622a:1b94:b0:55c:4382:7c4e with SMTP id d75a77b69052e-55d76a2685emr533288931cf.16.1795894834381;
        Sat, 28 Nov 2026 11:40:34 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm239456721cf.26.2026.11.28.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:40:33 -0800 (PST)
Date: Sat, 28 Nov 2026 14:40:20 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
Mail-Followup-To: Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
 <20261128010821.irhzl7qcqahz6onx@cs.cmu.edu>
 <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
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
In-Reply-To: <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>

On Fri, Nov 27, 2026 at 10:23:08PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 20:10:13 -0500 Jan Harkes <jaharkes@cs.cmu.edu> wrote:
> > > Yeah, I hit this while getting
> > > tools/testing/selftests/mm/memory-failure.c to work on all Linux
> > > filesystems.
> > 
> > Did you test this without the actual Coda userspace? What was the
> > cache consistency model your userspace was using?
> 
> Couldn't figure out how to get Venus working (I wouldn't know what a
> coda is if it bit me on the foot!) so a mockup thing over tmpfs was
> used in place.
> 
> <tries harder>
> 
> OK, reran with real Venus and a writable file on the server.  The below
> repro makes a writable shared mapping, then opens and maps it again
> while the first mapping is live.  All 300 first mappings succeeded and
> 299 of the 300 second mappings failed with EPERM.  This uses one Coda
> file and doesn't depend on Venus changing containers between opens.
> 
> That one-line-removal fixes this up.

Thank you so much for running that test. Rereading what I wrote, I'm
sorry for my tone and truly appreciate the effort you put in reproducing
the bug.

Now I am really confused as to what the use of file->f_mapping actually
is. I thought I understood how this mmap stuff worked, but clearly I do not.

> I also hit a lockdep splat along the way.  That's also appended along
> with a slop-coded "fix" which I haven't even looked at, sorry.  But it
> did make the splat go away.

Sweet, it may be slop coded but it looks good. It fixes both the lockdep
my moving the upcall copy_to_user outside of the locked region, but it
also corrects an obvious bug in the error handling when copy_to_user fails.

Thank you,

Jan
