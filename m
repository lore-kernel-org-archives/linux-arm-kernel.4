Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BCF606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mVI1qJ4x;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=NOzyxmNE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=; b=mVI1qJ4xdNw6Yot2hmayU9nxPX
	HdzDcLfzA9jJWSIKINLrR5Prchq8P/nfe4Ivkks+Cah4iuQSFKmUjy/3Uy7FSzFkuu491ssAv98eV
	tJydvhnjFbkHQ8uPilJDrqQH3CdrzkFRuDFnLnxNXxehzZNnOVonKlH9A7izsFQn9DULNaH0UdeEZ
	WZ7gQrGxrvsLEC++TlburhyZD5EK4H+gO+tVL+F2XR7s5beCg/xnqBHgA4Xtrz2EwCCqww8EdIAr7
	vXGALOi69ybob7w0NPuojcYYQnVQiNF+OomPjbqlwO40BdhX7BKsEUTXb7o4LROKpmS56fMRmhu0Y
	zKIh2AMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUF5-00000004x7a-3Q2A;
	Mon, 07 Dec 2026 08:38:40 +0000
Received: from mail-westeuropeazon11011049.outbound.protection.outlook.com ([52.101.70.49] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEq-00000004wmY-3eUS
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:38:28 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aiWe+CznPFkHsz6tinp2E9zwOmVDetLuE0FMT4j0cRTe54bVL3Vv1S/rNwBnFfYt39LnXQEKFaS3iOGCW1ADfZgWUEq7jV5dA5+9OZHs/5sZ9mw0hnOEDIiBSZ4w0UFXhNK19XoFl5LWU6t4uqPOD2JUOaGbaGFYSizLYf29Gdaw8pJo89k1YmGJlMXVtlseizIrAYn7yYNm1gqfiyATE3GdyHMH0EKUyYhwz1599wnVZwByE3+umTThrBUjGR9mHs8MFBnT9Gmnts1erq+FAAbKPhPBgaede+sArhcy9worPg4xO5JjFbsRubjJf5mVFcnM7+mIkOhPyu9ilLNnag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=mHPZMlUu0DSLxQ8cwW9dB+tIWoyTjx36/Yd6uggkx5Sk/qkV2eSYEC6Cy9WQ/vvQm7e7BF9hchMWAbS+yQnq497d2jf6z1HLrXFsKDirzrviB4Qw8KtGJY0yOPveGqvgev0XXd3jW9IkeJv+ahlrpK16Mt0ZrSUGSgCiT7uPZX3187nMhd35Pw2+nqTgJlxEG1vL/qONKX7ZnMjN3ItkHUKPAD7mZoIuPp3TOKVon+jo2C6UWM7TJdUyj92l1LwTaVToDcpVeAEpkGetDcCz+1sJLOIKpkzKqjCOUln5KlPrKmv1zrb8GK/VDS5WneMRLXxk0MmWhqZE78E8A1Cu4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=LzJbFz31chs0LquBpsWIUCvrxFEESQgNPdi4StFpQp8=;
 b=NOzyxmNEPbWLtSzEJaZXOPhB7p1SvDEHm3vci7hZ5jxw4c6OQPIxstFxjRzkJEXRe7aVzKP9uHGa+ZblQGG8yWXdHxInh87ARvJ4VFNodolOWfSuSbiydZv+lIutTBz65SqKqj7SBzMU5A55Fdv5qrpZt5FO13WT9e/JiZ4l328=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by AM7PR02MB6018.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:19 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:19 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:27 +0100
Subject: [PATCH 14/22] ARM: dts: samsung: exynos3250-artik5: fix multiline
 and comment spacing
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-14-d703c6e16ec3@grimler.se>
References: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
In-Reply-To: <20261207-exynos-arm-cleanup2-v1-0-d703c6e16ec3@grimler.se>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: kernel@axis.com, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Henrik Grimler <henrik.grimler@axis.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1138; i=henrik@grimler.se;
 h=from:subject:message-id; bh=MfzoInhWGOy5Xh27p/IPtXP3LxmiDBf3/wg7nw0I2E8=;
 b=owGbwMvMwMW4gT3Pk7swMZvxtFoSQ7ZYgdX57zMu6/i3MZxclDNz7iS2bP1v5gL3xdbNlG2cz
 Tbj3sXznYzGLAyMXAyyYoosOvWa66Z3yqdIrnx0FmYQKxPIFAYuTgGYSGoG+z/dCM8k5a59M3bH
 PPmrZjrRYc/LsJgpvFbWT/71PLxty1kafzVXv/aeW5+W1NPv3MuNVCS6g3bur+zt+F2Q3FiqrNa
 RnxadsqPRayJ7/Ixg7YjkuH0vNu+/39C4KNxLzrC8/WuXZnXPTG7Gxf3bH7+zkvSNz+bc3j1D9k
 fNsuPnIy2zWS8mFOetms7E7Mt70n46Q+hDVn75vskL5cw4TvlukDnmuvlg7Ou8yk8JPy79qDFT3
 O++sL+FQ0k2TaVlo80uqz8tE+IqV9Yv15g91+Z1Z8CRe9cDPTXn127fxsP1VPpxju/CFyr8H25+
 UhbnbmB8NFO3tOEm9wOemU/iIsp+Lr78MWvanPVBGzmjAA==
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: OL1P279CA0059.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:15::10) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|AM7PR02MB6018:EE_
X-MS-PublicTrafficType: Email
client-request-id: 1a879019-eb2a-489c-bad8-6f2b05705b63
request-id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Office365-Filtering-Correlation-Id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|376014|7416014|23010399003|10067099003|261102123227099003|56012099006|261026121527099003|261021121427099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 0xq5hyAwYvhILssDRF9WScb9gCJATbvskZWeL5lQz36Cal3PXqzcsUxM4Uc0RSrbmClPWQxGTOp+PI5d07uPCBYFuNVnikBejaj8ZSMllTOhLu/H8+VVtA4mmja8ZcSjtgkbyPAA8UwY7Mt2sdtz9lpKbWHjTBIKoGoy97GcYw9Emkk795P4UeIij3JrKm6T8wAhy1X/G5DhZQqh6BYkSRq2jwR8h/Fw7lT47R6GCfZhBgqXsAN9nnvxwQgDSbEv2rRpCp2SPYwTOwOqbrkD5bR4uBvSFWiQpgKnwwweDSejRYAHdQEMDw7Ym1nMI2cY0XNhIUnN6wFyj/N2BStlh3gPvqOi4YFXGYfDINMthdlTvgcIIgrpYW/ntFjnBYEvwoVoxAmJZwBc3WYC8Dyi2RCxXBBaz0SD5eTXj8WYv/U3cmrEiwvXWdN0xL9inTnZyGalXrVjpP6MdZxGwdYnQxgTrtyKJyPO6IwPXQCksWV9CT4Y0o6lzMXkAxCsMPTyyWSlAPBcxIRIghqEvSto2j5xEfhO53ElCKWguTDKLB3HPXkzf1p+n4oq8FHwNDQYRIaqY4gYCJT3HbMCenp+Txv21JpnB50wOTEjHK5PAwo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(376014)(7416014)(23010399003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGRHN3llbFB6Z2NYUlhwUGJMOGY3NTNmcG9ybjdLajlHS1VXbEoyTHB2TWp4?=
 =?utf-8?B?RUMrd2dtUGd3UldubUFlMWx1M0JUbFllcG9tVFdlSC9CdlpaNFdZbXVLQXNN?=
 =?utf-8?B?OEJIYjAweXdKazNwaS96SzBRZTloSnNiSERJSElMcFlOT0QvOTlkdEtTNkhS?=
 =?utf-8?B?L0RmVENWRFlJSlROUGRXZ3ZPSjJFWjJQRmtkbFd3TWFSZVJyNHN0S2VDS2VF?=
 =?utf-8?B?UnpFdXZyWG1LUnAwRmo0RmdhTE5BNlExRGdtZ05RT2NEanlUWnV5TFBvTjJm?=
 =?utf-8?B?WXdBK0xScVRqUlp1YnRSODZvQVZqMHNYeVdoSEpJaUFSNVN2WnFBeDFpQmox?=
 =?utf-8?B?Q0VCb05IQjEyRjFERTEzVVRiT0N3ZmFlcWJyNFRwKzB2R0FvdHVKYVRqMWdQ?=
 =?utf-8?B?eDhxYVhSZVNGUWphMjVDTlBYeDNwYTV4VDdmWHpXbXR1UzV6Y1BWUUpFR0pQ?=
 =?utf-8?B?bVRYL3EybmRjdVJ2UDdDaStrZG9CWU1NVi80cEdyWG1BZVVHV0N2Z0lBT3Fq?=
 =?utf-8?B?WEtDSUtpN3RuekZ2b3hpNjc5OHFjVWdJcGFGblhEWGExVG9MWm51bmJ4WWlj?=
 =?utf-8?B?bHBhRHFEeTAveHBLTzVBSVlJRVFxZnZPcWRrUEpIUndzRUQyZGVRL1drZ0dR?=
 =?utf-8?B?M3VQSGd3ZkpNanc2OXFYaGVjMlZvYWpaQjJSSjN1ekJYWkVCdGdkVjlycTZF?=
 =?utf-8?B?RC9OMjhGdm16Ujc0RzY3amxGdi9zWkhqQTM3VmRNTlJHdC9wbk1rVTZKOXo2?=
 =?utf-8?B?d0t2SFdXUG55UThFK25wVTRNMkpyTTdUY0M4cFVGb3ZtTXZUYmhnUkhHSHUr?=
 =?utf-8?B?R2REcWUxSEk3SUhtWCs5THFqaStteEkwOUhWVFpYZ2tDaHdDcGFMTE1UUHNl?=
 =?utf-8?B?Zlp6dXFZYmNNZklrV2ZMUytDbDE4WXVlc0tnNTJ6enYvTjdPdk1VRmNDMWk1?=
 =?utf-8?B?ZXZXQ2lOZGRJQ0JoUUt6RnBjSVEwbW00b2tTZEVQQjNZZFg2VUcxTFpHZjd2?=
 =?utf-8?B?NE5UaVVUTVRCRlNobFBBcEg4cUNMSitSd3NaczQ3SFBoT0Fzd2pXYTExdEdi?=
 =?utf-8?B?eUNTSXV0VEp2cGpEakVBZzl1aUFqTXFlLzZYRjM3T2JMYmlkR0k2TXcvZDhi?=
 =?utf-8?B?YjgrbEhKMCtZb1hpUUVxZGRpWmFEYjVybXIxVGR2RU8xRUxPVWZXUXpxMWJa?=
 =?utf-8?B?UVFoN3Q4K2pSdkdsR01MU0J1NmNDd1phVDdwN3h6WlhaMWVZbE9Qc1NYSksz?=
 =?utf-8?B?c01xSFdrK291WUdWZzUrTVprQmhUNE9mbGY3azZYT2tyd05pcjQrREFCaG9v?=
 =?utf-8?B?eEJLOFp3QTFyNnRLN0JPR3pkandYakMwZWRSTGRoK1h3K2FBQ3BNV0ZXVkkr?=
 =?utf-8?B?QjlwaXdKUjlLSE9pRUhoeENzZ3dCdGFqLzFzQmJpUThlV2VqOWJpQ0pLNWRa?=
 =?utf-8?B?ODkzRFNFazUwdi90WDlJVU01Z0lMdi9aTVB0NE9HV2p6eC9qMS9hNXRUczU5?=
 =?utf-8?B?bURDcEF2ZlBqQ2ZYelRuRXdET216NG9PaWQ3Y3RsQStORlEwUVlKYzJEaCsr?=
 =?utf-8?B?NEhELzlMMnQrZFN0cXNQMC9vNHZsc3Y3VGVkc1VsUzlzcWVBUUJGeGwyKzVG?=
 =?utf-8?B?V084N29zYklkRFJhZ3Z3cWlmSys3dXBDczBSS1dKUmgvVGszMktWdzcxRzg0?=
 =?utf-8?B?K2IwODVWM3FXL1pZOHJ0V3Y5cnM4N00zSTRjc0t6VWkwMVZuQkNqZkVtQVpX?=
 =?utf-8?B?OHJEZ2NiekZFT09qTG9YRTQ1ZFh4NEZaWXhoSmtwVW5OMkRQcCt6UW9vVTUv?=
 =?utf-8?B?RTA4TW9jV09wVGdKcXBVNmZwK3J5SXZackN6YjVDOVBZYUpteGdjcUtWaG1h?=
 =?utf-8?B?dDF2L3ZrcTJraWdndGFQWEsrK0VpcUhaVDArbGZ4dFgzMExUVHlDbUpyaW9D?=
 =?utf-8?B?OHRHRzBzTVp6dmVwUXF4RUUrWVRTMWs1YXZrQ2FlMlpSQVRSNGFTd0Y1RVJa?=
 =?utf-8?B?czVLTGZrRjhvUzFoSjViUHpqcmtJemlqNGVNOUFZNDNRQU1ZWFZrMjNzODV2?=
 =?utf-8?B?VVMvZ3NZY1BGcFo2eHcrR3B4WUEza0pYamxsaVNXVk94YmFHS0JaV2hXbTd0?=
 =?utf-8?B?d0E0TnFHWlZycTFVUzZBaHdIaU1TbzlmZnNTODlzb3R3bFM5MEtqTUJRZnRL?=
 =?utf-8?B?NytESTFWUDNwNC9SS0pjRVB1L3ZHTEUwb3NBcUlRWC84ODB2dXQrZVBTeUg3?=
 =?utf-8?B?SFFscXhnMFFPZVRJam9PV2J3Q1NrNC9sc2dsZ1FIZHJzNG92d2pkRG9MT1Mr?=
 =?utf-8?B?S2RuSTM1SzIxb0d1cVB6ZGxmTFdmdEhubzhrbSs1UGxac0NDbnZHZz09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fc35223-cde2-438e-60be-08df543d721d
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:19.6610
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UtznxMzwItduyAdfDoi/YwwybFtgh0mHQWw8JYXoyVljAt99Hvtm2j604OfMViZfvBIb+oxJffI8JZHIwzM+Mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR02MB6018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003825_112085_ACEDB8B8 
X-CRM114-Status: UNSURE (   9.29  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Align the multiline clock-output-names property to the first ", and
add a missing space in one of the comments. Both issues were found and
fixed by dtfmt: https://codeberg.org/whame/dtfmt

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
index 7b5939cc1d3f..b05ee1acab0e 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
+++ b/arch/arm/boot/dts/samsung/exynos3250-artik5.dtsi
@@ -94,7 +94,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {
@@ -169,7 +169,7 @@ ldo8_reg: LDO8 {
 			};
 
 			ldo9_reg: LDO9 {
-				/* VDDQ_E86 ~ VDDQ_E105*/
+				/* VDDQ_E86 ~ VDDQ_E105 */
 				regulator-name = "VLDO9_1.2V";
 				regulator-min-microvolt = <1200000>;
 				regulator-max-microvolt = <1200000>;

-- 
2.43.0


