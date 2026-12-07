Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE92606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 09:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=csC96WCo;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=qvxsugpq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=; b=csC96WCoSZTXdw0gjj37XGlhrq
	778cUvT448TCLkaxkHDoE6eKdR99Ah7gt4KPuXFQ38TM9QYrtKmPGUzgtvPBhK+kV3pYZdvGv9ecW
	892UfGSvBNQrB8AXASThzicMAWgISbOAm+i0xfdbAoQlPmwjoCTURLgr+LCeQ95bs8ZtikSMA3zNw
	nq2NisrFg3s1MTlZTORjlZX4rsEN+0Abfqi00TebBsfmOr3U1J5gPp5nZXH9dHNdGmLcycTZ22EwQ
	zobEqVG4uo/uE07PGw6qQq6q99WNrh3+Md1W4SMOhx6854JKxZ2woHOMgoPM/aLd00JB6R9UlAVEx
	OnMTPyXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVLY-000000059UV-0uh0;
	Mon, 07 Dec 2026 09:49:24 +0000
Received: from mail-norwayeastazlp170130007.outbound.protection.outlook.com ([2a01:111:f403:c20f::7] helo=OSPPR02CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaVLU-000000059T8-0Qho
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 09:49:23 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cLeNxSCGRVydg79uai9ij3pOWcu0PSayaA6CS8YSxUjJn6HHHslXruDsUlvEXrPYX9QNPxa4q0mqvJ6cSlIYZqtELD1zYJ8IBv2c2GRWUp9SA3zgzngmOeLzEr0BpcMmDuqcpcFm+LfeC0e+9IPmgrRm455eFigglcI0f2Vnjxb/pbG/GaKn91qaeYfg4+H4u5mOKfTGXxe8AdCoP0uhpVVs0KRAQfOXM7RE7xecdyXNvNlDPQQD9IGXiR1quFpp2CcifYpbo6iK+sXpbkjMFpJYZpL6OVP/oAJRrJ1xecti8mKcfxpo2HwbL+J5WAEQHBYAFB9jh/kSyNEgEkHa9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=;
 b=MwLQH0jvYQVLfTx+98tP0UsETbjuBnsQAuCSRWE2JttPi7/kTH4Fd2oOl46dYpMp5v8L+rrznHYkfHoXfR1Jrb1jcDCveYqbp9BQSPOE+X8AdlW6HBKbPHOgPE6hJD6SZGFlsk9gzabdSnU7rsBWYSz4jt2/lugCjeKbNmPWP0OFT0pYc3A8FvVssB0TmN2CHQ2kawb/tgvOgqhpvbTBYsglyVhQiTMAkZ1qyreqBXbFKRQLd1UT1qPH3XcvRhmQPMDodNK5CvLsy3F4f0/oGZkGkI5Vlxrd0Fefjv7QawnEct9zng+EKAAh09/diXaYdXPwYCC08p9FOC+y49Lr0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nZTF6NrWwo0UFV2kKeCsmS2mEXLnw943vr/1Xx3pYg0=;
 b=qvxsugpqf/y70CA22Qu5oWfc0YMJ/54mjw7o0UZyRhaYd80+PVvWXMCgJ19xQvk0CS6oVvzgmW69vKmG9VyPQQjODKVIiK8DRcplf/dUfUanh1LTVt+srXNBVk+sfXbSk9YcmTOm+eWhOS5di25P+SyHwYktwCRAkmsf3Zdob/hvb0R7xx8TmJDHuTcTYdof2evUDefea3e3ufCvQbAynIgsj02G0BR+gceMnQ1z/Zapcfd1D2Ph+Oq4K5M1UyYq2bMXg4WhHZ0tsmDXKudj92Wa8TqOQ5sZQlnsVeK9NaME0I5+AesOwZTdjBQVXDfMU04yfl7uya4cq5Odu1UyEw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by AS4PR04MB9362.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 09:49:12 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:49:12 +0000
Message-ID: <428dc1af-8def-46cf-8d4e-2aa33f794f45@oss.nxp.com>
Date: Mon, 7 Dec 2026 11:53:01 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] arm64: dts: imx95: Add fsl,max-link-speed to PCIe
 EP nodes
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Richard Zhu <hongxing.zhu@nxp.com>,
 Lucas Stach <l.stach@pengutronix.de>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas
 <bhelgaas@google.com>, Frank Li <Frank.Li@nxp.com>
