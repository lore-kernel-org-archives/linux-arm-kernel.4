Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59B17606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kpYd4bZK;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=LgpV/Ufl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=; b=kpYd4bZKs5LZhDiJrEdYwpScy2
	BUjADNf3SMFPaGJ9/Tlc3QKDc0nK+KT95/qwmAqe93rPzkI5ZbFTdxC4DkHeiP5UsPMr5TN89cBWn
	+ZUqfqSILgPkzU7xRq4inu5wEY6BjD66kQBLJLu2PRTOlkADVb7LPQgEovPfYYt4ItSYr5IAvra8b
	8w7UBfDe3I2g/6m05y1gGHX+2GzCG980KO+TYv8A9Hy7+r65UFQGUbObkLRt3gJanDLxt/6Lklh1E
	JURTJ9CxdFFD2tevhhYl48NWvaxbWJsYKaoKTDIG83Go56GnL0eLSyYAOkptv7gcGwp/3Ijat2oOs
	Jcc6qY6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsL8-0000000CtSo-1a3a;
	Wed, 02 Dec 2026 21:58:14 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYsL5-0000000CtSU-2xL7
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:58:12 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W3Zt/3+AyNoqL5RStP2kx4F6arT1b7sl25tvLQw42NS5B5Ag+Covp6HPSdI8BefgX5ZHASwoFtL9UOcgBGci4mp3Xzqgm5UXcMMkVIdmvjtbNvUk1zXbvG+5wtYa01hZ1zysEYaNbbIFp4NnRIduqXe7OR5miCIdIfOoWqOlJmP1WQ800vo9y8Dr+e7AX7MFI0dNg0QVnxZtDxxy08X0i5SfFEg4yMqJR9aYjmGJ335Xsl8LmDsyEqIOXAlMpS1TRUsGLQHi9aS2HwGAO9LG105X1jKlw4szcEPJuyCgY+nmby+3Rsz16xJVmYYoT9GnpU7hfmJ/jdyQxl67Dwx7Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=;
 b=SdO6npxZgltHVV1+2DLZ/qQEb5bOQjPDNYO5wy+TAs9tKbTPQUp7XvmykTJLZPxwVsv/VotimqQZppAz1gYAsEjBlQFv+ENRsJ2N9HCamjShNW2bD/SkfbuoPWFHPgEkEGftMJ7HF8vN9TY0hQ6AIcWm65fbL09RaMnuM130qksdWeIdc+SDD31+/F/f0gkNqWJWZyXMeLMvdXk/LfYIGMXC5OfXTsAAdHl6ivY0MfC+y5fjiGFfwrxVj+kwTO7NdGd3hkwe5wSRwl5hlgnZqsMaDPDpqrOpqeXmsZ0KHv9VBzXZLnNvcC9Ep5ixxvj7rMToi42dvXrM6rBm8s29/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wW7zEI2pJsK+356MHcJzpXEHmNX64rPO4dv9T8bWojE=;
 b=LgpV/UflhW1/4FI3srfvOQ87tAvZAnxyXZGUpQoFt3PghHtiyrxW50rqAls+D5AKssLgvBVXLGiDoBJsPSHjfvnt1eXGk4FA7caMvy2q+hw51jJnOwZthjS/BwN1ND+tR7vhndWM/cWykZbmyX7tNoKm23XEexxm81N8TECVH18Rjta65Cw4xJ/3btP9anhmX/2rTivhu0G0HW4NE0Z1FahCEMaCoYPavICkuPIJdVDL1AQkMBEQclRkms5KLZSf1le0Zn7B9mCYLXh4/E3efEDwBJk/EQaa/pjskmVEY7CLsVSJ9Fr2H/IrJR1uNxf1zIxys3go1ksiC6nZqj8VHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MA9PR04MB102108.eurprd04.prod.outlook.com (2603:10a6:250:101::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Wed, 2 Dec
 2026 21:58:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 21:58:07 +0000
From: Frank.Li@oss.nxp.com
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	linux-amarula@amarulasolutions.com,
	michael@amarulasolutions.com,
	Conor Dooley <conor+dt@kernel.org>,
	Fabio Estevam <festevam@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Rob Herring <robh@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
Date: Wed,  2 Dec 2026 16:58:00 -0500
Message-ID: <179624867673.68845.6885192849771952895.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
References: <20261129150750.2542578-1-dario.binacchi@amarulasolutions.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH8PR02CA0025.namprd02.prod.outlook.com
 (2603:10b6:510:2da::15) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MA9PR04MB102108:EE_
X-MS-Office365-Filtering-Correlation-Id: 50774d78-c0e7-4a89-1032-08df50bf5940
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|56012099006|10067099003|261022075727099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info: nqwsADOaCTId1COi0rbk8txt0vmtN3vyuZkN1iviVf//TzwS7YTkeOoTfhZg4BjnI01PQtM3D3YbcELZwnDczRi4S8NY7QQ+FglOxh/JuQM3UnFmrmESE0c3hzJ4eHtYqSRNEgDzLn6a0qyALt2mwujJAbkPNocgECCs3IS9T3QWaXFQGeJFFHKDRmT1i13vdkL/n88vj4McxpyB8UWdb+pOCA0UkcEQcKFN1Zk+9wGqaA3u5XEuaTdCywTEBiONSUmxn6yGr9rp/1COxVywwtJoGki7G6+QrTRvs1nEttmAiC6jBLi03xJnrpFhHBJqVMgnNuwjWjAvbFMlRwpHrci/IADZEscXhchYZ2Pnuag8ynAos49EII/eFizbjbtFjlSyAQFiXZ+7fr48ypNSStcpq3uUr/cm+TRwIxQWCwTr+WfedlwVXkSxS8Q70MDir+szZrkq76RRGoNzKHwh0hgjQ8LVuL4OpUbOJXbaq0dmuX5Dxec2ceEaM7hA0QBT9nv/hVefjMOe4xJXvlZ/cuVTo7Q9pnSlcJwIVr834x/UEUDapOWmAEX2ZdSzrHOeHnyAhIu3H8h4Htx7ANhx4RldoGoNddpPXMeFGuebFqRMimBWzgoWbcEkNsNsNIABdruuOzItMtC/N8y3abMbJrwzETQLlYWLo13Yrk/FK/s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(56012099006)(10067099003)(261022075727099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZzBNQ2g0V3ZjUmRxTG9RM0ZWUThmS1hkcDd3b1BtbXBmTVpwQWZZQnBDa1Fs?=
 =?utf-8?B?T0FhNUhTaGF5VnRJS1hDZW1xVmlLU0ZhMFFTZk1HZUxsc1hENkpLZnZWTnhJ?=
 =?utf-8?B?WityaGhjZVo0TDFSZmNRRXZ4VVhTeWl2dExYU2NNZW5LbmE5aVJpdURMeVVR?=
 =?utf-8?B?cnRhRjVDN0htVU5JenVDQnN3MkVIYlhuNWgrUXduWDI3Y20wV2k5Nzhnd0Z0?=
 =?utf-8?B?eVMrZWovOHB1QmphcjVtOC9KYklmR2FIOW9WaDhOSzdlaHdXaTNBVEk0S1Ix?=
 =?utf-8?B?TngxQkNmeDJxMHc4YTN1a3RYTVNVc2xPMVUvdlF5a0dHZGRyVityQlEwZGdy?=
 =?utf-8?B?dTZKMmg2UHAxcmJzSUJCYVo3TVBoNklLWWoxSTMybkJ5VHRhSWZwWG55ZEZJ?=
 =?utf-8?B?dFVFKzNYL2kwdWVyR0dDZmQ1anAyRWh2MFBaQ2RjVnNWYnFMUnJDVkxhUVk0?=
 =?utf-8?B?YUZmdVJVS0s4MWJDYWVGTUxjbVg4TzFDc0ppVVE5cmpUU25pQzdJRVpQeGFq?=
 =?utf-8?B?bHdpd2tFdStDMUl0Zk5GeG0yTGFsbXRjVDE0cHl1eHdBUWpYK1dDMlF3Q3pG?=
 =?utf-8?B?bUlhbVJyRTArbENZbzB5Nk5Mb2E0YkZkV3BKRjJieFJVV3BZcjRKeUJrOExr?=
 =?utf-8?B?OElDcXBuRFc4eHJhYTVpdlUxSzBYblRsaWE0RzZSSWF5ZjVPY0NBcWtrSkIz?=
 =?utf-8?B?MXhwZ084L0dCU1I5YlljWW8vVVVLNzE4eTd5dlQ4RldQOGlYZEtvaU4xRFcx?=
 =?utf-8?B?TG1oUzAzY2pDSU5reGc4Zm9hckpmQUNBcmdlVEJUZ0I4MjFrT1BsSkxSTktz?=
 =?utf-8?B?Y2s4NXBQZWxVMnRUdnF0TmpLRWRzU2g3K0hZSDhkQzlZMHJlQUJzRmtDdGdl?=
 =?utf-8?B?ZHFPd21yUUN1RC93VlNkMGlkU0s1dDB4VHAvbGxOQUE4T1V2aGlKY0RWY0lK?=
 =?utf-8?B?ak5kS0s1MFJIdGVjSndvUmtHNk9SM2lKSkZsejg3aTVSZFlRQ0RHRFNjUHZs?=
 =?utf-8?B?TTg1VUw3WmxkY2NGeE5CaklSQjlPUFFxV0RQMnh5bm1mK2Z2bkRhdzZpUHZB?=
 =?utf-8?B?WjRRZWdCZHNsMFUrQlBScmhCN3Jkd2ZxL3hGbXFtQmhwd0NIMzIrWXlwcnEr?=
 =?utf-8?B?MFIxdGV1Qms3N1YxZWtPbU5Kb3BGR2FzVUxwQVdldmpJZ0JKQ3RpaXZ5dEw2?=
 =?utf-8?B?Yy8vckZrNXFxa1NSVUkxbk9jdTJoT1M2enVtQXYvbDFpcGlCM2ZZd3Q3ODZ1?=
 =?utf-8?B?bER2SXZwRndxZUU5T1BMTlJhMExZbWRRWm1tNEoxVjRRbHBObEJCK1Btdmt3?=
 =?utf-8?B?dHNEUTRDWTltMmZ4eC9HUFMvSEFjZFpxdm9MdWhjYU9pdS9CZ2h5MXdOclJS?=
 =?utf-8?B?YUJTdU8renNKSHZpcERWd2hWTjB0ZkVkVFBPb0tVNVRDMWh2bVdDSXVpZTQr?=
 =?utf-8?B?Nllpc2lPdGxOaVhlVk5ZdlI2L2lTS3BzOUtGNFd3Z0dlVkViMy91VEhzZlVx?=
 =?utf-8?B?UUpzdVRUbElhSlBDa0x2RTlJTHZVUFhqSXVEVUVWWkNuQ2dRcFFZcFRkcXoz?=
 =?utf-8?B?K1BGQ1M4R1JTZGxSUWs4MXZUZDArVkJUQ0c5MDlMNE5DOTZBdXdSVVZEemc3?=
 =?utf-8?B?V0NxdU54TU4zSTNRV3NSTS83YVZyOVhoUzlxQlpmck03c2cwSUNadGdZbnZN?=
 =?utf-8?B?VWhPQ3hqNFdCalJVOUFGR3F0YzRtL0RldUc1WkRSZkd2WTlSM0kwbEJwTXdR?=
 =?utf-8?B?NHM2bHZ4Y2hPMHg0ckhCTUxEKytiNnNEbC90bzY2VUVqbjJ5eXl3UGdVMU5M?=
 =?utf-8?B?OGhpZHBWcmMxbVJhRjdDeFlWeEhGZ2ExZitTbDV6bjczc0ZuaVZUcjZwYWFq?=
 =?utf-8?B?MGlHNzZILzk3STc2SEpkU0VxL0VRMjFtc2hVSUNyUWU2NE95NDZIZVAwSHJR?=
 =?utf-8?B?WUZTdUxTR0NtL3ljZjJORmpsMTM3dVdNeDc2Y0I1WnVPSzRZOVU0bjVaclc1?=
 =?utf-8?B?S0g2TnFMNlZaSENBUHVER1NuTTFHS0puYXB5bGZXK2orVnBJQXhWSFhGbits?=
 =?utf-8?B?WFMrcnd1Yk02L1VERmhGZS9yMmdqb092QlN3UnY5RGJYeVFGdnBDVjRwdERG?=
 =?utf-8?B?OStXNHN2elRDNEwydHJQdDRTbjJXRGhtYUF1YlMzUFcvVEc4SnQ3RVFiTWha?=
 =?utf-8?B?dnV3cTgrVUppKzB5UWIvMWxXSFZHOSsrZGZCUno4QUE4dXVYWXh1WkZ3em5t?=
 =?utf-8?B?bGEyY0JxZmIyRkxLaGYwMWU2N0w2Tm9EQkJIMFF1MEtTR1k5c3JKT3QyYmQ3?=
 =?utf-8?B?cTV1L0xESk1Ed0dnVVBjc0xKRmxCYjN2cituMlZFV01LS281T0ZuSzlKZVhv?=
 =?utf-8?Q?02vBgy64q1sQWq99PhTqCb7Gvt5dJX9BVDzqS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 50774d78-c0e7-4a89-1032-08df50bf5940
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 21:58:07.6929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: woVOlDrTr81AlUvyaAXu5KLko0uxUHV4awwqAlaLUXgAgCRoBmaN0qxRH9duX1JEEd8C8eZ9vugAgDquEj4SErMQSCONGcliEaSCsknwDXYUuMfxrM+3Azk9D5MsH0qv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MA9PR04MB102108
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_135811_750384_52C7AB47 
X-CRM114-Status: UNSURE (   9.01  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Sun, 29 Nov 2026 16:07:36 +0100, Dario Binacchi wrote:
> Add boot phase properties to the resources needed during the boot
> process.
> 
> The i.Core MX8M Plus SoM and the C.TOUCH 2.0 carrier board need UART,
> watchdog, PMIC, GPIO and boot device access.
> 
> Tested on i.Core MX8M Plus FE C.TOUCH 2.0 with U-Boot v2027.01-rc3.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mp-icore-mx8mp: add boot phase properties
      commit: be5acf8c8001779bc0ba0826849ba52cc25c9548

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

