Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86ED4606A335
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wD69bLLw;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=paXdHMp/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=; b=wD69bLLwH1qka5
	y1F+lPdQH3Ygd0EhOK7+xNPghSRRGOrADPbo7B4ZbsGDWIE7U5a1Ni+FFv4kz1Bs3XdEQaN+Gb/of
	ehejiDMowkH9YW2McnWn+QXQAV2HuzqzwnBav4+dtbQATM9GOkwObIBcHhd1a49VjMUSiTKcOJrGP
	dOZet7qbz1NYXSdmWiZdlo9geuhzEJbWKxUzoZyaZCrCd/r2aDIH0TpQ/l0p+8FLsDsvg/p2sqVFM
	YAJKEBbkdoGJhE3EnN3dqMe+VDxrdOZl34Xr6Nyll+mG529uzIpgyBxvep5qeKS/Ujv4P08P/6JGN
	f8WM2d4iw3v6kRK3PtRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4V-00000003Gru-1qn3;
	Tue, 29 Dec 2026 01:32:15 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiM4P-00000003GoW-0eUt
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 01:32:12 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso3943746a12.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 17:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798507928; x=1799112728; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=paXdHMp/vXCl0KVdN6cKwqgdZ6xusyztMIY+8YU/2YRYJtCxmaWWd79VJi13rJ9vTG
         7RXMPUOW6iherOCL55mT17QJKWmQBbYiS1bbbAUTYA1zKbdPWV2JiTKoaBoiRXFTScsk
         FMT+7Bgq/vS/IVDg6ppWb71ybGUAMWVQxNhYiAZ4QP36RaDpdeD4kTr5cb8CPtyUFPjS
         +38zQ9/nuXr8BPJDuGLcxGFboOA5tA5saIJ8V1f59nRtvHF4MTBlcqrOzlKwO0E4/5gp
         KhUhFfSewCpOI71axpDnmQdgasoIlruXToDWU7jCv2HPqs5oTnnU0LmXiFh8xVC/fEZC
         wijA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798507928; x=1799112728;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/TkpaMnqN6/rLrv7ivJ6FneZRFunPIKauzq1PkGmZ0g=;
        b=U3mOuUDE0q6b/wUPpEu2Qymba4WlR8qXUl5vk4vkuu2GNJCkqLX8VmbjzRSQd58udP
         W8Cibcy2BAmqWl4nXzkIfwxYyq7uYYouxm59yNfA6qrbGd16ZBF2toBe5Q6wD8ZNl7FM
         g5m8NHWyczblyStCZnf7TSnLPVBBqTPN/4EvpA0jgV4JJh/C/zvC8GJ4SkyogrcL00U4
         QdVn2uXkgQBwiEG2VfjjOkX1NFotfadq3cnvUfJms1BqylVlihpQi9u+IU2eyOiNZpv1
         S5r7CLgyqNzohJ8c139J3a9hio64tPgz72wD6/l21/um5qJsNm4rPkwBYKZlBrYGX0mW
         Z+Wg==
X-Forwarded-Encrypted: i=1; AL+hErFhq34cStWSIBmhbDiFeJkXcV1v37Cjpg4988+6K8AogYybF5hqgTOdK8ku/P5pyyOQQKPXDcbZQoANDt1AgBPG@lists.infradead.org
X-Gm-Message-State: AB4q+uFj4bf8tFjeZ7FiYExK/1+JpxVjMmplWAatHVmKYmseqvfPntcl
	nHKCa0Re40Wx9nu9i1xLWrPkskgLFmik/aN3SM9xLrWkMS7croUh9YLv
X-Gm-Gg: AZFdTZcNqnDk8GUEER5xDTXgJysYpCWdGv6kjXc9KPNmm4vtUxcCr/RAtkKNxbk4q7k
	9UBhKAIeo13Y6sVdOWpjkCHs4LaT9BxcWal0dJuldg+zcpQtEuSQJwg+bBDZ4PxA6Z16w3siFvP
	lUXu4jcKq4UPefmSMtbtogZ6yKOjcKMewvk1rTeC97SQ1GPhr4It4ELUjStBPlpyTzUI61wnvgy
	NcwofEEv5X/ujVjuy74XCWi7eIFxo1Gtpy5vwGQysiYJWhlhGGKxe2/UZH9RhVD6PHYH/0/aQlz
	9RvGno3FJQjTs9L201UPriepX3i+adFvxaVodcqE+J18gUPVMZq+mpzD+lDWJlC8MSFAZVaQN8D
	XrytPAVqB2j3shYyo3Y+t9jqJo5zeR4sROqasPdMCbzU9ZuXIS4OU1SPwNKw0hHIOAmOJ+FNIey
	G9RAkA53Ry2eeKrgcEM27qo4JN/piq6brIIwVT9FMDkRBV0ZgfIk7yELlwQorZjJy3el2Y2fgHX
	p6zgsZ1tofz6/tv8iA4VpWYvPA1aq9KJqwVVfuca1uPn1AvUdhNeLMCXHU7blaYLE9fkPJ7y6DC
	bju8oHwFaxXCZTjzsjoNivZMdjBo2pPP4lWuHdTlJDrwZDFx5Ufv0prz459HYnZwCygBrDOa720
	1nBXemSPhTQhMHz04aN+l9CKg+UmThgqeH91uXfn9
X-Received: by 2002:a17:90b:2dd0:b0:3bb:7ff4:1e17 with SMTP id 98e67ed59e1d1-3bbbb4c8c65mr17363794a91.38.1798507928053;
        Mon, 28 Dec 2026 17:32:08 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com. [34.125.16.32])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm43685263a91.15.2026.12.28.17.32.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:32:07 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 17:31:43 -0800
Subject: [PATCH v2 5/5] remoteproc: qcom_q6v5_pas: get_rsc_table is
 optional with iommu passthrough
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mica-adsp-v2-5-4605bb83dce9@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=qAMM3umUTWSfeboUk81eSGO8Cxay6LlGHWcZAaTZaXQ=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvP2COyym2bde2yYzb5pFMe+Nd7rrQp8d/22w01B8P
 7f5+pznHaUsDGJcDLJiiiw7lT5/DcwovHxHuHEdzBxWJpAhDFycAjARxVBGhnXWF1fa1+/nOfHG
 TGfi3dvhNbmJ/s9YpTNucr2arVXH/oWRYUPKTel1Gkl930TnfbRYMEOzmHP1ymrmPYlKmqZ6Lx5
 pcwMA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_173209_232812_EEBCDB22 
X-CRM114-Status: GOOD (  11.58  )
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

When the iommu domain is IOMMU_DOMAIN_IDENTITY, q6v5 boots fine without
get_rsc_table. Clear rproc->has_iommu but keep use_tzmem.

Assisted-by: LLM
Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 50c454ba466f5..a54a5fe11afad 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -953,8 +953,15 @@ static int qcom_pas_probe(struct platform_device *pdev)
 
 	if (rproc->has_iommu) {
 		if (!qcom_pas_is_get_rsc_table_available()) {
-			dev_err(&pdev->dev, "PAS get_rsc_table required\n");
-			return -EOPNOTSUPP;
+			const struct iommu_domain *domain =
+				iommu_get_domain_for_dev(&pdev->dev);
+
+			if (!domain || domain->type != IOMMU_DOMAIN_IDENTITY) {
+				dev_err(&pdev->dev, "PAS get_rsc_table required without iommu passthrough\n");
+				return -EOPNOTSUPP;
+			}
+
+			rproc->has_iommu = false;
 		}
 
 		use_tzmem = true;

-- 
2.98.0.rc2.307.g244b56dba8-goog


