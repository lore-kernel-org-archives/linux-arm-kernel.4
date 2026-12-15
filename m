Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10506606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 14:16:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n+YnoPrl;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BoBoPD8f;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=BoBoPD8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XLhO/jU1Wl0mst85Yd3SkC+lG2KUPlwgngIkv15CcFw=; b=n+YnoPrlz9J8e62hH/OH3P2wIX
	hKy6oNHBi90OxeOC35pc9SIUFb1OkMdjV7Z9IE+OmfvuNPVqmLW8WA3Blu5IOnczj959YaClh7/Km
	KmVyVgW9/BGZPTdti5M42isp+K1UBAZx6beHbyigQGVw7a/bYz009X6/SkFnjYjIqwjfLbF4KFzCh
	5SpSP+DWwhKwuU5Iikm79QCteeyo/pbsG9xRSJuhmMPha8BFAWxGNOoUq7Mbi4xTtqT32QvwHf/ZC
	dVc6XD1Gm8bcOGXBnRInSZVxLr4HlOOJZaaUH7pTS58MEqV1F4quDPDyafzV8JggSC0IZ6JXv8d35
	UoM0RRBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTJr-0000000AoM3-0LtN;
	Tue, 15 Dec 2026 14:15:55 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTJm-0000000AoLC-2tvZ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 14:15:52 +0000
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=ozGnVRdw843ViMONbslPJqPt1rLF++hmgO7RuzdizEdJAahzUtSIuixUl8UGnVjKXzo3P6D9Gsd2E8blmMwZCaFLBJmTz1c2+s3agGep/750kfcIk1xAjR4FWcRR3wXDRDAlO4dxpX1O8x2xQFWcJMP5Y3Meene/7qqBWhsV3f6YiECbl7S2LdrTlJQsmy7B/Xd8EG48P06FSMATMfwnRPYMGzRUrH8BA4wp5eeOfpvms5NEKDPF1PhbOU/wlZYx3Hf8KkDDNu+9XLxrMCiha9B8P/GluaErqOu/JPc0+fwiUlnjUUsg1RvSA3H+fiwIPLj3gb9FhzeHfazwJPE10A==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLhO/jU1Wl0mst85Yd3SkC+lG2KUPlwgngIkv15CcFw=;
 b=jNZPJyTOry82UhlLYJA3KePDn1euWBxnaZEShOcZhdpLX98pi0xKPL3B5zlGVHxr54uDTFj6D8YFeFqxoDAxpzKADd9s7cTqBmc1dYQfmxUuEOWcYNxBAEqZEvxy4g0oO9JNxY6XIzu8sQjJZIiTfy+lP7YXtOMuxCHIzLv8ZHKNNbQUy0fTMFilxk1rf5ju4rdvDYXJUi53XU4Vw4f253XhZVihqxCObBrU26RP2qfSrYiOqxAGkytQBbPMrD30Xd7lEbq2G2igooD6M3zwrFbPw8wN5VuhtPovE/lH3wR4Az06TTH4DYzi30Uys7AzXK/fG3P3o0jRDerV4Ek/cQ==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLhO/jU1Wl0mst85Yd3SkC+lG2KUPlwgngIkv15CcFw=;
 b=BoBoPD8fRsHW7nP2JPqjNktgHopAlv5jW+pyTUxQfEKUX6c/DlQ7EAvBpQmpp87PFDWQml+qLZ0W7WAhh5x2LWLKDT03PWRQTfueigoGSbnnOHjNKlfbEJRYXtVCZD8NAjVuNWHdvT55dBWYJLaPa9Eou2eSIlXOL8ZjiWv8c7M=
