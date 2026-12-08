Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42294606A695
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 01:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=juT1CH24;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JWzFiWQJ;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=JWzFiWQJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:References:Message-ID:Date
	:Subject:CC:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=z0wNARQqYfFO/a5uORTYxkojmbRi5+eznlLaEIK7bc8=; b=juT1CH24I4wwCDvZRtG5DQ4+6h
	yAeI0kXgzuK3jfubg8bno889f4X4at+4f1yFmIuLt0g294JYRRT03kLE1MEuFXYGVOR6p+wlTS3X9
	FSvZw6iTWcyAO9gRkldpx2cTb1Fi6JI+FwLCnQ41JKHXmrZ9h0SPD57+CjU/O2jGM4A4KADvoToXj
	B9OLX+lU2ViwgVEP7CyrRtMLpEj02cwwnPPlRp05TtIwZzVX6PePSheko387TJ7CfjG0EcNLj6FmZ
	kG24T5Rw71wHW68CMfmMN9AYQEobC5l1MAi3GcuEbZTP5T+wYAbbdBmbIsaQWOL5IQsLtfUFCot+H
	JwpP9eGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakN5-00000007wVG-1Thx;
	Tue, 08 Dec 2026 01:51:59 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xakN1-00000007wUU-1TGX
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 01:51:58 +0000
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=flK9CYccDJpUEAVIUjPyOBsRXWJkeD/xYbp40U67I7TqJ/BIyAhVFZcur3XTrEHAsssu/YTFthXtp57fiyec8Tvn/3JqnfwtInyNJX7ubzjuK6j2B66wFuJ0/bDjE4Ald8vMniSAdJHwdmRvtwzGH531uPLPyLJrRK5Mb8Gljht8duxVj/h/+i9dG8DdVxGt34CDuBIHLQDmX+Eqh6YH3ZDtJSVgvzcK8eBAy2VrionZllP7sEsZS0x/QWxnvIlD5j1ErK7FLfJJ0oIou+6OO6CeJVNBfG+lVqT5Yn+barXWAJKuPCwBrBSqhPuV+PR4gwUsmxtF2QwNj8zFy/cinA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0wNARQqYfFO/a5uORTYxkojmbRi5+eznlLaEIK7bc8=;
 b=BjcTqGMeqiZNqrUVb5ZAlyyA+gc8j1ffcDi5DTEmt1FPisQ/QsDeI6RwafgRGhqYQuv0RT8QAL+kGOmNNxHcgy3nWjh8H+bbwOqm+0a09yrHNrigIPYB4jOaX5fxaDja5B8SWXDU4j04lRzIEgLNz92ZiAjCZlWhxvZrT2v/f9rUtACGjIzP6/BjsrXTl486C7SchsFuWrPY/RgoVfZgx6/VncVysVFz/qOIK4itdhSISTcj944R2Y2BrP23oFB2hz6+/gyJ/GAwR5eLShKEPU6sL0TLLtEetSHSbUBFvAk03MCJnH175rIhU0V43J+bxL4WlI0M2RCX8zohPPqhlw==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=fb.com smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0wNARQqYfFO/a5uORTYxkojmbRi5+eznlLaEIK7bc8=;
 b=JWzFiWQJUHLORE20V1hZrgHrZccgGwk5mJwe9i8/+7zBRcXxGbZPsTySUHWrEQ80BBNxtAeyDTiXBUROCy0DFlLvQXVpYQbNneg2ZvmbwmqZKpwTVNXIk6EtkHV79mgPBifu5yZYIL/1x8GmjG+Lep7x1e6mYSQXzpp/LeTNo+8=
