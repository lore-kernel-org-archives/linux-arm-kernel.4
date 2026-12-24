Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B07D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 10:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TgLn4h8v;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ijCgPZnZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLQWiGG5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=; b=TgLn4h8vbkKi+zbrja/j5CFr7h
	EUadCsU2RyGxoxapAJ56P3ZrdarULQbtu2oV/jnEaw92Anv0sp+bKQneWoHv65dx3IUAWy0aabxgh
	z7U9qexCvSOp0BB7guZkOiYRA8dtJ/bJ39Edc3VAGNAG15wXzyDV71Ht22+F0ZfvoUpWEmKRS1TGn
	BMOFltJ5xkthPX8VpVlD0qG1jNkpb+ieiwmXVz4GOw3MTTuTl6hxtswm5CdiNX+lG/0wPkUD6+20d
	acc/uelL6Nm0ZVwFvfnVSN5SYtQQQHnUNgKOSMhXhgdXASyZDJxXWGWpWDOVVL2Hy9jzox4v5iCM8
	tMUxuG8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfcF-0000000EqU9-1tbb;
	Thu, 24 Dec 2026 10:00:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfcC-0000000EqTE-3S09
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 10:00:06 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93mSY143663
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:00:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=EHS4Xx6hbuc22/tAtcLmUw
	StaI9vfiMr1CE4og4e/Ew=; b=ijCgPZnZfQKpRL9REmrIrNBoJDdGdkcAbePTFd
	txI+BcUpT2db3w3zHps7AwY6foMKKssorJ5qg4RcdXavnPH/slr7Tm4WFX6e1yLX
	otJmLHg4jiZm5cdePjc2GTNsW5+LEeLgJVS1co+VYGzFuvHH/9b380rbCAi/Touo
	+ZAiZ+VsEw4fI9IusIHwa63uKT4VL0H6MrHloSJ7XAPtxL5d5HLVJqKG08BIu4c+
	cqC0yr8EdMOFI3K3xO9JWlQ5RLYLLio/saigIOLEhtoqOwoN5yz5Q9njP1xyIQc/
	rxmNFhhlMpPs6+LIOCW0P8GpexcZT+U3MEM3w4G0+LVbuU7g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2j9jd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 10:00:02 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1611017b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 02:00:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106402; x=1798711202; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=BLQWiGG5fuQh+iyLIzqlKOFGnD2FCvfaLoEilydaxpXlMfFXM5M+rksEZpZG9pKyrb
         6d8ptuBS7024P3J047B1dU1qoQuicydrIHYJJ/grf+Y0axDJ5Rr5G6bs76PqO/whEY7L
         0RahgAEvcAgRMf8czcg3d7uoc4zf1cg7RNc2qW1QVvMSu9L4QwgirZH3j9Qy3NM7jRzH
         d9u+fdlnNHSBF4MK7p3f5+l2hr4G5KmpPyw679hZp7Ie39YfHOqQL9iBA8OpdK+pd4aN
         5ka+MRYRajD+r10SLaglVofe6zcr46lqZyA9rAtinP2Wyj4uUe9hQvpRzhSizSVCbc/G
         0/yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106402; x=1798711202;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EHS4Xx6hbuc22/tAtcLmUwStaI9vfiMr1CE4og4e/Ew=;
        b=gTC+ae4dGMtiV6k1vaeqLympQ9TjOnYI+5SKDBSuL4YHaARpHWeOyeix3BuS+C8QlY
         Xtgtru21WVD6P1fSpHp87tAoJfUJ1vc+j1/TsTEdf6csdUtfDZ2Z0CI33OS+mMwlOZ78
         az/vslRuZHsr+RdeboCKwQq/R7YvVux6cSM9FHwX/4f1Z/vLAR/UwyzDqr0LyqORVvgE
         dNzKNXPFgX5j0EPeh/OBIUBtytOfnKa2yAI0wzYzN1jHtUSm9bqzlKmcAsgpQz8r4nT5
         gsjPu/idFKjj1I2zQoz66xTsDRhtJwfPXNC1Ky/l9Zn4kdvIMDM6ygxsnbW4cKIeRust
         MDjA==
X-Forwarded-Encrypted: i=1; AL+hErFtQqvkrpIFm2ehR1yBHh1Kddke1HwISe450QZwLlY+nr22c59zcyqRDhjnfIV1MW6Hmm3euPowpDyBvdCyU19n@lists.infradead.org
X-Gm-Message-State: AB4q+uEGJCfRabWJnWyPY038zNpDlyZRUb+KvrR0SZ/M86sk7Od7mOjW
	9MdW4Rl/eXEl0wi1cot0nT7LesuvNygWRb5YzELb8wX4wmipGhF6yWEQT71kQOR4zY9qheFhpxt
	KfxEep0VDH2x0BwrIfPvLZ3DjgPoN966IJJ24U7wTN30HhnZknsNZOoDeVWbXRF8b467fPw/h1X
	/UPw==
