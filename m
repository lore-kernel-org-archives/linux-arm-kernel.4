Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48976606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 18:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lADAAr+4;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=SBSEaL+h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:CC:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Jaa5ZfUEBqzw+hHdFFPs+IrlVuz8Q6U1rpnYs/ZIgtQ=; b=lADAAr+4p8nv3ERTPhBARM1Oo1
	0BF/mIBeEciDEZJF2ZTzk/CFg3IIoWYfrr2m9E+OtRdRgFKao4DVShDpXoKdj4tW7kZI4UFfrXRWf
	ZHp3h6qKcGnhblC5WruEyT4B2wTwcAiXwiVAfsd52ihZNSyqCEFdj6CX/rqxSNbGfF/AsJdG0Vs1g
	T0YBHAcbbAX9Lx5sIts6R/ONs9WRyeEaUbNg+70uvGXg9ygd6OK9pGXC0p4JvfijkfrzJiavQQsrV
	N9KH5d8LzzENsqSfm03sMIFaDhdumBcnHMTfcxp/LLloQI7f/mPfmCgr4MwxFcIUugj57BCwyzFPy
	nvO47Fbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSjX-000000095sQ-2Eli;
	Tue, 01 Dec 2026 18:37:43 +0000
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com ([52.35.192.45])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYSjT-000000095qg-48LT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 18:37:41 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796150259; x=1827686259;
  h=from:to:cc:date:message-id:references:in-reply-to:
   content-transfer-encoding:mime-version:subject;
  bh=Jaa5ZfUEBqzw+hHdFFPs+IrlVuz8Q6U1rpnYs/ZIgtQ=;
  b=SBSEaL+hpToxB1yT69RHznQtQIdKJo4XCMynnzpsPdn5QB5OelHAyrdn
   QQKcCLnWa3u4ZmOoD1VntZnnqPqtd4ZjnxUSUA4eBSEwaaCrtncGUEV+X
   yd2aHb4dVJctyI8gsIkkN6rBdzRgkb7y0lA8rqY32kxtF3X4/vzqbsBf7
   lz0gFQ9tl/Qx9K1WK9e0BJ/1UoPIiD6o2bPrX5vRxMPHA8VxiJqZKhnbw
   3ceIBYmEubO3pKH0fSsGPey6aNHOqdJMRIlctyKiBkZXBCcBbyv0qODSM
   bC1GzVBwLWM1lVnpSnU4HQikcRufaZsBhaW6+VMXm6JE8GbdnqVXDCvMj
   g==;
X-CSE-ConnectionGUID: 1qBbRFSNSvWeK5ShNmdneg==
X-CSE-MsgGUID: qtGftgwbT7qZTKK7GCMsHQ==
X-IronPort-AV: E=Sophos;i="6.27,245,1787011200"; 
   d="scan'208";a="35354068"
Subject: Re: [PATCH v2 0/2] perf/arm-cmn: Allow userspace to select the PMU's CPU
Thread-Topic: [PATCH v2 0/2] perf/arm-cmn: Allow userspace to select the PMU's CPU
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:37:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:12099]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.11.100:2525] with esmtp (Farcaster)
 id 29905a34-e0f0-436c-bd46-5e849944c9fc; Tue, 1 Dec 2026 18:37:36 +0000 (UTC)
