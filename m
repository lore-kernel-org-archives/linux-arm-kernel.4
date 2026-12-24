Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C1D9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fzHtgPTX;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=SXke6AdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VEyVTUGFnmZpa7XVk2rBwMexTXagm1XBVZ8Bqh9Z+tA=; b=fzHtgPTXE3oOqaNSm8hS8BIaZa
	LDz/St2V2JApCGycY/OXYR0+wkW1qtZD8ayPTKzPamFlNLhrsYpqGmhf3QKs56yOg60XgxEN4L18q
	Mllua1LYVOVSkDo5aMYQ9U/1sIPiaT94AsOZuzKqBt5KJN77J6Wjx8ZjwR1IGTucCUytEnFcN5li7
	8FK86KrJOSkUZFtS6nXLgvs1ywviwsCA6DCirlbu1nIr6akMzfk3VHVUf75HogDzht+HlhTxUbDpr
	H1zVpkVuWlni6+1dHt7E4WOwcCquhjeN5U2eGJGn9dzfhmN0/8lbVZSXQEUGMAOnWY4YgeYBre14p
	YaS3J8Xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfTx-0000000Epp7-2yuW;
	Thu, 24 Dec 2026 09:51:33 +0000
Received: from mail-westeuropeazlp170130006.outbound.protection.outlook.com ([2a01:111:f403:c201::6] helo=AM0PR02CU008.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfTw-0000000Epom-0AzV
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:51:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bXKkCsKXbnFLxjZsxNR0jdaP4uFeVzTGQzlL6cfzLwkUfcPwUjpMKiNSQCmsvSYHu0Em8NiPJWxCcQ7zx5qr6tIdMNwWJwqAgyshAPu0nhDnaRh2Ia5Cxq0DF1yth9l/tySEMBkjP7mI3IPmIj7gBE9V4LsmPXqyJjgSQd3KlkxbGgwf+NJdFbv81zQeDpcRkig/yFQMe+8ZgacTqSLg5JWmp5xe59ukhtEFnaXwxF9zx3Rln91WrZ1uwtjw8IpKCxWuoF3TnDlDlwXOWdPzxs/8vIEmSIf0vdMNRdo+9IZmPWUY38PZbKEB2w+LLD7GwDwT9J+YtYmsknlN6UK8aQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VEyVTUGFnmZpa7XVk2rBwMexTXagm1XBVZ8Bqh9Z+tA=;
 b=A+4LF02IB/k0qia1piY9q9juTsT3qWXcBUBG+Oevgy0M4/dXwVT1NvdDwOHkFgjkpfVZZTCDSYgW2x9ed3Cp77jt99Q8jeO5ooo3w6ox17lEGHy5jPTfEfLydfk6TWu1+FpEGi1yhuNkxihSWeHZXXGswPrmJfCfNZZyL+LkbD5D6Q5lY6EZZ1C7NZmIgFipuS10LUC+qUCyyej2IrWKeiHIC2cuw1UEymUkz1/l9XFdVrL4wKqu9c/khzf2nNzwypTyLBo7bEIaZI3PQifl9eK2sF45NtiEcJtUYSIF7Py225ttjLA0l3BXDfyoeW8gpJyYa5ftA6SDMYPGUZLcTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VEyVTUGFnmZpa7XVk2rBwMexTXagm1XBVZ8Bqh9Z+tA=;
 b=SXke6AdBtQuT2D0/sROmGx7GoxNkOjAHIoE4uo90So47dGbxdDGmHHF7jai+L/ngk7Mfq04kMGTt6IRHaPWq7yAFUPBQ/MCeafaty8dmG6IZSIzAwYGBJPGko34MSlyLrxwWZseEZg+XmSwCPDAAu5ZaaCvOWmlHhtcAv+dGebj/UEycftaykq1b1VjOMGrKnKI3Ij1a0XJSwju+6OcTOI0pq5f+5MQum+fM/FeBK8qLg0BDMwiqQuOgtcyTOzindlNfqyuC41MSUK+1WNTrfyuZbkrw2dMAaH6ajIDaJWxyb9mitJCHJ5fQvia+dX95lUw+umC/d3GkpOwQzVLYCg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com (2603:10a6:290:c0::7)
 by AM0PR04MB12074.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 24 Dec
 2026 09:51:27 +0000
Received: from MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151]) by MI9PR04MB350878.eurprd04.prod.outlook.com
 ([fe80::8537:1cdd:6c49:6151%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 09:51:27 +0000
From: Liu Ying <victor.liu@nxp.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Liu Ying <victor.liu@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	dri-devel@lists.freedesktop.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-rt-devel@lists.linux.dev
Subject: Re: [PATCH] drm/imx/dc: use raw spinlock for interrupt regmap
Date: Thu, 24 Dec 2026 17:51:39 +0800
Message-ID: <179810582126.1092688.5003289422658648891.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209025046.221514-1-shanshanzhang711@gmail.com>
References: <20261209025046.221514-1-shanshanzhang711@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SG2PR06CA0246.apcprd06.prod.outlook.com
 (2603:1096:4:c8::25) To MI9PR04MB350878.eurprd04.prod.outlook.com
 (2603:10a6:290:c0::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI9PR04MB350878:EE_|AM0PR04MB12074:EE_
X-MS-PublicTrafficType: Email
client-request-id: f697644b-800c-4360-bcb3-8e066c35d3c7
request-id: 556037ea-c296-4581-9c40-08df61a37a63
X-MS-Office365-Filtering-Correlation-Id: 556037ea-c296-4581-9c40-08df61a37a63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|23010399003|19092799006|376014|7416014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: ot6f3mpbX/BXcTW6F75y+mksxaosabQRqa0gpuk6uoGwVZPJ0DALE3cc3aQrclISBLB4+AeFXkbDDSXWUZpeUnBg3z9wwzMYIZHu+oOolsr2GmOu6LIkhPxueu/o7ATahcUAM9ctdzlsbMHKWmsaFTEbt8JNv+YjF4a8XkUapq3qRa0QuVFR83GU54IPH530YlXWk9MgjSiRK+Ku9JsmG6SmKwOb1948H9Rdxr5T18eoTQBuGZuYiL53OchXKCYBkU4x4xf1NmZoTLzndUmq8aru9akow7pzPwnfmNelHhjI7LmrfI8F8/Fz/Dd1a5Ny68/nGt2v/hZ7uWSwJNkhhxxH9/k1fQmR/joLj/36vIhJmGpet7etYeZ/ZqWxSFamBsdGvL4z2EEYO6CRm9r08PuMrB9V6DSwSo1LMejoExnMbWdBqpNlpPwKxU0s4iFOEDXKAjGroeyy3Sn9hUGkdxB+JGNLS5+ssLPpVMtDrXX3Ht6med0KxYpYButCFMQDso3z09JBywc1INADO4PRI3OCbm2tzDj3/B8ouJ9Vkdl5Z99rsACitV+EQ7L4Z9bHSfefbVdWsn4HQxtmfayCFh5F0S4noscInn4LP7jicDj2bTznj1Qb0cl7oy1PC9ngv444ZWRVyyj7iiZyfZXCmTO7dBBAJWi24NBcTMru4Bk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(19092799006)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Qit2Y0dQcFRZNmM0OWhtcXdHMEY3RisxS2NoTzB0a1VJcnVreWoySXZseE0x?=
 =?utf-8?B?S01pWUk1djh5dGtsUE83RWhCanJJQWNUZ2kxVHRMWmR2RjgrdWc3NDlxcHZj?=
 =?utf-8?B?M0N6WVVhdkFaZDFWT3pXbm85ejBTblpnbURMOENLK1VZZ3ZIQ3ZtbEtrTjVX?=
 =?utf-8?B?SG9ERGJJWngxTmoyNS9ZdFhpWFJrMkRtUTJGVkpSZXlKOU9vNDAxWFl4UzVC?=
 =?utf-8?B?eTA0dFZiaEVXaFk1bVhHWFk5d1Q1Vm9hRUs3d1dmRkFnVmo4TEZnZldDWW9L?=
 =?utf-8?B?UDE3a1dhaUJPbE1vbG82NnI5Skk1Q2hGRWsydE5GU3BPcHpSSkRaSktjM2or?=
 =?utf-8?B?aUt4bExyMWE5aDRWR0NJdlNZMXBnQ0t5WkRRQXNBVFJjQ2RQRnExQUtkOS8x?=
 =?utf-8?B?Q05JQkNjVjJqYk8vQWtzanJyTlorU0ljSFFnQVYrU3VUd0NYYndWQ1NtRzZQ?=
 =?utf-8?B?ZWxJV1g5ejhtdk1qdnVuM0J5c2twa0dwNGE4Sk5nUWcxZU4vSWJ1cGFicEFv?=
 =?utf-8?B?U1Q2dlRrNUg0bmszai95dFVFZS9naXZQc2U4UkVweTlWL0JVMTdvTFh5bjRm?=
 =?utf-8?B?Um5XdS9XN1RhN1lTL2JLTUNpR3p5K3dQRC8wdmFYcXlhYWpiY2p3d1NmVlZM?=
 =?utf-8?B?bDdUZlRFMkE2WmxhbExJYnNRd1crdHVvVXVERHEwNUdUVEt3WFZwaHRUd0tM?=
 =?utf-8?B?NEpiZHFGY2dvSENKUUtXQzFVOGEwTGNRUzYwY3JlYUhiRVIvZHZ1UVhXSHJV?=
 =?utf-8?B?Rmx4YTJZSldRMk9sZU1Mdmkya2s2TmhvdjRrQ0Q0cm5ZNm41OUhlSDdFa1Ro?=
 =?utf-8?B?UnptMytVYXNKbVlwSWNrZWpDK01vVXBFd0R4M3lXQ3JnU3ZPR3FtOUxrMnYz?=
 =?utf-8?B?Q1VhdTVzdURVblQvbEpwSHNDdG11UUtLNEVnazYwM2ZvOTNFRFVDZ0c3dGJP?=
 =?utf-8?B?RW9hbDZVUTJOeVd5ckRFd091R1lQZCtIa3c0M3B6VHZmWTFhNkFRVnRsVUFy?=
 =?utf-8?B?OXlmOVo5S3BTckRCTXdvVFdGQzd1RXVYaE02OW16K2dFUTZsRGU4Z1JWbXc4?=
 =?utf-8?B?U2VJbnkzVkppaE96SVZ4RmdhU0JaR25BTXhFd3l3a2djTnppTU1tTFNFKzFP?=
 =?utf-8?B?SW10VGo0c0hBK01NS1FtdTYyUFEvYUZvVllmMm50V00wUmF2QXVCaU1mRHd3?=
 =?utf-8?B?elJQbmVSZitiUlpOaS9FNmRkRGxUUDdRNnZtU0x3Njc3ZzJzQ0lsRHk3c3hM?=
 =?utf-8?B?a1E0RzUwUkFQZ2pVWnhJQTlXRmF3djhTWGpYVWJlVkV4YlUydkhlMnArUXRt?=
 =?utf-8?B?NVBzSFhUaFJDSS9ER3ByZGNHbURhWENoRWlpTTY2ZE5iSnZRZ3N6RmJMWWt4?=
 =?utf-8?B?MTJKYUlhbDh0Wml6Mm1rNWtmditmTlFTSUFvWXE3UU9LcnpxOTBJb201aDg4?=
 =?utf-8?B?TDhSazExVU4rOWpGdHlIWXkwbXlhQ0dtcitxakluZld1dlh2MDFQaDcyM2NU?=
 =?utf-8?B?bTNHdGVqYVVsTkNjaGh2ZlpmV1FUbkxMcFpIUll5YzMwQURtRHNTN2c0eHBj?=
 =?utf-8?B?WlZHRGZ2SksvOFBwTlNpSGswaEtETHM1YXBxNGk2K3pTc3QwL3pPK2c5VURK?=
 =?utf-8?B?NVFSU0pRRVJWZmszaEoyanFzbzBhSkFiWjF4K3JkMy9kTTNJem9vdktWWHZB?=
 =?utf-8?B?K2pVNWRpUGZKQkNnN2Ntbkx4eVlQYlIzTU1BakRkVkJrZFd5blVIK29FTmIy?=
 =?utf-8?B?TTZPdVZpdGlvRUx0d1YwRWdSaE03TEhEcjZxV0tLZSs3NFJHL1BKKzlFTU5u?=
 =?utf-8?B?b3A5aTRza05OM0JWU0R5ODI4ZEJrc3hHVk14TmdHUkIwdlZKZUduVm4yMmh1?=
 =?utf-8?B?M0h0SUFhSVlSZFl6eTZFNTJ1K3Z4UlpLZjdEYUhZQkxVaWNCdWVKLy9wSk01?=
 =?utf-8?B?YzMyUHlwU3BDcktSM3dWK21CUFRxLy9vdTJhc2VSTEhEd2JVMGRCZEYrRGh0?=
 =?utf-8?B?L3BXSWdFcTYvZHNSSW42eGJhb1MxVWpDRGF2MlBmY3dQQzJyMHVhWE90dVZB?=
 =?utf-8?B?RHh3Z3hrdmY2R2NnNHZ5SGJPQUpuVEtuYmcrdlZneHNDNUVmOW5kZ05lUHJy?=
 =?utf-8?B?MlpXOFhMTDRUaGh0ODI1ZkxSS1VwSS9DdDQ0WEJBd0JPSmtHT3AxUW9iaVo5?=
 =?utf-8?B?c3RMaytSL0s4VlllcGxPeFhaTDUwcnB5SWNGTFdmYjEwb010RE5IdGdtbGFh?=
 =?utf-8?B?dmpDOTI2dGE3OGE4dEhDTVJ2SUlsbmY3dnFEZzJSNFk3cC9MdVZTYkliWTE4?=
 =?utf-8?B?THVicEN5eWs4S0JNTlVsZTl4Ynp3NTNJRElYQ1dpYnp0ZE9iN3l4dz09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 556037ea-c296-4581-9c40-08df61a37a63
X-MS-Exchange-CrossTenant-AuthSource: MI9PR04MB350878.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:51:27.3302
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: goy8UTP61TqupctJwZdPoP4oVbkulIA24nC+yGEW5vBjAJZ9Bl3SCfsx/vn1xQclXhLwVplcO+GNrA7tKAd0bQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB12074
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_015132_101744_5801419C 
X-CRM114-Status: UNSURE (   7.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 09 Dec 2026 10:50:46 +0800, ShanShanZhang wrote:
> dc_ic_irq_handler() is installed as a chained interrupt handler with
> irq_set_chained_handler_and_data(). Chained handlers run in hardirq
> context. It reads interrupt status and enable registers through a
> fast_io regmap.
> 
> Regmap implements fast_io with spinlock_t by default. On PREEMPT_RT,
> spinlock_t is sleeping, so regmap_read() can sleep in this atomic
> context.
> 
> [...]

Applied to misc/kernel.git (drm-misc-fixes), thanks!

[1/1] drm/imx/dc: use raw spinlock for interrupt regmap
      commit: 1c6eef694f835fe8d811f32a6857cfd8db050a9d

-- 
Regards,
Liu Ying