Cc: Rob Herring <robh@kernel.org>, Shawn Guo <shawnguo@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-pci@vger.kernel.org,
 devicetree@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, LnxRevLi@nxp.com,
 stable@vger.kernel.org
References: <20261207094559.2858121-1-stefan.ghetu@nxp.com>
 <20261207094559.2858121-3-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261207094559.2858121-3-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: FR2P281CA0028.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:14::15) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|AS4PR04MB9362:EE_
X-MS-PublicTrafficType: Email
client-request-id: 38c35af2-6170-40b2-8091-b1c31f5d4b83
request-id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Office365-Filtering-Correlation-Id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|19092799006|366016|23010399003|7416014|376014|22082099003|18002099003|56012099006|261026121527099003|261022113327099003|261022075727099003|261021121427099003|261102123227099003|10067099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: /UyoHQ21mL89WQIxBA14XX6DVIDomHDB3U7A4+HiDVee3rcR2gqIk4UnEs0FUX7t4a+v+r116ibaGGXNtcNoxXKFNldhYNDS+i85YUf+ECv6yp/faechcoPQfSRNmQBl7x8i1noVPtNbmgRUmSPWAYkigvqd1TJnoX2znBVdvKhxIwscHL2TNrJP90Wii1aLgt6Xft3ghPbOde89gQP2+kJKkbh1VsHN3pnA6i7z1cfVulwsIkeEsmneYvWDuTgNqynxLWxsnL+QSZH8k+2pQRBvtBxFETao1YWNudVYsxHr1vAFa6WySkVKZP7UIdWOstk5+YPXTD2np/7M9hUGHF0UrOZeKmua/Aa+7Ejro0Q4w4iIcqZum1nvUTOWyleJjTey3qxjeceZrILS+DMDgY1syZPnEyBnFAjWt2roeo25eYG30HpFGYpCzy/Fv0pwHWNMoaqyJ35PQ/0DOZtPUmUgPh4e2WSz6ZSMFSiJJB2Q2pGB7OS4Ntyzaoc2zqUuoyNM7YZ5dqjgUwEKXSp2SZHM4AUJLVChIe79f80O4dPsAGPhGC63J9e8b9FlCM+unPTrpwCNS7a8LWCfylIFAwqhZ3B6wglZt9I6GUiPYsRnohcYhEf6O4dyP0877hSCRQAfWIXARjwve+TG1Y5twsC4nNYlcu2FryMEOQBYeCA=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(366016)(23010399003)(7416014)(376014)(22082099003)(18002099003)(56012099006)(261026121527099003)(261022113327099003)(261022075727099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TEhZZnNJTmtua1F2WWM4NXlVOXcxeEI2SnJ6dG1CbnJCaVR3SEp6aGxqZlVy?=
 =?utf-8?B?L0E0czFtV3Q5YXZLVXFjTWpsbWR1WWNmaE5LSmFoWDQ0MlNQWjF0VUYxa0Iv?=
 =?utf-8?B?Yjk2L0FPcnVqR3hweWwxWFJ2TnM3NFcydHh2K05qVXBJZSttZ0ozb2ZrZjE2?=
 =?utf-8?B?ckRITXZweENnY3FDV3Q2bi9rV1Z6dlRBRVYrWjd1TlRMOGRxMzdjQnRjSklC?=
 =?utf-8?B?RGxxeGxQUzNuWXB1SDQ5QVZlN1dVVkF3VTRtTjBlL2wxUTliYTVmSTl6ZHd5?=
 =?utf-8?B?dURhNHpWeUVDblBid3hkN3RQa1RETTFqNXpvWWUrb0gzeGJ0My9tOEpjdXR6?=
 =?utf-8?B?aS9FUXpiQVVUeUV6REovbjh2VURYeW55M3hiNVI1UU9Sc1VSVG1Jb2FjTzNm?=
 =?utf-8?B?b1ZtdForNzVxZW1uVktnZHZBSnAvN2tWZDZDMk5hYk1uaGJuOHpKaGZCZGJp?=
 =?utf-8?B?RGZ4SW5Fa1JxczlLVmlxNkJ5ZjlyNk5UdEdiUVVyUElrbUphd3EwSEZTWC81?=
 =?utf-8?B?VmZYTnd1czNnRk1PVSt5eDlZbE5jZDEvSk1rdU5WZUV5QkIvN2wwZWxlN0hM?=
 =?utf-8?B?d1AxV2RreDdVeTl2bHlqMDFiaURsa0tsNnZyZFZOQnRoVkxjb2J5cXJ0cGhH?=
 =?utf-8?B?TUJ6UWsvWUlxWkNTV3pDbkpmQWNxNDRLNUEzUlRsZ3IyRm0wTkV6TElPQ1pY?=
 =?utf-8?B?bzVGUHNKM1EwTTAxZkZOaVhSczhJeXNVQ0hUTUtTOFVrOFRhbEpPMFdoWE10?=
 =?utf-8?B?ZHMxSnNGbDFQNGJtNkltbk15VXpOZlFjN2FlVUplaFNNcU14VkRtbmJBVktT?=
 =?utf-8?B?ek9YejI5SEtyeGxtWGxxcHBhQUJtLzVGTVNEcGpJTVk3K1BrLzVhUFFSTlJQ?=
 =?utf-8?B?VlNTUEE3MXNyaHNndGduQUhHL3p3U2lCQkJxa0dnQVNZbmZMM0FQNDRJeXJq?=
 =?utf-8?B?a3NvaUg1SVFkZnhhOWpmUXh5N3JpdkRRdlRBMVlRcnFaQ1dtQys5bmJBUmEw?=
 =?utf-8?B?VWhmbWoxMjBnWkRBVGw0c0V4TXpaVEdIOW5tc3JPdUhZQ1lVSHVDSmZhUWJn?=
 =?utf-8?B?emV1TFYyN3RZS05WeEVtM3ZjbER6aFVhYy81eVhUVFZxU3Back5JdGxyTnZj?=
 =?utf-8?B?Qzl0cG42dEVuY05MMjlaYkZwVFl3dUlUcmZJNXQ4QWlqRDAwS2gxWlB6WG10?=
 =?utf-8?B?aXBoemVrZFRGeGp0L2V4YnF1ell4S1c5U3F4YWFNcS8xb3lmTit4MmxGV0pQ?=
 =?utf-8?B?VytIb3FDYzRkODNQTzd2MGRZRXg5eXcxL095Q2NWVzAvc1V5ZExBWnF5QXVY?=
 =?utf-8?B?T1ZyUktqdWlUdUdyOHpyd2JtWko4cTdzdU9EMDFvRXFuS2Nmdm82Q3RDcVFr?=
 =?utf-8?B?azV2Q29JRW5YYUFnMkw4VDQyVXZFQUZYZndKOHVDelYwZHlVWTIyTFRuam44?=
 =?utf-8?B?b2VVaytEcktFMzhEVkRoMlUvaHRMRG9ITXNqbGtuRkdZbmJDOVU3YU5PcTZ3?=
 =?utf-8?B?em5uYi9wS2NhZ1NjdXkreEdBS3BTblk4dDdEai93QkZ1dEUvN3BBbW5WS1VJ?=
 =?utf-8?B?VXpJenRieTkyY0dGOCtyR3NtSHdROVlEOFlvTUdVMkFKSzBHdEhiNXc1a1N2?=
 =?utf-8?B?RU5tZXVKS241cG1NdXU0Y2Q0ei82MkYxMDlqaXFwMnRxcVhmMjY5RnBQMEdG?=
 =?utf-8?B?RlpaOXRjQnZJbFFhc1pmQ0ZiS0s0ZTRuRTUwVkZjS3BPOXhmZlZBcXhMMUFl?=
 =?utf-8?B?K0tvZE9LdG42S25sUmZnb3loYVdwdWFiMnFiWkV6b1RRbmFhMUhIcWxZS0Ja?=
 =?utf-8?B?eFJkUE45NG9VR0RTYjdML3dxb0prRHJvLzMweW1vQmZWV01VcDJGK3A3ei9r?=
 =?utf-8?B?cEtiNzNnekpUZjVRWnpUUVdUUkpFU2hSVjhyd1EyWDVzeFpIQ0hBMVFXUmxw?=
 =?utf-8?B?SitnOVlDbE9sOEcwdytZN1ZidXE5ZWdHTkFQV1pEK0RRZytLU2tpSWU2OUN4?=
 =?utf-8?B?cXJTekxXN2ZiVGswc2ZQbVlUREoyaGc5V3Rwc1VXbEI0VThsTG02dU96UGdi?=
 =?utf-8?B?TEhiSkFiNWVUdlQxSDNIaTA4OC9KY2dkZ05YUHQ5YXJZMjlBdlh6RnZVV3Zi?=
 =?utf-8?B?VVNSZFl1TU03VU04N1I0WTVtTHlwcU9PZ1hpNzVqVmVuSnlTZUlBWTVDbGhu?=
 =?utf-8?B?djJsK2FJeTkzbHhlcnVLUXcxRGZoUW50T2ZFMVJQeS9QYmRzNVozN3pWQW84?=
 =?utf-8?B?T3M4dm1xZGlyUllQQUNqbjVxVkhKNUhlK2hwUTBnK21MK21yU3hJS1hpQVZx?=
 =?utf-8?B?ZG55M2huS0ZwdWtZKzdHSnRFbS9BMmZWK3FGTWZHb09xR0QxZEp2UT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6010e443-8fd8-4b45-860d-08df544758d7
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:49:12.2435
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4uAXkknskWWAgBGZu8glnrH7ZIGWOa9LKHhB1zoXOYWAdAD7R6Y2RG/mMu4Sr+4uTTZrXvWVI/zdiwooVWxYqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS4PR04MB9362
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_014920_150845_20C33617 
X-CRM114-Status: GOOD (  10.01  )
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 11:45, Stefan Ghetu wrote:
> From: Richard Zhu <hongxing.zhu@nxp.com>
> 
> The pci-imx6 driver initializes pci->max_link_speed to 1 and only
> overrides it from the fsl,max-link-speed property. The i.MX95 PCIe EP
> nodes do not set this property.
> 
> During endpoint initialization, dw_pcie_ep_init_registers() calls
> dw_pcie_setup() through dw_pcie_ep_init_non_sticky_registers(), and
> dw_pcie_link_set_max_speed() then programs PCI_EXP_LNKCTL2_TLS and
> PCI_EXP_LNKCAP_SLS to 2.5 GT/s. As a result, the endpoint is limited
> to Gen1.
> 
> The RC nodes of the same controllers already set
> fsl,max-link-speed = <3>. Add the same setting to the pcie0_ep and
> pcie1_ep nodes.
> 
> Fixes: 3b1d5deb29ffd ("arm64: dts: imx95: add pcie[0,1] and pcie-ep[0,1] support")
> Signed-off-by: Richard Zhu <hongxing.zhu@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
>
Do we still need this patch after newly introduced patch 1/4?

