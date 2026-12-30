Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0857606A683
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 09:39:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4e4mqBxK;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=kTIEb0Re
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XbWH8Fo319iMuQDwbeeT0454coUyKl9j5XTx78yd2Pg=; b=4e4mqBxKkM81qP7QGv1YQ3Blkq
	dCTvsv45Ox5Lu7KYV8CPnYV2jxIFCwlmrZTO0aLLa22noU1ehXC0EHhVppKS4waKxru5o1aMbIYlD
	B7FCfzF8scZFFEhc0ndrAxS9r+nVbrFIP8hon4esy3y0J6cIoDG4TUxzE9N1qiCw9V8cWpADGW479
	/K8Y5vjzuK93CBM93wFMD/jb/97M38LP8zm23AsWOMqSEN1y6aLakls/BfTMVRUTzcsirHkc387ot
	fmALw8CCKvAf68ajlZh4bDGTWprubodikbZqFyAJzMEtYUldkHE2KqDgXwf3fHzSGA1M3nwZAUfvP
	5MwnQ4tA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiq9m-00000005M2s-339q;
	Wed, 30 Dec 2026 09:39:42 +0000
Received: from mail-centralusazolkn190100000.outbound.protection.outlook.com ([2a01:111:f403:d107::] helo=DM1PR04CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiq9k-00000005M2U-1OzJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 09:39:41 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L5OdRDmm6xwd2qXTkndhTYq9e3lEnH9sS8rw5XV5XYxPYrlwzNSguXjbFDFwIpRaOx+QSAzpyB6VhMWht8ujA3tpPikg/oaiXX2JlBdMKsV665OtKKJuYJrYR7tzj4fYu6U6/oRXIBTsSeGE4APQqbRJeh6wSqXAtcYDvhGH7JD0SKuvYGfRMfCxkcaBCMV4sxQo6df3PY3wf0RePvBiOU9UNs/bXSvYRhcEV79/k1LEIvHTtswd380SdNJ2jfQ0VHqj8yTaKoZ4RMw2O+J889AKmB2aV5y5wIynoQcZnChGqsBQCIctxd/NftCCP8TRfTw0mvfhBZKdcZNn3SMCZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XbWH8Fo319iMuQDwbeeT0454coUyKl9j5XTx78yd2Pg=;
 b=C31RwGFiQ9uLMrl7JHBjFwlDnNXr3IQGxyHBD/KWMwWgMoDSBYp5Y8udIK0Ygcs50+KW+SqcuMickuG4yi7Gqxy30zxqjp0294chKgQuzVWYF9haRy77dWqRu/XHbLhAH4dvdJX/U/CdPNSYuXRuc9KWYHDw69jlFxJTJDOtG5BNUygIIyVAK3DN/Agotm1oKT8P8WaDL8I49nEnNV7+/FEk6BN22Or8MzmCfA+TKW+pul14Cg+dx9aryPvjHFXc+ze8C1ZD/oPHwaG5ruca/kxdIITI8nKe0esgCIKyKTjEDNjhrGG7PYEt2eee5iZPnqE/WIEn/geqKdXmvgFkJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XbWH8Fo319iMuQDwbeeT0454coUyKl9j5XTx78yd2Pg=;
 b=kTIEb0Re1aT7BQRZKsj1DJTy67ttmCJV+tkrawFdoH/OIBfou+vYdK8FTmJDKl2CMMpPbMhnucQ5rO0neajACRtZMWxRuQhRJXZ9Roqy/M23aONX7faLKejEo3DdUZzM7NHFSrrQqSbNYIMzsN9XIWmVK0P+RTqT52kdvMVTggMR03KrvrhCQ0inaxk7FWHBwS0q4jkRG8roRVeqEYP3hN1LsWMlABdrV6TFQizvIRFzXXFEG59nv5YPG5V+TrvpZ9DqmA5otbS8wUhMC0FPTsXNaGbDiJttXS/ofQ7+giRjRzLMj//wc588CRAN/RiRWDCSeoqs2GPASI3OXQArqg==
Received: from CY8PR19MB7009.namprd19.prod.outlook.com (2603:10b6:930:5b::17)
 by DS7PR19MB5949.namprd19.prod.outlook.com (2603:10b6:8:7c::5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.8; Wed, 30 Dec 2026 09:39:36 +0000
Received: from CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb]) by CY8PR19MB7009.namprd19.prod.outlook.com
 ([fe80::905f:ec34:5f65:aaeb%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 09:39:36 +0000
From: Wei Li <liwei1412@hotmail.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Leo Yan <leo.yan@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	liwei391@huawei.com
Subject: [PATCH] coresight: cpu-debug: Do not send the trailing NUL to userspace
Date: Wed, 30 Dec 2026 17:39:05 +0800
Message-ID: <CY8PR19MB7009708B766B77BAB3AD9962B720A@CY8PR19MB7009.namprd19.prod.outlook.com>
X-Mailer: git-send-email 2.55.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TP0P295CA0021.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:910:5::12) To CY8PR19MB7009.namprd19.prod.outlook.com
 (2603:10b6:930:5b::17)
X-Microsoft-Original-Message-ID: <20261230093905.2420677-1-liwei1412@hotmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY8PR19MB7009:EE_|DS7PR19MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 8968e61f-a886-4ec7-115f-08df6658d092
X-Microsoft-Antispam: BCL:0;ARA:14566002|15080799012|41001999006|260925184616899003|25010399006|25031999004|23021999003|5062599005|5072599009|55001999006|24021099003|261223233016899003|8060799015|8022599003|19110799012|3412199025|26104999009|440099028|3071699003;
X-Microsoft-Antispam-Message-Info: =?us-ascii?Q?oUvRpKwOvbvvDj6Y2GggPDsmR3y3o4PGXwnqd9pNVDM/vH7ETd/3hX6fE57s?=
 =?us-ascii?Q?7qGoEaoCJn68WGmB4zxN813rO9Dw9xhTge+EkxHG/Q1gaSHJjsGqJ2ElAZcY?=
 =?us-ascii?Q?dmqLOtFSO8+KskeFkn39OBKx6r2ezvFwDdQB2DVYzW0hbUUZ9N9324Pu8ulb?=
 =?us-ascii?Q?ZqWax8/ljRQrrshDolSWksecqbmST/6JBp7E/3zN8CezaJbIN6IWmQ0q68R5?=
 =?us-ascii?Q?7DBCTxUJyajD3wBuOUwMYB7F6qCz72TCYfVhp47/UsBr7DMkl0RJlGpUEqag?=
 =?us-ascii?Q?BTFbi/6Lm2Cac8nbQ85ruLOpZNjBmBQEaXBc3WztWu9dieiTo8sW5x5Z1sTA?=
 =?us-ascii?Q?IY20NBiM9B9PKBSiY8eLUR6BFJ5bZ13gOtR+iSwRUoC9FeTYslMLilhdHdcl?=
 =?us-ascii?Q?jzEUCASP2szNpvPtTKjYa/+T4fyWUnyoG9hzm3vNm+bnUY2kh9eruGISt2rK?=
 =?us-ascii?Q?7SdKl5AUp6uigXd/dAHHQ6JhygN3XnKwp4TS49EanUmqzdHEQKGwCf+4VTud?=
 =?us-ascii?Q?DerYHmlj7EYDlWUsKDrUvWA3bnOx35VIY1UQDwbM077ZBprbrUjkohAcwCNg?=
 =?us-ascii?Q?/aQecFLWqG11Z0vwSHG7Od1mzlQAbrUh78GvbZAikEIlbDMaZa7mvF8FiXmC?=
 =?us-ascii?Q?S7tmxFJQOGmcWSC1TLpwL+CN79K18/Pm+vTdPhq/SbOSakavt62c43GAh6bQ?=
 =?us-ascii?Q?iBHxVOe2ulxxzr3HxkYXvt/Uj4dw+oX7WCDFHV9r6+F1ZtHxmfMiZNF8Al/Q?=
 =?us-ascii?Q?lhPTDb6qU8X94+DWTPQhOF86KJeXXGwTayXyRjbTZKIfGi9XLiw3utrjCArl?=
 =?us-ascii?Q?BpJ+x0eMiQKRYZoKD5e3fQD264axi+phr69xXZ6euxaAseR5As9qtSV24R+k?=
 =?us-ascii?Q?SYpgmVJqv93apUShIO1a5NvhA63tD7cg8oXTptwoVHleKLliirpIUGGe8X8N?=
 =?us-ascii?Q?uW4mQF1OsF+QeWjv375XjeDWq0ckoR5CWCTkwMkG4dZ0gSexlnKclDwK3WpY?=
 =?us-ascii?Q?Q5AN07plxXIVXhdIoqq2fVUG6PhqNObf9MF02S0keAaLAkg=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?acoFP4zzGAzjYHVQI+h3E5k+H6djsgQZXtJmBdMOrVBx4jsu2i4h9msDIdW4?=
 =?us-ascii?Q?LkF+ve6AQjT2ipVhONyfvsiGHJK4ByE0YMKxOB74vGq1VMy51pwsGQSxsGSg?=
 =?us-ascii?Q?JVD8bTUw7X14R8vsyrvFqxzUkVrt4yivZSgr8u0sWXTi1tdE53DhHRB7OFpL?=
 =?us-ascii?Q?B2yhJDgAViCyZHIS1hM4+Lr4O66fiWWyfnQK6ImbtxQ4JxPbayVmJCwgoE6T?=
 =?us-ascii?Q?LfLIaJ7OKPEA7LF7ZSWIX1Syfvda2EMwQpnhCKv/z6RgUeYQ/byQ1atKuEjJ?=
 =?us-ascii?Q?tx1rtieFrwC94aTEWpcwbKsorqT3+m9Rsfrsl1EVKhCf89S/6IfRxvccSFy+?=
 =?us-ascii?Q?KTm8T3VnmxTkVHmGwMrC8PUs0R+aS15Cnlat58Tj7GGWAFMS/xuhuydfkq8o?=
 =?us-ascii?Q?WZLZD9oaVkT4IrFGgsyW0lWOcfVzSw/8NCZlkNEVj3BnwYPUJuDeYabuR9SZ?=
 =?us-ascii?Q?Gze/+EQ1cV1ljd9ojh2L+5ve33Qg0ffIU4V8JmuPnMOZqufQMmxTEHVcok0F?=
 =?us-ascii?Q?3yH21VWnuL9TWB+67LsFr/kn/GJKsZH3FIKK0VPspq5dKjDWP9G/90WzQGVv?=
 =?us-ascii?Q?Db43jeN2TLjjVoFBuASQ5V/wzL83K5y+hANik3lwrAMKcHA+36I5wmdiZVjk?=
 =?us-ascii?Q?xYnn3iWX7XuqlLFEnDEx+SqpUItOei0qZAIgUGCBFf3FWBE9hBP4HfMdb9/7?=
 =?us-ascii?Q?yMzfwCMYxnOIJMoH5Zx8df6bXnr0VXahdcxIFiXtbxgKdW61vl1KS5z+HXEO?=
 =?us-ascii?Q?wz1nVF2TV6bHtPiRuJArIOSt+XPwxsLQzAjf5q2/49Jaczjihe2LOmhNmX0l?=
 =?us-ascii?Q?uGR8O6Vr1FyiCwrTMwCUvBsOshZ0Lgo8QmUxB01GzXan/jmZcIMrRdxkc4na?=
 =?us-ascii?Q?uKr5g70XuGfMbcHL9RyeycMe2UkEX3axwaBlfgo2psp6tcld6/tM7f38r1hV?=
 =?us-ascii?Q?LAhxhhfzg5z2awcRJsD2fqeyDN3BrUsxpSqM2wbI02Ik2L9Ppj8Y46EXXUmd?=
 =?us-ascii?Q?LNkPDT4LVaUNdLVRLID1LYIiZ+5ulzSz9aMdBgC+OQFNeRwDWb69c5EQRTKR?=
 =?us-ascii?Q?dWjQHZGgoCieApqznid4WWP6kLsWhkCFPOit4xrOWLk7lwlbfgcGjoO6Pn61?=
 =?us-ascii?Q?qMudcfF//Sf182Yzu7nt1usK0FrUJfSJ4NzmDQemU+QmhxTySAS46t6QcrDU?=
 =?us-ascii?Q?iXlIvKz9rzlDjq8WcMBtQM4AxC8R4KZpMvzkmAOjQbG16H0nan8Mlnn6r19O?=
 =?us-ascii?Q?yAck9CtNMSsshsRVBztWVFCyc3WsN1c9ehBFeveuhVK44ECS6uxENhe+F1xD?=
 =?us-ascii?Q?GFil7jigwGL5gSgQGjnQxGWZOuZriHAV46bg0T2BrL4VJZ6bWcNLTy8khLug?=
 =?us-ascii?Q?xa/yC7NNVXuOVb1PoJrVH2Heeznl?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-990eb.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: 8968e61f-a886-4ec7-115f-08df6658d092
X-MS-Exchange-CrossTenant-AuthSource: CY8PR19MB7009.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:39:35.9265
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB5949
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_013940_386070_BEDB77DD 
X-CRM114-Status: GOOD (  11.24  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Wei Li <liwei391@huawei.com>

simple_read_from_buffer() is called with sizeof(buf) as the data
size, but snprintf() fills buf with only the value, a newline and
the NUL terminator. The terminator ends up in the user buffer.

Use strlen(buf) as the data size.

Fixes: 2227b7c74634 ("coresight: add support for CPU debug module")
Signed-off-by: Wei Li <liwei391@huawei.com>
---
 drivers/hwtracing/coresight/coresight-cpu-debug.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwtracing/coresight/coresight-cpu-debug.c b/drivers/hwtracing/coresight/coresight-cpu-debug.c
index a5e688da638b..d9704f9c8cad 100644
--- a/drivers/hwtracing/coresight/coresight-cpu-debug.c
+++ b/drivers/hwtracing/coresight/coresight-cpu-debug.c
@@ -514,7 +514,7 @@ static ssize_t debug_func_knob_read(struct file *f,
 	snprintf(buf, sizeof(buf), "%d\n", debug_enable);
 	mutex_unlock(&debug_lock);
 
-	ret = simple_read_from_buffer(ubuf, count, ppos, buf, sizeof(buf));
+	ret = simple_read_from_buffer(ubuf, count, ppos, buf, strlen(buf));
 	return ret;
 }
 
-- 
2.55.0


