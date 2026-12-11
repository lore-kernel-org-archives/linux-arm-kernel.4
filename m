Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA94606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 06:06:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bdNR1hrZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RF2n9J8T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eywWjJXd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=; b=bdNR1hrZ2UVB/YA8zgopGkxz/p
	JEUAbDolauC/jCvBX1DnhnZBhoykOkTEInMqzMijpOBVNPwz0/6oTyfovbuxj+2/5IC/0xr7N5wtX
	NRIxRg41Q8pLheemsXbOPDj7cArC3hIvYdA/SwgOoojSQz5hKlBsJYnP/16a2nO/T+pR7TVajP8L/
	s5mh8XyteHVPZ5eJSJS1sT2KhxNdxDQfRvLY4INogLdAKQ1vHqOv9x3bpGZ7pu4sGorH6gi0AWj4S
	N7KrrOTggs1G+fp2LXDY4mggSM4y0MfGe9tKR+3+gloPrxaLkSIwSdhf6QPGVBEGxbQ4RY0mHCBpC
	PXMBsaFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtm5-0000000HN3D-1JQX;
	Fri, 11 Dec 2026 06:06:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbtm3-0000000HN2l-14p5
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 06:06:32 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4u2HT2870310
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:06:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1O
	ihrjE/7A=; b=RF2n9J8TokEsajfW1SVrNzHAgZCUjqvXIa4H4EYCgGWRUzB4ZsF
	6iBn2k/NQmdMSAx05nXO+x78waRCD+DCNdKttdPPaMficciAXU2Z6brlQTDuDNDA
	GRpZte7rmsXOiZ0bLOHzE8y7EgHwK1AU/RMX09YVGEftuuGNui6oz6LZPbZY2ZgM
	MvixosXjEafN70KtKn6tUa4yAjSg2OaraxNNupovZCOByhMGS6/CXjJRehJ4zTrx
	G/wLVY/8nNZrkhinLngt8rz+I8ouY6hMGqSpDpxJ8MrA0WPjZmHkGOZp8Q+9hJXJ
	M96aWjwmaGTvgTcalWSuHaJHjZaC00X9PBg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xb95ve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 06:06:29 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso345682b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 22:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796969189; x=1797573989; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=eywWjJXdCixL/de97KlgTdr9+kG8UT3/kx5vGomse/YvMKeMTk1M6VWXAuv1Kqx9WU
         iCpesB+OYOGD6j/nFbDo9BefS4K9r+g7t7Nj/lDyjN5Ev+CKRAzyXiUeot8+2Iq3PM4w
         rBSH+gDxdGN9JXJYsd/PueBw1Q2AEotISI/J1YCowmZdsIQ03UdFvZtSzEBtLeFxRmCk
         BF8SGZN75HqzHgaDTCF6Ob1Sfnm3AMEktD1Y3K7rMldMnGxnEXAgtGkDsfFoYAjvEV0w
         MCJynZfGdidX3jcZ1SlQiiNIth5lzxHv4zdiCOVKeRb3r/3hI80PvXXeh958V6WlSvQE
         vU+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969189; x=1797573989;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50twgrsBQ/+kFoKLEVW+8VKCP5MhtEPmB1OihrjE/7A=;
        b=YIhUuD1ke6wI1bvSmjMG4AlFpdP2Y1tab69MzV40tm8rn/BT412sMdQyVTt4/4ug2D
         zPfDsHgIXmAv7OR2hoIMJGsrWMdyyJA6EPzhmP0iNAOvvFJsZiOb6btboChfB7KbCw8o
         BePBXu9BisPzv8xt1zbZm0bBwYGS8vCsk2xWSYcvFbsgqUHF3geT6LYREn4W8Eg9AQ7+
         mFxufI43etNf44KF4Fgn8loZQF/glhManv8vMVW5lGMCzDoXo8GSLUoPMe7fpvY5eGK3
         OnLHD5n7f9RIL5Sj9rCxDdW/WAYxVd6mJdieIACH34W1GRxW48zlDO2U6RSxOwmuL43/
         3N8A==
X-Forwarded-Encrypted: i=1; AL+hErEArKXqW8t7Pk8yb5nskOvB27aBCljkg/qDLIjefj5zy9RhJzx5HKqF7R1sju3+65JyjQdI1KGSLrG08Msz1Hor@lists.infradead.org
X-Gm-Message-State: AB4q+uEzbZc/8H6YSHDccu4rGYw+VTw9Lt2mxh7384q31g63MiFDxuAl
	IvEFfdtZtY+DLzV8BYRdFNsuGu9ODhMOtbzUw/haO/b+CKtHhevZEJCUkYXTxBX5TFXK1ifaHy2
	ZDzncu6Vzz2TfVXUJwzbxo3ELBHBjNHqDgR8+rvhCMfpiWq96DV5V5+nmeZnhIQxrz24WYBsczz
	d+4Q==
