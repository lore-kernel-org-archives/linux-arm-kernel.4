Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9938606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 12:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1kZ9y+Xr;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=xcwEnrt/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HzIL2GrJyVwHrlgFuc9UZ+B+mKK+zfM2HgVTJGy4E4s=; b=1kZ9y+XraJl/h5Zo8+mULNTVH5
	2yqX9wmsfEYcS0izJsBElMuipPx9GF+/uMCOzrzhGK5rQzwLYdqIsCWg5UAkOuNd74wTfOatcz3e0
	9QGgXE6XJFlnPf4A4QKAklDre5UJY+fhC4DaTqgTfAJTftqw9lErqt35fDZcWzO8UdBakxQfV+R2D
	gJpkYu8All+HzddRmEXbsRIDX3dnhkqq/ztkTCbq3azZ8+BhN6IST+eLii85VPgxwLxWm9DgJPV+c
	sORUNBaa6MzotWbe4QuxE67nB2TmrovoqPl2IR9le2ioifT5B8PqhmzTO/vSYgLWqjNcFAJ+NN5RC
	uHKQT5Ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRhB-0000000AUdh-3wgL;
	Tue, 15 Dec 2026 12:31:53 +0000
Received: from mail-francesouthazlp170110003.outbound.protection.outlook.com ([2a01:111:f403:c207::3] helo=MRWPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRh9-0000000AUcm-19lB
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 12:31:52 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JKqLw0abIbhv6ZvyaLvGH2j1VvaW7eiw/o2TBHf3XeqSeqOS7Ksrh4dzWqU4bqBreVH+J8+LX7EOyGDANfKaIh5GW56pP6tsXV0qcqmXIkmeoiEZDsujnPJQrq1Q0nB2+RHMSdvxQiUlIsZP0ipk3VdyaEUUDBqQaTDm8M2AUnRjTL3oINYPG7//sVmasIRwSpJEQQt0TfXIuzFhjVd39SRZO0lmlBi7IZqVrJLWP8nthNF2uT0Lqhzg0MbNFrpdKXv0l2YfbUWLck+LvnI77mZd0TMrXL4DwZ1Yfi18kYtRlAdq9DjVXogWrhFE/Fmmn9n+iY/RWdeBd4s9n9X7fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HzIL2GrJyVwHrlgFuc9UZ+B+mKK+zfM2HgVTJGy4E4s=;
 b=w16YZALkGYX1KtrCsZEnBEO5XGT6ImV+F9xIeYkqaUtqE6qvLy2623OY5WK4ME4RzlLHbnmnIdG73FkJFz+6us6rHzblWA8iyBWBCSzgKpnuuxDtN1wymNPpT3XmCAeAd+YxDwDEoG7XN0ivHusmcEAjcdLJbs7cRWIr08mU3YqxjGemrs9TWL6fjWBrKqvTk6Q3vMytjnlriccurt/KPYAK6V5rzEdMSHeTKcj78hBQ/J+CGOWwjVD5HIWkJbq/ktgEeKojN2BZnSjo9knnGInkHwtK2Xefa3YMr0RxgBXUGnZUmT8iTlv85ll9x6w0iXJ+gfIhnWWF9CrSBShh+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HzIL2GrJyVwHrlgFuc9UZ+B+mKK+zfM2HgVTJGy4E4s=;
 b=xcwEnrt/7B7bFitZH2iOCUXITGfMoZg8EaMNTbybVuDmLxhyGSo0ZgUMSllf0xOn8RHDEt70/utXI+AKGmZcjmZQiMvoqxLsMJqecm02f7bjcL5Z+AjPzMjHL3ijH5Rzdq6+Cib/ZGSFmxMydXbZ6Kr4TYlyu5thSkNtNLJiAl598BtrEvuHxH9mRO/tUsOjVD0pLLxyjQLrj8Prz9QC23haqmQl8trHevIpRZVwA2EgjUUaLvx0zx0lxYQjpYRk9NW7P6CAYW9bdgL5Smh+czJsU8bGnJvhXPHG9p32CvcwW7zHbznpANg0GjmA33ECkCTWeABeS+wQwQR9pOb9Cg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16) by DB9PR04MB8124.eurprd04.prod.outlook.com with HTTP
 via P2P; Tue, 15 Dec 2026 12:31:44 +0000
