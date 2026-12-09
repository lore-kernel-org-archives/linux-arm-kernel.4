Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F94606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kq30DJoJ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=XZiMlZUu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4PZNGCy3BPiWeOM6nb2IzrArlvmBsvDGFnxZ84A7Ijk=; b=Kq30DJoJJJxiMZcpzuOa80FYY4
	UbpaDNehQxrSxfZaaq+8Oh5Tm02+z0kRaGRxTUfTZhwKgx+fHDfy88THzt3vaiRQ0BeG1zIL2A/Cp
	pGB+YIyFIrF9LuL4BJRZTCfgfrb2OWgwgF/Oj5cnaEUVK5g9Z9Rb0Aoar2a54IEdX0pWxrZoI2gQ8
	DpiRbT/l9OsJCe1O1aXtiH9sBc4pTIPmfojJD2/TRK/iNqSWSS9S0ZO3+yxMqtW1mTLEdt186fqNv
	rr1L+IgIou5jbPFcSxWqnu+4E+EDcxEAxUbrBwg94oTZh3p1mDHSMzwrfUrM7gz1VYl9fPgigqmcr
	ACSKgK2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNTZ-0000000DAuT-0Dam;
	Wed, 09 Dec 2026 19:37:17 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbNTV-0000000DAt2-1utB
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:37:15 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kP/7VcG+Gkt1kmyjO7stwnvQYi2hoPfz3WrAMsegC5muOqEuBTMx2jWIsqdXKu/4J2vkEJxlApEVuiXQ5ONVJJa5O1UB0gsfiuczr3xCuSOXGPvgKE0pvLH6iHgKXk3gCw57kHfKB9k2h+N/QhhQHHqoLV1Bs4urphygPsTwslmLbsSvu+7KrgXGtrqpPyo9ISIGr/nsXRumsf5i+ceaLiZhuZAsQhBggFWT5zDn45BMWIJRGHlJ1dwADG6vd7Tn+NQeBJKLWa6SapPlXOShgExZUV+M5yA5feoelVK1clyI/cFUr9DnQoOm0tqR+dPiJnH/RHa4VpxQN8Y52poUlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4PZNGCy3BPiWeOM6nb2IzrArlvmBsvDGFnxZ84A7Ijk=;
 b=MgvrjLRKCI+zpk2PtE6YnKuNWSZr8S/OCEtI5ckhUCg1+ECljSuZdjVpudhyH8Zv3XpCH/QJiZPXTTZViYVxPgRq1TTD1sP3hITTMk2Kj80ySAc+eK0F7dXi58qrPeXlKF7VMPpC2Vj0chxQSwDHFCjpCUb3M6qWRfXOtSPAPs1v6yB7/84mA9lzLnsAWG3kP/TDu91IUfwb8+JCR2zlufbnmvoqeLmIrrdLIDvh/aV4UKg/AXFgcNvKex/shJ+7a4JIAAGDM19fjAJrAJCRix1WsPV5U2ZyDbFfezmohXpJzjjfPRfCKtign3Tb1/b35UC0fEnd9V3cEJsvXtpiXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4PZNGCy3BPiWeOM6nb2IzrArlvmBsvDGFnxZ84A7Ijk=;
 b=XZiMlZUuMgYwVE0XSn5UeFprfak4c+hFQSVdrqNBkS2sZXVV1hVxQtRXVBIqT8XynI5IN4i17mIvBXjNIzBU3uE3ObcGVWy3xHwTv88BnDFzDvhWTDtNpkOORqizCV7dFbHaug5Ao/+MdiRmpCDKO8nqZRQ9LKw0zPXNRAoSDLUm1X0heqSvaS2rDQ56cjKmfaiW7XlRxU7i+zpPv6PZxS7lyImXfcgeaXfpRoQTs3jDNkTKYmqAwLeywxuc4srQESCsJG1Y7oQDlHUxA9mxfWobgdmOsBEV3P1sqEk75IFBabXm3i/hU68bj6oIrIRcqtPfhkhGcv8ceKlSh2Ud5g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DU4PR04MB11458.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 19:37:07 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 19:37:07 +0000
