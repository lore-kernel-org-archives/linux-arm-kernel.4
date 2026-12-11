Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A357606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 01:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WcFeYX6M;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=bAHPiUC9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=bAHPiUC9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=i7idEksmBawwFZPtsL+szZ5ISSdaI/2EBCib/QhJPb0=; b=WcFeYX6MhE92ZI7K+9Hy7VRJhz
	F87nBCEFGhGdWgMYsYso45norMlh+nCKjVAOGIGxZvQrGGBz0Mwd8FmayhHvd7dVenkEi7srYdKuA
	xBxpemR1eVmVx0dkqUICKudWPqhP3fqkNjdFKBRAkq3lhU3JnjLPyuYZNV/A2jVhb+TvdlVGQr035
	EUFLLa6OPyQBbD3Y2VCvT8sh4tGfP+ijftNC1rD/8VKdLbiR5p31O190y0rgH9MoLfuW5Tikd+ZWJ
	Nmz7pgjPEbuSK5Z+1dhEqN779GGpEh6c0wsjuXV6AMXHnFRmEWGY9y1xTN3M0cJk7pq5pGTmIWD5e
	88ojq/cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpeb-0000000H1aE-1LW8;
	Fri, 11 Dec 2026 01:42:33 +0000
Received: from mail-swedencentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c202::7] helo=GVXPR05CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbpeY-0000000H1ZZ-1FNM
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 01:42:31 +0000
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=buC/6w6DI7a3u0c7tsXL5fHqUfwXQ2rG8j5vvQAPYYE7wj91FeFwkCilcd6lxccYEKYRx6tRjscNE70XoVonglFofGX3qaHA9luPhNZ4i6bHPuSrbrqEzJWaNWyIIwODLNKbpOZlQidBTpYyLk9zXD+x95vv+9CEAye0gjIASUGWd7NlW5PJux4avPEDkeGX85XfZ0y7phvgnc+CdZ+DW+SbNQXexWcFFxzxtpHvgx1Da9WUgRR9z8xJpV/yr81aNvnkCaabWah82Ah7vz7ishXUeZunZS6KVL81cF9KsV4wb7jzGpwHSdCh1VtzG9M+ZOclZtvdU3PhuXD0d1wgvA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i7idEksmBawwFZPtsL+szZ5ISSdaI/2EBCib/QhJPb0=;
 b=HkVcPIqn9nwCN8XSJ4SojldliuLmaGsHvPR3+3SkoAFspL8MMNgbjoMstR5jvZUatOI1khz4/zD511Yyd7I2nY8iPXhgSenckQo7nLtbEvk7tWXZ+026qlQOgFMQc4rAXoYEwzMIcCaUMrLkmGeFuTUmgj+ZNkQeMx8qC5khJ82JREoV3UQoWd8rAW+FZAUt5px5WS1J034DTM+DfhnqgrqwWQQBoQ/3VCgO1l9Pb+RIX8KizDqaNjqWRknG+4sy0sYQ9mXs5/ltGP1F2jZZqOA9jhfAp7Ia2PvVAKj5omRyRuxhNFeMqV0YFV1xmZCrQKF7XgLk9I0MjYQaAEZoUA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux.dev smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i7idEksmBawwFZPtsL+szZ5ISSdaI/2EBCib/QhJPb0=;
 b=bAHPiUC9VFHjGBgRbvlvgSGLPCc0okutZNIAarZkl14rYnDZyqsGFD7HYxDYflqnpDOuBfYzJIjTOLhns8zQXe+OrjUYAXVGxD3jEkdbKFjkDARivDva0aSsgklJ4U7xlHo2xl6UMgMQko/Hkx5YRP1TrwlImYMSHnDD139ndN0=
