Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82627606A682
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 09:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jG+uw4Ai;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eBVJh9uX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQzrtil6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=; b=jG+uw4Aic/KvG5rMgkOb1rezJS
	MAZMtf5ov4G3U0idCCjUvWWIzyLbJALGFv/gc9hhzTh0DNwAax6xonsUV2VHdG12m/tZstGvok552
	SLb9F4NmywoeU99BzFbtSO0+in2d83pYNOVaahrvKxifapLGTlQdK48i/LFfqoWV02axXlIe7GnS2
	bA+fDTmYFdOLzWiXOjVd8hi9NbWIpO3WR48o7VR7EcF0CrjNDSWPXPO5sZVz8b/uVDuEqNEWoF5oH
	MPLdVWZlYSYvsEqI7SfwJf7EmeeKdGRU70nI/YKIzCRZw5Z1LosSivMSEv8O6eeXy/vNiOQFY0a7G
	HmfEr+bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7W8-00000001t2Y-1nTg;
	Mon, 28 Dec 2026 09:59:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi7W5-00000001t2D-1kDT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 09:59:47 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7ow6C1537631
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 09:59:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rAOt5Rnrr+7MTQw5OYyanZ
	DMxT0lRnYdhZtKYVoiZ2k=; b=eBVJh9uXFETYJ8B3m5fkHYwwAjk65yLbkDuByX
	1yJZZz1gW7ImTA/NqCA35tiOTqGqhPbVzwJp55KBgKenRwfYTFsZDEZkAGqyCGZE
	5dXbwBZ07Ba1w2/8NzwaRA/vVTlCuzNGNvd3Fh+aBcYcFeK30Zh9pRklfXZUQNnp
	37V2cDRnXns+64YSlmO0f+bOwUPZVTVuhw2wdO1uJeAYfaFvwOIbsIONRj/UWLIK
	jH2xfDvadcZ0LiWKQanvB2UBR1gFky9qcVyCJ40HSLI5dS2B922umRb1jnLgWdFV
	8TiMemnNFojr3xUbHjD24gi2kLM/NQETtwmfF/gq6nJOwNEg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vp4d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 09:59:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso7281533eec.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 01:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798451984; x=1799056784; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=;
        b=fQzrtil6mo2bLf2SCGhD2gY9fI4T0+che2xRtcPlryYNgJTgaXI8Je+QrugmXSl3DX
         2nCjpuJP7DCkn7LTFa/hH4jxzqZTfx4ut1/eX3+Q4QS1QWDb80TuALNYbZLN7cJJjq7n
         YsIcOT2op6KbjdGNs7/PQdsu8qw+huUs6m8b4XfLJIQmAVFQFLcf/Zf5H//uGNK+QVm5
         nH165H02vr/MEj6RFAkaputorbOwvkQ5QYMkWgOYjosslPxZ9oY0rFNnQPRRiC8CPhBO
         I923mbOiDvZPVtHkcmhVgbMaKF45vBLV00kKzQRW56XroLmCmMJ4e+3pCt0wn1R+oZZe
         e77g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798451984; x=1799056784;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rAOt5Rnrr+7MTQw5OYyanZDMxT0lRnYdhZtKYVoiZ2k=;
        b=ke/x/1aQ/TrjdQdyVTy15gy5iBtnDj5lhiLEC9U7CJlpIyWCQOdK8w+vsswtyAiCOO
         DwsTkZby3QP1O2UtQUeWHB98KYPrbdLM0i1cj8gInFXrqsKT69FwVR9Hy8aWKMnjNC40
         qjGuRnZLGuEmmQlu4hzDSWZEYlOBHPLC/Kv97nP5O/uAz9hglpw6UPkTMa4yWzUJajot
         xiJtuiKt/xjIGGsbLfmSu8JMJZ5D9QV1W7wy/klrx0DN4e83JricrvdX31MaN96ncQm3
         ArjzpKg9EFnwzw3js2j2sjsTR+MdiuN/56LoJT9WTaKQezpFjpbZOr/XdeZao3eeIz+Q
         RCPQ==
