Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74DBC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 07:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lAdOPWC0;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MHH9aoVH;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=MHH9aoVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1viR9ip0PuuI+XHO02vF50FheCOLE3XZppvC1JkkUmQ=; b=lAdOPWC02cqBxMQ+E19B0HxITD
	8XTj2s2n6EQo6wvT/sAYIb0Xa6nV9lNZanSWklUAdRup5QDd/9ltaUPdbj7/hlCjGbSmSnwJtAmiP
	DWOT/McFjYFB4srAtAADcYFmA1SXIsq6xCGo4ZnxcUo1rMBHsEr+KVpS/aVuA267e+0KMLzjscsKK
	q4mdu5yPgGNCv5znxUkxgGsjA9kvCCgCeegv7glYjron96Rm/fN246HpjoBJd61xsgiyF5BZOrlNn
	es1YX8HW+N/OsyTfKZvbY1z6XT2Nqp6ulDDtf0AsPbnCap7x5+/qTklDN+wxtd1GI1NH/LSwgtdTQ
	NN95oTwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjRX-0000000CpKH-3i1K;
	Wed, 16 Dec 2026 07:28:55 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdjRU-0000000CpJm-11BB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 07:28:54 +0000
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=fbIxCPNGYUzpsOmrp3t5CvIUZ56El+UIFY+o/RRciyDGJFTA09KSNHMOzY//fzAFmQK0xnvqNrKrjxFLIJQsn4cKXwMmw9rw9lPg0LB5xrpwHp5d8MnO1doRw5uTGLXCoITFP0FASXanUzYF+inZJ20NDAqtOGBSzaqM0kaX8SnCRCNUAJJNHxXDcn0BznPOzbtKCFKCNRUAcYL7Vgr+YrSaFwc5vSN9corhYgkkVj03CJee362n6ew1aFNbLmzpwTYw9Pk/L7EfRBTXodZQ026tsK65It8Eq6Bqf+6c7eO7ummgffuSQ+wWUD24m2y68nS179Yr7RVW0c430T3vgQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1viR9ip0PuuI+XHO02vF50FheCOLE3XZppvC1JkkUmQ=;
 b=r+gsRUfQNohxBtERg2RGlkMTpYA9VxMddzzYDzoMQXdpUqJWRYlvYkSrDlkzblWRZJi9OQLBVnQ94PHT3JxBrfhUpDR/HMy4akTc5R7dhg7GKewEewfJqLE+KRahyE962N2KwBkyxMOiPuwKLk4pxDY4RpRH8qb1uzOFEVWN/Z3CuN6KdT0y9wFZnosLGYSoYABEnKsTyj/wB8FDqh31Hx+l/u3YiY2bkY2hcYtk7o+tcb7pmQLrJHSHXDdEFQbqDDgjSX1d7jVGk3yOSCvAU0ymI16xjWZB7bgtk3xhBeZKPsQHnILRIXBUe+I7igp0jgUqOHdMEI38TFe+h+B5Rw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1viR9ip0PuuI+XHO02vF50FheCOLE3XZppvC1JkkUmQ=;
 b=MHH9aoVH9nTatVu7p83Yo+WE6sMVkGNzS6FvPkQcaoOeDghtpOQyerLcx1KGhCuG/YVnKGScRiYrcUQ85ifSeS0e6F0FqqF8LocIzFk1Zjx/dHOi97xk6GQ11RfxNlEB0AvVjrYc7lhiZ6U1jg/PhPAI9IR+5q7zJpfhSGX6GIo=
