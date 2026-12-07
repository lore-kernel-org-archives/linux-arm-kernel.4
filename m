Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24210606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 06:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NN1/AmUQ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=bBDYi0dX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4siWD0Z1xUC4QKCEtsK4XvPWlR4HNMZJezI1IG2eN2A=; b=NN1/AmUQJsaLh1hfpPFOlUZG2p
	esN2kHb1RlzKb0MSCurKBjhFk215H2ioGzfJJowxszzP9GT95y57VUncCBWaf/vsznN/tHm7WJ7cO
	OeZQRkPatZWgG0RaepQg8LSJZBFr1Q6ioGRxRUZR5TmfZBAZujl0r+fx8cqRQr33g/Yuq1g3KyA0O
	e4ZVPf5H8rPGjuc7GvvhrdmBIkj/i3Sybf2cYJ9qNfytbLx3Z8VYvviZ/kf6szytW6Q6YogIWPe5a
	vMShFSBJKTFuidbJOCfdvyi+++rWTJzZzvDYmf5NHru+hW7JusAN+KDPm6+nEwCT0JhM1HYGcbRlI
	SFCQPACQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSBR-00000004hrL-1tQ8;
	Mon, 07 Dec 2026 06:26:45 +0000
Received: from mail-westeuropeazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c201::3] helo=AS8PR04CU009.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSBM-00000004hph-1YIi
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 06:26:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y6eT1e1Uue/+yaf69Zvzd6aVcVi114+v3myhczdjaYNl51htn3UPq3ydZ8+BOBlFmg/a7qRvbSeywbSmqZeE9qC9VbbPHSX90mCkbjrRbsZmZYrAljW99uYXuzRDz1Sos7Uiumf8Z0hwCY4YCv2+JD0JS6xVur3Jkk2sHupd5hmiBAHuoFTTx63qZ6TqkMddv8Ll4+SZLH4xqgFauFSWwEFeX8M4kfOWzjXTS6lBr/PO+ZZOLNRiO3czDv2G5YufhQ2uIS1/27prEvve8D63A7xWwRf0bvyYK/uTBQReOFAgT1jYRcgj2h7dNOB/LDxEb7fZiKqA228xrPah8q6fJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4siWD0Z1xUC4QKCEtsK4XvPWlR4HNMZJezI1IG2eN2A=;
 b=bZ17YOT8oQopW+e4Wryb40TrY4HwuUexbY9bgA2DH5Wj+8woN2CwoOmfu2JLftovRmuXxzwJEc6h/27fJYwKj27e5ZOhk0606hR2p37knR+NFdcOw9WqyVNDdrSkhxtMQZ7JzhHNrlp8UfeA118gCVgSKRGZBBp96C1xBkrYnAGYpHdxmtJb/BYbfU/cxBTTzNJTiEHpgegu+wT99D0O/LkKNjS6AUjIK9P0O73nDEgmuXV5JKsIzh1i7aboiB91OiCe4RSIq/XMhlTCz4XfTfeIX27PWP16qYyhlHo/yHRTRuLGfH5VG4ZcB52L6oOXBkyfo1T6jLstb06kvrJ2fg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4siWD0Z1xUC4QKCEtsK4XvPWlR4HNMZJezI1IG2eN2A=;
 b=bBDYi0dXh+XHkHcaZSPwX7BcddcfgdAj1ChbUpj2d9DT/cF/KpkIKLVbfXT9JvRgIEYvRFr3mvtjxv1oVFVCbM6Xutqbn7LTulx2R2r0gR2U3rZD4ZXHgjadrAgXHRFB+kVVmMbomQIBBTymOELQhqU5Bx2kbWwKki7NhzoPFz+BTOkEKurQCdXqHpah+3XCdyudLq++zfr4/xoM4phxIek45yipxaX6gBEztrzyMiKqDJFE2zCWuRcBsVhxtK9Nxg3c4ihuNGsPq+Cdbq48RzCH+rHE6JdvztZKb2cAg9CkQ70MbKVcPNWtiBuifxeMGU4eh6LEmsDIrhaWt5dRlw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by GV1PR04MB10486.eurprd04.prod.outlook.com with HTTP
 via P2P; Mon, 7 Dec 2026 06:26:32 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:26:31 +0000
