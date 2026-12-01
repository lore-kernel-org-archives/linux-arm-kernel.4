Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB0A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 17:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bNUnHkjD;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=yEAAU4Sc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JOUuKsXorGRGPnk5mZy+n0v600eY8KS8gma/db8z3EU=; b=bNUnHkjDTvsiTQ5HBQijfMeB0M
	by0ihg35X3P5PJgd8MxDnHuRehKbyb/vt8YNVpOzxC1jcqz0pXh9MLyGoFqYfgLqKJf3mpdU1/7fO
	B30L3zBZHrtw6RYZKpJoe1dscRyUiPf7OqeWI8W/E/ul8R5MJCCqPS95VshhkQ0b04Sbc6KL59Z3A
	Yw6xMhSenXcmZ4+88PuO9T3hw+GuAwRiCej2cRO4KNc1IjICuisE/YoDB9oF44GGFsMoBnwK/jYhD
	S3pHYtg1XORRzh2c2RghA0G6KB7Bq92jZecquU61p6ci2ecH26xHXMj4WxCMXGO8NKHVBxo8Gyesl
	GGrrgJQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRrh-00000008y3B-0i03;
	Tue, 01 Dec 2026 17:42:05 +0000
Received: from mail-francecentralazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20a::7] helo=PA4PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYRrc-00000008y1a-3PAc
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 17:42:03 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y8MAmk/uefdvdC4lzeq7jgLjN7mkF2ZrELGJR0QoXYx9lJrYZU5M4hs/83fqKFjXZrKtYCJ4MZGwwxXWjLCQH9AOfAF3k62Tl0fT5Sy7pCk0LNaqAXsyMnIDOJnpUzBbt1N0RljgrF/pxI4yJsGoA5i4sAxcUspr6mvIImKwYE4vaBdM9101/VCdRwWO8wKd485n6u0SbsbYeipKnXS4hGYg8EGLjc6pmO6B2mx6H8xdesVrFXPbNpV8lp61dL+9IRPwkw3ocGqfcleVeQpb2qREZ70c5IZvP6rdV4S4gRl1VmYVUXBwLeNwT3272fhMiS7BES5FH7oO3Ka433zBxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JOUuKsXorGRGPnk5mZy+n0v600eY8KS8gma/db8z3EU=;
 b=m4mmGXevR6IRUWzaENnlGiiru36tlUkqtYB//fqdDptwWkiZu4Ahuo7PF4Z25oCoNLA2I0fmbewIwZLoZMzOrVedGAAHlVFGQCkQnre6RlDEqSbxxiLqof4FGT/thIbpvNfgWcYYGoQdYIgkh7H6FyCc1ma9ekrPtl53LMX7Z2GyLM9wSwaJ0xm9UqVmg395EMzTlnJ61xNiJONBlwY2AHWlbbEBA3hxe58aYzX+p9hlnsL8GPQ4X9EbG1xNSptMJ/H0m+qdv4Honrsl92GGHfXVA8UxgAgHGHni5ezkI4cvJuGLcylvzQrGjsF9KERda6iMrd/XJCenb6k4cTKQ+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JOUuKsXorGRGPnk5mZy+n0v600eY8KS8gma/db8z3EU=;
 b=yEAAU4Sc/NjXONi1EIGSkqina8QIwevAWd3kODALjKbLOFX2J27TNR7i/544sLPJIReZ1RNMca/cxKmFUt0FoFOOtVxrLTvhvlAYH5n1NojLkT6/+FyurOKmS2YoPiM4QHp0JlkQ6U2ltZMmi2+vjmOfC8x3AhRYEcn+AQjGaQVv77O1/GQKjehdiGuLycKMsVzJQqOBjclN9BdfN2H0fEd2fpFIXOkEzYCKFDE35vOe0u4T7uG4hov51Z/2ShU9sdlY1IM1DBFY7YbDwOHAik+arClwouF16EM24EmyWdEtImWXWVwZv/icaFM/5/oCh+k8KCwH9jnMABeGZUxuKw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB12114.eurprd04.prod.outlook.com (2603:10a6:800:315::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 17:41:55 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 17:41:55 +0000
From: Frank.Li@oss.nxp.com
To: Sascha Hauer <s.hauer@pengutronix.de>,
	imx@lists.linux.dev,
	Ioana Ciornei <ioana.ciornei@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	kernel@pengutronix.de,
	Fabio Estevam <festevam@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexander Stein <alexander.stein@ew.tq-group.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	Vladimir Oltean <vladimir.oltean@nxp.com>
Subject: Re: (subset) [PATCH 0/5] ARM/arm64: dts: layerscape: describe the DCFG_DCSR region in the guts node
Date: Tue,  1 Dec 2026 12:41:48 -0500
Message-ID: <179614690048.3036901.9644747364774654511.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261126150632.1560355-1-ioana.ciornei@nxp.com>
References: <20261126150632.1560355-1-ioana.ciornei@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH0PR07CA0092.namprd07.prod.outlook.com
 (2603:10b6:510:4::7) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB12114:EE_
X-MS-Office365-Filtering-Correlation-Id: 61b74c50-4c46-4b7f-d4e5-08df4fd26472
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|7416014|23010399003|19092799006|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261009223027099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: ldssCytghD065/pAat0lVycDTz7PQD4aYZe/IshA/JW/pidb7/14CqCGgDFPFvR7NHIvHLB6UgZji3XcLTmRtrOroGbxijzOb9fHMKbtOnkjp/oGnkj9W7amjgwPU2Cq787S8ByNFwutbpcskK5eTuph5m3Vv7RQc0zek3hgvza1dXfFDbLkLiQ8hfKQAMZ0NMwtgfYWlnPqYErDVtIIcJB6zDz5eFdbmEz0iq4WBBiH/Vd4RIShaFHJw8DQS0TbRf+58rnIGuxZLksEZTRUVtQiLIEJFcy40hissaHnMAoaUiXSNPLQMjMrAoHCP+Yn6YO7ZM2g8QEKQgVNNRabNjGNkCJIKWgAhoKXoDJFdh8NWphlBPb6GxbjRKdqZhrLF3B0UA9FNYIdnbINpmkjHWJLmzDwqRGGfNCgne+mjnwtj/VMJAKPSJjdlJ6WvlKNo4fcLAIoivwvWO/xVFruwitrhC2vCkPOn1F1Iw+t99LDxC467I3Bje6SoY0CKgjrsQoj0mRoUcqyioVWTLGJAGKpQ940STrAR85G6SE8tGLtBpzOkVA0JRR3EULNqPFVlcfmYxCV2HpYlo8XAstJLeAybr+/4pUaQ3m3yzhmS/659hrEO3/7F9uHLOIHHVqYff7wjPVf8AY5lkPR9pxMXo0PqZESsJ5RiHeOjHZBdIA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(7416014)(23010399003)(19092799006)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261009223027099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ckF0U0ZCZEI2R0cvM2M2MlBjMkhHUmVsVjFuaENaclk0enUxMXFBQmFsaTRS?=
 =?utf-8?B?eFcvRnJnell0S3VqNm5OU09aOHBObXVyQzArVG9LNHZkSHA4di80ei9iOE1s?=
 =?utf-8?B?NDlzZndkbEFuSGw1RVRiUmNYMDR3VmdJbU5Kam05cTlYUTVhMEN5b1c5dXJV?=
 =?utf-8?B?a2ltZERIVDYxc2NWT3dNYlZpaWplTEQvQmJZTGtaOWx0ODFwdC9JOURrWTcx?=
 =?utf-8?B?M3N0QlpsN0NyUFFhVHozZUxXWnpaRUlNSlZNNWo2MldRZWFQRjJQOExFZGpH?=
 =?utf-8?B?VjVpZGQ2ZDNWYU5uckwwZUpBZWQyTGVFdGJlOXl1RU55cDM3OWc3MVY3bWpz?=
 =?utf-8?B?WFFiWnNSSjV5QVN4QjVBa1l5TkxXZkY5L1hRNzdsOFhjZnh4OElnWDlEVUhP?=
 =?utf-8?B?SnZiUFJ2b3VBenZPbFVKZFVpOFFIb3dJMWpZU2ZaVERsYm1xSHRUK0dQRnA3?=
 =?utf-8?B?NUFEZURDdUttcC81RFgxN1g3bmFDQm02em5NZEhyL3dOOUFJSUVscXUzRlli?=
 =?utf-8?B?aGkxaWNCZVJseHQ1cDNqdVBSMjZPdkxMZURzcWxJSkdrcTMxY1ZLRUp0TUJ1?=
 =?utf-8?B?WmNPMFk1MDhtVlZpVzFHanZpWmFaeXBiZm5Xc01UeEJ3VnRuaUZiNWt4MUZ0?=
 =?utf-8?B?VTRGRFlBbG5TNlpkUlhkdXl4cjdGY1dibDB5bTFIV3BqRVYyV0hRTFM1WkZ0?=
 =?utf-8?B?YkdhK0FST2ZsWEhJczllVkRxdHhWb3ZNWmZBdzc2L2l1czAvZ0hYOVF5Q3pY?=
 =?utf-8?B?QmZLemY4MURzOHdVa2dQOXExVUU3Vlh6RWdNZHA2c0RnNTU0T0swZHE5MnR0?=
 =?utf-8?B?YWpQYTFvWlk0K2tVUllPR0IyL3VFU1FPL1NSclhraERYcEdjNEkvcE5rSFQ4?=
 =?utf-8?B?RDgvUVJKdHV3SUc4dGNXSGRlNnZjcDdqaTNqSUJiM2JLRmZLS1g0bkh0UmNl?=
 =?utf-8?B?ZkRaN1RZWndudHV2cFJueVExTFBlb0NWMkt1ZktMKzNjVWxRejRSR08wVUJl?=
 =?utf-8?B?VXMzaGh5R2NGTVNpcmhkdmpGRDN6ZGd2ZGRDZWlTWUlYaDBEVldKTUNPcDhy?=
 =?utf-8?B?Z2hHZVRDcE1Nbytoc3NXalozd0NsYlFtSVNoRUFLelJXQkNlSFRQVXlxS3Bq?=
 =?utf-8?B?cFRwU3o2QzdhRmtHTUxaRjNaSUlheGZvV0tuWnNvaDhSVWZXZnQwWGlYMWdT?=
 =?utf-8?B?cWRrOHNoL2svcDlMa3ZmWVBlelFPOHlyTzNUakdGa3prU1lvNzlHbWgzRTFu?=
 =?utf-8?B?bE9keWJTb0lhMW9wbVpBQXlrZDVmbFYrS0ZuWDhOWHYrVitYUm5OQ0Fya1BG?=
 =?utf-8?B?V2VLeGtrQTB2NG5tUnhhV0FGQlY2VmRIdjlLYUhsdlFETnVzbVF2RkRPNkcx?=
 =?utf-8?B?dHhOQlhkRU1YVDdqcm1EdC9NTVNjUUcwL1VhdWZUaXJyOUJUWS93bW85VFF3?=
 =?utf-8?B?WWg0aE5TWmFPREdFY29TZFEyUTIrdklKcWdQRjVGOHVzdjY1RFlmZUhvdldW?=
 =?utf-8?B?UDNyUlE4UHU3NmFkNEpUZmNyNHY5bUhPckZTdTlieFlzeUExR2NRMWFPR0Nu?=
 =?utf-8?B?eGZodmI2VTdjWHFuQ0hEcjcxOFFiREUrS2pkVHdYbGtlS3lqanE1R210MEVw?=
 =?utf-8?B?cnA3QUp5ZFMxVXZrQWFwNS9hUnRHcWV0eTVXMW9oTVp2MC9xcXdIbFplaFFi?=
 =?utf-8?B?VzVFQWpXL3B4NXpZK0tRS2NibHhWOEF3OUMyQkllNDIwN1VpWUJLOEUzU01I?=
 =?utf-8?B?S0ZkcXJ0eFAwMzhRampCWThRbzdrYlFYNHQwS0lZL2NrLzZEaERyeW9aOUMx?=
 =?utf-8?B?M0hoTTVYOVh4bHg4b1hZekRyWVBPSHpveHhhM2Z4QVUrdnlvZjVlUlJobmdP?=
 =?utf-8?B?b2FjbVlzdFpuY2FrZ1EzeXlLWGNUbjE1WXFDMmhTNFpxdnFKVWhjUjc2SFY3?=
 =?utf-8?B?T0pHR3dlNmZuc1dLRlhWV3FUN2VNMFdwQlNWMXJiakhGaWZrSmFIM2J1OWI1?=
 =?utf-8?B?dTZDaVZoZWF3OXZyMkx5UXp4RVZ1NXREbkRmdjZPWDQxbWlrRlpUWStKWFdk?=
 =?utf-8?B?Rld2Q2NMTE1LU3BaMnVyNVJSejZheExJTTlkRnFtZU96N29RTlB6aU5IMGNE?=
 =?utf-8?B?SmNaRXZyN0h2Q1NwZ0tTSGlub3gzaHJDYmJSV2drQjA3YUZVT0s3N21DTjJv?=
 =?utf-8?B?MDNJMHZSZ21DVVJCT1kvVFFwd1ZYNjZYWm5ZM25sYmVsVWo1UHYrdDFvTGwv?=
 =?utf-8?B?ZWdPNjdnU2h0SlYxZnRZckc4bVNXWEVGdk8ra3p5dXE5OWwvVmF5V2RqRitl?=
 =?utf-8?B?Q3lBeWxjRTJuWUJEQ0M5Wmd3c1g4eFNwcytBeWNjeXl4dW9KQnRjVHA1b245?=
 =?utf-8?Q?E/DVEQBskLz4zC6HvB1Wr9jrp7Ts+9JckmR0O?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61b74c50-4c46-4b7f-d4e5-08df4fd26472
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:41:55.7702
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FYIyUpeZn9mLAgXksznsmuWGyX1Bo3Cfrh+/jGBRMd06Wg8Bg7+Z48cKQRLh041pN4yrQ4U0FIk/nJFDFrCvOlB+Tk9esvoem8vYXCkeq3ujyfN1F9jOeY7Z4pQbJWZ3
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB12114
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_094201_712744_411A8021 
X-CRM114-Status: GOOD (  11.08  )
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


On Thu, 26 Nov 2026 17:06:27 +0200, Ioana Ciornei wrote:
> On Layerscape SoCs, some RCW fields can be overridden at runtime through
> the RCWCRn registers in the DCSR space of the DCFG block. The dcfg DT
> nodes currently describe only the CCSR space.
> 
> The fsl,layerscape-dcfg binding now accepts an optional second "reg"
> entry, named "dcfg_dcsr", for this region. The fsl-guts driver uses it
> to apply RCW overrides, for example when the Lynx 10G SerDes PHY driver
> changes a lane's protocol. If the region is missing, the driver keeps
> working but RCW override is not available.
> 
> [...]

Applied, thanks!

[1/5] arm64: dts: ls1046a: describe the DCFG_DCSR space in the guts DT node
      commit: 9302bd768e0fe298c01358afffa2894dd1e7f0f6
[2/5] arm64: dts: ls1088a: describe the DCFG_DCSR space in the guts DT node
      commit: b6ac32bdec09e88bd8c9f076d6d74404e1759143
[3/5] arm64: dts: ls208xa: describe the DCFG_DCSR space in the guts DT node
      commit: bd7988d339bb6f92805d6cf665f4ac9d1ff9aabe
[4/5] arm64: dts: ls1043a: describe the DCFG_DCSR space in the guts DT node
      commit: e5548abba85c15d4bba4e692af80103055c27896

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>

