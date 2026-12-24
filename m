Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF48606A320
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 20:32:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EpoxAkp2;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyCJC33I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=; b=EpoxAkp2ZnsqLQ
	0DjPmKK7beUsZt/LPf3p5JiVDtPg/wHZ3pkGcrwdM2pwYfPy31z+9w1JmgSpUb5G9mAhP1YVj3tiX
	RwqdZoPxf7xiwo3rIACjEv6UDQDaPYczb+sdjbWMY2f3SYUbmz909RrM6p/Z/E3WJu+2ocYcfDomU
	wxAstbVDUVpQCmS43N06FQP3rpaR0xb+NUMhb8RwTFSxo2qEfrszWYT7vUpt2ajkdLR0LzgDcTdS3
	E4y0JrheaKj4IR9yk5IFVQpdiwfHI4sDuRx4D7mqsa6lvMiGCE1kxXvz/s3LOTFARHa8ZG1kSH5ds
	wnXt4yeupwMEMa+6MN9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTm-0000000FhFR-44vU;
	Thu, 24 Dec 2026 20:32:02 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgpTg-0000000FhD8-0qrc
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 20:31:57 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bb73409ab1so2053268a91.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 12:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798144315; x=1798749115; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=QyCJC33I9wCKJhYJwr5u5UmtY39ygN0GOzNMFU40iTtUYiSpjLr/PTeNWAA0lbMInu
         vKGp9WyWs95fb1Cz9oDc8lulC2hI7lpXfpqd1fQC79VNNyNY66gY1jyV+zXIAgq6f6yl
         8XB1EcFmCTRlxI0gBd/AI1bRaNhk2U7DHI895ucM1vhRLJTYCGVoQrMGY0SPlLTJP4H+
         MeGscHIZ3mYqxR2XKdYFenaxFjo66+Jiu9tS2olOPkAJBTjWprGY7fPHMVN1Kj5eDvlj
         aeYrNZNxpIwFVi82pwclR3i5YXMRT4+69g+k9m86eP+ZR7zBHKITY9JhV3xNilbxDVH2
         mlkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798144315; x=1798749115;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjZFLDrEyQR6bhePtETK2xkZM+GS4kGtZnybPp9fkwo=;
        b=Lu4/Awe9QS0XWm/XQ+WiGeN9LSy97IhmeOn+UtVl8XmCPjWgJr7s/MOtjCDLZEnCXF
         1UrUDq45uaU6IJjpiHfJAGiyQZ5ufv+UwPNYLPIT4oMU3ZDuL/32IKgaZJQ0F7TPvFVo
         BJqX5vEDW0IL9kQGmXahh+CObC0323dmZTFQkD3Hi54LGc8g99edHATcJXehn43EtBSL
         D1p8OkPIvuuRJF7oH+hmFI+/EMYKB1Sr6o954ImjZ0qrt5qGo5UPQZ3NEsOZQbiK8SYs
         qB5Lixz7VPPxWuGFtbrjmo1uNO7XoutRM3QrlCnMV6dy22xJ87qSMrVLVrST0BM5rOkx
         Qiag==
X-Forwarded-Encrypted: i=1; AL+hErFUhSzJQHG0eHTO8rZS87o14qqO7SxJdk4nZCcU9h3aeMdKTuF+nb7wecjvFr4vME3fHXRa1ELKJK8AvmVfXbGk@lists.infradead.org
X-Gm-Message-State: AB4q+uF/uh3AB0pyA/MVzAhjtz48VLsiXGuJaKWlqhoad3cArhbZMTe8
	5Jj7Okn87mgt8mbaQMnhE84P0WtMiCLv45vxOtZTfV62CnYG5Pp1YwMq