X-Gm-Gg: AZFdTZdIHjaQzzVI4EpK2HKRijkNaR6R9+KlgtWRXEqckzci59QOOHUkj5b6pxXZ+jP
	MpFuFCer9vP3scwIYBI4zKsYWq+x25Sczg+ORkSDXwKWjJtTeeq7XUa4IiMTK8oPeauKtX6LfDx
	F4KSPeLYtaRZbw7+jwO9bQxOWOaEfdW2CJ/vkeoPL04zsSejSwPADtfA93NtpakY+t7oyA3pVCM
	TLDVFFZIl6oP2TbKuwXwJ/Om47Oj+kKqyAlM+q1dw901wFUD8kLA8eRlgoYNwt+lxd4hOBYIMYt
	vvqRI9tRN7ft66T1dR538x85GUSAW6i2NRyGfPQTdOCgF+lddNREU8XxzSR9ntIdq6yAfBR8Emg
	y0HRSux7m8mxZlYfXlbZNgy8NoUACRl8PVfqiv60skUkXyloeEbAXWhVY3SUWzfEb2bJVq/TCeX
	H9qtIUW7qI2WKOP8fzTJwHIvCplfgCHY/rMHKE/Ppsz7771tJsMmhLnAyz
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367715ad.6.1798106401872;
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
X-Received: by 2002:a17:903:32cc:b0:2f7:4b45:29a3 with SMTP id d9443c01a7336-2f771d44002mr67367465ad.6.1798106401376;
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
Received: from yijiyang-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm42240215ad.33.2026.12.24.01.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:00:01 -0800 (PST)
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:59:43 +0800
Subject: [PATCH] iommu/qcom: program the context banks on every attach
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-qcom-iommu-reattach-v1-1-1b0459c6c65d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA/tLGsC/yWMyw7CIBBFf6WZtZNQYuvjV4yLAUcZI2CBGpKm/
 27R5bm55yyQOQlnOHcLJP5Ilhg26HcdWEfhwSi3jUErPfZa73Gy0aNE72dMTKWQdXgayNI4KFK
 HI2zmO/Fd6q96uf45z+bJtrRUexjKjCZRsK5NLwlzxcC1wLp+Abxmhu6UAAAA
X-Change-ID: 20261224-qcom-iommu-reattach-95aca650a078
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Joerg Roedel <jroedel@suse.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Yijie Yang <yijie.yang@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798106398; l=2297;
 i=yijie.yang@oss.qualcomm.com; s=20240408; h=from:subject:message-id;
 bh=Mv2SRciBFQ34Jwv+WCJI2g01btn7G+ZL//YsNtx2GL0=;
 b=b9K3FhPrTATRClYdbZHQ6lgSzMrfEYlOl9DVe+JhHGkTPt0W42tVoRmKOOWVN87n4wDmWHjJH
 QcqMjI7UmHjDBJL6+bvPJwhXllqErqWtbnJNz7NpiuebDXu44LdCvGq
X-Developer-Key: i=yijie.yang@oss.qualcomm.com; a=ed25519;
 pk=XvMv0rxjrXLYFdBXoFjTdOdAwDT5SPbQ5uAKGESDihk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfXybwQ01Gkb8Kf
 81rRdxthsADVZJBe62eEIkobIQ7Bd1s0nYVP0o8SYToU3XETwRqkrRuQVY28PZU3z+f37oIJVt4
 Wuq6KYll7kfzmeuGaGdEQVSfTEaQWY/3mY48C2ZaSnWdiFyEXKruMR9uaqYq0itoXHt/tZNsXIP
 B/S/7F07yjtuCh9BtIIC1ko65vwpvfOMA6uUutFlMHt8XbaC8C1+SnHlb7Z3hdh4cfgF0U5MaaJ
 PfPc7DWXJQyOpcYqWMknx4swiNqvUJiXPat/Yo9xcb3KvOMg9bzJMo0txeYoqgnx2eMzSUGz6W5
 Y6v2lWZ7OVxlkqWeipqGflD3H5m7mRqn7NyWCdBlVOYdxuJV5al9PaOu/ZNrZBTInDY0uFE5I7y
 oba9/7ACUVFpDK3e5nUu7LNlQAxxiu7UQ5Cxzct3MTFl44ea/m4xS+w6615JbWgAt8Xw3kT9c6G
 dN+LSQa8Rwfus1YYbOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX/SlpCVMMRWjK
 srZCZVUqSdqccBc7oNeQQ5Q0yisAEkZ4vm1WWZdfckYRuuFayCNwaqUpUwdnydX8QzWqH6WtgNw
 Ms3wNw9mtSItAisY13nY3+mDJ3dmR/A=
X-Proofpoint-GUID: 8lT38_Y-rkTaOOKRAwnI-wwxbvUwThYY
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2ced22 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=6Buy2JwQzMim_DPXD5oA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: 8lT38_Y-rkTaOOKRAwnI-wwxbvUwThYY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_020004_982708_5CD52889 
X-CRM114-Status: GOOD (  17.99  )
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
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
even after it has been freed.

Allocate the page tables only on the first attach, and program the
context banks of the attaching device every time. Keep the early return
for a domain set up for another device or IOMMU instance.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e93e9824150 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -227,8 +227,19 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	u32 reg;
 
 	mutex_lock(&qcom_domain->init_mutex);
-	if (qcom_domain->iommu)
-		goto out_unlock;
+	if (qcom_domain->iommu) {
+		if (qcom_domain->iommu != qcom_iommu ||
+		    qcom_domain->fwspec != fwspec)
+			goto out_unlock;
+
+		/*
+		 * The context banks may have been switched to another domain
+		 * since this one was set up: program them again.
+		 */
+		pgtbl_ops = qcom_domain->pgtbl_ops;
+		pgtbl_cfg = io_pgtable_ops_to_pgtable(pgtbl_ops)->cfg;
+		goto program_ctx;
+	}
 
 	pgtbl_cfg = (struct io_pgtable_cfg) {
 		.pgsize_bitmap	= domain->pgsize_bitmap,
@@ -251,6 +262,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	domain->geometry.aperture_end = (1ULL << pgtbl_cfg.ias) - 1;
 	domain->geometry.force_aperture = true;
 
+program_ctx:
 	for (i = 0; i < fwspec->num_ids; i++) {
 		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
 

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-qcom-iommu-reattach-95aca650a078

Best regards,
--  
Yijie Yang <yijie.yang@oss.qualcomm.com>


