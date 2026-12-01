Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6392A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 01:28:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=phEDKsQs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AljQ84UW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NBg/t50U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6lMS8ZKc0URdlkZgliE3VsIYnm1q9y98zOLeXP2mkVw=; b=phEDKsQsOo29sE
	JAUPOaPK5cD6B+mL9HIpG/LztVkCiaTLA48rexEHHEr1eQWT3oRigYMDo0cPLEp1TwiedaMoHFs8k
	36WprH3UjI10aLD0wu/qQBImQjGp3RLFYWdxt9muJv0dwyxFvz9Vq5UuG5irLq/pDWR3ENzyIVI3A
	tdCTV2pSGMUXFG5RjneYOecIPe42SvdfLWXmf1a4hT4uNaOurF0NJdO5xMYgejPmJ+WTMdE4uXlIu
	Kpvw18D1dIw+khYpJE7TmCnp2fr4PcRgFsodfkhaIfBHzY8Qiodgr6wYKnjmHYFqW+HyJEfshlnzJ
	YyO/Ac0CSOuArUHQ03CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCfQ-00000006B8f-118Y;
	Tue, 01 Dec 2026 01:28:24 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCfH-00000006B79-022o
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 01:28:18 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10WnTv3847337
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 01:28:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6lMS8ZKc0URdlkZgliE3VsIYnm1q9y98zOLeXP2mkVw=; b=AljQ84UWv6bMoktI
	1zCtEFOlAFsluY2Zqz/prCUxPSowfabEoViW/Pkg/CbqjN34VZHaQJ+DKgVBhW+H
	yiwB3mIuKe/peRS3ge52/Rm+nLfWRtym7IlpYbyIMoIFk5WokcURfUzB5Hmod7Hn
	QvVTqmWmiftCbFf+1nuMsvp7PExUcKNDTCQpliiluSQVNbDU1CChFlLG+7Xkv1Qg
	9/YvI1KtZ89ynrCh4Io6iFRCzwcHpCWkM47fo5Y90outs35VKEZeyK4lITus+nCy
	N5ZpjH9fZoLgcyTPvnqYRfIbY4wvYh4qjxc2P2O0bLJA7Qs8Hx5mQgN9cWxqwzBl
	mAWdWQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9793ke70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 01:28:13 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0291cc0f2so141391665ad.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 17:28:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796088493; x=1796693293; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lMS8ZKc0URdlkZgliE3VsIYnm1q9y98zOLeXP2mkVw=;
        b=NBg/t50U80uzqTk1NsOrgibbKxSYvGj34YpNUqFG6oiNb0pCxUO6kbCoCgjKypUhW9
         g7/ILDbmzaT+yOcl97a9YjYszXLfcgMeHX8Ko6tnz6HOyffwfqgVQJ788UoGvN7n7eBV
         1wqVsUeh8YiwJUohalBIB1QBu1JCEGfrJyKow2LnJ6HLwEcnpWJ0LUJyNpRioCCECqeC
         lElgf43aqqvY1YodgySknNthO92TiWos4Sce2aIdDL7gwbuvikCgODG7qwgjssNZEm40
         BvbgKwwq59y7pcvdR3wh4Qv7cj47/lviqA4wsjjzOCljXNVJ17ayigR060pAy9xZk0PX
         EZ9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796088493; x=1796693293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lMS8ZKc0URdlkZgliE3VsIYnm1q9y98zOLeXP2mkVw=;
        b=PAwvi75qeWifxmoD4i6MVGb47W7D3Gl78HTW+u4Qd7hyz+I2TIMU3sBdBy2vwJZJMK
         CmWT4lnIHXYHjAV5nxylSYMmBko45sZ7axfYPkMQeeLfE8fj+s56J70bT5pDNIOlNt8W
         Owy3lcaQYoltHtSGBWVoSOxS9DSEh/LWvBrqRuLUz8jdINrk5tdFCNPkQI013FiVw/v6
         rlIJHtobUkzhehS5IvuTMUcUwkvY+cs3h2Ae/kCj8xDQVkLtAvLOn+pRnjlk6r+W9JT1
         Isra5zoqP3Eeppxp9kN0KGAZJpXJTfuxdnfEm2K3q0fhG8YM7j6fZBHFL1D10dUDb3D7
         /SBA==
