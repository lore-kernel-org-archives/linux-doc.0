Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797376124;
	b=41yBWQRq4AqsKkK1SjBVkjIZoiz8EMkpYt+jIaMDCS8OXV2kcwCAXzbTXw7y4tE9yhw2
	 tRhm26Vegu/mjh62z8Hl8RErLnlcyNoltesLmY4MG2IaviDdJXRS8xnAxrdBbV5fSOLdf
	 2cC6N9DqEYTDkLEqtr0ssmKNa3JUhgNO1aFHyAAJo82OJFJSdi54IklO88+iqLtdQbztR
	 eyjvBInEkc5WbYhisWRsJJ2vs9L/ONJboMj6PTiaXrETulRhid7x92K15VW2HpJZrF/HA
	 6aK5ciwC2tgvDFYuuh1NwqxMC9gd+DbxJL7/PnfDtj1XNdYuZIbinsNaYWE77xes7lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376124;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
	b=06ayIRCP/yLEmG3Ig9by2Y3f496GwluHGom4RbzMcG1/MSG7HbCacRlp7SNrhnpyv2GE
	 GhrjTzQyEPlWOv29JKV9P0M6Q+sSXgGN2VznOcsS/kbj7vXJyl33qXhF/vY87LGFiA290
	 i031Mv+JDSncRIHnRp5Z43Vg1uHBDnaoDcDsgqsT+gvMXuKFP6v1K6m5CVD70f+ynNzAy
	 KpCukevuOSdvuwx397Hppob+YGOAb5N9MVuFS7+XfePexx5/ckHtX7XORc51f/eZkOWh3
	 YmcReMMqJ0x2nwUYKA5MfVcE0wYudyqFw9V/frVpc336vmuzEalv/xleK5eXfbDX+lw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G9f74xRU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.13
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012013.outbound.protection.outlook.com [52.101.48.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14017606A31D
	for <linux-doc@vger.kernel.org>; Tue, 15 Dec 2026 23:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=G9f74xRU
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SJ/yOdl0l32B+hwNRQ3UFKiM4dr0XnFUHG4ebPTWjhbtaLlMM+1V5MlXJKXF7Rj+BCUYMmJSVq2vUGaAdbXTbQqYlGIKgTJrs7gy7U29myF7uXKMaAP0gQ8C/wQH8v0mxi5HVZKCYnwtLdIprF+h8ysizXwJUeoD2eGVyaO0u7LxmHY9jzW4BHAdzu00RzET2TD6uFWS+3tV2n2K2eprxrbbOw55Y2Jq9JtOpKLnvi2HwIBR6lB0IfuQUOWEmbXU/09ATCmIIsr0ayCbvT4ClVj63uMx3oA5nEgZeXh7S/itWyoZYes/+Ouashh0bwHI8q9VRmN1gflZz/7LvFWDfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
 b=ObSI3SvCVuCMBInOaJ3TePHqU0Jxafd/qZ+xaht8XepMwllP3dBdda24zNWVr87j5QQjAEe84keC/n9X9tyhvnChpKOIIoYFFJSZX8RMle66E8xtHxNKfe5+MvnOK95iwshTITvrg6l2dVwaGh3an16cbZknqHNtkktiwQMfmnDM5MyzA0yz38qKaDudqm9F7O0cDDxgytwrvLv5+M7WlxUh1hLQ32MaTmoKemL3ChSWYTrpndEmYg1rTrW0pKW4Oz3Ra+T9jtqYspneQ7v7hwgV2gdFwqiXEV3sMF+UAS0wPX3OSJYc+wDiF1KdpZ+EWUNlv5QcbjBIpW4q4gtqYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV+xWuVCpRtBbvPlsCOuq3CW/cRolY4shrHPxvM0uKc=;
 b=G9f74xRUjFxibvsRof2iBryORdSEaAGP5XJG50MFi/Kcvvrgle8i9oPqqWZRBPy7MFhsSO8lbCOazEzwwTym9MyYqQ7+q85jBVT97tji3plpBhxAUDQG33VVeYdfOMc91BI+XLDgQBtjjG9K4FnLtQErI/uo3xqAVncPCuv8jCb+5Dn433Wc6Cnr1oJL0hVOm05cDfhkJOLKB7osMa1YokZeKDZUCc47+gDTnrKdSyoV2Uk0H+loG6XslndA856nlnMoqHr1oSfsYdxBANlomFajzlNX2zJnTVhWYumwdJYgt0jPq/3JoP8Pl9x/TNT5Wbvh9mLn2A1lBGsNr4sW/Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by SA3PR12MB9160.namprd12.prod.outlook.com
 (2603:10b6:806:399::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 23:08:37 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 23:08:37 +0000
Date: Wed, 16 Dec 2026 10:08:32 +1100
From: Alistair Popple <apopple@nvidia.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Suren Baghdasaryan <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, Hugh Dickins <hughd@google.com>, 
	=?utf-8?B?SsOpcsO0bWU=?= Glisse <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>, 
	Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH 2/4] mm/mlock: don't mlock ZONE_DEVICE folios
Message-ID: <ayHG_6L-wsbC3LEi@nvdebian.thelocal>
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215-some-more-ai-fixes-v1-2-e6449ef993cc@kernel.org>
 <179737044096.1830275.8311621630636361233.b4-reply@b4>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179737044096.1830275.8311621630636361233.b4-reply@b4>
X-ClientProxiedBy: SY5P282CA0093.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:204::13) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
X-Mailing-List: linux-doc@vger.kernel.org
List-Id: <linux-doc.vger.kernel.org>
List-Post: <mailto:linux-doc@vger.kernel.org>
List-Help: <mailto:linux-doc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-doc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-doc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-doc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|SA3PR12MB9160:EE_
X-MS-Office365-Filtering-Correlation-Id: 15d97664-6ab6-4e21-5e0d-08df5b0059b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|7416014|56012099006|11063799006|5023799004|4143699003|22082099003|18002099003|261022105027099003|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	zu24j943G1M4EYbobWN0ts3TI6FPN+t1eZpYza/NvV5P2LTSUq0ePKJWBZOxxOC3nETr4xjsO4pt5vfZJfKEDukxQSDy1qz8mV92z6WpPUgMgtfuoT81fj3sbxi2frwp9YmpewiWmqKgZzuQyNsGtOPkf7IU8qLdQIVFFLxlAV3FlmZI1g4kMPB/wWDKLTAx5ntX2sfh4TiVltBQ6KhLggpa6MQr4JESh0NZIrvfMbHXy8ZmR77dxBrdJ9WBFk7c6nhMuHyT7WbuWTTiPgX0rn2l8qjm4mRYUDoM4no5rutK03nBX6p1S400V73fS+2onxNjfuHD8TOf5ScX8rzEergK7ti2BKVBD6DHxgJN7Fz9qwDq3RHDJyWeILaYvuA8KcHWqU+js0OS1w9zrW4O8+8wDd38s4k7vfUGKGAAzClH3/r+FgVMaps5QnroUIXBTie6IJO5KyQjaLZNANo9HqP95dZh/CGSoVxfNIVD8d6lLgen6gdMDGXiautLEr7lqAbGbFQCxOlO6v9wkhTE5yvrRmh75Xz7BO4AcGbYPmHFlHGqLRcTgWCISJi3Acvgez2BNQHhBc96A/3aw/FZLnnVcC4Jd6U4nH6Pv9anL0Dsuv+4mhalY2utif6noz93XMpWr6akJg8pYhdpIhrWOTELprYkPQ5NxjV4qbPcnCA=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(7416014)(56012099006)(11063799006)(5023799004)(4143699003)(22082099003)(18002099003)(261022105027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fY/0QXzOHFJfPRrUk7OlR03gG/djGqDpbeITYK7Do94UXT46Oin7nd7fa+VK?=
 =?us-ascii?Q?I0lsYDoNd28ITjxE+8pD9RVBjdMtIe8ispEGdOPxjbzCrsIYqA+FPtr3dBWw?=
 =?us-ascii?Q?npW9wLcW/wwHTqET+mdiarLKx2NMdb7CQ3EwbM5pOlMZsZE9EHdM1d6ZL9Az?=
 =?us-ascii?Q?PctvAxAKQwUZQbpMhUJ5hm1H+CtaD2FhUB0ClMCCVIRk7yJCr7Z4RPyR4Mpx?=
 =?us-ascii?Q?3nX8TrUjWyZ/YT3aEGGK1JVXbvLYWRu/Z/UCjSa2Y8UOFa9jD9VExSVuAdkL?=
 =?us-ascii?Q?jwutlmmBYuj7FqRCR9NA/zhECQuLTTtKMzYBVz1iT0rsxvihvxhvJpNo/Sh2?=
 =?us-ascii?Q?rTRB0egkjv39B3Lef/CjRq47d/LCyo7xKnxhA9HxcUsKrtJHv6cT5EhIoT7J?=
 =?us-ascii?Q?Wfp0xchj8Qu1tuVwrdRYE0cTKzyvxgeqfFwMPCJ9KpyOE42/bCLyMXQd15SS?=
 =?us-ascii?Q?SSdp9fxA8IwDDDndV/mhGMRnDQnrJeuc0eD0Pp9bdCjdsCDPzMFtd2bAx3kX?=
 =?us-ascii?Q?9VXsT0jUBf1ZCAAjt8yiXSjkTURmG/6cneUjW1d0SD6f+rkIuu8pD8eC2BQX?=
 =?us-ascii?Q?/GMIF1xB5f5S4vsaLg06I8AHp7f2Q9Ats3ovAz4/pl3g6s+zMmZn3qSqd8aD?=
 =?us-ascii?Q?uhHoBUo0PKoDKILAMOVwJFGx5cA79yc49no6Ylx9hSF6i9m5jDrQCGghB2Uf?=
 =?us-ascii?Q?ZHVqlFRKzdRMUV0unGXHPqKti+/5ELdUcY9BVltOOsex03DYjKWhABmpUpsJ?=
 =?us-ascii?Q?8u6XIdSMYDZ+W+GF8d5AUb7YocC00AWKvjjzjFm7Hir5/d88Kg3StBIRyPuw?=
 =?us-ascii?Q?M3j51951sTOR0NotvuvjChmz99Tli0NVmhRI46pHMTsAIueF6Ph7yF0OWSpM?=
 =?us-ascii?Q?3yrDyrcQ6htF62iZ8BBwBlrP13IO+LiTkP4Q7MURvCm6YJKo4NC5YP3HKCbE?=
 =?us-ascii?Q?bWXYiJiktirdDi3xb9nB5Sfl3GOB0u6pjDiD/Rbik1aaAWavbO8tCHS/CC6k?=
 =?us-ascii?Q?x+wA0gV/ZP7ZeZe6LXIZs4rPNeeF30U7pLQth8hwbq2iqWChedaYLIvvHyc/?=
 =?us-ascii?Q?qGyg4GOtdUkTazQbTQ/IeHsWNcvG+kvP3Eup+itWbPr/sdmCLzzPI6VGBzSA?=
 =?us-ascii?Q?dRkHR/zTvaLaIlcH7NRegNSHcPzbe3xIS4RfFe12BtlAlJ/F08UJ96uYK91C?=
 =?us-ascii?Q?sNKv73QInCecwv33bPJU46byxNf33x/LRmQ32Mo5cWXm5ZPKbBqpT89QqeFo?=
 =?us-ascii?Q?EdyeV/LICJSSEY5pRr+naEs2MITy+nt8QPKF8L/qa07MWSuXbcVDuLKiQAPJ?=
 =?us-ascii?Q?nd3cnqXCosITvL9wfn5FZaHbcJRRKtzy6n6ap/P9/UtaEwhoWZK31frX3Vc0?=
 =?us-ascii?Q?awg3ndZWNKNCrDro8arO+cb7tAZ8IDDN2b5Fc013cZL9fDjZCc9cZsQiTSAE?=
 =?us-ascii?Q?HIdCF3ao7pydYE+IiMyNXXxOHbzTdW0J6TMY8DCx7PQ/ylRpxY/4+z0Vg32t?=
 =?us-ascii?Q?JLmkxbGd12oL+bDmiJ5nCEnFM3w/fBNjKmptSiA4nZEEqNSVka7PymWR66k3?=
 =?us-ascii?Q?2xhhUSMQyYC7Xon/12OYPtmPUAjcl1z00SnFQXLMcJTCejlLbBXn7v6L+ty6?=
 =?us-ascii?Q?1Z88i4LIPpowCkQ3KtxDPpLzJ3jLsZPtXYT9ZYOWLGakjswpiRAr9UniFSuV?=
 =?us-ascii?Q?57ubnmONcxMEqsFx/TbkrGHpW9B9J4IVJbRFm1IJbWXrypq5m5J+exUq77e2?=
 =?us-ascii?Q?SmpGQlkuiQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 15d97664-6ab6-4e21-5e0d-08df5b0059b0
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:08:37.5428
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gVQnb9pXJMsGR56sbGHna2W35geFOpfQju/egRl1EGX9qbLGxljlTvIqyJZyfBJoigmlCxkzjtfZ6PUX48qoYg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB9160

On 2026-12-16 at 08:34 +1100, "Gregory Price (Meta)" <gourry@gourry.net> wrote...
> On 2026-12-15 15:47 +0000, Lorenzo Stoakes (ARM) wrote:
> > From: Chris Mason <mason@kernel.org>
> > 
> > mlock_pte_range() skips device-private entries and ZONE_DEVICE folios
> > for both mlock() and munlock(), but mlock_vma_folio() only checks
> > VMA_LOCKED_BIT.
> > 
> > So when a folio in an mlocked VMA is migrated to device memory,
> > remove_migration_pte() mlocks the device folio via rmap and nothing ever
> > munlocks it, leaving NR_MLOCK too high.
> > 
> > Fix this by skipping ZONE_DEVICE folios in mlock_vma_folio() too.
> > 
> > Fixes: a5430dda8a3a ("mm/migrate: support un-addressable ZONE_DEVICE page in migration")
> > Fixes: 3218f8712d6b ("mm: handling Non-LRU pages returned by vm_normal_pages")
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > [ ljs: drop documentation change, trim commit message ]
> > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > ---
> >  mm/internal.h | 3 ++-
> >  1 file changed, 2 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/internal.h b/mm/internal.h
> > index 7f360bb2b6ab..823b35ab638c 100644
> > --- a/mm/internal.h
> > +++ b/mm/internal.h
> > @@ -1008,7 +1008,8 @@ void mlock_folio(struct folio *folio);
> >  static inline void mlock_vma_folio(struct folio *folio,
> >  				struct vm_area_struct *vma)
> >  {
> > -	if (vma_test(vma, VMA_LOCKED_BIT))
> > +	/* As with mlock_pte_range(), ZONE_DEVICE folios are never mlocked. */
> > +	if (vma_test(vma, VMA_LOCKED_BIT) && !folio_is_zone_device(folio))
> >  		mlock_folio(folio);

Makes sense to me:

Reviewed-by: Alistair Popple <apopple@nvidia.com>

> >  }
> >  
> 
> clanker test said we need a matching check in munlock_vma_folio because
> of this nonsnese:
> 
> When an order-0 MEMORY_DEVICE_PRIVATE or COHERENT folio is unmapped from
> a VLOCKED VMA:
>   zap_nonpresent_ptes()
>     folio_remove_rmap_pte()
>       munlock_vma_folio()
>         munlock_folio()
>           folio_get() -- +1
>           queues it into current CPUs per-CPU mlock_fbatch
> 
> Subsequent folio_put() in zap_nonpresent_ptes drops refcount to 1 rather
> than 0, and free_zone_device_folio() never runs. pgmap stays pinned.
> 
> seems like we just need matching check in munlock_vma_folio?

Agreed.

> it generate a reproducer for this so it's legit.

I read through this code and it looks legit to me although the impact is worse
than merely pinning the pgmap. It's a memory leak that means eventually all the
device memory could end up allocated and unfreeable.

 - Alistair

> -- 
> Gregory Price (Meta) <gourry@gourry.net>