Received: from PAZP264CA0136.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:1f8::6)
 by DB9PR08MB8737.eurprd08.prod.outlook.com (2603:10a6:10:3d3::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 01:51:45 +0000
Received: from MI3PEPF0000855A.eurprd05.prod.outlook.com
 (2603:10a6:102:1f8:cafe::2b) by PAZP264CA0136.outlook.office365.com
 (2603:10a6:102:1f8::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 01:51:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000855A.mail.protection.outlook.com (10.167.240.22) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 01:51:44 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J4UPpUZ9qzNyqZdhugjnF4wC4969jO+lADL4dwAyGQ1GuHydV5FTK88jQnL4aABADgPid5409lZHTJgesmrxi6Hdbv/9xg7klV9YBGBybYx+VgOd+teYnL3vcL33G80VdkSzhfUFCQBU64rWDJKrxhUT6gQ0jlRJrEcE5TEKh/zI6gtGmVsieezNDjsas/RhVOrR6FqYrGlqnveQVKL8H4fVbOkpq/zBTdHemd++4xWfKlN07JKLGRkfpNnqY9HX+exkFWZJmU6CmyFMRuDTpD9lDbuAcKdMgirxs0yVmwlymoWPlcUhk6oO5uUtKlTigrRui5jNQuvlaXQjIOF5/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z0wNARQqYfFO/a5uORTYxkojmbRi5+eznlLaEIK7bc8=;
 b=hDx5BVTfV6sT+Yp+LkW4F0lkP3LIY95ZlIhVyEJgAG9hVdD2I8OIK5FQsSDPn2ky9wNtr+X72WhLXPYK6OcduPSi1SepsKCM5TD+zRuBpQURi0dHO6agt48nkONgOhpKhZ+1UUCBIyuDr90SIDW2AW0yjirvbY2Ids5fZmkEN+Nr1g0lJ5XMXvlNj7sKHIYb/Qbl5cTS0LkCGEbriq7mylz5z+xU6D6TMIVTjQ08Yaf2TRG62AOIt/pcxaSWZbZPKsARmpLRiIZ6ob/vuX27ZE1xzIY2rsw3iDr7WiAuVm8jZ7nGrhObyzajebpc67QRJ+elf+MO7P98J+6J9ICsDQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z0wNARQqYfFO/a5uORTYxkojmbRi5+eznlLaEIK7bc8=;
 b=JWzFiWQJUHLORE20V1hZrgHrZccgGwk5mJwe9i8/+7zBRcXxGbZPsTySUHWrEQ80BBNxtAeyDTiXBUROCy0DFlLvQXVpYQbNneg2ZvmbwmqZKpwTVNXIk6EtkHV79mgPBifu5yZYIL/1x8GmjG+Lep7x1e6mYSQXzpp/LeTNo+8=
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com (2603:10a6:102:159::16)
 by VE1PR08MB5839.eurprd08.prod.outlook.com with HTTP via P2P; Tue, 8 Dec 2026
 01:51:11 +0000
Received: from PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40]) by PAXPR08MB6478.eurprd08.prod.outlook.com
 ([fe80::c8fa:259b:e024:e40%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:51:10 +0000
From: Mike Leach <Mike.Leach@arm.com>
To: Amir Ayupov <aaupov@fb.com>, James Clark <james.clark@linaro.org>, Leo Yan
	<Leo.Yan@arm.com>, Suzuki Poulose <Suzuki.Poulose@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>
CC: Will Deacon <will@kernel.org>, Mark Rutland <Mark.Rutland@arm.com>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>,
	Mathieu Poirier <mathieu.poirier@linaro.org>, Randy Dunlap
	<rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, Daniel
 Pereira <danielmaraboo@gmail.com>, "coresight@lists.linaro.org"
	<coresight@lists.linaro.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-perf-users@vger.kernel.org"
	<linux-perf-users@vger.kernel.org>, "linux-doc@vger.kernel.org"
	<linux-doc@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v6 1/4] coresight: etm4x: Fix event count decoding
Thread-Topic: [PATCH v6 1/4] coresight: etm4x: Fix event count decoding
Thread-Index: AQHdeSEHhJqb/f00R0CRHmkmzzlqMrdSeipA
Date: Tue, 8 Dec 2026 01:51:10 +0000
Message-ID: <PAXPR08MB6478F2B915FF3C2BE6FA7B208C562@PAXPR08MB6478.eurprd08.prod.outlook.com>
References: <cover.1795196854.git.aaupov@fb.com>
 <7dbbb1306371bed56e3af4dabf88d3c18f471dd8.1795196854.git.aaupov@fb.com>
In-Reply-To: <7dbbb1306371bed56e3af4dabf88d3c18f471dd8.1795196854.git.aaupov@fb.com>
Accept-Language: en-US, en-GB
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic: PAXPR08MB6478:EE_|VE1PR08MB5839:EE_|MI3PEPF0000855A:EE_|DB9PR08MB8737:EE_
client-request-id: bea9f146-c6f6-44c6-ba57-9543118a99ef
request-id: dcea94bf-c5dc-4f01-d4e8-08df54cdbbba
X-MS-Office365-Filtering-Correlation-Id: 7da06758-daa4-45b6-44aa-08df54cdcfe7
X-LD-Processed: f34e5979-57d9-4aaa-ad4d-b122a662184d,ExtAddr,ExtAddr
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted: BCL:0;ARA:13230040|7416014|376014|10070799003|23010399003|1800799024|366016|11063799006|4143699003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261022105027099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|261021123027099003|10067099003|38070700021;
X-Microsoft-Antispam-Message-Info-Original: C8TtWJkobhuKAbgGop4QLuOnl9JCHzfVPaO1Yfa8ibWVbz84h2CsyaZw0jDxRRFmjQNfmXTar1960mpWFWUlsWgPR8WzNQil99lPvGbiunWCGjUh/11Wx+NQ2mUaLgek3hqozVnONHLONj9Sw5SQIJozM5wI3eVb8G5XuhV9QdUFIZEar0+NQRrK8wn6FY00ojIi9qobEyDM9uP0YYmB8C5yivhrhME2YZqXv5JjjfqiuiROYiV0l9sYLVFUo5gn3S1aAcmu5U0W/8HzDRUcTer9G5YmRLjvkazZ2KRRHo3CakFjr8fxvHqRyk3G8ijiTtvsmJOuZVHtVrlFWpjnBkYWwsOfJJrIQVWKNRkp2iLlVqrjBsGOr6thALcLmk76P7LRRmZj/MF10uhde1sKo6csPie1Iev7je5gieMwJzQfAHd+D54zsoNT+Z1mh2oQKR9LdgTkQOQriY7eGTedcoHFG3qI01lStiWb5DDQafNBv+8LU9wTCEXBSG/BaplEP3ozCTj0R6cxkDFVlYWohamHU4njYPojlFqAXpUO+MTtV/dqIjTSwRvQXQVzYUs8edmaGqtJ1aWK9egATUNcIFtLTVv4+ppZuus8Ntmvs+J/IjYm56BY6F5PRNzcJUArdgPao4fPCfaMcQsQLvCdyRUFcDx8gWU6LdRzWkR9Nl71tJz4xYvnrqitZEM/acHb7zhIqn+co+Xbe0zQ7UDEgNFchYHtd311JEX3m7GS9Cs=
X-Forefront-Antispam-Report-Untrusted: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261022105027099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(261021123027099003)(10067099003)(38070700021);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: iJEDaOauo5U87dmDdF4o+y1vReDG5NWTC9XQTC9S52GftTqeN9Nry+zMt2881BNY4Ty42DbToN7zjTtL520X1/AP19803/ZdimYldMf0h7mK/57c6RxMVeJSepp14jCmyMhUk+IaLoaUHxND0+59p5pYL76UdXVpT+5WTv8ehvBymTMKdOu3J2+W3sChz8VwrSZ2lO2b8oG9jNslUQFutKmeyLl+q8mz6vyqIyPs0Wiy8Z5WcEq3FuMLd7g3iYAXI3BS8xEMK4XGuCM4EORpaMRAqnpUSjTlBq2fWMYpPHRaDSCoiumodXK9gZZYOkwOXBDZQOhPIFcB+jiEtgsBwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR08MB5839
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped: MI3PEPF0000855A.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs: dcea94bf-c5dc-4f01-d4e8-08df54cdbbba
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|35042699022|36860700016|7416014|23010399003|14060799003|82310400026|10067099003|56012099006|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: Gm8jTDLnlzf6r3g/k/s120z6jjkY/TwqSFgGt/AsukkSLPQhs5bOjsHqEufgVQogdL/Np1Pw2HEuTn4g5N0sS0tU+sDaXkvEnAIfe8NIHqtqj3J4XBkwZNwc9Ch7mnr8spKcnQlxvd93v5irV49mcLyomHZjDqsk+DmaZcAzDLhKl8lG+Wxea4SNT5EwBjnXmM4Pn7FFg+sW29U4fJs4lcnbBv1o4MtCuN7EdTK07UXJF1n+bgJK0nM3wPQa7+eAyktqvuxVPuD//9g4AV94IuoDiXWzytM/jKsfo2nhB6xtH6/Okg38S2KKfxGnnGcQG4TBP7G0NgGeunkgkBdobHTyoCkhxYihfJ4It2NMzV51I/iL0qXKsYOdiB9ziYyVIrrj3dS6nhJfBgQ0Hi2TmHPkLbopei6VXmlJYa+YPuED0anqwaTzfO0+DdBA9UJWN/Aal+ZKNiRtLh59bn7ZjYM1mxssUPWp7G5E2H4m65MbAIRYsYQLexqeO3rmsPMPjwLAuYnQTTKK56g2rCGa/yPSY/BHMRU+6kwdx4YCrjWeehKvIfeNbedUjcTUguwayojs+hsZ6YfHyxh/2ThBENDsdqp3bMvNDPobtBo3ypqtQJBlDIX1huV2yoaARADpLlwezlQ/m4n/175xw6aWKhdS+xFdX1Hon9GtexocyyP/bp8FQZEJ3Hsr6aVHQnoatElfB1mPPqAzmYcAbz/qGw==
X-Forefront-Antispam-Report: CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(35042699022)(36860700016)(7416014)(23010399003)(14060799003)(82310400026)(10067099003)(56012099006)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: tfdlJMJwg1vtpKBLaDWBNJM3Uu30vef4AHWmZGHPttoq3XdpU2r5eXODq58qCGPugj5VAsqg86t2dqL/jQ/dH4QXAX2EE/Fj3alO4gx9iLWoPiw2PIbKgcFFoG13Nqdu/8dZ9BIhtxu6nqlf/GrUS8tyJNznJuXYorhyidEwD7s8kH7ELclbVtKjsngnnvDQvCY34IhpySP4SveWq5IKOvIzLvBmA2CRM/oR5iFuegikowgzkmC/88c+rktf+kDPxskCl6+oMz0OLjL6x8zJcwilZIB8WlAG9YleyRTCLrMBxfdrrvKUGf2sWyV2wk2IKkjwFU/A7I09RnnHOEd0QE/5Buc9GiuOwTB3hyxwWPAajqmBg7DLFApV02+ua7aQotfPsELdYT491eJq/CTw16LViZTYIZMvAPAFOSpA/aUexK2kY65rx7gLf5Rr5k07
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:51:44.0981
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7da06758-daa4-45b6-44aa-08df54cdcfe7
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF0000855A.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB8737
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_175155_756983_6F390914 
X-CRM114-Status: GOOD (  18.86  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Amir Ayupov <aaupov@fb.com>
> Sent: Friday, November 20, 2026 6:55 PM
> To: James Clark <james.clark@linaro.org>; Leo Yan <Leo.Yan@arm.com>;
> Suzuki Poulose <Suzuki.Poulose@arm.com>; Mike Leach
> <Mike.Leach@arm.com>; Alexander Shishkin
> <alexander.shishkin@linux.intel.com>
> Cc: Will Deacon <will@kernel.org>; Mark Rutland <Mark.Rutland@arm.com>;
> Greg Kroah-Hartman <gregkh@linuxfoundation.org>; Jonathan Corbet
> <corbet@lwn.net>; Mathieu Poirier <mathieu.poirier@linaro.org>; Randy
> Dunlap <rdunlap@infradead.org>; Shuah Khan <skhan@linuxfoundation.org>;
> Daniel Pereira <danielmaraboo@gmail.com>; coresight@lists.linaro.org; lin=
ux-
> arm-kernel@lists.infradead.org; linux-perf-users@vger.kernel.org; linux-
> doc@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: [PATCH v6 1/4] coresight: etm4x: Fix event count decoding
>=20
> From: Leo Yan <leo.yan@arm.com>
>=20
> TRCIDR0.NUMEVENT normally encodes the number of events minus one.
> From ETMv4.3 onwards, including ETE, a zero TRCIDR4.NUMRSPAIR instead
> means that no events are implemented and NUMEVENT is zero. The sysfs
> event controls currently interpret this combination as one event and
> allow writes to unsupported event fields.
>=20
> Decode NUMEVENT after NUMRSPAIR and store the actual number of events
> in nr_event. Use the decoded resource count so that older ETM versions,
> where a zero NUMRSPAIR represents one resource pair, still report at
> least one event. Update both sysfs event controls to use the actual
> count and clear their event fields when no events are implemented.
>=20
> Also correct the instruction event enable mask for the single-event
> case to use INSTEN[0]. The existing mask uses INSTEN[1], preventing
> event 0 from being enabled.
>=20
> This change depends on the recent driver refactoring. With no reported
> failures, it is not intended for stable backporting.
>=20
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> Reviewed-by: James Clark <james.clark@linaro.org>
> Tested-by: Leo Yan <leo.yan@arm.com>
> Signed-off-by: Amir Ayupov <aaupov@fb.com>
> ---
>  .../coresight/coresight-etm4x-core.c          | 13 +++++++--
>  .../coresight/coresight-etm4x-sysfs.c         | 29 ++++++++++---------
>  2 files changed, 27 insertions(+), 15 deletions(-)
>=20
> diff --git a/drivers/hwtracing/coresight/coresight-etm4x-core.c
> b/drivers/hwtracing/coresight/coresight-etm4x-core.c
> index e21be6468e9544..af017bd8a54773 100644
> --- a/drivers/hwtracing/coresight/coresight-etm4x-core.c
> +++ b/drivers/hwtracing/coresight/coresight-etm4x-core.c
> @@ -1451,8 +1451,6 @@ static void etm4_init_arch_data(void *info)
>  	caps->trccci =3D !!(etmidr0 & TRCIDR0_TRCCCI);
>  	/* RETSTACK, bit[9] Return stack bit */
>  	caps->retstack =3D !!(etmidr0 & TRCIDR0_RETSTACK);
> -	/* NUMEVENT, bits[11:10] Number of events field */
> -	caps->nr_event =3D FIELD_GET(TRCIDR0_NUMEVENT_MASK, etmidr0);
>  	/* QSUPP, bits[16:15] Q element support field */
>  	caps->q_support =3D FIELD_GET(TRCIDR0_QSUPP_MASK, etmidr0);
>  	if (caps->q_support)
> @@ -1519,6 +1517,17 @@ static void etm4_init_arch_data(void *info)
>  	caps->nr_resource =3D FIELD_GET(TRCIDR4_NUMRSPAIR_MASK,
> etmidr4);
>  	if ((drvdata->arch < ETM_ARCH_V4_3) || (caps->nr_resource > 0))
>  		caps->nr_resource +=3D 1;
> +
> +	/*
> +	 * NUMEVENT encodes the number of events minus one. From
> ETMv4.3,
> +	 * including ETE, NUMRSPAIR =3D=3D 0 means no events are implemented.
> +	 * nr_resource already accounts for the pre-ETMv4.3 encoding.
> +	 */
> +	if (caps->nr_resource)
> +		caps->nr_event =3D FIELD_GET(TRCIDR0_NUMEVENT_MASK,
> etmidr0) + 1;
> +	else
> +		caps->nr_event =3D 0;
> +
>  	/*
>  	 * NUMSSCC, bits[23:20] the number of single-shot
>  	 * comparator control for tracing. Read any status regs as these
> diff --git a/drivers/hwtracing/coresight/coresight-etm4x-sysfs.c
> b/drivers/hwtracing/coresight/coresight-etm4x-sysfs.c
> index db9e603f97ba82..fb38f0102290a5 100644
> --- a/drivers/hwtracing/coresight/coresight-etm4x-sysfs.c
> +++ b/drivers/hwtracing/coresight/coresight-etm4x-sysfs.c
> @@ -513,19 +513,22 @@ static ssize_t event_store(struct device *dev,
>=20
>  	raw_spin_lock(&drvdata->spinlock);
>  	switch (caps->nr_event) {
> -	case 0x0:
> +	case 0:
> +		sysfs_config->eventctrl0 =3D 0;
> +		break;
> +	case 1:
>  		/* EVENT0, bits[7:0] */
>  		sysfs_config->eventctrl0 =3D val & 0xFF;
>  		break;
> -	case 0x1:
> -		 /* EVENT1, bits[15:8] */
> +	case 2:
> +		/* EVENT1, bits[15:8] */
>  		sysfs_config->eventctrl0 =3D val & 0xFFFF;
>  		break;
> -	case 0x2:
> +	case 3:
>  		/* EVENT2, bits[23:16] */
>  		sysfs_config->eventctrl0 =3D val & 0xFFFFFF;
>  		break;
> -	case 0x3:
> +	case 4:
>  		/* EVENT3, bits[31:24] */
>  		sysfs_config->eventctrl0 =3D val;
>  		break;
> @@ -565,22 +568,22 @@ static ssize_t event_instren_store(struct device
> *dev,
>  	/* start by clearing all instruction event enable bits */
>  	sysfs_config->eventctrl1 &=3D ~TRCEVENTCTL1R_INSTEN_MASK;
>  	switch (caps->nr_event) {
> -	case 0x0:
> -		/* generate Event element for event 1 */
> -		sysfs_config->eventctrl1 |=3D val & TRCEVENTCTL1R_INSTEN_1;
> +	case 1:
> +		/* generate Event element for event 0 */
> +		sysfs_config->eventctrl1 |=3D val & TRCEVENTCTL1R_INSTEN_0;
>  		break;
> -	case 0x1:
> -		/* generate Event element for event 1 and 2 */
> +	case 2:
> +		/* generate Event element for events 0 and 1 */
>  		sysfs_config->eventctrl1 |=3D val & (TRCEVENTCTL1R_INSTEN_0
> |
>=20
> TRCEVENTCTL1R_INSTEN_1);
>  		break;
> -	case 0x2:
> -		/* generate Event element for event 1, 2 and 3 */
> +	case 3:
> +		/* generate Event element for events 0, 1 and 2 */
>  		sysfs_config->eventctrl1 |=3D val & (TRCEVENTCTL1R_INSTEN_0
> |
>  					     TRCEVENTCTL1R_INSTEN_1 |
>  					     TRCEVENTCTL1R_INSTEN_2);
>  		break;
> -	case 0x3:
> +	case 4:
>  		/* generate Event element for all 4 events */
>  		sysfs_config->eventctrl1 |=3D val & (TRCEVENTCTL1R_INSTEN_0
> |
>  					     TRCEVENTCTL1R_INSTEN_1 |
> --
> 2.52.1

Reviewed-by: Mike Leach <mike.leach@arm.com>