Message-ID: <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com>
Date: Mon, 7 Dec 2026 08:26:28 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering every
 clock at boot
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Brian Masney <bmasney+clk@redhat.com>,
 Sudeep Holla <sudeep.holla@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
 Alberto Ruiz <aruizrui@redhat.com>, linux-arm-kernel@lists.infradead.org,
 Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
 Eric Chanudet <echanude@redhat.com>, Enric Balletbo <eballetb@redhat.com>,
 NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com> <axKlnR6Mz6wt-Edn@pluto>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <axKlnR6Mz6wt-Edn@pluto>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P190CA0025.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d0::12) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|GV1PR04MB10486:EE_
X-MS-PublicTrafficType: Email
client-request-id: 589a5964-699c-409e-9e34-cec866bb8b1b
request-id: 06a6bc04-6af7-4f1c-2281-08df542b08c4
X-MS-Office365-Filtering-Correlation-Id: 06a6bc04-6af7-4f1c-2281-08df542b08c4
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|7416014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261022105027099003|261009223027099003|4143699003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: GwOEBISF8Xcg09BPSCejsXaUdCIyHy9Cp+odWYXD6U49eT13gd/Zc3rL6G9KJaSHihLkHpV/9R7IZ7Bn3TqhprxSvIJL4jQHXBsjyDnG1RiHPB28v5HpLXYlplcW1pPqhMMnBrjsSe4M83FihDZb+EHjNFr4R8nE1fwmWmn7MNq8E6TX/6512LmMSStiZmGlo630bJdJaw1iJMZT2JY4dz33Ufh9eqIctmW74EF2YTsEwFyQSZbOteIU3qfxKD0c9XEqUHr56TDk4x5Z5GIrVqg0/rylTyY0qasR6s7NzaHAQKEZRU+eq6Wv7WQo03HzcGowpzp3JfBj4I4dnc7V4kjbRLnd6egGBpwttDlUXqEhtuAyda9LjG+h6TAXsHVUtrKPPTyN97LiYr8N835C9j2A5FdbJjwOd/08L233zVzHmBDVDoGHJA4yxU4tzSPpwiewZMui/g/P46pzchTEKXGKrhCzIYiGVVNtZFhmWhYzE8aKds6vSv1+0w+n0vzdGCbzR17WhzdR0kKbC5NiQ1WLCm0dU+DrMOK+apXLNKmaq3NmAukeEyJ453wOwPHRRA/SvrSOIFBpcUv7jNuknxFjWeej/myk05nCUd+HUKtsOvQ2lSewT9teplb12lqpXrP6lkDvM2uq+e5gNYyb0mPgudXotExhaTbSn4VRaKc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(7416014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261022105027099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U3kxQkdGNzlQd2tuRzkzak4wMHRLS1E3VnFyQzRKY1B1RllCZ0sxQ29wWlhv?=
 =?utf-8?B?VWpXU044S2hiU1NvazN1SGR5cy9mNktZNXBvbXU3Y3FZWUtWTjZqaS96eUFO?=
 =?utf-8?B?SnRKUFR6WmtFRkpBdGxWcU1nc2VLWTd5bkxnaUdGZnRhb0NwdGtzbzN6YmlK?=
 =?utf-8?B?M3Bpc09nTExQQjdzTzhIMUN2UkU3eThYWVVwV3MzMitxbEpkdXZMdXYzQUFM?=
 =?utf-8?B?MjAxNzFrR3FGaW5SVzMvU1dnL2g3OEVkL2lnL0lMOVB5Umg5cTl0OE9xb2xa?=
 =?utf-8?B?VEc3V3B5VVhPT2tGSjhITmUvMGhhQmVqbEI4UUNicXBZVlUvdk5BeWRhWUFw?=
 =?utf-8?B?RTkzT1N5cWhHNS9YUFhXOTdSQXhZbzUyblVjYXZ5bTZvYlNZRnA4N2VYNjNW?=
 =?utf-8?B?SjFaZWpaWThNeDV6M212MUlhYVF0MGx2Y0MrMEppWWpxTXZ3QVMyMXhyR0h4?=
 =?utf-8?B?NHZCNEk2L2V5b0ErQXhxZmVYaUlIeW9qMnNiSDl6SVJjQTZQYXhMeVBxWXBD?=
 =?utf-8?B?dTdUMzZPM1AzTzlESklzNStYYU5Gano0TUlzM25Sa01Qb3N0cVVpWFlFeCt5?=
 =?utf-8?B?azZLOFFjYzNMa3FVNWMwcDhmTm03L3lpLzVOY2E5My9zeTl2dlpwRm9MckFC?=
 =?utf-8?B?dFRvdlg2QUtZQk5lREpPRnFsSk9uTmFYbXR6UDRHNyticmVDR1FVYzZWcXdW?=
 =?utf-8?B?SWEzVnFuYWVsWmNiQUs3QmdDV1N4SzJ0MG1MNU9wYkR0cTM4aGV0bWZrQVNp?=
 =?utf-8?B?STcxVTEvRW9naHQ5cURwV2RZaHluOGxyTmFFdldHam1WekM1Mit0QnppakhY?=
 =?utf-8?B?SEFRdU5qVjJiMnh0WGJURnpWWk1EQmttTTVBOVpzR0ZYNmRWZWczU21wejRr?=
 =?utf-8?B?SjJoMnYwcHU5dFJUMG5NdXBCckNhUnpnMW5CSERuUkRmZFpUcDBBNHkrMHdo?=
 =?utf-8?B?QkpubitDTDlZMHVrS2hxdWZtUzRWc2k5ZWVKVUppaXhvM2QzbGpoOTdTUUdp?=
 =?utf-8?B?ZGI0bFBtdFdYVWFEUldtbVU5d3k2LzU5Wkt0Q0twWmgzaUlUaVZINk4xUGxH?=
 =?utf-8?B?S1hKSEoxWjZTbGJ2WVNjc2JqcU5acGpqeGlrRGU3ZHVoaitwelpmemw3Z2x5?=
 =?utf-8?B?WFNSN3kzYTBQWHZ6b2FjZVBNcm1Ecmc4QzBERFV2TjdBSGhWUHVncjZlN01W?=
 =?utf-8?B?QVdvSmZGdTFuZWJkTzhrdjM1K2VmbTdsR1pYeE5MeUd3NURpT0VGTTliazY0?=
 =?utf-8?B?L0NDOHZWdWcwNzA3R01QSG9rNGtYcEpkOUtzUWUyTzg0UUNab2FiVlNja1Fh?=
 =?utf-8?B?UlFJWS9FT3c5OWRQNzMyaURJNFVWeXlablgvRW9JYW9Hb29RemFjdkhveXk2?=
 =?utf-8?B?UEpsZE5TYXpqN0RsTldGREE2RnYyVG85bjZ3b2l3bC84eFFMZlNGTGZRR3Va?=
 =?utf-8?B?a2JLcGNiRGM4RUhzc2xWQ3M5SHhmM1cyZEFYb2lYc2VGVU5kY3pJeVRpNWFt?=
 =?utf-8?B?ampGUDU3cmhPY1dpYm1lRGJHZGMyaWhQeEtkd2ZKbG9nb1RwbnVVSHNtZEZz?=
 =?utf-8?B?MUZIRTZGV1NvTlB1K2FVMG8xRWlDZFZQOFkxVWlwcVE3dFRudms2ZUxBWHlq?=
 =?utf-8?B?UFBPTlZnTXRvaFF1eDBPVFpYb0RTQUJxVG90NUFOc1JqRTRxRHhxanZCK3Nr?=
 =?utf-8?B?UEFXaVF0N0xmZlBneU1WU2tQQ3pKdUlxWndtSko1K1Joa3Y0cTNZVVp5TUpo?=
 =?utf-8?B?ZDZoTjRrT0RxaXVBN1FhVmd4MzY0dm9WaXJHOGNQZjFlSTNIZ1pOZ3RuQXZV?=
 =?utf-8?B?U3g3TklUQ01RWUJaK3F4Y3ZSelhtQ3lteDJQUWFIZVIybVRYVFhsWW9vSmd5?=
 =?utf-8?B?R0ZIaCtJZkFaZ2EvNlR0M2ZoK1RseDFmRFFyODkvMy9vUk5qc2VuRlQ4ME9G?=
 =?utf-8?B?NGdBRS8vSGxHTXZvaVVJL2hhd3g2V0VqRTFjc3R0NHV6b0FsVXRGcDhHSDhi?=
 =?utf-8?B?UFBaK0Q1UDhBMkhpNkJOdmtwZGY1YTV1WWh1UGhlazlicXErdjlUcmc0NUVH?=
 =?utf-8?B?QUoycmZZVS9qdWQyemNxWVFuSkFhVkpaTmNBWFd1Z0FVbEwrZ1JOamlDcG53?=
 =?utf-8?B?L2h4VXQ1elBCUWpYY2JRbEdncVJldkJHV3JkdW13WGd2Z1B0M1lmT0JQZlNT?=
 =?utf-8?B?aE9CTkhFMjMzMEs4R0FoTW04akhjYUZCLzZ4d08xb041T2J1YkNzWWsrQ2FI?=
 =?utf-8?B?UjlMR0lkZ3lvak1FVFRZYy9YT3VYQTM2NUM4aldQTXYyVms0WnJsYm16UmNq?=
 =?utf-8?B?U3ZVbHdxQlprMWNZNVNWK0lEdG11NUY5R1E5U25lR1JxMDhQM3BIQ1Q3MTVH?=
 =?utf-8?Q?tNbxFsAzDtouSBbk=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 06a6bc04-6af7-4f1c-2281-08df542b08c4
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:26:31.8612
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rZkBweFto5keKbg0luZOiMALcX2A/9HpvsJvxjLkX++7U9ezyQZe5TN9caI2hImCrXtATgdM+gH6PJnIlgCRGjigdopbw3RvjtmN8bVrcmU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR04MB10486
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_222640_577699_43447BDF 
X-CRM114-Status: GOOD (  34.39  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/2026 1:35 PM, Cristian Marussi wrote:
> On Wed, Dec 02, 2026 at 10:04:15AM +0200, Ghennadi Procopciuc wrote:
>> On 11/13/2026 3:27 PM, Ghennadi Procopciuc via B4 Relay wrote:
>>> Hi all,
>>>
>>> At probe, the SCMI clock protocol and clk-scmi discover and register
>>> every clock the platform reports, whether or not a Linux consumer
>>> references it. On platforms that report hundreds of clocks, this can
>>> add tens of milliseconds or more to every boot.
>>>
>>> This is sent as RFC to get feedback on the direction before a final
>>> version. The questions are listed at the end.
>>>
>>> The problem
>>> ===========
>>>
>>> For each clock, probe sends a fixed number of messages:
>>>
>>>   - CLOCK_ATTRIBUTES, in scmi_clock_protocol_init()
>>>   - CLOCK_GET_PERMISSIONS, if the platform supports it
>>>   - CLOCK_DESCRIBE_RATES, at least once even with the bounded iterators
>>>   - CLOCK_POSSIBLE_PARENTS_GET and CLOCK_NAME_GET, when applicable
>>>   - CLOCK_RATE_GET, from __clk_core_init() at registration
>>>
>>> The total cost is about N_clocks x messages_per_clock x message_latency.
>>> It grows with the number of clocks the platform reports, not with the
>>> number of clocks Linux uses. Three properties make it worth addressing:
>>>
>>> 1. It is paid on every boot. The result does not change between boots
>>>    with the same firmware, but nothing is cached. Every cold boot, warm
>>>    reboot or kexec pays it again, and so does every VM that has its own
>>>    SCMI clock provider.
>>>
>>> 2. It is on the critical path. scmi_clocks_probe() runs synchronously
>>>    and registers the provider only at the end. Every consumer of an SCMI
>>>    clock waits for the whole set to be discovered, and through fw_devlink
>>>    so do the devices that depend on those consumers. A storage controller
>>>    that needs one clock to mount the root filesystem waits for hundreds.
>>>
>>> 3. Most of the work is for clocks Linux has no use for. SoCs that run
>>>    several agents or partitions on one SCMI server often report the full
>>>    clock space to every agent. An agent may have only a dozen clocks
>>>    referenced in its device tree, and may not even be allowed to control
>>>    the others, but it still discovers and registers all of them.
>>>
>>> clk_disable_unused() adds to this. It walks every registered clock and,
>>> for clocks with an is_prepared op, sends CLOCK_CONFIG_GET for each one,
>>> including clocks Linux can never disable.
>>
>> Hi Sudeep, Cristian, Stephen, Brian,
>>
> 
> Hi,
> 
> this seems to me in general a good optimization for a known issue in
> the scenario you described; the concern, and the source of never-ending
> debate around this kind of SCMI issues, is usually WHY the FW is exposing
> such a huge set of clock to the SCMI agent for no use ?
> 
> Ideally the SCMI point of view is that a clock (or any other SCMI
> resource in these regards...this has really been raised before for other
> protocols) that is not supposed to be used at all in any capacity by a
> specific agent should be hidden by the SCMI platform server from the view
> of that agent, since the SCNI server is supposed to present a per-agent
> view of strictly the resources needed by each agent....
> ....this has been usually ignored on a number of FW implentation to
> ease the implementation itself, but is means basically that you are
> presenting a set of non-contiguosly numbered IDs for such resources...
> 
> ...so if we are gonna allow programatically such partially out-of-spec
> behaviour and employ this optimization, we have to reason about what
> could go wrong while doing that, since most of the protocol enumeration
> logic across all the SCMI stack has been originally written assuming a
> set of contiguos resources...I am not saying that is necesarily broken
> all over the place but it is worth considering...
> 
> Thanks,
> Cristian

Hi Cristian,

Thank you for taking the time to review the series and for the feedback
on its intent.

I agree that the SCMI server is supposed to present each agent with a
per-agent view: the specification requires that clocks an agent cannot
access are not visible to it. Combined with the requirement that clock
identifiers are sequential and start from 0, this means the clock IDs
seen by an agent depend on how the platform is partitioned; any change
in the partitioning renumbers the clocks.

On heterogeneous SoCs, a hardware firewall is often used to split the
SoC resources into multiple domains, e.g. Linux and real-time. Users are
free to decide which peripherals each domain owns, depending on their
needs. For example, in one configuration Linux may boot with only the
console and storage, while in another it may own the entire platform, or
anything in between.

On the other hand, the clock IDs are referenced directly in the device
tree, which is an ABI. If a strictly per-agent enumeration were used,
the IDs would change with every partitioning, and a single upstream
device tree could no longer describe the platform: consumers would get
the wrong clocks or fail to probe, which can leave the system unbootable
when critical clocks, such as storage or console clocks, are affected.
Building a dedicated firmware and device tree for every possible
partitioning is not practical.

Given these constraints, the practical choice for such SoCs is a stable,
system-wide clock ID space, with access restricted according to the
partitioning. This does not have to break the per-agent model: clocks
owned by another domain can remain visible as restricted clocks, where
the agent can query them but any attempt to change their state, rate or
parent is denied, as reported by CLOCK_GET_PERMISSIONS.

Thanks,
Ghennadi

