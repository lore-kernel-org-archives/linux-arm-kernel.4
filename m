Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD4C606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XhRhbkJH;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GNhhr2Fz;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=GNhhr2Fz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HKbCypLK59feDaAM5pGAGxbqHVQqbX9DVEI8xyxOQMw=; b=XhRhbkJHPRa0EwSZFZuRLVX0s1
	VmkhCxpjhd12kNaqZRLXy9vIsAr43LxFCX97HBO2lrH0eOAYHDO8HpAd7JEmCD1U3Iu5WqR3n3uS4
	9mJRMgNfWyFQ9P/yJgeomDSp5GOmZaUGXqieD2VuDJybiZ8YVyIGe21NvzHLp9gefq5TeDVRJrWa3
	4uz/IWYPZDhNxj+yRMz7h0cwFuQ/2fxAKxDDfzDQPRjHQ164xpY7NF5dUXJsIk7x+W+rMiDrDe6sS
	C1Tzsw5cg+6iCrZ1kzcfXaEeaUESS5rR/55LNK/zyv8/TWfaMeZ3W8Hf+MSCaAbS4i58GO91mboay
	LPNak52w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNQF-00000004Jkj-0Ay6;
	Mon, 07 Dec 2026 01:21:43 +0000
Received: from mail-northeuropeazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c200::5] helo=DUZPR83CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNQC-00000004JkC-3aLr
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:21:42 +0000
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=dVsmDg1HL8AiTuL+cV5bhnNwtzWju0Tl1tHfjndSbb8rw12Rq8sn7+Lsjl0idcGYExYPP24Y57QRvCGFBzj/JKxhY0JWuvLLDdB+UM3JuQyYFRMRJcNSjm9uuHpZbZ8hVU54nz/xZM973OIxTzNcd/IIPW0PebYK3OCG/r5ynLFuWaai/O+vBxiwdclHyZKVT9CJBaxO8bRcMWMT6nLM3dWnGEuuwjPH5xJyfxcTyogDZFmzQ12hAE8bYBExYtj0TzzYaH5GkAwfD+WGB3UpV3vonQfUqBBksxwmHsDYZaAgPjOSFBxq3UE2LedLuDzFvzAp88XFNVLKapEjeBKdqQ==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HKbCypLK59feDaAM5pGAGxbqHVQqbX9DVEI8xyxOQMw=;
 b=BbaUADeymLzyibNDgOkM7MqzTi2I+zBh5PUuBYf5LdVfiVKzFpIxsHGRnthD1l0BBq8HVkO2YMWkvO8+pdNUT+CTgRI+lrHZBehpS9XPQQES0dNqAVdi+CBuQ1OvqWSIkNc66AJ8spk8F20tvNwqbwHgFrHa9XrF92Lk5SdZ9FKhB/bl+mAFDH0GUEjrGMnq3GeKYhBm2gYdn0f2uv7gLvGVAzgsyRqmaNSU1XxokOSLA0AEQjr1YqNR2l5/gaZxEpO8xeMY3QFrzCeWJ8Z9TzHvjHnin+KZw7wtARVTgfkIuDtcAMuOEaEE0AyvNBL+vrDD19WCR7UV2RLX/98Plg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=kernel.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HKbCypLK59feDaAM5pGAGxbqHVQqbX9DVEI8xyxOQMw=;
 b=GNhhr2Fz1et/6Ktwcx7MzI1pm610z++4N6I9alDqwkUI0LuqqjtnhnQkbsbhP+9faJJKLFJCuy4Dblc4Z5pBWA9KbEbIf1cajUjkfOvy+6TEtk8POwg+rjlrn/uHq1b6imH4zE5F1Wx7S0CQF2mEPQ8SA/QOCR4yH0zp83Gb8WQ=
