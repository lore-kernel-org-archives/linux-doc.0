Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797018571;
	b=DCqGk3fOhAQPlW4XdXpPvDdcMhCg+ZyrzpfN+6kJuiy9qWseNhUs8xqgI/AYBK4BIkJj
	 w7pylkSO5U9wfedz3zfe6Vf0QLV5O/eyvIine3sG8QgGKn2Nm5psuffGHv8uT77CmaYVr
	 8ZOrHSfuosIIYZyjNIjebNYBcJrg8e6RigrObu6aOFWLG/0NS9btcWT6U4fLvvz47EB+K
	 sOOMog9eosHiPDke+YZ88UMh8GllyMBnQWkR4fKFGQQNt75Rbuxa7RKNcXUHq3XupG+Fo
	 830R68Vo56R2GC/CO2alznSBr58DIreZ/nRnu51N8/IKhUDUFxiWGHo5/H+JP4AmoEA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018571;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=myv4sucTDaOLtox2TMaekoiiOf/G5Mem5KZyl/1cF0o=;
	b=QKWk7zTVT49uHsbCY2l1v5HHIeOr1TKM06YSLAzKtmymbUKgL3ym2scoTGUQiSraVl03
	 QBaW2zOycSHvmDg0JKez10ztyxwgfACH8ANuVbdVQr7kfdquWcwgmyKowhmaqyCFMSVpJ
	 faraZ8ZeeXb8dV+aT2dq9QfDxbXK7Qx8SZovcwgFMG0Nczfz+QsQ335Pj0OcIwkIP2Am0
	 CDKEhLLgh7YtzKvs/vaQSljq29KE1CQmtDiZXfFd3As0vziD66v83hjsRhNxAFakt/Fni
	 adFuX7BZDif6saU9ipL3MCGO57rwtMdXC41+jnC500yVIC78kBQJ/Up6DlylrGGKoug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWSiN6ra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71197606A329
	for <linux-doc@vger.kernel.org>; Fri, 11 Dec 2026 19:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71197606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iWSiN6ra
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797018571; x=1828554571;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:content-transfer-encoding:mime-version;
  bh=myv4sucTDaOLtox2TMaekoiiOf/G5Mem5KZyl/1cF0o=;
  b=iWSiN6rawt60XMjNFH8R9QMJnUcX0wYhQZGMuDWaXrYDsM1LfP0TwbZi
   XMoeFLTQxUMO7/HZx+viNV+Mkbkk635X3jJMrwnOAoTX/TF6ict95TJRM
   DZh9Hd4gPzp6VxXT91JGjJGmFJqoR2MmrgEeZj6GMa5ytFydtCS9tJqDD
   K5MCR5uHYnzz9yiXBmFGBMksNks3G0y8sxEwErWoosUP9hxD2KZOPSasm
   9YXI1kWZIeUr0FMLBS7urBP2835wWdGibS1LYP5q0XW3YJe1+PDl8HTyF
   2giNWltgb1CyMiPNzSkbqLsgi8XmyWMcsKBBO0tfgYUP73cXXhetEJtQV
   A==;
