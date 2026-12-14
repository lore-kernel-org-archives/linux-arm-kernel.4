Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000BC606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 17:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QmB5/ieZ;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aeQK/uc7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:
	Content-Type:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=; b=QmB5/ieZouQBLyW03Eyq6J3yr7
	d/mFHktbHCTBYNzwxBsgINqeB8B8dQ0NkICTTBszxHpocFTsV75tmfNKCYokZPkbs4hvCYqCR8IvC
	/HvB2jcektZ2wWC5kXyf3/TPoDYX52pexJ1y15KAwKwY7zDbhC2viTlUH8UvzNfz7+wwn0JYljvzX
	o5gv250Wevi6gXwekAHY8nV4CDnqN66J+Y0wkapGDcQ2Iju2moevxnHr/WPljY3Rn8li163OHHSfB
	nOJKj/5ggdkr5UoMJkS1AOqzbZVAOR+DzRErCfzIqFdi+l0dqkYFQLxNhX5IMLk6Up0kNhTcQePvz
	NLOxF/Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAAD-00000008QB0-0pBM;
	Mon, 14 Dec 2026 17:48:41 +0000
Received: from mail-westeuropeazlp170100001.outbound.protection.outlook.com ([2a01:111:f403:c201::1] helo=AM0PR83CU005.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdAAA-00000008QAR-2QOP
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 17:48:39 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D0z0wvvkoLaekCot2CYhEDnpnHOay7Xkc7QSYbWhA9x+CmgY4RVM9gS//CNc6+B+Z7fI0evS2e/6mSzEQoWlptRYhity7bWzbJpmb7RkHa3g9Ogg/7fj029YHMScJGCFrJ04XXfLEbUA8vtfeHClExDnnuqCeDbvedUlIYFm30CXv9vEpZ0Rs51A47ZhYItqRCoqDZg+LLN/uIeQEqllUxqKzCYPOv1IXBEYWy7kGiYq9rxddukpVJWQJ+UBIOzQrU+2JMhTOgemA/a1DmZ56qFyFihvziqrGK/+qr7e8/pX+rOnGB4tG6gUCgggp/KN4WQ7HY7fFHw6GzWK5ygw5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=;
 b=JLf6KVOAS45xeHbSOpWJUEomLZERifThZ70wQRsQCOrA81BVsaSCpo+S0Qrm7T6keTrrmAnnsn31Q0A2HpVWyD2KIqU5sSJF8GKbHqDhfvJmmIoWs5ISQM7zgIDTRlASkIotphvWSNG6Jj+ZzZBlMpKtyNiL4evsIR7FSjargdTyEdin6nkiYfT5Uy5fasmAtHblW8YusvEy6w5KsJCjK4GNdfgT8Jt8lBze24qjWt5JXGEMM0wsG8k/2jri7d7y34NYNZNodYX3rzgnD15eZcTRPEOsLF8Z082Do/D2F1oKn8ArqtRpo91wwN25XBnkoOADUmPOO5lE1dl5+U+4oQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d8K4yASvk2IS4pN/ebh3/m/w0yNBRsL2uYpzlnXFPg4=;
 b=aeQK/uc7AWiqXH8CO8gCUEYBHMo1nc12XiVCoEaxnlHxfD9Ul10M7Gorrqi6KEv6PYXCU9JjsNu/3KeI8yZjZEoGNdOeoQxoFH2NwJZROF5Mgnbe7P34gn/9LGYu//Ji9LO04FqGF8N8hUjysNYJc/vRxMhFjWsBnYXlM5R3/wZwW6wXAMO8WwpT1+ua9jZGKzBWgadsa+Ow0qcbpcDBacJZ/pq8xwhFpo3fNAbt8FWlk0XgvcWPMOmMH2Cq5kXKkCxIMUui2BCpHdaUbIisEU5p0XVYIDSpR4iidInFguW/HF8Fys7Li3dRqiPCw0lmWDMs4JtM1TsUOWeJY83dMQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8570.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:48:34 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:48:33 +0000
Date: Mon, 14 Dec 2026 11:48:27 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-arm-kernel@lists.infradead.org, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 5/9] dmaengine: arm-dma350: Query dma_cookie_status()
 under vc.lock in d350_tx_status()