Received: from MI1PEPF00000D67.ITAP293.PROD.OUTLOOK.COM (2603:10a6:298:1::48d)
 by PAWPR08MB10921.eurprd08.prod.outlook.com (2603:10a6:102:46c::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Mon, 7 Dec
 2026 01:21:28 +0000
Received: from MI3PEPF0000848E.eurprd03.prod.outlook.com (2603:10a6:298:1::55)
 by MI1PEPF00000D67.outlook.office365.com (2603:10a6:298:1::48d) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.15 via Frontend Transport; Mon, 7 Dec 2026 01:21:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848E.mail.protection.outlook.com (10.167.240.149) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Mon, 7 Dec 2026 01:21:27 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hMdyzYQ4AcHM9BCfUSQeC8oIYVakmPyma8rcZi9+D6HyFfgF+tzSQnY8phAGvjDMhHGJOChC3vbEV31JZ4gasF7Hd5lspb4o/W5WhKxJUjcqdDt/xZ1/IZDCofJH2Y4bTfUs30FuBf5J5V0VB9FvPHobDGGZqk+zB7+7JjpMt0grweV205+wrCMoPG+P5RXueVM1eecD//KcRspaeffSdTpDTsZnn7NGU3z/GDe/g8QPxS9J5Z6+FpGrtIqczSCGXdkM9x4y0U7R3DcCvim4vX5Alv+aOFXTB7o5YDmAYepbn57ePnyg9AByOE71RovV5CXzjJx5BOqB4T8Z1KJH3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HKbCypLK59feDaAM5pGAGxbqHVQqbX9DVEI8xyxOQMw=;
 b=jiQ4WdB5YjJOKbOYGCyX2L74EJdcuCH5T/Uz41xN3YPtJDNtaIxVToSnyFqTQ0i5QH9B+qIgck4v7mlko018uXPxIRD/Fit8ot2jhuNKvYn7A5gxZNf9Z/XEUNnVcSF03gnd1PaJlJOBD+EOZ7YJd/qvEI0vgLwRYwukoHK502YEVEMJJPgPorsi+mYKiBf9qBsgPjNToRXxxn/a1XnkRppYPKRqxbqbQk7zdGaKSDx04ePYWk2AxVdr2lLRyXNEkmV4q8U130rjPi6a5cYHeYOaZPOsdMgJl5Z4zJu56MLKzPEwqBqXpTQPyov5kaEPXwlXgDCRJuJTRirqDZ2vsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HKbCypLK59feDaAM5pGAGxbqHVQqbX9DVEI8xyxOQMw=;
 b=GNhhr2Fz1et/6Ktwcx7MzI1pm610z++4N6I9alDqwkUI0LuqqjtnhnQkbsbhP+9faJJKLFJCuy4Dblc4Z5pBWA9KbEbIf1cajUjkfOvy+6TEtk8POwg+rjlrn/uHq1b6imH4zE5F1Wx7S0CQF2mEPQ8SA/QOCR4yH0zp83Gb8WQ=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by DBAPR08MB5606.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 01:20:54 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 01:20:54 +0000
From: Justin He <Justin.He@arm.com>
To: Marc Zyngier <maz@kernel.org>
CC: Oliver Upton <oupton@kernel.org>, Thomas Gleixner <tglx@kernel.org>, nd
	<nd@arm.com>, Joey Gouly <Joey.Gouly@arm.com>, Suzuki Poulose
	<Suzuki.Poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, Fuad Tabba
	<fuad.tabba@linux.dev>, Steffen Eiden <seiden@linux.ibm.com>, Radu Rendec
	<radu@rendec.net>, Paolo Bonzini <pbonzini@redhat.com>, Sean Christopherson
	<seanjc@google.com>, Shuah Khan <shuah@kernel.org>, Ricardo Koller
	<ricarkol@google.com>, Andrew Jones <andrew.jones@linux.dev>,
	"kvmarm@lists.linux.dev" <kvmarm@lists.linux.dev>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "kvm@vger.kernel.org"
	<kvm@vger.kernel.org>, "linux-kselftest@vger.kernel.org"
	<linux-kselftest@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH 00/10] KVM: arm64: GICv4.1 vSGI error handling and VGIC
 state fixes
Thread-Topic: [PATCH 00/10] KVM: arm64: GICv4.1 vSGI error handling and VGIC
 state fixes