X-CSE-ConnectionGUID: TRDy69fEQ2GKzu6KuvrSQw==
X-CSE-MsgGUID: RKYhfiiXTMyZl6/YJ47KkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6066214"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6066214"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:49:31 -0800
X-CSE-ConnectionGUID: jALo2gwJTiO+ocpyNe9ayw==
X-CSE-MsgGUID: bna/bEc+TCKQTIDM6cD7BQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15962390"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 11:49:31 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 11:49:30 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.5) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 11:49:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=S+AOuyV2xr9rYYHlJ90+w5soTZLXu/G9FivbPNbTXNDzLxZFSw0QQX/LnZ1glu/X8ZSTzQzZ/8J4GN7qQ1Ay5WzcrqZg95NKxpb2Tb/g1aN0+NzDTHxMXfUV2XPxJ+V8ygEW/m6ylmIAN31xA4EuRJq70a28xf3eHRJ8MpqCXGRxTULaM/auAcu+8rGLHABvzs+J5zOD182deqzHkqDhO/qeVeJRXhxhq5wm3dIXFHQMWPPePWXffre7wT20S188HT3YZ2b3HgIaFf+OWrmmwuOiUn93uDH62Im8oFr86APan0KbkhAaJjL+Li97Bxtqd95sI1zL7nhmx2cnPHFDWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=myv4sucTDaOLtox2TMaekoiiOf/G5Mem5KZyl/1cF0o=;
 b=auKUCtlRAGDPU3B8aROBhuk1I8dz09zJJknRSPim+FzNHXyec+r8fL4CrgKxPt/ShtmEy1WXhFIyjqXgvbrbafH/yV2vhqdXJNRh2lQZRMjjHrkXqjKOwRmUxbUV2NZv3WEZ5DbrUNn409ZRmjV0Ari9xk3ZhOKdAl4D7vRZTcC956sDRTTsB/ShjWqQuiWLPNKU40V5VCoU7WBeh2VrsfAMROyh3Smi1VgmCR1lv5v949fgrcWpj4xfo7nOiuDjrL9sjkFFlHjf0EVnI2PRgKNGs8YtXe3KhsFBXkEna7w5TMwBFm3z2pWjS+QALXSg4oOsNdSErh9jnoZQ7j5ovQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SN7PR11MB6995.namprd11.prod.outlook.com (2603:10b6:806:2ae::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 19:49:20 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 19:49:20 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <dri-devel@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, <linux-doc@vger.kernel.org>, Riana Tauro
	<riana.tauro@intel.com>, Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Donald Hunter <donald.hunter@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 2/2] drm/ras: Clarify that retired pages are offlined pages