X-Gm-Gg: AZFdTZc4q3HAl5ObdwsRuvp4kC+0NqhTT25rsAt63u6gkE177Ial1UEp08bnikM8nU7
	pXi/ChVZCRK5Ph1TuClUD/jiwXJhKKNKxA3k/EYCRD4E7wLoSWBcZzo0u80fNb9AWP1S+s4y1YF
	yCyDZ73HMbqFsaM6K4WhIPrDvVLpwUHtDIISv8mM12Xeq/dfeb1rTx77OWGUnNMxliysEYP+pqN
	H55MibSJniSzHqeSYtiZGj9q51850vYK1WWfuQTpI3JH/yAfPPfeJc7Oj05/GTkmY/Rcjhz4Oby
	NBealkOCFvL+faRFFLBbQr8YbcljdmiWotGAiNJh1c745+VBWFWDrd5W/p4xRRn8MQ3dfbY/6Sx
	opC7C6wsBH58/K6J11PrcRgi2L5j1SePuKqHdE8Hx477tOvy+V+FkLmhYKhDsYerS0ZVYa14D32
	ThNAd44GAKQxLQzTRKbqNpvJ1JYF/sRz8nUkyf
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684139b3a.30.1796969188512;
        Thu, 10 Dec 2026 22:06:28 -0800 (PST)
X-Received: by 2002:a05:6a00:14c9:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e7c7ab888amr1684098b3a.30.1796969187980;
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f19a1e92sm857259b3a.12.2026.12.10.22.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:06:27 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2] iommu/qcom: Invalidate the same range on every context bank
Date: Thu, 10 Dec 2026 22:06:24 -0800
Message-Id: <20261211060624.4095162-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: P6pL42Z6WiXVxazrzbB6jpOkezV6mKBS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfXyjcTu6WViUJT
 ba5DarwuoUI7mEofHY5uIWAqX1S3b8UmAuty96DB4WDHM5IkY6T9zy1OH1fQEmcVDACrxgj5HgN
 PL3SZ3eRdVkxmwWiBndfiuhfEZkyzmifVqnPWbq+2GGeiEWtvtoHuPM58jIHS0muBIwziGkasuQ
 1aTwfPbko9pts7Ic8erZPwlaRZHqOtKmIfdG9ye+vp/jYMG6PjDnGBKty+BDc4u3eXse9hADsLp
 Dm7Dt6ofCEB/cGdE2ZmQNvmF/x+pDnK/KNCc5rV1chtWpF+dVPoeFSjm5K25RisOId0PaJKR4pr
 aVnLY3VcR8+AH8a3Q1BFJsoUiYl0wsbxTNsqNUX7jFBNOizVXJNqg585jm2G2LXUNjDAjVa1KTI
 NN5g7bEg1xsQh3RaRfKOACA9skt8LlbHJqF9aW2ZwOSvOKoXMRO+BDaF86cPfXC1bw/iysy4cCt
 pRNP6J4HbL+4px3VM5A==
X-Proofpoint-GUID: P6pL42Z6WiXVxazrzbB6jpOkezV6mKBS
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1b92e5 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=WsxGCc7Tg8e2odjc1tkA:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNCBTYWx0ZWRfX2BT4wLNMKq+T
 iTTUiLMmGb4jBu1/4sm2SoPmw4eHV3bNflt98QxSGKoLPTdl6UCOtWWFtQgxZ3jp3uQCaOT9z1b
 h+/MU9l4b9gbyOlt+SCp03wh0vOa81w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_220631_300456_73A1770E 
X-CRM114-Status: GOOD (  16.72  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
domain's fwspec, but updates its iova argument inside the loop: it ORs
the first context's ASID into it and advances it by the invalidated
size. The next context then starts from the end of the range with the
previous ASID masked off and re-ORed, so it invalidates
[iova + size, iova + 2 * size) instead of [iova, iova + size).

A master with more than one context bank therefore keeps stale TLB
entries for the unmapped range on every context but the first, which
allows DMA to reach memory that has already been unmapped.

Use a local address for each context.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Changes in v2:
- Send as a standalone patch instead of as part of a series, since it is
  independent of the other patches
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 96903cd9cfc2..c52e7a9f8233 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -156,12 +156,13 @@ static void qcom_iommu_tlb_inv_range_nosync(unsigned long iova, size_t size,
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 		size_t s = size;
+		unsigned long addr;
 
-		iova = (iova >> 12) << 12;
-		iova |= ctx->asid;
+		addr = (iova >> 12) << 12;
+		addr |= ctx->asid;
 		do {
-			iommu_writel(ctx, reg, iova);
-			iova += granule;
+			iommu_writel(ctx, reg, addr);
+			addr += granule;
 		} while (s -= granule);
 	}
 }
-- 
2.34.1


