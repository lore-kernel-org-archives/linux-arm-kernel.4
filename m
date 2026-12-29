Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A24606A682
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ySLhM0/p;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zJaqmgWZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=; b=ySLhM0/pNpeBC+
	bLbIYQ0kL88lKK5p8t7yNTB2NEUBSRiXC3jNKpFxJD3yr595PwIoSdJws4AMzEqW+locvKp5yhFXv
	bWi/vcysV54Q/uWMjKUiIHUh+AuQTXM4zfmU2zXBnNQLvNDT8kYE7boLuzCVGmNUIoIWsOe4lWWzE
	VXis1lLCJkFhNnxz1AGEq+9oWkuec0QCd0EEydY90YIf8d1IoBe3HApQWoPg1mz2MvyyyQkQgL21l
	j2itai/mJKRoG+EiAYKComJWFawFTUd8o951OXeCWlJ9/JMsq9MuKiIYHyOYTtEjrrgKgYMUcM8qx
	iVFcAKAhjLbWLZxeqbsg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4V-00000003GrN-0O5e;
	Tue, 29 Dec 2026 01:32:15 +0000
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4O-00000003Gnw-1ib2
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:10 +0000
Received: by mail-pf1-x430.google.com with SMTP id d2e1a72fcca58-8f237ff31d0so2812738b3a.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507927; x=1799112727; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=zJaqmgWZ+/Lm2I6Q9x3hv4qLm7TM/+y1Gw/QFJne/3HMklbgd8tWYhvKfn+Id7K0vd
         iAzd1HrL8E6SjzTiBz9xin7UN1BiozB67GWO8NKBxGSC2YZ6jsG1NiWmBoILbpx43rTe
         TIkMY0Rfrt7+pO7HU/qz57SoBP6A735z3O990R6cRHu84a5Pe+1sP8GCwqRXGcPNKdyc
         1Te62j5kBMGK9ZM66kEHuWra8bz27UA01qI4MOR6IwcKUhc0pqCRPsXN0+axsFRSDcZn
         wHxBwvfq+JbJHxL04VYPtwUUSMFXVNCyLuIFFWaxEKMfS0JgZyjzSN3kEAGc/ZA00n0W
         E7EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507927; x=1799112727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qO0KLDmWYoLku+EMyFSJxSpP+DyMgIly20ZsndMFuF4=;
        b=Z9YE9Fu7NnuiHKE0T4BEwpSdUP30GMVx8sabywlec5eLSE7WfO0eWzWRHV5BGtmVCc
         w4vT67YKPZBbqUQ/Aw+nlCycS/a9G3Vlo7cad+HOt6isn0+aKyRv8owFsC1zoi9ulTNx
         Vru0/eyC0D05NgoMpv2W21FJGP3/CGl/AXRhPKUBXZQX8TZL5lJpZv+Qq+9wUuVv6u+n
         g9XCjA7RhAntn51VTFxPNz7H1a2/TiHmX0XRlCK38CDvdNtXYq19qoKL1bVCoawq/8+L
         Q2iQQSe3pPdet4wYp6uVlRA0+nW775OM9Vg3IymoY/xZdP603El+FO3kPMDx9WGbeCZ1
         0Ypw==
X-Forwarded-Encrypted: i=1; AL+hErHkhyGKNMnFICM+M9VHJSpJthqvqmHc59DYEUoQPbuTYTcbAjt0/kHuT0AjLQc6drGb2sl308Lb7eW/Pxj5uBDG@lists.infradead.org
X-Gm-Message-State: AB4q+uG1xXlsHU9lMty/hEjq4EtkpkTpkliQo3rX3tV42C/+5Cg9yZ3P
	TozTl43k27YsDeph0khids9ubwgJU+5PbOh2jixBq8rKRu26jVdPU1J5