Received: from AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de]) by AMBPR04MB021426.eurprd04.prod.outlook.com
 ([fe80::1cb3:7fae:cd68:6de%4]) with mapi id 15.21.0709.005; Tue, 15 Dec 2026
 12:31:44 +0000
Message-ID: <20d5ebe6-e0bb-4b54-87eb-7f829b98f6af@oss.nxp.com>
Date: Tue, 15 Dec 2026 14:31:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering every
 clock at boot
To: Brian Masney <masneyb@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
 Brian Masney <bmasney+clk@redhat.com>, Sudeep Holla
 <sudeep.holla@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
 Alberto Ruiz <aruizrui@redhat.com>, linux-arm-kernel@lists.infradead.org,
 Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
 linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
 Eric Chanudet <echanude@redhat.com>, Enric Balletbo <eballetb@redhat.com>,
 NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com> <axKlnR6Mz6wt-Edn@pluto>
 <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com> <axq565ZBTk5v5yhg@x1g10>
 <95f8c5e6-0f65-4a3d-992f-8a17f4e42f37@oss.nxp.com> <ayAN_djozRUDTSU_@x1g10>
Content-Language: en-GB
From: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
In-Reply-To: <ayAN_djozRUDTSU_@x1g10>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS4P189CA0021.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5db::12) To AMBPR04MB021426.eurprd04.prod.outlook.com
 (2603:10a6:20b:78c::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AMBPR04MB021426:EE_|DB9PR04MB8124:EE_
X-MS-PublicTrafficType: Email
client-request-id: 50373674-b388-42fd-bc3e-2057f3124f0d
request-id: a94b858a-633c-4f59-f9be-08df5aa760fd
X-MS-Office365-Filtering-Correlation-Id: a94b858a-633c-4f59-f9be-08df5aa760fd
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-LD-Processed: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|19092799006|7416014|376014|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0U+6MnlDzK5bTcwBJ9DBkuRO4Rc+X+ZRGnKWyXCWnLjwiakUeQaYoWtddzeHvPuf/nvV1L1rkL9No72jz44/pG4/I+3oPyvzXC8Z8ubrXggPogfOrvtmkiUje5S0mTYiRv0Y20/TJhji3UX4y8HftOlYw1obl/KeDqQz72ymAqv3TSYw+5ieLPdDyCMgBMVoGiVN3S/izs8vtEFvaEisil7VkzOV9g/TD5OHGMsmb+jICE1F8iyt5AnkMAjw2RTPQ6je0uNVoTUmyq8mEXR6B/fxG4P05txGcWqXb8F9Krv613szzu8bOaoPycb3miCshqtFtSUiT2lHaxuCyFkluU9wZ9pfTvJPC0oiOc17AnHEAcvfCAgycXdoWAZqFEEC9MFGzFyGgbn7PWdemjiJxujxzLlfZRgLg2D11oIjkxhYY2rsd1hs1eG+YUwndvbKFvB3zqs6efoijWcrjWrVvJ3BHPrGMdiO6YTYpkbS6wvcfpvVXqpwAmNKok5YyPaPmWflIdSj9r10uEySLPvgRwnnZDHVqMpqbsZW4qGT7UfALQZws0BvX5170v5e3iSlObvKa2IvvgC/5bOW7X+7UZ6qnS8K/g+7OnCdYwhnK2ek/bPYNRe6YRFPnwMsg+c1
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(7416014)(376014)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SkpZa04weFpBcEkwVEhTV1hRclpXNS9INTlkMWhaczVkZzI2MlRBaFdmenhw?=
 =?utf-8?B?Zm40RThHUlV3V0wwc1BUWGNkSjJFYW9kVnJaMHVkTUNIQVlnWTlRTGozSkFC?=
 =?utf-8?B?c0dYTnd2d25tak9CNUMwTjh1aEZCTkYyQjU5UTJPN1VzTnQxQkl1a3hIa21I?=
 =?utf-8?B?TG5VSW9BdTlNdjdZRlhtNjBoeFQrcDJlZlV1eVQ5djdJZnlSN1ZWMFl4amJ5?=
 =?utf-8?B?bk00TUdySjFpT0xDQWh6N3huMzgrV3VSVTZSWVV0MGNMOWZvcTZDZWRTS2hk?=
 =?utf-8?B?TTZhUmVCYitRb05NckpOTzl4OTNDMkxuMmdiYk1rTWcwTkhjcEwzdE91eS80?=
 =?utf-8?B?R1RsL2xrUWVJNWJEUXVlbnpHVEtnbS9xdHR6bTQ1UXV5U210U3JWRFEwRlJU?=
 =?utf-8?B?VVJpN1JNZ0VjczE0K1lBYnA3TDE0ME5DMVJQb2tIOU9PWXFjQkdia2tQcXZj?=
 =?utf-8?B?cTlvTmg2WjZlSTdBaFhQdGtEZGcxNXBKMXlIZDBLNzhBUTVrVHJkWTJJUlRU?=
 =?utf-8?B?TTd6NG91VHBTWU82d1R2bVkxSXVVVUlQNlIrcHl2ek1CMlZwNlBqVE83algx?=
 =?utf-8?B?RjBmOXBqZFEvdTZWMWJFdWIwTTJzMUxUVXcyd1RMREZzOFBpRjlMNGw4YWdh?=
 =?utf-8?B?RndqcjJQYTNKMkdGQkk5WjMvV1R4MCtPWk1DU2tnMFd1UDV3cEphdWlYd1Fv?=
 =?utf-8?B?NlZwbjU4TXhsYTRpOUR3WXh1ZkU0U09uM1Y0NWtFS21ucG82L0cyc2FUWlAy?=
 =?utf-8?B?b1c3ZlRpRkxnM2NvbklGVzNFamRTc0RvOThaeEN3TlJhamhuZ1JlVGRGSFpR?=
 =?utf-8?B?LzRFendpZEJNaVd3ZklCUzZKdnErTjVITXBaUmMvQktGZTBrUGFsWmlIUHZ0?=
 =?utf-8?B?QUYraUhsM1JiVWhHTFNxSzhkMU1XZ1VwekROSVplUXNkY3NXODRpWUgxUjVS?=
 =?utf-8?B?d0F0b1BPMTNXNTBIQXhrYWJ0VXlDckNTQzJDc3dUZ1pXS3Z6bEtPMTUvNFlx?=
 =?utf-8?B?WEVhczdaYjlwbEN4R3Y1VWhjRTlwSjRhamRxbytKMUtTdktQakdjQzVtbFgz?=
 =?utf-8?B?RUY4SkxlUEZLSFI4cElsQ3NTSFNsY28wbzZnazJxYldVdTU5dkNWdFozQzZN?=
 =?utf-8?B?eGRWNngyRjF4YjBsZmo1NitnbkhCRUpXdTJNbXZvSmI3T0luUytRbk9wdytm?=
 =?utf-8?B?eHhiRkNraWdZU1Z1QVV4ay9sS3llZ2hTVVEvQnZKSDExOVF6MkU1bEVuN3U5?=
 =?utf-8?B?QTluSVZnejN5Wk1ONkM0VEMvUFFmUTcvNkdkbUduN3l4RTJUTVl2aU1xeXd0?=
 =?utf-8?B?RVloWDMwc3AzTTk0RWYzbmhaOWZlY0pWdXpHclVWdXc0Rkk0UkNzRFVtWjUy?=
 =?utf-8?B?aWMwc2JERnk0bnBaOTJWVkE3OXFaZC9MYXJ5KytFSDlnTm9tY3VTT3lkeGpn?=
 =?utf-8?B?RjVJMHNHdFJWMXNjR3VheEh0dGduS2JzZGFTdHo4VFFHY09ReEVKQXFLRThz?=
 =?utf-8?B?WjB4VEYwNHhJQjNpdXhmTzJzc3hLSVFaaFVweDV3ekRBTnBDNVlqeGM0c2RF?=
 =?utf-8?B?SGtXU2VqRGhIYkVKK1V0elhPTHpuM0Frc3lsODNmUm9yUzJDTVl1aSszTUYx?=
 =?utf-8?B?L08yY0VBSTdTZUtBUnlINDUyMitrdWJEb2ZOcXhST3RDUDR5YkZVbktEVWxV?=
 =?utf-8?B?TmhxM3J0QlZOd295eDViV2t1SVZETG1BU2hZaUl0b3dTdEIxOFE4Mi9hbS8r?=
 =?utf-8?B?b2p0Y095eWRmdVFPWE5BenIyUVZKcUdOYnBUZzFJclVoYnRIR3d3bXhLdmg4?=
 =?utf-8?B?aXM1d3FHQXlRd3NNaitONEFpQUcwbklGblVVdUFiSGtXNFFRb25zS3MvMEZO?=
 =?utf-8?B?WW9jUnNEbEtiWFBNaDZwVUdNandNWEtaL3dJMjJiR1VxeXVxcVhIVVQycFoz?=
 =?utf-8?B?aDlKUkpxOE5CbmpxYXV1TWV5dWR0ZENUQlVaVm1XNklpRGV0TkkzZVQyaWhu?=
 =?utf-8?B?c3U3ZGpJdHY5OWJ0OGxQM0JacnJDYjFIVVBHVk5xMDdPdDYwZ1FWck92OS9y?=
 =?utf-8?B?blZQdW5HUHBORm9JYjJsa0tPa0RZNVBuSXNzR0RFUHRXSHZ1NlNjMmp2STE4?=
 =?utf-8?B?QnRTVVBjL0phUm1iSTZJblBKVUkzQS9kcTNMdExZOWFzYmszdUVTYk5qdkFp?=
 =?utf-8?B?YmhadDlMSWdLVDA5Z2hwQkkyaWRUY3JQYUNjbk56R2d6MXZrMjZ5Z2x1UWFX?=
 =?utf-8?B?Nk05NG0ybUFtcUlNeks2azFNUmJrTkNudDBWM0Y2MDZFb2RmVkJVVzlRMTBy?=
 =?utf-8?B?RUdMeXF5V0FVY2ZMNk96eXVjVVdqOVFIbFlUVk9BckxZREpHTG1vUVgvWjFP?=
 =?utf-8?Q?JqIId33pZ9vnzf0k=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a94b858a-633c-4f59-f9be-08df5aa760fd
X-MS-Exchange-CrossTenant-AuthSource: AMBPR04MB021426.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:31:44.4908
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8Ia+a+ekCAxLRt5XQvZdaAZKfPvoqmc7/p1ke2XLZLeTmcrKoJCpWhmgjnSqfuDXLo9oC2ACQIjh3yqyrwbr9MfGLKrvMzGTC8Aq+316BCQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR04MB8124
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043151_319354_07E2F7C8 
X-CRM114-Status: GOOD (  10.92  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

On 12/14/2026 5:40 PM, Brian Masney wrote:
> If you didn't have the clock ID issue, you'll still need to have a
> series of dts / dtsi / dtso files that describes each of the available
> variants. I suggest figure out how you'll do that first.
> 

Agreed, but with a stable ID space a variant only enables or disables
nodes, and one firmware serves all of them. With virtual IDs, each
variant also needs an ID header that matches the firmware's mapping
table. As Geert noted in [0], quoted by Peng in [1], any change in
partitioning may renumber all SCMI IDs, and since the partitioning is
chosen by users, the number of variants is open-ended. A DTB paired
with the wrong firmware would also silently control the wrong clocks.

That said, I think this is independent of the series. The ID scheme
decides which clocks the agent sees; the series decides which of them
Linux queries at boot. Even with a per-agent view, a partitioning is
shared by several boards, some nodes stay disabled and some drivers
are not built, yet every exposed clock still costs several SCMI
messages on each boot, on the probe critical path. As far as I can
tell, the specification does not require an agent to query all clocks
up front.

So, regardless of how the ID space is defined, would discovering and
registering only the clocks Linux references be acceptable in
principle?

Thanks also for the pointer to the sync_state series.

[0]
https://lore.kernel.org/arm-scmi/49bf6352-311b-47ac-bdbe-18785a5e7c8e@app.fastmail.com/T/#m120a0fd5535238a28be669b035ebb3801b515f38
[1] https://lore.kernel.org/all/axduz98%2F+xYxvP8p@shlinux89/

Thanks,
Ghennadi