X-Gm-Gg: AZFdTZf559jv/JlkOqmHXAWu3U7uY0J1Wz0zLN3F+h7230YmHg1QWumIxaYkFTy7qcP
	6QiGXtraYcCvCGlhTWMcaNU+ZR8ugVza7h3GTPpZCdtGAR4vKpEojjn5rhLfJieYm+kyL4JnOYo
	8O5LMfTF8Vty2h0VyU+yBf7FPAZJW0EBtYxUF6nfNVuvgj6LumzQe9YV7X+V9dHOcjHI+YrsNKu
	uHL2dmklIiPcr1LnCJsViie3+p7AONwGVzwPpExNTFcqJWqnM+UtpOTkTAgF8WyG5dnoNsbJQAX
	AUEN7YkV2jvWoRDsoH2L4Q4+bpLwuSAK/raaLPu/ff7Skcjy2CwcpDqAEvO4repooBvIm0GIprL
	LLnFbKnT1/f7/9JQ1Z8d5OPbGBZYGY6dRbbrLGhfVm5qPkMCCQvuy+GUXUv1+O/zAyYQUbXiWMC
	5WYTpeAITi2ZU/6uPYi39rVz2wz/e16qTKymb3mUaHLJzuuWlv4BXz1SDQR/dz/0tzaRZo/c55N
	Ix9Wa9a6AgcnbN4Z7MUXVTUtrcSz+QBdrL0laEc4GJCCxsYMGOJtI+jWJmQcaj+v9QLGzArdIDn
	YLfMYoxGPLf2sHc161fqmWBXJoI1ydjP7NLI4gFRkVsC+qkl3bXQeGQfjItzzX227hDyrP4PgHD
	3+M3jWIv4lfRoY5RZIsN56c70f8In5RYqaU/fgT7r
X-Received: by 2002:a17:90a:d00d:b0:3bb:96bb:d149 with SMTP id 98e67ed59e1d1-3bbbb7c653dmr8797196a91.37.1798144315312;
        Thu, 24 Dec 2026 12:31:55 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm13457009a91.13.2026.12.24.12.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 12:31:54 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Thu, 24 Dec 2026 12:31:43 -0800
Subject: [PATCH 3/3] remoteproc: qcom_q6v5_pas: decouple has_iommu and
 use_tzmem
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-mica-adsp-v1-3-798e8b7f7390@gmail.com>
References: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
In-Reply-To: <20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, linux-remoteproc@vger.kernel.org, 
 Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1888; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=Z3Ai9yLDhJmIcfoqp8cN516QdzJUUxSDLX3Glpz9gLA=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNm6jabRDVWKWXxP0iL2VFjPTpnhMcEoU/9OiKhgZsqpr
 6lmM706SlkYxLgYZMUUWXYqff4amFF4+Y5w4zqYOaxMIEMYuDgFYCKxXxkZNiask9JKzNt/+cq3
 PYI/ZE3/cKp88VUQ3T3Dc3/My29OkowMtzm+MYvu8Nd6k7vYd6604Zx2EZZLx7WMDBNFeM3r2hW
 5AA==
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_123156_255722_8E7166E4 
X-CRM114-Status: GOOD (  12.95  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rproc->has_iommu forces IOMMU_DOMAIN_UNMANAGED. When there is iommu but
the domain type is IOMMU_DOMAIN_IDENTITY, we want to keep use_tzmem but
clear rproc->has_iommu.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..eda35ee2ed6dd 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,18 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		const struct iommu_domain *domain =
+			iommu_get_domain_for_dev(&pdev->dev);
+
+		if (domain && domain->type == IOMMU_DOMAIN_IDENTITY)
+			rproc->has_iommu = false;
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1035,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	qcom_add_ssr_subdev(rproc, &pas->ssr_subdev, desc->ssr_name);
 
-	pas->pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+	pas->pas_ctx->use_tzmem = use_tzmem;
 	if (pas->dtb_pas_id)
-		pas->dtb_pas_ctx->use_tzmem = desc->needs_tzmem || rproc->has_iommu;
+		pas->dtb_pas_ctx->use_tzmem = use_tzmem;
 
 	if (desc->early_boot)
 		pas->rproc->state = RPROC_DETACHED;

-- 
2.98.0.rc2.307.g244b56dba8-goog


