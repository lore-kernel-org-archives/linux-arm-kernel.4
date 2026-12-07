Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28246606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 08:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oZ7uxh50;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=BN4b5CBr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Cc:To:
	In-Reply-To:References:Message-Id:Content-Transfer-Encoding:Content-Type:
	Subject:Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=; b=oZ7uxh50ATZIjx1HCVJvrbXyGA
	M/nv9LPg/OdfdL7El77jxBeIw3Afbr1ZIVm+lX8g/ED7BoxdmAPI0BVHSe++VUDv0Cbzgs8UwxERV
	1uG1+VvnS6Lx+A/h5O8zC1Hz8Wgjuqmx0FmMw6NL9kchGCnNFqCm3a4HTla7ICRZgxU5H8P0ttwT7
	SOA7d/11o8FKkLzcRCSgWNpV518BEfrr9GAr/wbK4yQBeNO+Hq2/OJm9M5TrBX0UDcnKQ2FWnrB/X
	CzDnw575qPNqkrz7fAdHhp1UqHFG4zD3C6oNVqM3PmPywcNwQFpr9aZQlHw3bADFhBtdXnl0PW9ID
	Bsj6OcoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUFT-00000004xVv-38cl;
	Mon, 07 Dec 2026 08:39:03 +0000
Received: from mail-northeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c200::1] helo=DB3PR0202CU003.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUEz-00000004wzI-17PO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 08:38:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iwWAMP/yII6K2vZRdER5qfB8J/8jpeSwf6651QSUZnVu+LtvrUrBVmJ/PR0rYrTPQTR29W/oKEt90s5Tok9nX9mbZD1TAzTxohnlRb9N2gnCBXG7KSBo1qtaLSJLtpQodt7nUMBOB/gX8P2lmIq5O8MxDCc8QY9pzzehOmAcbIg+o9ABaSpFwsLmu5vD0G8OL9DJ84D2en5lT1hGZ2YhRPDOxgx/i9JALxa2kwamYgOajAlGwjg6+e3E8pH1XtDR3ojKp2fBKhfGBRJrbvo9IU4AQ7MmqbdCe+ZOc5ZiBHp4gZKO7k0jwryUYDqwmcJ2TNO6cnT3WeuO4dMHM6WW0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=;
 b=sXBAagRTx+/Bzjddg9aClxvwW478uXkzf4N+cNAizKlyfEp3qwsWQvuvhgdWVbw1SNNEtHd+nkuyeRWEo2JgRyZsTHX0HIvRIBVzNpkcyWbjnLdIefJOxJJX/gGfwv5/ap7whIbI26o3x7FdLxraA7CWgwFxxVcQOQiQjXD3sdgphJTeTLBOLDBUN1qJfxT5Lmrp9VxvqT8BC9vUyFXmXNAYAy4j9DW0wCTK0chyBABTngNnlEqeMxccAvl01QgjXXY6U70/Mwwj0cb8QzVU7POSoN6ckIw3N28FR+Xv3G+gv/89vpF0U/9AJZSoEBs+esdLu/Q3catJExWWlszsew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=axis.com; dmarc=pass action=none header.from=axis.com;
 dkim=pass header.d=axis.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BuE3qP4qYWUeZI4hXMHfF3yk/vBa+pvRQWFcd3uP2QM=;
 b=BN4b5CBrdSUG3BaMTGKYE4zqi6957acVux9YuOZMLsMleUg1N7t0J00AFVq3tA9WpUqwNlj9Wy48EzdZ/32FaGZJ6UfLPSIpF/gqGzKSErHY+u+dunZQ7RrS3AVqedAXq3pV6gFWcEwpD35E3O8sLVHGaDkxvkd6WL5/bpwl06U=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=axis.com;
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com (2603:10a6:102:69::13)
 by DB9PR02MB7100.eurprd02.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 08:38:29 +0000