X-Forwarded-Encrypted: i=1; AL+hErGmYWJMclx23BDAOAn0OM91NoAUdqNvzFedqxtT77kGyEs6zmmNoD2qbNn6IL2AANHg/LaN9VWBCzHu5fxny4yn@lists.infradead.org
X-Gm-Message-State: APuU4Z/mXVdJUkJ3aHcq0cp6H4lfHfAL6ZZH7TpoIQp9WEgO2OHCqjVm
	zNF3muOKzGnp7UOBvQL4ocYiTJGR9rCiegwMLyqSFvcAMEoOD36HlbwvsJ/Tl6xJi1fdctj12Sq
	SOwmO4XxG8aVaclBKSKv15RHqGwi6iBZv/nX6zZKqr4NkpZJeZA1Uv0P/OyB+o68S7CY4Cpwsp4
	D4PQ==
X-Gm-Gg: AZFdTZeta7lRkihmu0cR71cqBNwP+AhdI5+32N4vIHxqQIC3TBWHH1Ro6qD3euCSZSS
	1u/isQcXQL75qlf/fF2DzwR0cxHdX8c2MttGz4tTOgKlYl0AFOUCxVP6PR+LIyOIx77nHsuILCz
	NXPw3JlhHyoBXRpHNEbk9Tm0y5Sc16Ygbn5efUtrNaIOb5cCg7rd/f+GFHW8NU0OjiaQNvBfm0Q
	TMPj8b1UWDn67kSo8kXTBo33gqvYg/GHPv2HDYrsOV9Jo10OgrdwiqYVuCsgfj72jqYPYqBGilT
	BTbUAk26XJhiX7P+JzXKHtb+Kr9YzGjGf837dtKiYGgNbNWxXs5bPEaVi+l2ooIx8R/gpvTdzH3
	03slRZZxoxCYpCz4E/oyTxrvxEadmFkJiNzVtTM0Mwmq0lju8vcx2AsN0DtqSl2CFSbozkTL89i
	fx2vTS1Kh5FE7UjkLL8QBhLfJbLLruuMkLmqA=
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr34406508a91.46.1796088492901;
        Mon, 30 Nov 2026 17:28:12 -0800 (PST)
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr34406476a91.46.1796088492412;
        Mon, 30 Nov 2026 17:28:12 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d63728sm61331800a91.8.2026.11.30.17.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:28:11 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 09:27:23 +0800
Subject: [PATCH v2 2/2] coresight: tmc: fix the reserved memory mapping
 leak
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-fix-tmc-issues-v2-2-e3fdf7ab0ed5@oss.qualcomm.com>
References: <20261201-fix-tmc-issues-v2-0-e3fdf7ab0ed5@oss.qualcomm.com>
In-Reply-To: <20261201-fix-tmc-issues-v2-0-e3fdf7ab0ed5@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Tanmay Jagdale <tanmay@marvell.com>,
        Anil Kumar Reddy <areddy3@marvell.com>,
        Linu Cherian <lcherian@marvell.com>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        Jie Gan <jie.gan@oss.qualcomm.com>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796088480; l=2557;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=lXYn9pxq5tfu64JEnWfUvxaD/1xJOkNwXj4Pr4ZRjEI=;
 b=WUgTqrxj8ypSHENcK19dQ/+H3TCU/LeZyl9uYq/gmShkHbfgff3bhhohbHxJqbhyOkTzA8nR2
 JBczGe92lbuBPCPI9z/IiBRBQw5rZby5iGPfVrbpreajaYT0JjcegXI
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX4yHmh9FtgBtT
 S9jjhKW5H0HOQD0yYHcCLbn/IZGMEbFwLlNNL1T5fwe2UYOm+7ItAo5ZBYMDEcg5XD0asaC9L62
 QB74H+1k7mua2fcabGMTITM0dCQ5F+w=