From: Frank.Li@oss.nxp.com
To: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	"Rob Herring (Arm)" <robh@kernel.org>
Cc: Frank Li <Frank.Li@nxp.com>,
	sashiko-bot@kernel.org,
	stable@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: nxp/imx6: Fix imx6qdl pico dwarf and nymph includes
Date: Wed,  9 Dec 2026 14:37:01 -0500
Message-ID: <179684485142.71259.6864692803309348409.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261109161812.3629546-1-robh@kernel.org>
References: <20261109161812.3629546-1-robh@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: CPH2EPF00000131.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::60f) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DU4PR04MB11458:EE_
X-MS-PublicTrafficType: Email
client-request-id: 77376734-cdfd-47ea-a533-760cdde51dd2
request-id: badeee9a-ac52-4ad6-505f-08df562bcf63
X-MS-Office365-Filtering-Correlation-Id: badeee9a-ac52-4ad6-505f-08df562bcf63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|19092799006|18002099003|22082099003|10067099003|3023799007|261009223027099003|261022075727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: iYGysYXDzOOC5B0I2zD+uaXn/uKoUMbxbMYL6EK537/z9f+lK7w/YIr6eRHERV8kUTqrHrbMaTMG1inNGy2hBEAEIQdK0mF3BvSAyLX5xNUaVuicEaR6TzyNx3fyEYVbLjdjstUE0KUt8ViKNvVtsyhErzDe/b9wgSHC5doI0B3xBQMxKEW69vTZSBC23jRh+kjKH9m7xcrWo4XLDswJeQZtqD9oGl8uMZH9PVOLYv9K4+p7jnBc9oOfBim6IIm9/UzvcMOWB5Hrdq5p30uHABqkuMPnopx1ieO/7UzYDmgVNSFzY5nJsweM7jAsYaRpct/BcSzFfT4S1JbJLxUPrt7LkCsTN3xBl/c1sC39u1Nwa8NxoNf05IYm6Z5RtgVZOkWmfaT2bJYs0NgmA5Tyvw6pD2pTGLZWTs2VZe0/PN33qiiBPSlowjGBk+GHhBkgeDt4B1YByBvCVw1dupJU+bj0l9pJ/D/QjzR+czypSbfDVht+si4RBXDdZQtYXGIBEHUc0AXaMPrdzQpgZC3A4Cu8h1UxbIakFQX3+C1NKRDPyK0SLYKFSWmOEh8XfkxVnlm8EEiP96c9/aUI6ScmBa+4vBs05SO7QZ0IepW6MthypPTOmqsdxkXZZR0wQz6IKwypK/eUU19fTnxfCoHSkx04frhsdn6vzZYvECp+FcU=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(19092799006)(18002099003)(22082099003)(10067099003)(3023799007)(261009223027099003)(261022075727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZGl1Z3JtcFZNYXc1cklXQVU3T3pXN1k4Nk9vOGI1L1g4OHFuVTNjazVUN3Jp?=
 =?utf-8?B?b3FOOFdkd3Q2V1R0NnlGak1ySXN0cFljanFKUjRSN2dpdTRMeEhHekZwRmVM?=
 =?utf-8?B?WlFQZkhDM214MU5UdUZabDhOcmRVelBCKzdDdHZjcFl4UVYyYitMUGQ2ZkJh?=
 =?utf-8?B?ZGRMVVc2TjB5amJiR040RnRxU28rQmVqWEp5UktiWTZSejBwK3hja0N3a2Rv?=
 =?utf-8?B?U2xUZFZ3SU16akRmbkpONE16cy9odGkyam45ZCtwSnV6cFEyUkhaOWkyM0VC?=
 =?utf-8?B?Ryt3NXBxM0Y3K2RXNVZYUExOSU1tU3F0bGhHQmJyY1diTmNRWUpmVkVNR0pE?=
 =?utf-8?B?cWhSWEthVm5Md0ZnaXc0MEVUbFRualFoUTNLME54RE84R21ReDJXK1pNMytF?=
 =?utf-8?B?WWpjb1JUUGp1bjBXUUZoeGFGcGZ3RGJicnlwV0Y5OGM0b0tGak1tcUk0dzFn?=
 =?utf-8?B?S0FGYUNBTVNDUmJnb2JqTncyYzVSZ1BDV2tkRjBTZFdLRW90NWQ1V284VzMx?=
 =?utf-8?B?cERoVVZOZUpmYzdoWDkwOEZqaEU0blF1V1BmTmNITVl2bUJlQ29pWWE2bGp4?=
 =?utf-8?B?Q0xweWVpdGtqc1MzNmZldHkxMmxiaUcrZWdsZS9MZ1AvdHgxOWkzVUJQd0l0?=
 =?utf-8?B?UXhPT1RoK3htc1JML2YwUUJ5dVVFY3BQVmpkMTZEL0kvMEhLUGt5NCs2MnN4?=
 =?utf-8?B?Uk1QNks5SVYxSnhheUM2elZURzNSUjdYd0Z2aGZlRDUvVCtYTDRVdFc0QVNB?=
 =?utf-8?B?Z3ZLTzFCSHJXbTkrRlFNY3VRMldPbFNnZExIVnhJczFSYzEva1BneHZjNzdS?=
 =?utf-8?B?Q240VkU2eDV0U1FlZHBSSzZUZ0lzcGh3Z0N0bVFxY2RHeGg0emVZcEx6VHRG?=
 =?utf-8?B?K3dqK1FDcVBHYkFkZVdNY0ZWczBCd2JBbWdkNks0UGdkdFRIVS9qZHBkL1Uy?=
 =?utf-8?B?K3JZSzIrdk0xWi8yakI3NkkvUFNUVFRkcDhBYS9VRm5kSkU5Q2d1K1A1U2Rn?=
 =?utf-8?B?Tm94NmUwN00yRDVVVG1nNzJJME1FTm9PWmVZT3hUblVuS1hkcVJGMWxlZ1hs?=
 =?utf-8?B?Y1NBREJ0bWQzVWpveWs0ZGZlN3ZzQklkK2UrOFNycjkzZGREYTRYaVM0Ukhs?=
 =?utf-8?B?QndleTRtRGQxeEFnTGZ3VWRMRmtVUEtVd0IwQlpkK2lib3lnVjdMamUrUU5V?=
 =?utf-8?B?SEZSUHNkRk9mbGVFQWJHSDVaUkluU3RLZGFDNnBLcFFDS3FPTmJsbW1KTzdy?=
 =?utf-8?B?Q2pwdVZNaU1YYkc0SDNNYnh5cTh3WTdzM3NoYzZ4bFg2cDlJMlRUdGtaRnk4?=
 =?utf-8?B?Z0FObnVJaS84QW1EWGh1am5DMlAzQ0JaVXV3TzQwZnJnT1NaZUlMQ3VFV0dP?=
 =?utf-8?B?NldLRUpVbUdFQnduWExvRVpIdzErUy9SemJMNVNqempHNTN0aWFUS1FzRERm?=
 =?utf-8?B?cHFCRUN5QU1pa2Jpc29PaVBIQkZ4V3hCQkNZQ3JvdHlVVUhLZyttelVvWlVW?=
 =?utf-8?B?c0hWbzF2STZJVnJPeVA4N0lJbmFWbzBwSWRzZUQ0R2pGSEV0ZVhvbDhjU1Na?=
 =?utf-8?B?Zm9OcS9xYkZJTCt5SEkxRStoajJTaUhPdnBuUTRaY3BkYk5hUXJaTEJDTXhL?=
 =?utf-8?B?bnFVUmhrWlZOMUl3NERRUFV3RFhYdmc0eFBwQUZxeHVaRGFWRlVwYXBZWmZK?=
 =?utf-8?B?L2UwbHZHd29UbGkzSnFHS1lSWVBYcUo1bVB1ang2U0VLQm4zSndVZXhDKzgw?=
 =?utf-8?B?dVYxaGsydFl2VWdGYkxNTWtUbEpESDBGUXJpRTBEQ0FFbEkwSEJBK1pNeHNL?=
 =?utf-8?B?UW82WHJ3aFZPdSt0Ni96UHJVMXRPUWw4THpmU1Q4SWQvTVJMbStoVlpsanNa?=
 =?utf-8?B?cDhqVzFQRVdTSWEzZ2VWbzkwMFNwekFpTGozenI5ZGlqRjRhRVVaOXZpUFpm?=
 =?utf-8?B?UWVxZTNwUWp0NGRabHlBUWcycmxZRHRvcXRzZWswekdCdWxWNjQ3di83cmx6?=
 =?utf-8?B?OEtPRUtzb2xhUTZPcGNkbHdKZFBjeEg5UjFrd2JTRVB4a2lzbG5uRkQyVkZo?=
 =?utf-8?B?cUd2SDR2N21rSWtJNjhuY3o5Snh3ZldrRkNjRGp0RWZJSlBuMmhScmlEcnBw?=
 =?utf-8?B?U0dyeG9VZ1JLdGVyZU9FTzBCQWdaZThBejFZYU5vVjBjTlRqMjVsN3VFdzFE?=
 =?utf-8?B?aEkvUzg4b1NZT1Qwb3BWbTZPenVKYTNkM1R6ckJZQmw2TmpnMTJoRUx3cXZI?=
 =?utf-8?B?Um9ncDRwTnJoSEFuT0EwMXhFVTdYYW0xS2djWkRFZkNRQ0JRRWdxUkpYNG1U?=
 =?utf-8?B?RzhJY3l3TzNBay9VSjhEbngyd21iSWM2ZFE5ODlZbmNVWTJqdkFpNXJoeEhY?=
 =?utf-8?Q?LDB9BjnUtmaLzlzoLnfjwJ1ikqczV1uhu8XfD?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: badeee9a-ac52-4ad6-505f-08df562bcf63
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:37:07.3816
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: HzDpJ76E15RMRs4zvtHFibnjmXO9dWIHKGGjKEjnkQAVj77sPfe4GNLgbp1jPXSCg6RKWNgzUZqHIm9pbvuIdr61MD9tnu2i6BHuwHd/Oe5rB42DZZLz2XXUL+ko97jO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU4PR04MB11458
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_113713_499050_F977492C 
X-CRM114-Status: UNSURE (   8.51  )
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Frank Li <Frank.Li@nxp.com>


On Mon, 09 Nov 2026 10:18:09 -0600, Rob Herring (Arm) wrote:
> The imx6q/dl pico dwarf and nymph boards appear to have a copy-n-paste
> error including the imx6qdl-pico-pi.dtsi by mistake. The
> imx6qdl-pico-dwarf.dtsi and imx6qdl-pico-nymph.dtsi were otherwise unused.
>
> Fixing the typos introduces some DT schema warnings, so fix them. The
> supplies for MPL3115 are a guess based on other dwarf variants.
>
> [...]

Applied to imx/dt-intend, thanks! (no sure capture v7.5, I just posted PR)

[1/1] ARM: dts: nxp/imx6: Fix imx6qdl pico dwarf and nymph includes
      commit: 14291b80c913c2cef0c60e23b7e10a5815016cc6

Best regards,
--
Frank Li <Frank.Li@nxp.com>