Received: from WA1PEPF00005B9C.POLP291.PROD.OUTLOOK.COM (2603:10a6:1d8::634)
 by AS8PR08MB6151.eurprd08.prod.outlook.com (2603:10a6:20b:290::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 14:15:44 +0000
Received: from WA1PEPF000099CC.eurprd04.prod.outlook.com (2603:10a6:1d8::164)
 by WA1PEPF00005B9C.outlook.office365.com (2603:10a6:1d8::634) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11
 via Frontend Transport; Tue, 15 Dec 2026 14:15:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 WA1PEPF000099CC.mail.protection.outlook.com (10.167.242.20) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 14:15:42 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PyjeaVor/MqaDJYNG1j2v64v8Y0NRJYlzWY46oTutxg/9pVjhz4H4JGzbYJ4fr4Ux5/FVV8GgYDF4YBKJzyQCBRk7QhNSPGZ0zuzxcdRh41cFL5g+8/NX+UKyo017Lkuko1lEWeku3dSlaqt+JrU2lnKujY5tsJqn2S139v6t5jUT3bmi08Yw1y0sQzAQXPFJbgsUHUN7ixwQ9SuDt6rGVlQZZMS0gxi7WNv5EHgKZ8prsm+ijbWupH3+MWNznd3PkPCceYJI88DJ0+VtLsohmtQjjRzxJ5jLYPsMNxomMQwaGhS25BjXlnRfEvxLZwm1kciuJhEfmm+vBSZTYJ5oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XLhO/jU1Wl0mst85Yd3SkC+lG2KUPlwgngIkv15CcFw=;
 b=xi9PGvoHjCNDTHfRia/qHGNPyl7HUtNFY2yXeDTCHmMO34hsijkMEbWWDLWiRbuUgTE+8gIIyxcnsfZZj9HUYpBAWVGB9buoFmg/MP4/kfNNFcGt1XvQbSWh6Azc9o3z+d7VCm2vXxUKdyfQYgA44d89saYdCgSr2l4PPagf32F/i0FZmcY1EP5N1sIGMlTtFPcOFq/CfY/k10n+piiKiRSqse496/3r6UawP1WLwXo1MAqrR560N5l2n/rHZXiy6QNwmBzPvTHoyOOHgPy2AAZNxIAVqAAN6m+AZmsWC7tkMCxX5TPbY4ZnQVAwsG2S4xRtOXtGdwX/3IWjg6GRNQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XLhO/jU1Wl0mst85Yd3SkC+lG2KUPlwgngIkv15CcFw=;
 b=BoBoPD8fRsHW7nP2JPqjNktgHopAlv5jW+pyTUxQfEKUX6c/DlQ7EAvBpQmpp87PFDWQml+qLZ0W7WAhh5x2LWLKDT03PWRQTfueigoGSbnnOHjNKlfbEJRYXtVCZD8NAjVuNWHdvT55dBWYJLaPa9Eou2eSIlXOL8ZjiWv8c7M=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AS5PR08MB394146.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 14:15:08 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 14:15:08 +0000
From: Justin He <Justin.He@arm.com>
To: Sascha Bischoff <Sascha.Bischoff@arm.com>
CC: Sascha Bischoff <Sascha.Bischoff@arm.com>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Lorenzo Pieralisi
	<lpieralisi@kernel.org>, Joey Gouly <Joey.Gouly@arm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba
	<fuad.tabba@linux.dev>, Steffen Eiden <seiden@linux.ibm.com>, Sebastian
 Andrzej Siewior <bigeasy@linutronix.de>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rt-devel@lists.linux.dev"
	<linux-rt-devel@lists.linux.dev>
Subject: RE: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Topic: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
 separate lockdep class
Thread-Index: AQHdiulcvCoTgiFMnEqQXKb1OSbIw7dbGfoAgAC3vzCAARfhgIAAsKQAgAB1HoCAABfAUA==
Date: Tue, 15 Dec 2026 14:15:08 +0000
Message-ID: <AS2PR08MB9786A7C9AE9CBD9DA3D3EE19F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <AS2PR08MB97869EA200D80B59F3939235F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <00913b13cb5a2f610df799b247c70d7dbe787204.1797334282.git.sascha.bischoff@arm.com>
In-Reply-To: <00913b13cb5a2f610df799b247c70d7dbe787204.1797334282.git.sascha.bischoff@arm.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|AS5PR08MB394146:EE_|WA1PEPF000099CC:EE_|AS8PR08MB6151:EE_
client-request-id: 9249da30-ac37-4e3e-93eb-989ef9958100
request-id: ded4b8ae-f885-4d33-fb53-08df5ab5d2cd
X-MS-Office365-Filtering-Correlation-Id: eb12de62-7995-4f64-5f8f-08df5ab5e796
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|376014|7416014|1800799024|23010399003|366016|18002099003|22082099003|38070700021|10067099003|261022075727099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info-Original: 4c9jMvbMw5lMIqlr+cYZQZE2h1q+S/X1//YAHTShx9BfJ4FuoqIycNk2lv4yWjlukA2AlvrQ9E78LAe/IPzLmdsDGwImAPk36dHGH1gWMz9WZkmxrFZJi0HMh5glX4/FDXBRmHjvU6w7DOu5hGUtqMLnIFuKuuHejacIQ16kqgqMwcoFHrSWmRhnObFOo7xpTfzzrCCh/BhG/H9wXNKXuM+681ZJcIkDbRO8zpKMIkTLTutTnRzNlGgerAh3nvNZE3+2rRkd9eoohHcvmxlpPOWEKZDSl203tO6amFHJlq/xG1rp2yZR4v8KCz01zn5ku7mSsLhD3NgWVChbsVrEbdIqYvyIyCK5fbMjQy1xMF7hatjSiSn4nrRDV6nF5G8vhSRatRTxI1sfvRl2GIIRbBdwKQSoaGitx4s/rHQSMGuseMSFAi4PO0CSLyMX9/V6r82KkUwtCi2JPrcNWSs6Gb4LTpDgeqFJxBA9snJWRPnkURabcuYcRUZu/JQQcU/zblPErUgugg3gLkdqftJEykoOFU3qdhXnEYsRHhjhF8z8HBcwSfDg8QCYKnVhb4RBFrXOKONwTz2Dc5FhZSmQNI779EyuyL08pI+0HmCvFoPePI7/f5JfqF12dSHTXJ/r2VQwigxanbAl0f/+2ck+oezMo2HwKsiv2UX9qnAZdynsilsl/8J3rrPviDilYU5pUEpk53fTtzJM0u4qFPq6MFn0I58W6kXtf4UaPWuhYEE=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261022075727099003)(261026121527099003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: V5mOU8FuFfPrXonnUS0MFOsTsm7ygePFuSgBi06X8VmCuJ+5Sg5wUpc7hxX1WWCBOo0jcQhhUa7F+OPbbVzrDmH7t6+FHixwNQnRcRWYOOB9xsPsQodWXrEc+pgsjb6N4jHZRd3f4P6LPZU7jdeZHSZ7NM6ZRdOj2D6TkZ3i/lyCag9aL1NiMzcy94CnSXwuMKRxP8n5a9g7cdG+AGyDYOMH2150fx7ax+eDTTAwXrjtE0fTOMsXh8lSvZY2bzN/VlPb9j2Th+xrBtg+V4QkEAJmIfekAiNhjOTGAD+/RiS3BHV8ktdDGaNLgdOUQPu0JyMgLRmvRxW5/f4ixAA4CQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS5PR08MB394146
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: WA1PEPF000099CC.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: ded4b8ae-f885-4d33-fb53-08df5ab5d2cd
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|14060799003|82310400026|36860700016|23010399003|1800799024|35042699022|376014|4143699003|11063799006|18002099003|22082099003|261026121527099003|56012099006|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: MYaLofq2jH83sUxyNeCFSfGrVwRb1gDpfHAD7YKy7T6M1xrd7bK0pqMLjYma2433cMJBH4xRSJPb49S1Z66fm+mJ+lB9pzAkBxRtYd8CSWCZKfxr8WDnAe5ueDiYwlIbuEJDjvt8CIiDveqncpZpYmOX1J2x6atS81MiBKbQh+X+KXuBTm9W6lOmhAa+LpCHKv3OwDnYWc7foEkyZuaLkuixyeRtp8aO6KGHkNG2VudBcTEJPqQB231SuCO2ZQGZOYSy0IFAnF4kx/xYJo0fp2sAWKdJlC7X4gjrQ8IV2/gAPtkkAmEEReG9a9nfhor2pNEMFy37zI0dzPmbe6cqFsdxTJD1n6ymuQ7jLGSXiPrK8bJdSYihK9gFwhM7cIewz0MfckRG2kd/CBczURARTmeoW2jbyDM5yBxDKskwq9Y7M/4pfiueMUOTh9SYqfQw2wsgX8/DqDfiMdnA6UW3z7S4GKHBbP+hjUu2QRdC0z6u6/ZyH+5EzfQx1sZZTzBdD0cg+OUWL96SFqkTaTn4XfB75lcsRUqQBHIAMa5j62mvY5yY5PhCEzdyBz5tNxQO7/FLd84BDGXfACX0DkPljNURIcgMVD+1LocyUYluuNAp2uiO7a8EzUp+E2LlEsYduROVCa0HlAE/INgkC1nuk093cOuMpReI4vy8V5iEewx+iWLeGTAMa8UwHR5nnDYqMg4wJFZcAcxnAdgEyKScvw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(7416014)(14060799003)(82310400026)(36860700016)(23010399003)(1800799024)(35042699022)(376014)(4143699003)(11063799006)(18002099003)(22082099003)(261026121527099003)(56012099006)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: yJGKO8QmyKn7KhnU7Kt5oY6nLxlLpec9v9R6dT3oBMJODNi2fXSTmnKSz++IPwL9Iqj967+In9XCmQJzdMMHeXBt0y9K9pcYySGqjgfU/NCQdWRNicv+jtFmvnfP1hHxmsSYZmv281xgZt3olf8+/8t7CytjyxTswaYKK2p5JP1kEct9C1TwNY2zbv8b+PFwlPWTw1l88RMXJ87ilXscDv8X4KikXOy1Smue74q8wvf9390ZxEXhxl+kMXNawWda5bbGgLw2e6+0sq6a1k4kAmqrlJmUzUigNTWAj13UevJpeoQ9uZCL5OMl51cY6D+56ThOOT1ClJ3hVX8nAdMJTfacye5OQiSrHUbSbNSEAYM2aoaNPXD9s1C4VupcxiTu0kSWSByowuO3pvtMHRR/jNg6fmlXYiid3z3fqmnQ1n+R/CAPy/4RYgFD0PwZeya0
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:15:42.9063
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: eb12de62-7995-4f64-5f8f-08df5ab5e796
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: WA1PEPF000099CC.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR08MB6151
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_061550_807957_EE2D90CE 
X-CRM114-Status: GOOD (  10.45  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sascha,

> -----Original Message-----
[...]
> Subject: Re: [PATCH v3 1/3] KVM: arm64: Give the host timer interrupts a
> separate lockdep class
>=20
> Hi Justin,
>=20
> I've taken a look at moving the timer PPI unmask to vGICv3 load. I
> tried it on the GICv5 FVP with mixed, concurrent GICv3 and GICv5
> timer unit tests. All 40 guests received both timer interrupts.
>=20
> I also booted 16-vCPU Linux guests with GICv5 first, then GICv3.
> Both guests brought all 16 CPUs online and worked reliably.
>=20
> I'm happy for you to carry this patch in your series. I hope this
> helps!

Thanks a lot!

This is much cleaner than adding a separate lockdep class, as it avoids
taking the IRQ descriptor lock on schedule-out altogether.

I'll drop my original patch 1 and carry yours in the next version of the
series once the WFI/doorbell part is settled with Marc.

___=A0
Best Regards,
Jia He (Justin)