X-Farcaster-Flow-ID: 29905a34-e0f0-436c-bd46-5e849944c9fc
Received: from EX19EXOUWC002.ant.amazon.com (10.250.64.172) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Tue, 1 Dec 2026 18:37:36 +0000
Received: from CO1PR08CU001.outbound.protection.outlook.com (10.250.64.238) by
 EX19EXOUWC002.ant.amazon.com (10.250.64.172) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57
 via Frontend Transport; Tue, 1 Dec 2026 18:37:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s0fhDwesF8DxmiS+lB4YSCPtvJxtJ879d/IDrWPUC/MO0EkgkYghQmfKmuYW6BWLRnFZHGZ2pMtbKhqLY0E7pFHbxQiibM6mNrthNv8yOCqpanvMbeuWMc0xVHIe4EpjEPSHoCF6ncSzzEaRJMZVCRM+kkOL5b90SOcsW8r/d83Uudw6FeY4I+uMTorJg+LXmFHfKglVxm17e2qiFFCOsHBR99Jtf12o6NQxBH29OItxm36WjDvWKD3yGyLrmpLRwrfVMFTTZc510hwnOS3oRVV0Ztrdq2dELM/cE1r6pdZoVQT8ZmTkEMZTMflJEyqLfS+MRWo7KecLuGp69xwFsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jaa5ZfUEBqzw+hHdFFPs+IrlVuz8Q6U1rpnYs/ZIgtQ=;
 b=DpJ90WNjZRgO3UTgx7GMUu8KAgu+fuSF3To5lITyrDeo4EO/zSf+UVo0+agz6iV1kl8a4Oe4N+77NM4fnHJDevODVQLMqESFtpc1Ai357nldnNQPqRXqxo//f/GNh79IfNPByS/74FIFQtyYUkFkbzVTO94lizezkRQ+rRsO/2ERxTHSmvrBwM2UMqpcSahTn+VOWkgi1CWg4QPrMb0CfmrJLWKH6wxw6m6tLe3THGd2VKUQ2xUtN/zzww28uJKNcXLUFyvOkOnQjwvbVvGRWnUqigRdVWSPTw5eANgJwF7OdaMGjA/lNwYwcDEYQOghejdskIHReaDuu9caT2oo8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amazon.com; dmarc=pass action=none header.from=amazon.com;
 dkim=pass header.d=amazon.com; arc=none