Received: from AM0PR10CA0025.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:208:17c::35)
 by GV4PR08MB11252.eurprd08.prod.outlook.com (2603:10a6:150:2eb::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 07:28:41 +0000
Received: from DB3PEPF0000885F.eurprd02.prod.outlook.com
 (2603:10a6:208:17c::4) by AM0PR10CA0025.outlook.office365.com
 (2603:10a6:208:17c::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 07:28:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DB3PEPF0000885F.mail.protection.outlook.com (10.167.242.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 07:28:40 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Crq5SxXFEfNBouoNg1W7mIzW7IR+hGXZQo59KTUkQDKIqDLf2bW9+f592MY6AMOcZHtYyllASE4R0s6W+KEn/mBOcgv1eWZme5sg3hdJN0otpsYZifU25OJ/x79iIPNnMegmj3YRfF0ilREhIE3MC8Ud9IoY9eh3pYRmu8/2vjpCb+Kpi+i3oBhgcxm6bZVg5PD76r/p+izAr+nt0BF/lexp2bQdNDrpM9xJluELJ7AxJukXmL2Xv5T1IZbSE9FXDW/ftaek4ornt6RWTIDNmbBjJ13PUNbrYxPlYiqYI/qWiMp7n/GOLaIfL92zetGF+rCRLH6GKFjcTFkxZUVA0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1viR9ip0PuuI+XHO02vF50FheCOLE3XZppvC1JkkUmQ=;
 b=pSWF9du5N55szW5p7dFmV/tl5cUQzYxTKWZlhiFkw1ZUDSi1y2ZFSW7Xed8cVwZqyuMURE9S/IZXb/uT4scfBtujj6meod3lUkrALc8ohajgJsPokmmUkBOEI6CIidaOEt0slyRPjBLn+ipG7TF4fdHemfMeifY+1JYAXK2gkXLx+my3VyWFl7vPLYs3iIb25FiY5wAPx8cQVU2X/gbR2HWhL5xATMo/ZfHF8NrcU7bLse2Glv8qajmQtnGyAm5OfKdPN7PlEOqmkBpIx5jbZWu9BBY1C1Lf82z4jtR6RNfC4zTJw96LlpehjJCO8HiDLe6YB1sO0Vi4WY1ie0qPdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1viR9ip0PuuI+XHO02vF50FheCOLE3XZppvC1JkkUmQ=;
 b=MHH9aoVH9nTatVu7p83Yo+WE6sMVkGNzS6FvPkQcaoOeDghtpOQyerLcx1KGhCuG/YVnKGScRiYrcUQ85ifSeS0e6F0FqqF8LocIzFk1Zjx/dHOi97xk6GQ11RfxNlEB0AvVjrYc7lhiZ6U1jg/PhPAI9IR+5q7zJpfhSGX6GIo=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by MIWPR08MB483353.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 07:28:08 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 07:28:08 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, nd <nd@arm.com>, Sascha Bischoff
	<Sascha.Bischoff@arm.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, Joey
 Gouly <Joey.Gouly@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui
 Yu <yuzenghui@huawei.com>, Fuad Tabba <fuad.tabba@linux.dev>, Steffen Eiden
	<seiden@linux.ibm.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-rt-devel@lists.linux.dev"
	<linux-rt-devel@lists.linux.dev>
Subject: RE: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload
 request
Thread-Topic: [PATCH v3 2/3] KVM: arm64: gic-v5: Leave WFI on an IRS reload
 request
Thread-Index: AQHdiulg6R9no447EEGvJlNvLa/mx7dbGwwAgADDUqCAAQ0mAIAAstZQgAC5oQCAAOWQsA==
Date: Wed, 16 Dec 2026 07:28:08 +0000
Message-ID: <AS2PR08MB9786D979256D63526F50F5E4F75E2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261213100043.741587-1-justin.he@arm.com>
	<20261213100043.741587-3-justin.he@arm.com>	<877bhdnq6n.wl-maz@kernel.org>
	<AS2PR08MB9786F4DD05C54129615C33EDF7502@AS2PR08MB9786.eurprd08.prod.outlook.com>
	<86ecbjvf73.wl-maz@kernel.org>
	<AS2PR08MB978696C532D4561440418313F75F2@AS2PR08MB9786.eurprd08.prod.outlook.com>
 <865wwuv5df.wl-maz@kernel.org>
In-Reply-To: <865wwuv5df.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|MIWPR08MB483353:EE_|DB3PEPF0000885F:EE_|GV4PR08MB11252:EE_
client-request-id: 6553b3a0-fa5b-4e2e-801f-ec65e4b516b4
request-id: 690f561a-d81b-4aa2-6660-08df5b4621b8
X-MS-Office365-Filtering-Correlation-Id: 45229759-c9dd-43ff-f685-08df5b46352e
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|10070799003|7416014|376014|1800799024|23010399003|366016|5023799004|56012099006|4143699003|11063799006|38070700021|22082099003|18002099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original: Hwt1/XwAMFHrXHfuJs4PMisx4lAUv3F3piwl2ygt69qcAGdlTKxMGGFVA1uASr0DWAztYV8Rd4EoqbH8Q0XhfxRYz7roTw5GCwaR1YyLHoyAdeqZ7N7XOxqPiXZs01k6en+WNyMAtTX8xETcZsLx3OFjwaISRb7XBblfc5cKZAV3My0Qi4LpAWtYGES3wEzNIryIweqAQ/I9M4bT018QG61REs5A89gAJ8Ba3YMzzUdCJlSKIzV3yWTDtWDQf9R/X+i43fSBCTDU5CfWMcYf3E5Eu2bz/nEdthGAoGksOTycQ/f1o5d/bW61eh0RWKyH9QtWvR8jtIiS3wO0ch1EV/NjiYX2YJYgt7NTwvXHfoLQ3Qaa+66cPaP/Q1ZUM0ATlbyoxoEfRJ1dNeZ7Zie1z6AOSgtVJdbjLdJn3NjQlOaKdV/KLEEU8nTdUnI/JUKVk1S7MO1lJJZEmBwT8qTPCDImTTTyKpxIKQFVeXAgF4yn4pP7lAYx2NkDLln8NZKEdDsuEJClCrgtUFRn8AcrrV4HagBrRlfVmm2FNvZTRmTnUknD4O/TEty6qs73uumMK0UnHyNCAc0hrqoFFPBZuesVKUhmhHopCLjdSDGFPvE7CPNy6TKVvK91vudw40Li75f8vltTcsvEQWKFvVQxgc+xgws4t+9FST8N1tVMW1o4rEZUaIwjL2f4VEcXCMHEyZpjUftwzHnuJOPnHQLRKg8CgTo5IayCbpk8IPd9N0U=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(1800799024)(23010399003)(366016)(5023799004)(56012099006)(4143699003)(11063799006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: jqAHS4uc2+60OeHVRuPHcscipHjkvQIRY411KWJCfrxHeWnOiwUTwogKXBBPPy3cVU/pVU5QHeq89KZdwZqnRd27UYlgntrI5cpB38IacfFjZFf+F+3/xSrIB6RizQBauRrLpaQf4bgMIjBPLUQKGkSoazrDXo8dZCCCRc91fIveCWBaqYyY1wruqG62YC6/ERL3ApsZ9ed7N6u6CcpHL/8RlD1oF9gaq/eFyFjJwYIEOEEJbmnwFdUu+7+OT7OnOmRaHtZZCMIv3YYKqEKeBMbsZkf8zHMqWz+bvcKNuWJI76c3UOuIa4WU7uA0GesZ049DDrsOvm55tDm2DQrIIA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MIWPR08MB483353
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: 690f561a-d81b-4aa2-6660-08df5b4621b8
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|35042699022|7416014|376014|14060799003|23010399003|36860700016|82310400026|4143699003|11063799006|5023799004|56012099006|22082099003|18002099003|261026140227099003|261022075727099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: AnEI0/WXnUgud4Sv57cHPMSnLskqDZiGV8cxx69LiCL6HdSVJt408hQ5amNtB+c0CN2LCVnT0sunH/Rhef7vUi7/Hveo+Qa9wgRODFpCYpM58p/Cgcbfw+7UwOhn3e1nwTgIvz9wdhuo7YxBmbx4Ca1vfdLBQNi0xg2nNMtTpISUc1zA9fV0+6dbM0X5bsAx9aw/Hiu39rmsW8n7OK/hTjBaZXVXEPbYobBI3sCMUc/1cgleweYxNrduV3I41uaKQeodwErUqAW/ETESRXvU549bPyZg58c8KBMN0JMOmppqhBAR6LMQ1lUhYLSjI7ZkUFtY3xYrJhgfi/5ak1Cn1s415hTTafSmsHj95N3af/8971n9008gmJaM1wFWDnczWMY3noM08eTcMq8PQit5My9X9sYqu8jg1SMXb2ddboMfNTUsS/uDwOMDXysNjvt5NmHkWN78ne35H774lGhQZXhtpRxO6V9tQPRmOx9R0168Q7I14bl09eRnQWt/ZLjvzkb1XTL3DZYP8Z0uoWX9S8hpx95YUQC6Mg4DUapuXp4QeGv2y52bgzfFuAAjHR4xLKaf8PAu/lbzxy0mzMfPRlODIE7s0lY9uXJNqU9cCkOpx0FG/9u9MM4PKxW0tuStXK+pPAQsEYsR6ABaXo3RP0volIgVg/XWTvNQy8oeTRNX8hexxLee5IJbTqOoNoKrxcNFRJykkq5WWQSJmRUOaw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(35042699022)(7416014)(376014)(14060799003)(23010399003)(36860700016)(82310400026)(4143699003)(11063799006)(5023799004)(56012099006)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: 9Re1WQGaQLsdDHNWObRQ9yO3gULGJ24lAZ1JQjR/9fIOJyVZXuiMIiIyBmgCivgsox8T9rNU5a6sdigZ+npTXiY7If62mBWeW4xrw4o0FSgt8/gRqv8c4wip98tpLdiG1g8XnSaE4/2J2e8ltUZkCtfaxTYkyzicfCYcD4nPwrCqWxrS1uYaOJfBcnZoErCTvuG/hqEczsfqhNrNl/yw7/Sz2v0zIEM3VIdT3jsJKEpnSJuKyT4RJ0eZGdEUvLYBvs9EmzHmWm5K8eu7908rAl1g2Vqki1zOT6Q1CbIux9VFYK6KU1Thouy0ec4fa3Jquq3y7VgPlMD5uEu8EWf1I9SCz75EnOjPcjCjdhISGxNkYmflQ7mg96rz/N4fJdBeEDP7dA8fZEwZS+UyaD5RFCYdAQtjWk/ZH+j9nKuk9rFBANaab5IX1+2BkvwyPyhQ
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 07:28:40.6986
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 45229759-c9dd-43ff-f685-08df5b46352e
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DB3PEPF0000885F.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR08MB11252
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_232852_534514_A15A980E 
X-CRM114-Status: GOOD (  14.96  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
[...]
> The first thing to fix here is the total nightmare that our WFI
> handling is. I have a small series at [1] that I have very lightly
> tested. Can you please try that and work out what is needed on top of
> it?
>=20

Hi Marc,

I tried 20c032bb84da on a GICv4.1 host and a GICv5 FVP with WFI
trapping forced. The Group 1 vSGI test passed 10/10 on GICv4.1
(previously 0/10). The IRS enable test passed all nine iterations
on GICv5 with halt polling disabled.

But I ran into two problems.

On GICv5, I had a guest loop on WFI with an SPI injected every 5 ms
while moving the vCPU between CPUs every 1 ms. The test timed out
after 90 seconds both with the default halt_poll_ns and with zero.

I haven't traced the timeout to a specific path yet. One possibility
is that an IRQ is already pending when kvm_vcpu_block() first checks.
We've called kvm_vgic_put() by then, but can return without a context
switch, so nothing makes the vPE resident again. A successful halt
poll also leaves IN_WFI set, although it skips the put.

On GICv4.1, I sent SIGUSR1 to a sleeping, suspended vCPU with no IRQ
pending. KVM_RUN returned 0 with KVM_EXIT_SYSTEM_EVENT / WAKEUP
instead of -1 with errno set to EINTR. The test is below.

Sched-in clears IN_WFI, so kvm_arch_vcpu_runnable() returns true
when kvm_vcpu_suspend() checks for a wakeup event.

Would it make sense to pair the VGIC put and load around
kvm_vcpu_halt() and skip both in the scheduler callbacks while
in WFI? That would still avoid the double load and cover the
case where we return without a context switch.

For suspend, could we keep the original interrupt check so that
a host signal alone doesn't count as a guest wakeup event?

I've only compile-tested this approach. My main concern is that
skipping the common VGIC put/load also affects nested KVM and pKVM.
I haven't tested whether both still restore the right interrupt
state if the vCPU migrates during WFI.

--- test_suspend_sig.c ---
// SPDX-License-Identifier: GPL-2.0
#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/kvm.h>
#include <pthread.h>
#include <signal.h>
#include <stdio.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <unistd.h>

static void sig_noop(int s) {}
static int vcpu_fd, run_ret, run_errno;
static struct kvm_run *run;

static void *runner(void *arg)
{
	errno =3D 0;
	run_ret =3D ioctl(vcpu_fd, KVM_RUN, 0);
	run_errno =3D errno;
	return NULL;
}

int main(void)
{
	int kvm =3D open("/dev/kvm", O_RDWR);
	int vm =3D ioctl(kvm, KVM_CREATE_VM, 0);
	struct kvm_vcpu_init init =3D {};
	struct kvm_mp_state mp =3D { .mp_state =3D KVM_MP_STATE_SUSPENDED };
	pthread_t t;

	signal(SIGUSR1, sig_noop);
	vcpu_fd =3D ioctl(vm, KVM_CREATE_VCPU, 0);
	ioctl(vm, KVM_ARM_PREFERRED_TARGET, &init);
	ioctl(vcpu_fd, KVM_ARM_VCPU_INIT, &init);
	run =3D mmap(NULL, ioctl(kvm, KVM_GET_VCPU_MMAP_SIZE, 0),
		   PROT_READ | PROT_WRITE, MAP_SHARED, vcpu_fd, 0);
	ioctl(vcpu_fd, KVM_SET_MP_STATE, &mp);

	pthread_create(&t, NULL, runner, NULL);
	usleep(100000);
	pthread_kill(t, SIGUSR1);
	pthread_join(t, NULL);

	printf("ret=3D%d errno=3D%d exit_reason=3D%u sys_event_type=3D%u\n",
	       run_ret, run_errno, run->exit_reason, run->system_event.type);
	return 0;
}

___=A0
Best Regards,
Jia He (Justin)