X-Forwarded-Encrypted: i=1; AL+hErGD1WGZgUnlLLHxTElCveqUB6Dj9/hoTk+5tsb0N8BvkrtLogOHm7UJqzMRxxd0wFw/igYK0Ct9BFzfzl+NVHx1@lists.infradead.org
X-Gm-Message-State: AB4q+uHhvfB5j1v4ZKz7DGXh5eHg9XgSLu50AaxuQy0yijCPjZVZHim9
	xi9u9aDXf14qsWvac6dPskgG7Y6M8bojbcSpPKnVcm/puyAx60oS8D+uWDEuG+qdZ4tONZzbURY
	7kaczPRQ75dWLFuDAXNDxEAKFhqhcaYG1+Em19osE1JGS3y6/u0ym61W3S/OwCzCtNpsziQPgiI
	xDlw==
X-Gm-Gg: AZFdTZcscTdakKvHD/qHiHSoqx/Z7FyO4QZvk4esnL7EebIaqQvIuBi1j3w5+29k9fB
	qhQ+0uayGpfCJ6awPQLcWs2+j1eEDS1g1rStTCQzEZfpeX/aS4DCx0b/tkKo1stkjJtUQud2+o4
	K8Y715tmY0eyxwPxt0ily+hg/LlhOuETbpPw+nrO0us0nxK/zuPlSnfeY4kvswcTZnsegva6nIg
	0e+01aGNsbMWL+8NY9XgXruMM4A3ACEDNveO4P8ip53yHJOGtcpPscaa2V2XqPhhUJZe8FRptZr
	aHGjaSSVcJnQgwVf5ZUsSEmBGrRW/FTv9yLBhY2As0mnU25Bj+lZ+q1BLMuwcdY4ojeGK71APay
	hmNp/YX+aNnjY6b5A336OQWYgelUbdUBpeoLxojvxQvxa1oBpkTbirW96iSgxKBBy7gfeW9m2JQ
	KO/gTxjO604YM/9Y/jtKbRWnkGxFDI
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27904324eec.0.1798451983647;
        Mon, 28 Dec 2026 01:59:43 -0800 (PST)
X-Received: by 2002:a05:7300:8c2c:b0:38a:c617:8fdc with SMTP id 5a478bee46e88-38b142f9cd2mr27904293eec.0.1798451983073;
        Mon, 28 Dec 2026 01:59:43 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (sp5.qualcomm.com. [199.106.103.55])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm44043639eec.11.2026.12.28.01.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:59:42 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 17:59:22 +0800
Subject: [PATCH v2] iommu/qcom: program the context banks on every attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-qcom-iommu-reattach-v2-1-4bd39b1de94d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPoyMmsC/32O0Q6DIAxFf8XwPAwScXNP+4/Fh4LdYFGYgMbF+
 O8D9740aXJvb0+7kYDeYCDXYiMeFxOMs0nwU0GUBvtEavqkCWe8qTiv6aTcSI0bx5l6hBhBado
 KUNAIBux8IWnz7fFh1oN67346zPKFKmZUTkgISKUHq3S2BmPnlVpcYx5qE6Lzn+OnpcqQ/+eXi
 qaSrBatalQj+psLoZxmGFJ4LFMj3b7vXyyO5YfsAAAA
X-Change-ID: 20261224-qcom-iommu-reattach-95aca650a078
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Joerg Roedel <jroedel@suse.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798451978; l=4211;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=lab6YyaYuEHxoJOVP7WKgNYJezxr2nqpLHe4DZ1Cthk=;
 b=GpoF9uncuUly36LxgFca5h6OP/EJOu4EHA0+SnhJmFjuLYgwwGz5QGNNaycHG01juL23qHblx
 WsL793rS82fB8Jv/jdDVQYPdLE9HMIhInHIH+Ck+bZSj/ZcyJpgxfNE
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b323310 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=aFP7GWwWHmmEnuEyIeo+8g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=iizx2KXcjYw1-ovLOTgA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: Xfmknc4vUlvGzsLChw6iJ9eda70qcJ13
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX9YH2ketg50s1
 JATqSiGTnwyd7D9md+LzpFCcbuoTpL0OzTf3x2nVQI1RuRv8YG9JaM7D1nqBSKSO5EOXZdWs67V
 4iooZ9OvrT/CLUbXof3gmc6RNPnxmRkOizMM1KHO0tk1JfU8ZSs9YL/ER9d0nrEBp+7AC29n1qE
 eBQEUdKp0ya3PY4Sas3NcvxaVEo8Zpj+NYy98TJDsSjk6sU1VJzJ0Ol90QFNn7XhBkYVvBqj2Za
 EmhcXGkujRWuSzoGddD1cOCQ7p8pEAnTc6V6iy8iTQyQ+vCe8RUZP0ncpNZiyv+4DlrHbCJ3O8t
 d/3C0lPEeghD0pWiKlstNi8aNrCYreKT48bZ1ULthmqzNjH3fYYkDNUOiVNfAcbY1R1hdGP1hZc
 U+/kLsvdOq0nObogs6qMo3T+6e3s/axdzy4XJ61DqDlfwzbeb+mK/JUwfE0/kN9itFJpa8IFQbM
 11Ui/+fzZSwa5NR1VlQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOCBTYWx0ZWRfX1UvdNrHJ7alj
 AW50CAOGrD5IxEwGconuGR9Ix8wYRt4IB90oW9IQdWZufdCSLRIkWeeFnZ2UYrv+Gq/ETEdzQzH
 bNwfb8HBB46mRpiL2uhF1IlF5w1jqDY=