Received: from MN7PR18MB660231.namprd18.prod.outlook.com
 (2603:10b6:208:5f3::23) by SA1PR18MB4789.namprd18.prod.outlook.com
 (2603:10b6:806:1dc::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 18:37:32 +0000
Received: from MN7PR18MB660231.namprd18.prod.outlook.com
 ([fe80::97fe:4c12:b98c:3b70]) by MN7PR18MB660231.namprd18.prod.outlook.com
 ([fe80::97fe:4c12:b98c:3b70%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 18:37:32 +0000
From: "Okanovic, Haris" <harisokn@amazon.com>
To: Will Deacon <will@kernel.org>
CC: "robin.murphy@arm.com" <robin.murphy@arm.com>, "mark.rutland@arm.com"
	<mark.rutland@arm.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "peterz@infradead.org" <peterz@infradead.org>
Thread-Index: AQHdUTEVgsqzrOXga0msh6rai21BfLdCm7MAgAZH2S4=
Date: Tue, 1 Dec 2026 18:37:32 +0000
Message-ID: <MN7PR18MB66023112FD6652D29B9C53E90FA84D2@MN7PR18MB660231.namprd18.prod.outlook.com>
References: <20260930231127.3094040-1-harisokn@amazon.com>
 <awnPEAxJyvdRmBFA@willie-the-truck>
In-Reply-To: <awnPEAxJyvdRmBFA@willie-the-truck>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amazon.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN7PR18MB660231:EE_|SA1PR18MB4789:EE_
x-ms-office365-filtering-correlation-id: aa0eefe6-cb61-446a-0aeb-08df4fda2940
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|22082099003|56012099006|10067099003|261026121527099003|38070700021;
x-microsoft-antispam-message-info: xRDVHApX7KJsNvh709G9Zd+QTCGRO4k4Desz6l3oqyGdwy6jNT1Y9c6BxJ0k3rqTA6aK30/EPxyp9vivVPsbt2gilzKKiT0es9iX+giCWTZHVL86S31OjfzXiWWZNENfU0mtEmRPRMQ9AOSEBWI4GcMhPDuYwxkKv7rykozCRlBLiyk2U8uYhNl3nAYgaA5npDlUYenSWtpy5MVg3zgBtuAm9Ft0oxZfzOJw3VTwY0NoppKnA0UQ7wZN53w5Nn0r8ecym47w0vEsfTuEJbcIPshaydXYzJofP0i5X6+8YjcnR44HHCK8jfoEuKrQPg4riuwhpt8L91expvDRruvFnXJcIS7VVXNX/UG4ZkJLlqnivDA1RYmp3hNxjsISffQhO7Z1HT7m4mqSciFdkSWOjk3Y1/hDbcGFnQM7mxo/yxzyh3yC0U33xm9yo7SgK+UNN53wqt6H/jtG/wfOWJxISNnX7zFocEEfkoi2qJbtRjdiqaRNycR2rXrUNxwB/QCyQj5KH22A7Bn0ToUAM4F1mAG5ETtim6Iyivf/x4hhKi39AoeszQXesh3VVWwISHHoxw/0YMZIuS4LgICVUeTpl7VrLA6ydZ9DdSR/y2nN8Wf6smdy9f7AwtI+6r0Zm01jmN+9MyKTasW2M07x5zPUBwd9MBJEGAHrTQIldOPOrxc=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MN7PR18MB660231.namprd18.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(38070700021);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?vFg7eW2dBtha8LVfiNpeMWcZo1M0eal0OGfQ4tOfoUgO0HZ64/Rc/XAZMb?=
 =?iso-8859-1?Q?RAfyPw8bHOy7SKmtjmXQyXPvVJn7IGgKyjIaL266vyTktw4tIV2P0tu5cL?=
 =?iso-8859-1?Q?qbxlhvaZvAHs3trgE2AomS2AR8TYLuViJ/+64Wh4s/vDf98ChNQdPPfAhk?=
 =?iso-8859-1?Q?9vrO+hF3NWAE134iUqNZKqhDLbVHCqY4g4d6SMdOl6AMfTEocAPCqudk2h?=
 =?iso-8859-1?Q?vD0iZyGIQeOJHL1M4Tt/0tnoJDtcjs2o91Nh4p8+XHnnJJXOl6WBicsJZJ?=
 =?iso-8859-1?Q?qlOFgzb+qrx3d4yAvj2K32dxKRLBQLxosjNn10YSx8Rw+/aDJNlGNfsZad?=
 =?iso-8859-1?Q?UuOeWsLe5ve0Z+CZiZBjQ0gVq9bM53bl9ApWpQydPTnBnl0ylDDT2NqREy?=
 =?iso-8859-1?Q?qnPesN9K0xE5sxe2jAliRCoEuGCQeI6EmYq1jAeYjio2yFLj7N/MszBXJ9?=
 =?iso-8859-1?Q?aDgnT+F5YsSDruglUBz54Db1ThEWDoeYjKqaGFC35z53FaBSucaweFCB3I?=
 =?iso-8859-1?Q?f+7xLVesYluum/8Iip07p6hZDyTRwl4HwDIUnPzWXjocGFnGf7rAkDQQA4?=
 =?iso-8859-1?Q?lcSGMIb/5pBoe9EvD6AdX45o69vYucJOSFAzIhJ+vxXMn2bgFlziaqk3K2?=
 =?iso-8859-1?Q?7CCKF4RQBF31KzgZMn0ndfun1k01P7sdFd3FrkIloN9gzOfaR7IAnWgOcv?=
 =?iso-8859-1?Q?pP0EK0wwTo4py9OGnZkJpLy+iXlobU/JT+1LkeAGFnO3Imux3b/YtoOh5K?=
 =?iso-8859-1?Q?nHD0POZ7Ct7QVXOmYKOLBrobsmwmak8BXVCGHk+DUJvEx7rk9LQMyPg136?=
 =?iso-8859-1?Q?YpID2TaO9vOxJ4GRAbFaKOKcFdbz7zy2JnLWfk3bdELeqw2wYwmJ8iG/Fu?=
 =?iso-8859-1?Q?fNIQ1fV6bjhxe8IS/mEFqw5Jt7oDnx7OHuzgDVBHpioMhOH6if5OtqgPm3?=
 =?iso-8859-1?Q?VrKmh7yCQzATKJqsi/lbJLySNFTSN7L6AANjSuHG6uW7gpgH8e5pz3Wf5W?=
 =?iso-8859-1?Q?yOj1L53O/kOwmmm8ycwepoAwvc8V6C8TJrQ0hcPnkyCN9gHV9jbte/Jra5?=
 =?iso-8859-1?Q?zwpGrX5mcjU429HNyltbX8p4XBgFyxhZJlbKJqCMOqUD9ngzeZtP1RP2Ic?=
 =?iso-8859-1?Q?Yic/YEc96Uh7KQQjIIsZc/hXvBLmLOmjd70lbzRxbpkA0Pa1AwnfIZIXXR?=
 =?iso-8859-1?Q?YGQjFY299O+JmtKU0FnBP2rtonkbcwnIZu9wCs7N0YiwjppBrhGAr8Itw9?=
 =?iso-8859-1?Q?7VTHXc92kpOQDzeqDWn6wXWgF+GWRPnp5izAuZlGI4DJ7DqxF2sTjgiy7C?=
 =?iso-8859-1?Q?zxmnVlTSpg5Dlg0gjDyRfI7OhDbl/qn1DJFuGh0+Pk6g4ZUS5pyBtFEEJj?=
 =?iso-8859-1?Q?F77u3ywiLYwWNjMLDZ+5zoNAXRqWaynUSz7v+WlaGlA/r8oRTcvm1UDfcI?=
 =?iso-8859-1?Q?mH0pZZfKZoCvzutIlYQu4HUGwCuT8fYrXSERbN6g+rFhrgmcZ2AcTqFrLt?=
 =?iso-8859-1?Q?GHEWU+k21IG0FxTFBtTkLTKI4A76xzQR1kZmLcqHZUjKcxgilJmuIw+RXA?=
 =?iso-8859-1?Q?BGuwg7Cmi84XhtGOwUCrszBuYWyL8s2H2a8ZTk4KXfZGzcwMgGHfto7tV3?=
 =?iso-8859-1?Q?hN7Q9HQJbSQpFNSCZ4fdNk8/6+MMbQXzGftKvR3FFBtPP0zvf59zz9l/PL?=
 =?iso-8859-1?Q?eKUcGKyTiP94ufKErdl/DTJ1kMN6+HMYwiGxQ1JXNpEFh1OCQEI8b3+vi6?=
 =?iso-8859-1?Q?GoVvKW+piHv7/O10jAJNPakvj4L6k2OcEwaHfEpwZ07/f6?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kbN3xRgAAT+hrbaxKf279acDROhC4+p725/y6Caz/fcieKXYEFbYAIS3FRQVvNRCcsxed2NcPNN0sIzdkictgBNVKdiEKu3Z+K+/yKGyUTdJu1b3HqgNvSw84CSbiNglEUBOBoTbvEvSKGlLSaVO6y++QYElB4GXVsbasG+xmAzKoY7qPDwZfJ9b8TdO8eSJjNCXjhxt5Z9/DNwMQ3BJ4qZwJwTzMHCoVjExZJfNZqcMEXlLw/D2IUiSoj0FJ/AEDfzNkbgtmnx11HaA3twOEeKgmJIsBwSEVvxdXtAS6iZ82nizINcZiVr/1R8/5e+bMdxs+lbiTnKVkZwDTDrITQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN7PR18MB660231.namprd18.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa0eefe6-cb61-446a-0aeb-08df4fda2940
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 18:37:32.3280
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 5280104a-472d-4538-9ccf-1e1d0efe8b1b
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DUElob0TVnMYF8x2VOzGDwMIKyUI3e+VY7XVe+F3w9yPHp2yFvCu4pNOppPbncgwyy9Gj12ZkPewISLjERgkEw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR18MB4789
X-OriginatorOrg: amazon.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_103740_087024_FCD0101A 
X-CRM114-Status: UNSURE (   6.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -11.9 (-----------)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 2026-11-27 at 18:42 +0000, Will Deacon wrote:=0A=
> Aha, you did that over at:=0A=
>=0A=
> https://lore.kernel.org/r/20261013185603.1347265-1-harisokn@amazon.com=0A=
>=0A=
> do you plan to respin that?=0A=
=0A=
Yes, I'll respin shortly. That series supersedes this one; it lifts the=0A=
CPU selection into perf core. Please let me know if you have any concerns=
=0A=
in the meantime.=0A=
=0A=
-- =0A=
Haris Okanovic=0A=
AWS Graviton=0A=