Thread-Index: AQHdhYlIdV5oqdExj0GqxdD8Mc/wLrdQORuAgACN7LA=
Date: Mon, 7 Dec 2026 01:20:53 +0000
Message-ID: <AS2PR08MB9786EE4C73BB939AE32B11D6F7572@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
 <87ecbunyhk.wl-maz@kernel.org>
In-Reply-To: <87ecbunyhk.wl-maz@kernel.org>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: AS2PR08MB9786:EE_|DBAPR08MB5606:EE_|MI3PEPF0000848E:EE_|PAWPR08MB10921:EE_
client-request-id: aebc3699-6b16-44d3-a6eb-b7000b052ba3
request-id: bb39e8fe-7678-46d7-6d31-08df5400569c
X-MS-Office365-Filtering-Correlation-Id: 7509ee64-53a8-4097-c88a-08df54006ae8
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|1800799024|376014|7416014|23010399003|366016|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info-Original: 1nvPTpZfEL/7vS/71paFyTIEk/i83Q1k9gTFFZbg+kbCKXDlnVCBHzH8HBYw6ODR86iafhpCOuX7MYxw+d9vaaqCb7QpiErwFqJW/0u+CSA23soMIhYmbRaC8ZLfFRilBK/hMS+1ljpc4xKnX9yOoS4r2mcFRVEg2ENFBw1qQ37qqR68wwAKuQxh79ZaAQdGw0KRKnw+9xAU88pKb1cr2wIeyp6FubcSqjiHwXTDxnXeZ8fo6HDymPAI8T0j2DWNNwN90ijJblsDW5rkI3PbO3fniVDeJnLeg6wX9Ue4QxHu8COEwoQXs17RJWJ20NlAova/S2yvQHw1jqfcOv4i216kzw6MBexaGe22rE9YjqS8pkLYSQuiwdi53vB6+aBHgL7wgSEcIgA8wAvNq4yIu0Jb/njYTZ7LxTotmfu7O6syRmhtMpvwlBWl5/4bm7nq95swoQTbjzwxqrnIbp3TzNIJb+ysqcCDEDqjf8xca03EZX1d/gYHWMDFM04yldvhROw0+j7zzlmfla/Ld/WDA6opEPk93TIYfU7z4e3EA4LTCI/pD4QqNwOY1kyKO+WGfePen5x+NQu6AbtZQFZhwj9MlaKNjaWVeIppRoMXC5megVp39KCvPP8HvY7E5UhoQ6zCODNSVu1ixcHzE9bMB+gb8zXaPsuYdgUqB6+lPZLgxhyaaTryzRBJPwwtD/CfyCCS3FnH+lbbmgfaLqa7B5ULMqQLfSNLOAackM2AYvU=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(23010399003)(366016)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: NEAC7mtck16V791yU/kFwlLVvBBY3mC20Iou8wiiwvsIIQNYAemoO16yd+m4XVKf5480Tmlb5WLumCJkRL4Yp2RVMlfyxFRoZySmjSH5W38uvDJx6xD2s6w8cLUag03g/QrzsedmicfovecSP4EK3Rq2+G3P8Fn4vibdWIBklz3T5X0Hd7W22eYLaP0suIqtftufHLEaGu0rVXazUKB5CrdodHrKQwFxSSEzOHCphvuMBC9YNzHDsz4KsWcmOpnT/pBykHl7qc12JAtYf15ExPslgzbyT8hC6+A4v5e1SI/hQ26yzvRAwFm0ZvgtQT7BVSOpVjFMK/o856ddfjeA/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBAPR08MB5606
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: bb39e8fe-7678-46d7-6d31-08df5400569c
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|36860700016|23010399003|82310400026|7416014|14060799003|35042699022|376014|261022105027099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261026140227099003|261028144727099003|10067099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: vVDpW3XItBMsaxCNw2jQeE6ms74JjKRX0DMxcNG3Vbxn/dYSrNlJh1XGZYodwhrqiqGzkp6lTxQhAWKkYiEG+7RfhCQWA5lXO569dW1QqE+Mq1L+B86Fx9x1ZX7bXJNzxKNMAF0eSEXx/X5QLxKsXoMVJTtjHVI5kvhIyC6Bqw0p+2V2Vt5yNjBkYNrixq1VQ6NoNP78Vj+ecSi2xnG52cghNHJZmyvfKzPoLUGowZ0wwu119VDaaMhEfdbQ9aSmqPy7/Upd0Csh9K4W7dGZv0rJd/3ecGzGlVMXV9PfnQ69+aVGXDf8KGJzcR8p5T/YR0tOinDM2+IaqqcmOs2CS2jPdqKAH+1zm4VdMX6YE7M8v8c8AMEu1niIhXxxsdNaM0wHfq4n58i6FK+4NsQhCkLC8Xo07Wy0z503mVAgJkTgD0hL/0rTlRXdhsYkRuioLEVvpzXrSZAWuBh+QKIGYccEfU9yF8CWY5eNSEW+z90I9XvFzXIGABrc+8vKH6MZVHyJXEjUUOU18zpm+/0h0dF6rTd7SwAUPbUX5MP2Uy+xKwhe7B07q2+ecamx4Cuo4IWC8+nnGa2o/jZwOZHTUy2KiNDw6CdPqFwHYXweM1HKjdSEzxIoBPu2rofz1JDWrXyuqtqJFERZ/j75mQI6H5meTTJfsu9m1CokUe4rJY+Tt6OWBKkXJK92zIG7dkSWJ3b0KYnaIwvbl8xMmHYC/A==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(82310400026)(7416014)(14060799003)(35042699022)(376014)(261022105027099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261026140227099003)(261028144727099003)(10067099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: JCkvjXlYxl1o0Pe37iRdJGbp11D33TmKDxpQvWfMZY1PsEJ+9mCntEAjZuHiP7JsRjQBCtoL+IB4mqxJXZ7fy+ebSFxwNAfBh7Mg21HXdB/buGCddRRSdf+aY7UViqQTLnLucEnfCfmvdIOMXG2H+w7gux8wwUu+DzLnD7Z7zAavnYS7rAGHw8mSxlFP09tIKButTz3er/zps2/E5QZ+JgpAeY6g4RSJZWHB7C/Lgdajhk1PJqBmNjkwCeob6/almi4EwnirYHL94NaL8nCjhB+EldYPSJpj0sLuFAMIgxHto/sj40Ox/iKDW2qgZkMAkEthAmMCjh0LsJNkE2xB/lPezSCuCQwU5lsR4dmc5Wypdi5osyk2rL/4I+vgt9GMP7KngClYMpjsaoQ9vWa+aCxjfFa6FenpYr0mYTcQKdT0mCV02CuuQbdnp8yI1Oyu
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 01:21:27.8507
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7509ee64-53a8-4097-c88a-08df54006ae8
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000848E.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWPR08MB10921
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_172140_895165_3602A469 
X-CRM114-Status: UNSURE (   8.17  )
X-CRM114-Notice: Please train this message.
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


Hi Marc,
> -----Original Message-----
[...]
> What is the actual purpose of these patches? Have any of those
> actually fired? All these patches are extremely elusive about the
> failure mode.
>=20
> Because if SYNC or VSYNC fails, or if we fail to allocate a command
> queue entry because it doesn't train, the ITS has locked up, the
> *machine* is dead, and I don't think we need to worry too much about
> the VMs...

Fair point. None of those ITS/redistributor timeout paths have been hit on
real hardware. Patches 1-4 were based on code inspection, as mentioned in
the cover letter, and tested only through fault injection.

I agree that a stalled ITS command queue or a SYNC/VSYNC timeout already
leaves the host wedged, so per-VM error handling isn't worth the complexity=
.

I'll drop patches 1-4 and the associated kvm_vm_dead() plumbing in patches
6-7, then respin with the remaining VGIC/vSGI state sync fixes and
selftests, taking Sashiko's review comments into account.


___=A0
Best Regards,
Jia He (Justin)