Received: from DUZPR01CA0157.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::21) by VI1PR08MB5503.eurprd08.prod.outlook.com
 (2603:10a6:803:137::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Fri, 11 Dec
 2026 01:42:14 +0000
Received: from DU2PEPF00028D02.eurprd03.prod.outlook.com
 (2603:10a6:10:4bd:cafe::38) by DUZPR01CA0157.outlook.office365.com
 (2603:10a6:10:4bd::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 11 Dec 2026 01:42:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 DU2PEPF00028D02.mail.protection.outlook.com (10.167.242.186) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 01:42:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bDgdruZF+nfTjBVPk4MSwcbKjIhsQcQxcGpTf5OntZZ/llPL3XXbcWHp0hRzO7goGstCVrGKdZCIGG0mB10JsjfQr9KAjc8MtHfJDXtslDO2omJs0Xp31FwnUFEzCvkJzcdM+uWOdKGR+ZMTsai/0pyBygtc6f58GmFNHVybz2J02oCt7etYgeFB3V6oyxJXeD32Ee7cf3u07f89pm+UBCFiZTKYubOvBZJ0LpnKkll4xHER9sAjpibrRQPRJzl/rqbJdOKWillswwpoOZ6wjrepTfBnwx4q6woT751DWleimG/DRtWrHaYnyl+OFBpgEq2Eu5fKlcScxxUxJj3JGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=i7idEksmBawwFZPtsL+szZ5ISSdaI/2EBCib/QhJPb0=;
 b=nG6a/eNeTppQqXJGJy/PB1Ez3+B68A+bPF9JTRgIcqIYuXAixhSTLlSwNTINGLeyYbxcZBXgslXiH8KFjR2LIzqIO8YgdvSXgkbfzsjMYqPyu4iDygJNVukCo3UTDZeOtFQb8ewVDl9CN2/NEXSU+m8/bFoDLaTVJptAt62wPh/CTeXI12IPyXemZ2W6srGIEq4fQJbYWtCLIcAjU3i6cU9VukH5OuV+46V9ACoOqGLlw3VOCLhHZXuzzMHnkMLPNoPy/xpR5QP+v0dYwbJviGRzd2iN1cfbJjpvp4hBzMjIVPOAQTlOcrHQU8adbv6HNtWM8r0UZeh3wir93mDqtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=i7idEksmBawwFZPtsL+szZ5ISSdaI/2EBCib/QhJPb0=;
 b=bAHPiUC9VFHjGBgRbvlvgSGLPCc0okutZNIAarZkl14rYnDZyqsGFD7HYxDYflqnpDOuBfYzJIjTOLhns8zQXe+OrjUYAXVGxD3jEkdbKFjkDARivDva0aSsgklJ4U7xlHo2xl6UMgMQko/Hkx5YRP1TrwlImYMSHnDD139ndN0=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by AS2PR08MB9391.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 11 Dec
 2026 01:41:35 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 01:41:34 +0000
From: Justin He <Justin.He@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
CC: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, nd
	<nd@arm.com>, Joey Gouly <Joey.Gouly@arm.com>, Steffen Eiden
	<seiden@linux.ibm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Zenghui Yu
	<yuzenghui@huawei.com>, Catalin Marinas <Catalin.Marinas@arm.com>, Will
 Deacon <will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, Paolo Bonzini
	<pbonzini@redhat.com>, Sean Christopherson <seanjc@google.com>, Shuah Khan
	<shuah@kernel.org>, Sascha Bischoff <Sascha.Bischoff@arm.com>, Lorenzo
 Stoakes <ljs@kernel.org>, Dan Carpenter <dan@pereq.eu>, Yao Yuan
	<yaoyuan@linux.alibaba.com>, Wei Lin Chang <WeiLin.Chang@arm.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvmarm@lists.linux.dev"
	<kvmarm@lists.linux.dev>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>,
	"linux-kselftest@vger.kernel.org" <linux-kselftest@vger.kernel.org>
Subject: RE: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
Thread-Topic: [PATCH v4 3/3] KVM: selftests: arm64: Test pre-first-run
 KVM_PRE_FAULT_MEMORY and KVM_SET_VCPU_EVENTS
Thread-Index: AQHdhldjwkVelXw+m0aLN8AkxoyefbdWbA8AgACoeRA=
Date: Fri, 11 Dec 2026 01:41:34 +0000
Message-ID: <AS2PR08MB978653D3B6C84750730AC7C2F7532@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261207142851.3709151-1-justin.he@arm.com>
 <20261207142851.3709151-4-justin.he@arm.com>
 <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
In-Reply-To: <CA+EHjTxV0WpkBaaTCQ1Smbhx=m31Eu=dhQ1pVJhCFY0vnXPRmg@mail.gmail.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|AS2PR08MB9391:EE_|DU2PEPF00028D02:EE_|VI1PR08MB5503:EE_
client-request-id: 47ed6145-deb9-47ac-a8d3-558bc623de45
request-id: af88dbe8-4d62-4df6-e75f-08df5727e3de
X-MS-Office365-Filtering-Correlation-Id: 0326a65a-e3d7-41c1-b891-08df5727fa69
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|7416014|5023799004|11063799006|4143699003|6133799003|38070700021|22082099003|18002099003|56012099006|261102123227099003|261021121427099003|10067099003|261026121527099003;
X-Microsoft-Antispam-Message-Info-Original: F/vnx+ktakAFL/sve4fb3IreF+X1GWXa/kthtzNq+EV6w4fGUd9dWJhp6XghGFIcznybGxCnuUMzUSuwP2QtBxInGfpW4tLQivoYGymmChPVGkXVUMt57tF9A3UjpsSICn41+7u7e6nlxa625WmCjyu3E3QyGpSzR6yXFXfDB+Iru/Y0EsHufjXZV2pOsjH4arf+HDGojcTDC/xjOU8f+YSKUZWC2fCfSAnDRY3zL8lUoTjWgib8g12+dMqAdtDP+zjAxegBIaXokoJgM3W6A5IvJTaZtM2zxxxvLFrx5Zuib8Pb3s9PjVPa5KwHyJLgDpPpdffI0sOTvN9HV4It1qxXZTc1GfBXNXpFE4t6RqxfRl5hZ9dL49Nx+W5omnfaRtLvLymeWbB2GtCSYQYN8auhgucs4ZMhoHmg8RGsytJNjLnWrNSqKJvOiEMWaoUmeTrmPs10PtRRBt9PDAGG9kgCKWAEttLk6QoVhsJJBahRu2/bYt0TuSRpZoxKfVsJkcDWIGs70PMGigVTHqh8p1eLUGVkbIBr2mOLIFS3xT3lXiNFoLb7MG2bqDKJFnjAMUIzf4IkSH2MOkdO3E6JhyLjYXNTihKzhvnaVjCP3R2ivo/hwof6Cfuta/QX1c0q2tDGUnsTZh6Q4+d/R83vL8ajsqdFuniyBHKEeH9546TCDOizpa6ZvRpPp0PjihjO9DzQslaOsf3chJspP/pkD9rsAaV34M+HSE+WlM/E5R8=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(7416014)(5023799004)(11063799006)(4143699003)(6133799003)(38070700021)(22082099003)(18002099003)(56012099006)(261102123227099003)(261021121427099003)(10067099003)(261026121527099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n+ByhJPD1dnr6LU6H4Z4HTIJ0tbnsrkfn4C08YjO11+rZ24tqyEg/YPwDhA/2ItHCTGMeOhPOVzIV0ZfhWJ+z6Nb+kjdEvsa9eIdSD7zZVXdW1yoaLlpHn8hwT1ni2gGlHHagbsIxZpzbqr9nax6q2drOgRE4Y2zGXuVRmE1clQ6t81qG1u8In7VgayAQ1iWsNSghpU4vEX+lX0vnnJQJPUm1fuu38fViHOE651/AWluQpxruW9SOnP/oVTmK3pwouu7EatBFFQmlkJbMnVIc4S7XGpteU8Deg6Y9e03xdPmdUuo1PSYBmrcqHRPgTVctZhLtWvLUHWrx5Pz6FEVxw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS2PR08MB9391
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: DU2PEPF00028D02.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: af88dbe8-4d62-4df6-e75f-08df5727e3de
X-Microsoft-Antispam: BCL:0;ARA:13230040|14060799003|7416014|82310400026|376014|35042699022|36860700016|23010399003|1800799024|56012099006|11063799006|5023799004|4143699003|6133799003|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: dN43ju4ESIum36squckK9S36uuH8apUhsSm9JEnEyO4xuizDqJ8Uir+es14FcZh5vEjVbIlmGnc6H5j9XdXEqkuXAdhgBowDv7D+KkFyF9DAvqVs2qLWdHqe7iumEB1FYWoxDGNVTdPd/LNqiSBdQnN+mY0Sa2drPaDaMGX4RxMvTSYg1qHwXwTG5g2zKWmUbgRW1iu1vcaKVAytRGxXkgcEK3/8eRfU0ZqVxEDPr30E2YA+e4Cnmh4N4QkkfQcYr8tElRXyH98r35di7mxUJaB4Xnr+rteZkcIIunU72i7W1GyZAwCco278bmn9DwhXIvAHcgmHCoVwp43OFmC080TYRzCfnqYazVZpHP/p0qb23wM+3RoYWeAJT5yqyI5QWo3GnVR2PEnWX9/uTyoYaiSzKKNCs1/m/hvkjTcPGxHbCZhYLw2hztKikVUe/m0DJ7bMLapGm2ywICemyIurVuFuCqJk60U8dU28jXxiCLNtBvTrdoxofF0LjCN8cWzldxgfxgblx2/jzziVydsRC/OuO0isnhaFhIwwwZRCkAk3M2b04V+CqBNeTd3GJX3Ve2jYm46Ee4Qpb9LXk2vXjwIlZqn0Ys/SgzgUrKZ2iijHjWs6o7p1lRCVeXFLJ/Yd7CpBvcfI37EAqiIdGG8OfPqdGkpGsJifn1RGwY6L5qleFvUWSbhkL5U08Qg9ghBf3MWugDkHdCOiGwfsjRyIXw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(14060799003)(7416014)(82310400026)(376014)(35042699022)(36860700016)(23010399003)(1800799024)(56012099006)(11063799006)(5023799004)(4143699003)(6133799003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: wESNJNz9YeoFI8dSX20z/moufrrKsbVYdPmFHFXUeDI0lD0iRlL0Un7+rfKXFAVk6TEEJDqRd3udbFkR6KpmNn+yT8juxL1tqN62mAIPHpFzeexvy3U4I9OQ5PnhG+ZUc9eFNt8NeGFSxx9yWif2COCuv1FQlNLpiyuERNEXS8c2ICreCZlswbSJjSX7D1InNAZYpt7DlYxvJEo90Zi6qT2vg+qYRJNq+nHVbFibM0mwAS3VMHsTHX2ZPPF5QPqEgrfHiHy3etT11JZZ3V4gEQILR2FfkqXqAc4VOc43Pqk07sVONJBy1l6AHr/JOUaJ65HNglHx5pJ6+2Sl6E2hXYnAz6fbFySP+mJCYE+vGpZwIEsebCEHYBjDqSdtsa3CLiW5nlDta4sXdEGor6xht/AcLk7IHvuY6cu2EJLM+NdvKRpX0obfNW4Lj+mz8E0y
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 01:42:12.5499
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0326a65a-e3d7-41c1-b891-08df5727fa69
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: DU2PEPF00028D02.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR08MB5503
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_174230_339705_9AC0062B 
X-CRM114-Status: GOOD (  12.99  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQpIaSBGdWFkLA0KPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KWy4uLl0NCj4gDQo+IEhp
IEppYSwNCj4gDQo+IE9uIE1vbiwgMDcgRGVjIDIwMjYgMTQ6Mjg6NTEgKzAwMDAsIEppYSBIZSA8
anVzdGluLmhlQGFybS5jb20+IHdyb3RlOg0KPiBbLi4uXQ0KPiA+IDIuIFByZS1maXJzdC1ydW4g
S1ZNX1NFVF9WQ1BVX0VWRU5UUzogYWxsLXplcm8gZXZlbnRzIGRvIG5vdCB0cmlnZ2VyDQo+ID4g
ICAgZWFybHkgaW5pdCwgd2hpbGUgU0VBIGluamVjdGlvbiB3aXRoIE5WX2ZyYWM9MCBhbmQgUkFT
IGhpZGRlbiBtYXNrcw0KPiA+ICAgIEhDUl9FTDIue05WLFRFQX0gUkVTMCwgY29tbWl0cyB0aGUg
U0VBIHRvIEVMMSwgYW5kIHJ1bnMgdGhlIEVMMQ0KPiA+ICAgIGhhbmRsZXIgb24gdGhlIGZpcnN0
IEtWTV9SVU4uDQo+IA0KPiBXaXRoIHRoZSBjaGFuZ2Ugc3VnZ2VzdGVkIGZvciBwYXRjaCAxLCBj
b3VsZCB5b3UgYWxzbyBhZGQgYSBjYXNlIHRoYXQNCj4gaW5qZWN0cyBhbiBTRUEgaW50byBhIDMy
LWJpdCBFTDEgdkNQVSBiZWZvcmUgaXRzIGZpcnN0IHJ1bj8NCj4gDQo+IE1heWJlIHlvdSBjb3Vs
ZCBhbHNvIGFkZCBhIGNhc2UgdGhhdCBjYWxscyBLVk1fUFJFX0ZBVUxUX01FTU9SWSB3aXRoIGEN
Cj4gc2lnbmFsIHBlbmRpbmcsIGZvciB0aGUgLUVJTlRSIHBhdGggZnJvbSBwYXRjaCAyPyBwcmVf
ZmF1bHQoKSByZXRyaWVzIG9uDQo+IEVJTlRSIHRvZGF5Lg0KPiANCj4gQm90aCBjb3VsZCBjb21l
IGFzIGEgZm9sbG93LXVwLi4uDQo+IA0KPiBBcyBtZW50aW9uZWQsIEkgdGVzdGVkIHRoaXMgcGF0
Y2ggd2l0aCB0aGF0IGNoYW5nZSwgYW5kIGl0IHBhc3Nlcy4NCg0KVGhhbmtzIGZvciB0aGUgcmV2
aWV3IGFuZCBzdWdnZXN0aW9ucyEgSSdsbCBhZGQgdGhlc2UgdG8gbXkgVE9ETyBsaXN0IGlmIG5v
Ym9keQ0KZWxzZSBpcyBhbHJlYWR5IHBsYW5uaW5nIHRvIHdvcmsgb24gdGhlbS4NCg0KX19fwqAN
CkJlc3QgUmVnYXJkcywNCkppYSBIZSAoSnVzdGluKQ0KDQo=