X-Gm-Gg: AZFdTZcGsl1jGk3/LbPY+hdKTDRp9r+ULbkPPAILl3+GSDzTJnoCPt8k/VDSBqKNlYr
	yWaAHUQRd1nudbJwvI3gT3vuyFxfoypFrDx8oYGqSUFxHEhuA5VxSM3F6QTrCfsSxuQnN/oeNIx
	OrKAfF5kPS7vn2gNBqg2CQwZgPPx8q47NMJtXCyf+rQxjCn6GobsVywOIJGTsQH1JKryRlq7IT3
	TQUKwq1zY/QHWrxto0mFvSS82bX60Y7OnM+vz9MViLWvnGlGqadG4zEQCtnQ5khV12h/mO4BOta
	DhAEGtrQKOPaIBJfPRyypgcAwMzBDIwC2NzUgIfNP2g8xPhYxkGePiQhuvNDnfkZUEK6ZWI7dvm
	C31SHUcI5itxUTkykE8CdhvTYXo3R0TyLb/gm6W4PFn1C+WVwUkHZtMzNT+huqzo5PAGkRlAc27
	jNgfZ6M0JQ/i9jLYYNcm7mimhumwlI5FkkszAkmnDbmmEHQq3bGMV2JBK5lU/UzToYGoAnQpg7X
	smDl3kRCWvc1W2Y25Wfo71Q0xU61ObezhM63xaDUCoF1fKKMxvFAXrEEXcAZ2vFSR2GRT1gHP08
	XYfm2iWLCk3YXtPxDDv75oyRPB6rr+zaLUAo+G+WmOvLUNSUc7xzhdFgMneh1GuzjYoCsPKNplv
	mc+y5naivIROSIT7aQ3M/hGBxRegXmNqEx/OPBh2p
X-Received: by 2002:a05:6a00:9084:b0:8ef:1a72:f737 with SMTP id d2e1a72fcca58-8f274db100amr15085656b3a.54.1798507927066;
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm21647584b3a.35.2026.12.28.17.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:06 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:42 -0800
Subject: [PATCH v2 4/5] remoteproc: qcom_q6v5_pas: fail early without
 get_rsc_table
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-4-4605bb83dce9@gmail.com>
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
In-Reply-To: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1812; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=ydMuu/toVjPU9OZ3qu408Mit7uoP2WHEJ/hDYsMLarQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP3Xs9J+cr3qOKn3S61040OW1kdynZtleA7PYrnnV
 HtVRmRLRykLgxgXg6yYIstOpc9fAzMKL98RblwHM4eVCWQIAxenAEzk2jRGhgkOB1YlTMzY8MJx
 ofjmfdySSo9dD55lz/jnmhd5UHrGKSGGP3w5k98p+TBnOiam6h4VdPvNlbzrqcq8pdc45zFvsZn
 fygYA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173208_467376_927FF59F 
X-CRM114-Status: GOOD (  12.86  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When rproc->has_iommu is true, qcom_pas_parse_firmware requires PAS
get_rsc_table. Fail early when get_rsc_table is unavailable.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index ff2483529d739..50c454ba466f5 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -914,6 +914,7 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	struct device_node *node;
 	const char *fw_name, *dtb_fw_name = NULL;
 	const struct rproc_ops *ops = &qcom_pas_ops;
+	bool use_tzmem;
 	int ret;
 
 	desc = of_device_get_match_data(&pdev->dev);
@@ -948,6 +949,17 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	}
 
 	rproc->has_iommu = of_property_present(pdev->dev.of_node, "iommus");
+	use_tzmem = desc->needs_tzmem;
+
+	if (rproc->has_iommu) {
+		if (!qcom_pas_is_get_rsc_table_available()) {
+			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
+			return -EOPNOTSUPP;
+		}
+
+		use_tzmem = true;
+	}
+
 	rproc->auto_boot = desc->auto_boot;
 	rproc_coredump_set_elf_info(rproc, ELFCLASS32, EM_NONE);
 
@@ -1022,9 +1034,9 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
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