Date: Fri, 11 Dec 2026 14:49:13 -0500
Message-ID: <20261211194910.3856703-6-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
References: <20261211194910.3856703-4-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ2P221CA0009.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::13) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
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
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SN7PR11MB6995:EE_
X-MS-Office365-Filtering-Correlation-Id: deccb2c9-4694-4a45-a403-08df57bfd8eb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|11063799006|6133799003|261009223027099003|22082099003|261021130227099003|18002099003|261021135927099003|261022115727099003|261022075727099003|261026121527099003|261028144727099003|56012099006|261026130827099003|261026140227099003|261022113327099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: Vg3xSstJN7ja6OajQzImMtbhWPwwe2I3e9UMHr7f0zuwt51lDDZQFL2DpkXwzNNbvPFQo26sWAyaKfle85XQMdFqzbIw6sJsPedWNJ8v13n6QdevN7LL8FPsW9DWXv8PHwrsXJTCKhAHdBVL4N9XfBh0iFW2SMyCx3hA4ymGw/te6oIsL0J+ZPjDdwovo1szI9nP3xKDYruNq7qX8KineOHI7EHGUZK3P1XPVIcxupet3Xld7VUVwCNaWkZdR1BxEUjPygIEA516xFSZUuSYvkIYumBDJxvGEcrlJayJiwcAIJZTTMZjuyKpfDkCmypsI8QN9DnJWSiNTNEZD4Dm3m0Hvr892iXshK4v+keyWUfmHLbRzWVH7F7MY34jfZnqn08bbjtvAvy+uP0WyJidbUOKT7U1GaI5MYVLyNxznbBshVaqAiYEec+KGXsAg1LG/bMhquNOKBJ+LW5Xhz9ilTpwtW/+s4Zrdtu5NNGPAgVNwdfp8vvkaj4sOXD0wHeAdsl3iuuC0aJkrkNITeCN/h4iNqIhyZ5CWLVXlnHO7eJehGQw/dFU0/4M3tF6ru+48FYCFnKsz+mhUKWCT/NJ2MeTdcbDhdhde+app+CgyHzIH1R3qnmfPISn5oOp7eZjjaMZgPKJfQheBeiDhIBaRU421AJ3yy74rYqmWCwyvP0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DS7PR11MB5990.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(261021130227099003)(18002099003)(261021135927099003)(261022115727099003)(261022075727099003)(261026121527099003)(261028144727099003)(56012099006)(261026130827099003)(261026140227099003)(261022113327099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STd0VHRkd3laL1R2M0ZVNzUyRzU5NEZUZ0lEdVY1TWYyS2xHUEh3Y2I3WVBw?=
 =?utf-8?B?UnFNc1JlUndHWURabGZUQjdZckR0UUZKeGtUU1U1Y0Z2V2xsV2lPMk4vdDBv?=
 =?utf-8?B?NFF6anJPK0w2aWxnUEpGSTEvak53alk1UFdkSlUxWEN4Y3ZiZGowRHAwa1VJ?=
 =?utf-8?B?R1MwR0lxcTFYWGxSajhrbm9VNytOSGl3bUp6SmgrbCtFQkNtMU9HaEhJOVdT?=
 =?utf-8?B?bjRuSjJaV3lDcGQ4WmR2ZlNSZytERkNDeFdGaWdzdkZ1bDJNSk5DSDZ6MW1X?=
 =?utf-8?B?S0lMRmxoN2QwSmpBTEVzb1BuZ2g5V2JQWW1HVkd3cGw2WWM4ZVBNUXVwYldy?=
 =?utf-8?B?QUVuMGtmRFptdGtma25YYkNKWkZQcThCb1NjTUpYYTA0REZVNDVuL1kvMHZp?=
 =?utf-8?B?NjdJMEd6M2lqN2t1Mzd2dTBGVkZUQk1OS3puV0lvQVZFNEtkb0NIZUtaa1I3?=
 =?utf-8?B?ekh1TmN4VmlETnc5ZVNqWXA2WE1qcUMvMFB2eEI2aVVzMkNXMVJ4blNGL0sx?=
 =?utf-8?B?L1ZkZk5aZm1mU04rOENQU3hXd3hqUGFicW13SmI4QVdGRzdRM0JKNnJIZG9T?=
 =?utf-8?B?YytWeGdMMjlOYkdOLzQxUk10MFNHVm0xUHhYRE5EaE1jOTVIZm02NmpXMHdk?=
 =?utf-8?B?Y0dxMVNoTjZ5VmllM3ZRYXBGdE91SnNaSDlwSlZ2TG0rcHQ1YUJBT1VKbkxz?=
 =?utf-8?B?WlNwZkFtVC9GMVpCUzdTS3FRaXNXVHVKQkRKSE5QNWhUbmlUTElXRlpDSzlV?=
 =?utf-8?B?NkQ5TTNoVGZibmxOMlhKY0FKbE9WOGVmQmx3V2JDT0hGeVIwdGdQK0dIcmh4?=
 =?utf-8?B?TnBwYVN6dTVTTms4T0JERzNBb2JOb2xlMDA2SXF4UUNmL2xXUjYzZGcxMFNj?=
 =?utf-8?B?Ti96ZGJQVmpPcTlhSHpLMktZNVhFL1dKdFdTVzh5bWRtSXI0NUcxL29ZcGVX?=
 =?utf-8?B?VHhBdGloNng3TnFkM09TaFZnRU1FUVYvWDNIczFhZXVpVTlWY2VGQ3VRRlha?=
 =?utf-8?B?cmZ3WWxXUVRBWHZDRUkyZUYvUGhRSlVqV0hnK1NyNFFXWGhBeThNaFI1Y0FX?=
 =?utf-8?B?SWhNaDZjN0JGTjdKdm83QmI5dGRPQS96K1FtNzVISEwyc2g0UUJ4YXJLRnE4?=
 =?utf-8?B?M2E5S2tOR2lZVnM2SDd6MXc4cm5zZXJ5aWZFRHVCQWl6aS9oclV1eFlFTnR2?=
 =?utf-8?B?TW1aaVVGZUIvSnJPaEZ6aUJrcGJPVFpUeEpWbDRMUng2SFdLdnNoTUhGcDdo?=
 =?utf-8?B?UUdVWG1hVDZhK3VIZVVuNy9iNGNtUWNoZTFOT21DeHZHYk9ncHI5dFJZYWxE?=
 =?utf-8?B?SkZjaGxuMlJGN2xha1VmR0tFdEljL2lmdFppYUxqU3FzUHBhQmR1ZGYxOWlP?=
 =?utf-8?B?M0hYR2JNdUNLcFVJZTc4L2I4YS9Ic25zMEVVbVErNWNUUGRhcEZvSHo0WlhB?=
 =?utf-8?B?c21yd3lydXgvZHgvcXFFS2loQWYydk16aUpzdGJXcFM3UEMvY0phSWNBd2tU?=
 =?utf-8?B?L0dXYUxoOVp5dm9vQ1owK3Q5bDJIc08zZEZWa1dzYkU5TnJlSmZNOHo2d2Jn?=
 =?utf-8?B?bHJoTVF5VUdTTzhaSlg1cnI4UHpNOHJ4TE5wSmZEOWRVV3FiSWp3dFR0dzVv?=
 =?utf-8?B?ZHBmVlZlUmR6VlE4YVhkWkF2cHNaa0RMc1MvOU9XcFJxVlRYV0pQZ1lTcDRR?=
 =?utf-8?B?UVZGd0lySXc0SVN6TjZOLzZMN243WG9LRUNacHhZaFNRcmRqUjdYK3dzV1kz?=
 =?utf-8?B?RzBXeHdBMGZxR0Y3NlJSSVdQTmVyS3lPZVpEdW92MWk4ZjZyWTZNOENqMHVq?=
 =?utf-8?B?R2s4SmF1RHZLSzdLL2pnaU1uRUxkcTNNSXhuU0MyVDlMSTNyQlh1bHlyenh3?=
 =?utf-8?B?RHkweHpUZlNUTGRUTytkaGVFenNYbDhiT0RtUTRsVDBVTEM2TStxUUpFK21K?=
 =?utf-8?B?QlJkUGpsbE5qdU14YzdzakJIa2pWMzlYaHBNMFZXUTRleStxOHpOZStmc0ds?=
 =?utf-8?B?TWw2UDZoY3NCVTJEY3JKVFJUZ1BNUkV5YzY5VmpFTGFVR3hsTmtsS3BXZU9h?=
 =?utf-8?B?SFdNR0xhZ204S1ZDTjhReHFrYmY3dGtjbjBCZi9XRnZNOVRaWTRicTNScmhM?=
 =?utf-8?B?ZjRlSWdyZE5KS1NmWG4vM3pvVkRFQ3E2THQ3bkxFT0o4aXN0T1FmbU9lTm00?=
 =?utf-8?B?bVowOXZka3lmQVpxSkJhRnVOaFpDdlhNYTB0RnIzMHpZRTNqZGhsQkFRSmsw?=
 =?utf-8?B?MnRNZ21MS3U5L0ZFYnExSmZNZUwrcmFtS0Z4S2kxODc1bHhhcjJFbm56Y083?=
 =?utf-8?B?S3BjSkZIUW9PTHdEMTE3TjN4d0R3M2lTLzF6cEY2QjJFU001aC9Jdz09?=
X-Exchange-RoutingPolicyChecked: ZsOSgXakFtnAmCpmu6owxuVH77jbxrvcXUsVZ/UaVeDsfv+hXA7T6mn5mmvridF/qK3keSw2Gb/boFvFi9XMAquk63tCC3PH4V0yuxQT6dQ5LhOELAN27AAuXusilwnMfi2rx7NXqsEk+cbrMh4yhZsnbgqHCRbt1i5tECjysE7LopIR/eYymwha0E/z2GdtZzf5faQPBazzZxpQww6YHdOHi+3SXprViWowwtfoSRJ6dHXHrO1S2ene5Bff1AZtYG1hc/8JxXXwHRQcPHWU610VGxgZwJ0hdO0AwqWy9YeIoGLyChvFOBfIq0cO9X9XqJbuEFEykBnbzQyLYhpk0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: deccb2c9-4694-4a45-a403-08df57bfd8eb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 19:49:20.1708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5/uDdzQZz39bJzSg3McspWUAVQLMqD4kZf5grb02+xnVh54rlL2gkPsw381nRLtBhRJ5xoMU0VtW3PVHQIZQPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6995
X-OriginatorOrg: intel.com

Say in the documentation that a retired page is a page that has been
offlined for good, since offlining is the more common name for it.

Cc: Simona Vetter <simona@ffwll.ch>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Riana Tauro <riana.tauro@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 Documentation/gpu/drm-ras.rst | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/drm-ras.rst b/Documentation/gpu/drm-ras.rst
index e57b4048b5e4..544ad9e38303 100644
--- a/Documentation/gpu/drm-ras.rst
+++ b/Documentation/gpu/drm-ras.rst
@@ -32,7 +32,8 @@ Nodes
 Nodes are logical abstractions representing an error type or error source within
 the device. Each node has a type, such as error counter or retired pages.
 Retired-pages nodes list the memory pages that the device has taken out of
-service, with their address, size and status.
+service, with their address, size and status. A retired page is a page that
+has been offlined for good: the device does not use it again.
 
 Drivers are responsible for registering and unregistering nodes via the
 `drm_ras_node_register()` and `drm_ras_node_unregister()` APIs.
-- 
2.56.0