X-Proofpoint-GUID: Xfmknc4vUlvGzsLChw6iJ9eda70qcJ13
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280038
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_015945_474879_4A00724E 
X-CRM114-Status: GOOD (  23.93  )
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

qcom_iommu_init_domain() returns early once a domain has been set up,
which also skips programming the context banks and updating
ctx->domain. When a device returns to a paging domain it used before,
for example to its DMA default domain after iommu_detach_device() of an
unmanaged domain, its context banks keep translating through the page
tables of the previous domain, and faults are reported to that domain,
even after it has been freed. If the identity domain was attached in
between, translation stays disabled.

Allocate the page tables only on the first attach, and program the
context banks of the attaching device every time. Keep the early return
for a domain set up for another device or IOMMU instance.

The previous domain uses the same ASIDs, so invalidate the TLB before
turning translation on. Set ctx->domain before translation is
turned on as well, since a fault can be raised from then on. Do not free
the page tables if programming the context banks again fails, as the
domain is still in use.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
Program the context banks whenever a device attaches, not only the first
time a domain is set up.
---
Changes in v2:
- Keep the page tables and the domain's IOMMU when programming the context
  banks again fails (Sashiko)
- Invalidate the TLB on every attach, before translation is turned on
- Set ctx->domain before translation is turned on
- Write pgtbl_ops only on the first attach (Sashiko)
- Describe the identity domain case in the commit message
- Link to v1: https://patch.msgid.link/20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..e194bca6c657 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -223,12 +223,20 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
 	struct io_pgtable_ops *pgtbl_ops;
 	struct io_pgtable_cfg pgtbl_cfg;
+	bool new_domain;
 	int i, ret = 0;
 	u32 reg;
 
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
-		goto out_unlock;
+	new_domain = !qcom_domain->iommu;
+	if (!new_domain) {
+		if (qcom_domain->iommu != qcom_iommu ||
+		    qcom_domain->fwspec != fwspec)
+			goto out_unlock;
+
+		pgtbl_cfg = io_pgtable_ops_to_pgtable(qcom_domain->pgtbl_ops)->cfg;
+		goto program_ctx;
+	}
 
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
@@ -251,6 +259,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+program_ctx:
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 
@@ -303,20 +312,27 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
-		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
+		/* The previous domain used the same ASIDs */
+		qcom_iommu_tlb_inv_context(qcom_domain);
 
+		/* A fault can be raised as soon as translation is on */
 		ctx->domain = domain;
+
+		iommu_writel(ctx, ARM_SMMU_CB_SCTLR, reg);
 	}
 
 	/* Publish page table ops for map/unmap */
-	qcom_domain->pgtbl_ops = pgtbl_ops;
+	if (new_domain)
+		qcom_domain->pgtbl_ops = pgtbl_ops;
 
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
 out_clear_iommu:
-	free_io_pgtable_ops(pgtbl_ops);
-	qcom_domain->iommu = NULL;
+	if (new_domain) {
+		free_io_pgtable_ops(pgtbl_ops);
+		qcom_domain->iommu = NULL;
+	}
 out_unlock:
 	mutex_unlock(&qcom_domain->init_mutex);
 	return ret;

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcom-iommu-reattach-95aca650a078

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>