Received: from PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865]) by PR3PR02MB6107.eurprd02.prod.outlook.com
 ([fe80::d5ff:af3e:123b:3865%2]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 08:38:29 +0000
From: Henrik Grimler <henrik.grimler@axis.com>
Date: Mon, 07 Dec 2026 09:36:32 +0100
Subject: [PATCH 19/22] ARM: dts: samsung: exynos3250-monk: align multiline
 properties
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-exynos-arm-cleanup2-v1-19-d703c6e16ec3@grimler.se>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=903; i=henrik@grimler.se;
 h=from:subject:message-id; bh=xwH6YmOXVKqOJiqwLxoOg8guly1cij24QnDxNIjaT7M=;
 b=owEBbQGS/pANAwAKAbAHbkkLcWFrAcsmYgBrFnBKL1dYxZs5pYozHGa+w8Pk7MXT1tAWUPiM8
 nIHOpPJCiWJATMEAAEKAB0WIQQsfymul4kfZBmp4s2wB25JC3FhawUCaxZwSgAKCRCwB25JC3Fh
 a6aDB/9MHJm9uumhNetzV7DpiKWmh3hbasLlWO8SIsphBkzjVJkArYa6smHt1SflJJh4VAQ9VFe
 dkQlg4fYAkM8Zu3N7xMi9Z+A0JYPDdMJQjfaIB9b0aPh46gO9pS/sjDvEpLw4x77xpejJFwbl4C
 O8fCfuwt6GXjVF23jjjNnSJwuKc9kLp13S3LxAN+J4Dzx8SYE2GqjCUqb0yCXQ1S6EMuPeW6Cum
 Lf3BU1G4KDjspG5nAc9HMZNSbAr4KcBLP8laL0Z+uAvJDA0cb0YB5KicpUQ45ebjlDfPtMVKtuS
 H53vvRXC7P9Wbw8ejjIN7dJbEuhli+QWy8bQWPAmNcFw7UjW
X-Developer-Key: i=henrik@grimler.se; a=openpgp;
 fpr=2C7F29AE97891F6419A9E2CDB0076E490B71616B
X-ClientProxiedBy: OS6P279CA0039.NORP279.PROD.OUTLOOK.COM
 (2603:10a6:e10:32::16) To PR3PR02MB6107.eurprd02.prod.outlook.com
 (2603:10a6:102:69::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: PR3PR02MB6107:EE_|DB9PR02MB7100:EE_
X-MS-PublicTrafficType: Email
client-request-id: d9661e61-f97c-46ce-a6e7-ef263ece9220
request-id: c4561863-d88e-4641-309b-08df543d77bc
X-MS-Office365-Filtering-Correlation-Id: c4561863-d88e-4641-309b-08df543d77bc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|23010399003|366016|1800799024|376014|10067099003|56012099006|261021123027099003|261021121427099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: 3J4sgXvpCPkV/cV6Q4DPP9jWpmS5ZAziOpQ8QgtmahsP0EcdYqRflCsmvgXn9OWPCcdGWoqJm5pT4iibyL5ypSGrU0SwMPkrdvB71MEHAMydHj8i3r3p+Vob7dp/QwJsiwctFi9b/GbGE9TBx0c202Hwp9+RKXXurW9Nnu4oRvLHwZvhv/wrEbNxJXsx5UwI1afmHWs633MYZllYqDhhQ80qu66ld2dYIBa9aPsUYaPoamUis680jRKPZBMTd4ILXMPJliSV6TSos5F/KYekc5+FfItBgb9dK8t+m7/ZAeEO5L1JGGUyICOv9YuH+T6z3z3uAkrEoO8Ipj0282zCxvrRIG2VkqUAQpsAJ/Daq6YGzPg2143JqtIpFPdMePc2vw+rxcymx225SFFDcEZUV75ie/pnF9iuWJTn4RWmPt+zDYdQgi3GNGZA0kgw/656UxEhptv9zsEgdqxKmtSpoQ/iuAMoCOvOfHKeZGiTainh5lLb/KrFUpOJKkyyaWV19zR+bPkPbd0Y2B4+uhXWxPGX5NtJjzlDxBgVcUInYAoxjC2U5kzWo8idw/whieQmCixQGBWA5QhwNbHRlEVwL8oBNchNlDHRCxoTU8cU3JmIVKom3BJ2qg7Qlln/vnC9Bf4SlssrQSDfb6GAZppZsvx+Xb9h2p42tUbZozrzFkk=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(1800799024)(376014)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cXowbFg4T0N1cDBRNEhNSEQ0NEQxUFY2NUpsWGhqb1FjRkQzdjF5RUNZV2Nt?=
 =?utf-8?B?NGNjZldIeTFUVnhRbU12R2pnWFRZNnRxdDlubmxaVk5tSTJXWisrUjJUTlAr?=
 =?utf-8?B?dlZOQTdQZ3J1ZjF5OVlEd0VHZFljN01SOWFZYjZoS0NjSFU3Mk9od09neGdO?=
 =?utf-8?B?MHRma0RURllKbGNLOXVueHN1ZEhzcmY1OGVFVDVlWGxSN1dwem1VeFhzK0xt?=
 =?utf-8?B?bDhWV1dITkErVXdUczJTbXdlQzdqdlFvS0Q1VDVZZXgyM3BabUJNS3c4UHJX?=
 =?utf-8?B?dGI5b0pFZDhYcXg3enNLa0s3VmNRZHhWNzVtSTFtYVZCOXk2WUc3L2Nld0lh?=
 =?utf-8?B?VGlNOUl1VFZDNjBrRU81anROMjdNcWZhZlU0NEdiOEdwNll1Tyt1WGVtVlh2?=
 =?utf-8?B?U2l2YUZqakk5bEVhVjlSL1I3Z1dLOTBhZHVzVVZhVFYwM1dqV0pqcnIrcWNz?=
 =?utf-8?B?bkZqSkNGTmRQbUVuY09HaGxjRzhnSlF4eTltWHhobWUvckdESGRYaGxXNnBo?=
 =?utf-8?B?Y0dWbDFmR0txNkdhWEZyajRSd3p0Y1c0UmJ0RkNYVTZ5TEZiNmJKbnF3OURy?=
 =?utf-8?B?WGpqVk9kQ1pqNjRxTmc5ZkcxT1JCak1temtlNTBHNE1Oc1BwMWdRUUZOVU5v?=
 =?utf-8?B?T2xENUREU0pOWXRQWW92c005NnVYbEVBWG83Ny9vdHo2K2pnTHJlTy9tZTRx?=
 =?utf-8?B?eHhXSFlQejlXRmpaNjFPd1IrdmFGRTgrVTY3L1J2RXR3WXl3b3R2Uy82TjJ4?=
 =?utf-8?B?RUY4YUVEa3M2NFJWZmxlK0dyRkhJRVhRTWVFWlpoOTlVMEJCWHVobEtPdTFq?=
 =?utf-8?B?b3ZGdDdXMWFIK2JYYlpCMzAwalZWRHRKSkZSS0tUZENLOWZLWnhOVURZSnFG?=
 =?utf-8?B?dmpjSVJHMTMrNVRTQnlqMzZKajJDS3IwTVFZZFc2ZFA2dnIwU3hJUENQZGUv?=
 =?utf-8?B?VU1leS9nQkF2SGZqZm5NSjZ1aGQrR2dqVmhZYWJqV3NQOC9NajBKcEVUeXFN?=
 =?utf-8?B?N3Z3ZEgrVU95dGZ3R0Y1ZzJ4Yk45eFRLemtLa1RRb2JGakJWVU9ES1YzTitw?=
 =?utf-8?B?MkQvQ09EVy93OGdmT0dQTE1aMzJ5a2dkWXVQRnhpSWZJSm43bGdtUVJjbVd1?=
 =?utf-8?B?RVNMNHlYQTFQYjdZWjFEc2J2cWlnRnpTWmRwUkFnU1VRcU5iS29wWFdYbUMx?=
 =?utf-8?B?dFR1RzlyZFlNenhsYzZDd213MTYyS0I4U1pudjN5TUl3S0hWWDN0ZkNMakFK?=
 =?utf-8?B?SVU2QVRyWTVzUFlMMWRJbXFPVnFzMjhocjFVa2pnZGsvSENkNU9BMW1ZWVBB?=
 =?utf-8?B?THRXR3h4K0tqbHpkTzB5WW1xaE9mejRTeWk1NEk5b3pUeG5qUXNkbkVyNThi?=
 =?utf-8?B?Q3FlQW81RC9IWk1WUXVKNWdvSVlvbTE2WUlNQ1VBYldsbUJuZGhlZkVDSkN4?=
 =?utf-8?B?ZE9KOXMyNEhVRVhRUkw0RTdFYVRUTUpQQXU0L0d1ZGVLQWhDbU96VTQvcEtX?=
 =?utf-8?B?OS9HU0Z5M3FVejhpVTRNMEZmeTIwYllaWHRFbU9RYmlacUo4cytnMklCa2pQ?=
 =?utf-8?B?OWFTQ0tCdUNneGRFRlE5V1EyZEo3eTZYTDJPL3Ztc1pURHgvVFV2RTZTZkNI?=
 =?utf-8?B?ZGpWYkFtZTVrcnY5RDFEaTN3ZGRUaHRkSkZVNXh2WG1zL2wvWHl5U3M5WURB?=
 =?utf-8?B?RDlYVjN6Z1orN01MSWNBVVp5VkhjN1g0N0MwYTlvZHhVaFNkLzBiOUZVdy9Q?=
 =?utf-8?B?VW9RUzM1Skd1VmEyRk81N3dEclk0RjdzaTVmTlQyTE4vNS8zeElhcUQ5Qnho?=
 =?utf-8?B?clh2cFRSdDBpZFo5V1RzeTl4cXpMVFQyMEpOWi9FSlBrWjhadUpWNnJ5YnpF?=
 =?utf-8?B?TjFxSWsrdlhkbmhwMDRWNnNnRjdwUjl3VWtnM1VqNTZEWEtTOXBnWm02VTJh?=
 =?utf-8?B?YUNQVmZ0RWQ1cUdQY0x5K28zdVhyak0vL3d6amtyMFR5dTdmcjFNRXNDTjRK?=
 =?utf-8?B?Zk5pWkliR3hZZzZ5Vmg5SFlnSUJuVDV6MWg5aitvZVowVWNJRHplRXU2UStW?=
 =?utf-8?B?V09pY0tXclBKekxud21iZTdRdm9vb3IyTzF4NHYwc3I0QjUyNktpMm91Tk5z?=
 =?utf-8?B?R0tBRUczVkF1RWpYdk1RVlRONk4vMkdQbnU1dEpiUkg4bTFnbXhKOFdKVVBo?=
 =?utf-8?B?WlNPeFhRcHlLMzVZdTFpTjk3LzJxYXZabldEdEo3UTZReHJqcWM2MzUyR1JJ?=
 =?utf-8?B?eHp2VWYrL2tPWmR6VVZmMzNpTW9IY1YrUkNGejBrT3BJY2J3enhXRU9SdEdI?=
 =?utf-8?B?RHJiSS9mSzdTMi93OXRkaXF5SkNxa1RrV2dZbHpjaWlTRzlhZkFGQT09?=
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c4561863-d88e-4641-309b-08df543d77bc
X-MS-Exchange-CrossTenant-AuthSource: PR3PR02MB6107.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 08:38:29.0843
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +BvzhxSw6WfF0SGj4reU37XzLa3FwzWGL4LK6YpsLwBzzDYAB3DqaecGwJ6ljoR+EB1blcMKLDhBcBYAAzpS5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR02MB7100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_003833_378030_8B74E294 
X-CRM114-Status: UNSURE (   8.90  )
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

Multiline properties should be aligned to the first " or <. Fixes
warnings from dt-check-style in strict mode like:

  samsung/exynos3250-monk.dts:210: [continuation-alignment] continuation should align to column 46 (to < or ")

Signed-off-by: Henrik Grimler <henrik.grimler@axis.com>
---
 arch/arm/boot/dts/samsung/exynos3250-monk.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/samsung/exynos3250-monk.dts b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
index d59ed46614bd..8367e7a8e042 100644
--- a/arch/arm/boot/dts/samsung/exynos3250-monk.dts
+++ b/arch/arm/boot/dts/samsung/exynos3250-monk.dts
@@ -207,7 +207,7 @@ s2mps14_osc: clocks {
 			compatible = "samsung,s2mps14-clk";
 			#clock-cells = <1>;
 			clock-output-names = "s2mps14_ap", "unused",
-				"s2mps14_bt";
+					     "s2mps14_bt";
 		};
 
 		regulators {

-- 
2.43.0