X-Proofpoint-ORIG-GUID: colhBxiFG4wJmUnyr1gQDvpvGrCw0zu9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNSBTYWx0ZWRfX/9tr6M/H90qX
 tr68nd/+NMcvrpXBnw4mKF0ZzpMhhcEKNjkYvo5BiG5n9d1PwuDi9QwXRkVduPEKyGIMmohMG3R
 GFlNZHo8RQ5SJOA5g+z7q2rVVmP4cKINg7UdG43re7ufTw5BeT7ZLh/wDd5ihQiWzHImLnrOMO9
 1EypUF/v0uMFdEaUq8AOikkNuCZJYqUlAUNgrmGkW4ThZU/Fix3W4H0O663RFc33eyE5qdaFiP9
 exO+X5B34FCzG/yTO1RRLf5d/AVvlGBPSvK15xVObh/6piYjkcC13TKVSc3R+PcT/itXLvDtMhD
 QlBLtMwUWUvf41onZVolh4FvoJ5EOWBHAq5lVymkCZzSsyLW9Iv4uA8ODMSIVLIEEBD+DGvKfTt
 Ta43wCVgeXx9zW/OaLEBzNnpmIL8OSgEG8K2fzrjJ7w/XqORH4ke/Jac3oWKRxpoAM7wGLGAi4m
 G01wV1Z7OzPW74kMulQ==
X-Proofpoint-GUID: colhBxiFG4wJmUnyr1gQDvpvGrCw0zu9
X-Authority-Analysis: v=2.4 cv=GP2dgeNK c=1 sm=1 tr=0 ts=6b0e22ae cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OKUrlbU0kZ522OtpYigA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172815_342670_7CDAAEAD 
X-CRM114-Status: GOOD (  16.34  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tmc_get_reserved_region() maps the reserved trace buffer and crash
metadata regions with memremap(), but never unmaps them, neither when
the probe fails nor when the device is removed.

Use devm_memremap() so that the mappings are released with the device.
devm_memremap() returns an error pointer on failure, so only store a
mapping once it succeeded, keeping the buffer pointer NULL otherwise as
tmc_has_reserved_buffer() and tmc_has_crash_mdata_buffer() expect.

Fixes: 91a2086aa6d1 ("coresight: tmc-etr: Add support to use reserved trace memory")
Fixes: 6dbcbcfc4496 ("coresight: tmc: Enable panic sync handling")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-f23df7b7-bae5-4fa0-96ef-4e83632058e8
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 7ed1a9720a0e..3451321bba07 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -646,32 +646,33 @@ static void tmc_get_reserved_region(struct device *parent)
 {
 	struct tmc_drvdata *drvdata = dev_get_drvdata(parent);
 	struct resource res;
+	void *vaddr;
 
 	if (of_tmc_get_reserved_resource_by_name(parent, "tracedata", &res))
 		return;
 
-	drvdata->resrv_buf.vaddr = memremap(res.start,
-						resource_size(&res),
-						MEMREMAP_WC);
-	if (IS_ERR_OR_NULL(drvdata->resrv_buf.vaddr)) {
+	vaddr = devm_memremap(parent, res.start, resource_size(&res),
+			      MEMREMAP_WC);
+	if (IS_ERR(vaddr)) {
 		dev_err(parent, "Reserved trace buffer mapping failed\n");
 		return;
 	}
 
+	drvdata->resrv_buf.vaddr = vaddr;
 	drvdata->resrv_buf.paddr = res.start;
 	drvdata->resrv_buf.size  = resource_size(&res);
 
 	if (of_tmc_get_reserved_resource_by_name(parent, "metadata", &res))
 		return;
 
-	drvdata->crash_mdata.vaddr = memremap(res.start,
-					       resource_size(&res),
-					       MEMREMAP_WC);
-	if (IS_ERR_OR_NULL(drvdata->crash_mdata.vaddr)) {
+	vaddr = devm_memremap(parent, res.start, resource_size(&res),
+			      MEMREMAP_WC);
+	if (IS_ERR(vaddr)) {
 		dev_err(parent, "Metadata memory mapping failed\n");
 		return;
 	}
 
+	drvdata->crash_mdata.vaddr = vaddr;
 	drvdata->crash_mdata.paddr = res.start;
 	drvdata->crash_mdata.size  = resource_size(&res);
 }

-- 
2.34.1