Message-ID: <ayAr64b59oDSGx1V@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-6-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-6-lee@kernel.org>
X-ClientProxiedBy: CPH0EPF000005EC.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::636) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8570:EE_
X-MS-PublicTrafficType: Email
client-request-id: 97126ff8-147e-4faf-bb69-9f6af90c2211
request-id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Office365-Filtering-Correlation-Id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|7416014|19092799006|1800799024|23010399003|366016|56012099006|11063799006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|261021123027099003|261021121427099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Tjfmmx5PJxPlwVqIe2o1rmvwPhZZ8ERK/3FWx3SagbFqyBq79Ir1n70kgMvGPmtogzu8OzEuoEi4uHFq/ZRs2MYOPORosxZV+WGWTk6z4uwDJEU3ckLCQFORqUCJ33r3OD6d4g5rBFV1XVzKWLPF1dwvwHRLgZoERpssNSzZ36mSSt9a0+K4EQoKHAk4BFKCGMz9bZHLpXlx9fi7Z03ilH4QpBykHfk5oLdpNSPc5urdkfQLQh3ojEV+ps9iOO42jB7rG1WnMqE2cQKKczrcELWzdDgzMKsRvF8rsDoiC75iHlV7D/+C3gj2Vkh07bdHPfhaujZAZYiIovPf4oegz115v0KTnofcr8joIHh1DrtC45/tZF1GnvFMcxXWULOWC0u0kK84BnASSyqTLPFBlameYYtduQCUe3ZqHgH3dLp7MLsWVWco+5Nke3xChjWHfsMz+ZYNh8lqls484AvBvOnJTU6SBQHCbj+4BlXadWc6FrU5I1C1DRCXCnavijr4iqsZCx3jLbVm8WV8IJGP9cCK/W0jojwZqcRK0Xd7M39c1gke6Ecq1l9+wC5nrOchqSCub/eR5PloUGti1g1SXb79lEJpMiSE0t9IMBcHNFs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(1800799024)(23010399003)(366016)(56012099006)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021123027099003)(261021121427099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?2eMV+z0XUmzDE1Gn1XDxnvUQYN3xg1fvUiYbVqIsjDYgsaqrvi+ZXqIzLJ5b?=
 =?us-ascii?Q?TBsYbOCN5JY3GlL6aMSbXIpK3JfuqahrszAVC207z188AFh6kyskw6dOFRtR?=
 =?us-ascii?Q?9PWRdwykEdKjJnTaIhuamrW0cQkOcpiMoqWIKk3wCWDQUCANMPm0x/6Ote7N?=
 =?us-ascii?Q?mGZf2IodG5oiQtRIH5UZ2pCROiUNPlVh7oMU0TlZlqhoJ5aGYvQCIzifGHkC?=
 =?us-ascii?Q?m21wuU8jYtE3+09ht98v9kA/wqiJFVH03R9Mrzopw0aaXgqpnctgIsoq7Ekz?=
 =?us-ascii?Q?rMoRS849sKdjmx7GHNDCvPWC9KuySMBabb1um2qXFxV0y9YFpkW00fQpDUZB?=
 =?us-ascii?Q?58KbMMzF6YyxJlfEoyvig5UpDymW60zkzfV7cNlbagklyDelTHYoL0ty/krW?=
 =?us-ascii?Q?IAJ1kgRSUZDVN0oMSSwyB+yDEhoPjF+N2lhkFYXO8bg6mFwVftSbeh0qJqEN?=
 =?us-ascii?Q?izw+gm0nBIdT/ClXSSBd/9jjok3bpfqp5W6B0TqKe4It0NwZOcb9Lw/2601B?=
 =?us-ascii?Q?gxE21k1HRuwlYrB9cwb3h9ARmYn352vhzOKcdoXpxoyIQb61CtTsoSkAQdyn?=
 =?us-ascii?Q?kAoSMFd3AmDFJZ6TgtlaF8AzqUsciuQrwcNHeF7+N5fczvpm/lTVdNXEitc/?=
 =?us-ascii?Q?O75DOy+jJtt6tgLXreDlIom3ky3h40TjXXoRUlKkLnYyozy33vZ1wpW1SHUj?=
 =?us-ascii?Q?WXiRZRzX9U+zNSREwYx5FiRw4qleuAqZqGWslGiG0GujUsVt6Qfl06jejoDk?=
 =?us-ascii?Q?PaGY2gCWOqBjKorlP/1Yyf/lS/qj2BxVFzrAFqQ49WqlWjKq2v90AIR2vXpd?=
 =?us-ascii?Q?K8sIjNIGg+zSN3qtIFGtAbti4uuobCf6nw4hoYFyUm4BL2/ttQSrJcP7yxYX?=
 =?us-ascii?Q?RDxkje77rZUpKWlnU11CjZlZXp/TmOz7Lki5EuHwqLJJgqVxQxJozxB4olBx?=
 =?us-ascii?Q?EDwp6L/GMJ/mWQOnSinzGSfgyHa/brxcPrimo4Kj9vBxNyX/C9BKMe55QvT5?=
 =?us-ascii?Q?GzrpI4kHhwu8D8+sbmUiDyIqSPKnXZjTnBVmY1IYaJtkzAjC3NrJSO4o5fF9?=
 =?us-ascii?Q?pCIKOjrTkeDSL2bw5/CFxcG/D+BZd301t2qmTpOO2zht+a7naM5pIDH+raL4?=
 =?us-ascii?Q?eh7jwaEURan66nnCtDpjXYMjjraModfb4qKpyUph47V/I9vx29InZiHSM012?=
 =?us-ascii?Q?GzczgnFVxMcRyMjtIC5oLmHDI4W7HVPFPuAC8ckvZ4arY0l74I4ihHQjbkl0?=
 =?us-ascii?Q?iqv9u9vPIbwOEOO0Spd5dZimlIVYhhxJ9GCu9lGZYBSgEj0kdD7SELbOtoWh?=
 =?us-ascii?Q?ueStog6d9Ov4RvYz/415jTt2NOH9DlAe4z0e8dsgj6eQm9O9NEB2r6/L06CL?=
 =?us-ascii?Q?poIw4WFSKZeBPtlRuFjjZjiYDijen3w6rz/zlK0AJAXpr090XsGNuoCtL1kE?=
 =?us-ascii?Q?3UXokherpxjsZ/gFpCvt7Nfjy8cUaTf/n+uoP5rVJV6CgHAWS9IokWsdtVx1?=
 =?us-ascii?Q?xl3vPagCf24QBO5rpaMiIdYR6WTmxmAet6XqJS54omXYRKmKreKdOWFn8LyT?=
 =?us-ascii?Q?+pIscJ3ALMelzzcKHHiqbMqnnxKK69wdPqZKz5bTO4+1imNmnVn3sqLLNBaO?=
 =?us-ascii?Q?XSG+cB8fzmJQDrQOBDLcFYcGdHn0hurvQGwxjVnzT47/tWqsmFrADv7/ulU1?=
 =?us-ascii?Q?IlshczKnU6EPaeT4U1aRh7m8869hxz0UVtLL9av8gjQRm7diPb9nW6RhkOHq?=
 =?us-ascii?Q?rdqVYqTdseRY+nFy33//KsC3cTWyNWD+dAZAtnG9NmeqFoXocSVv?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4fc05068-4ef3-4e9f-c707-08df5a0a7902
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:48:33.8387
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: weRSWzbgWF7/l2cdiSwMQeou4Nnw4rscigLSeLWHibYdtRAEcl3h2E/ckAbfnosO+09LJFrZH/Xm+j4/R/iFJpzYRFI+GZ8fq/JJzymu3RZgUEfTfoPAIvJJG4gu+ibs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8570
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_094838_653684_B1471018 
X-CRM114-Status: GOOD (  14.51  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 04:54:45PM +0000, Lee Jones wrote:
> Calling dma_cookie_status() before acquiring dch->vc.lock in
> d350_tx_status() races with d350_irq() completing the active descriptor
> and starting the next queued transfer, causing d350_tx_status() to
> observe a stale DMA_IN_PROGRESS status and falsely return DMA_ERROR.
>
> Move the dma_cookie_status() call inside the dch->vc.lock critical
> section.
>
> Fixes: 5d099706449d ("dmaengine: Add Arm DMA-350 driver")
> Closes: https://sashiko.dev/#/bug/linux-524816d7-ed1c-4f2b-b4c3-65a7e8bb45a3
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v2 => v3:
>  - Rebase onto latest linux-next (no functional change)
>
>  drivers/dma/arm-dma350.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git a/drivers/dma/arm-dma350.c b/drivers/dma/arm-dma350.c
> index 9bef78c2df81..9166ad65ddff 100644
> --- a/drivers/dma/arm-dma350.c
> +++ b/drivers/dma/arm-dma350.c
> @@ -381,9 +381,8 @@ static enum dma_status d350_tx_status(struct dma_chan *chan, dma_cookie_t cookie
>  	unsigned long flags;
>  	u32 residue = 0;
>
> +	spin_lock_irqsave(&dch->vc.lock, flags);
>  	status = dma_cookie_status(chan, cookie, state);
> -
> -	spin_lock_irqsave(&dch->vc.lock, flags);
>  	if (cookie == dch->cookie) {
>  		status = dch->status;
>  		if (status == DMA_IN_PROGRESS || status == DMA_PAUSED)
> --
> 2.56.1.987.g2ec0ab4260-goog
>

