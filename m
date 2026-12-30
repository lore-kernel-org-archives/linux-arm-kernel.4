Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65990606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OLmJXbwo;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DtFvNISX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=; b=OLmJXbwoYR5PXV
	88fRXtBPCq11S8g5LzH2KMUQ7a7il4wIvvIlIIyxizeQVwffURT3r/EtdrvIaGuWhwash9gjC9Siz
	Gu7g7CgOjYxImwl+Qmx6PYrvQl6l++NxHX+Uabf0nlh7wHtEH480RGXoTNCN/Bo5BtFbcbu663M96
	QEctHP98q3IlM7lC/Z0rN1jao2VNZqCr7SBRgS/OaXw29kLHmkcsAv1dlmI+XX7iAz+pKYVb22BgH
	xhCvxCWrh8QVVdxC1cqJKmkwtRXFz3NQTo+HhSMe1/PgCQIZGmr7pVccuoJxTdXU+3B9hn/6xs/Nw
	VCUNL4wDMuAI8WSi+71g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9W-00000005QuY-1lK9;
	Wed, 30 Dec 2026 10:43:30 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9K-00000005Qkg-1dtR
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:20 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c4d28f75d62so897396666b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=DtFvNISXhav8lC2Ctb9CkdBzELo9nmrujjT19+D/PvavExaNgz4wkxelLsUgs9O3OB
         gjZiqptYDpwVSDbJFRG3Mw3cWucFHUug3ymf9sqSYLGrd3ebqa2aWJ366JYE/5cqyBRd
         MAZr8IPkzeQToNAQ18Qmu92xhgjzVfcvDwjtUGS+t94UD5cJ+2AZKxKFpKr5CnkpbdHz
         WcxqR4SeC8aYPbmZk2rQLZUEr52/uSsiuAEC+ajeRmRUJAniju8Vr2WuRhG7O4SE0WC5
         +lW/5Nv2ZrdslXyP0pN0KXBH7VE37b8GohoOOhLXA2ibMosZgrzBqonTL21mMH8RC9HM
         HgWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=KMTaajocDIJ4B88fkpUqHxPUwky5VkHjDqPNmqKm+wb7LK6p6kIob6BtodAJeoExi7
         9Hbdb/Al3jQjQZuT1CRa0vu1LUNkJU7gZI0ed3MM6alg+NKHYRuMh8UNpOq5AJWCuwOf
         PPMMLbw0hQD1Ptwx3BJ1yFbBx7rU9cYFF49Hxf6s8HSx/PzHmrmApLxadtnTWDBNHd6i
         yWrlQOhzCY08ak8pMzg/oBoC7W35oYZHfp7PGzPsIIyk8sd9mz4O+Rscw1adRdssVk/0
         i6y+YtfmcXWUOJF/7wT51cs+StarDZeaaqFRNtdcAvRoekegx2pmNFNpd4TTNRoOg7mu
         KQMw==
X-Forwarded-Encrypted: i=1; AL+hErEu1huMpSHazlGYh+s3LTfhiipsQwClUNkZRYL1sjSQkKm3rYBb/aQl+kzQLioQtpriSMevpNKP7p4edAD7Qk9L@lists.infradead.org
X-Gm-Message-State: AB4q+uFQSos2P1AVxepipkQYPsegS4soMgf4SN/g+eoFOuSc3OTMpQYc
	zZcobRD7AC0fJqIbP0lztDhztn724ue/+TF5qIkrNZ7jJg8YS3TBonQGZQCvWOaiuRA=
X-Gm-Gg: AZFdTZcJacLQhm3X59y6jgFwaqmH5S8uwRXfh0kMgkPvixua/I7B1lP4Tb79yOq76Rg
	i8qJsgv25fRAkR45Pn0R4dl64vH6Bs4+pXImpBy+Dvgz4Kg6zhBdG+PFMh+LgIF1Ouktt4r29ZQ
	PGBB475FAMphpCGRkselI4DuHoTB9oK/guD8D5Bkhqv8KOMnTM+qGJ/q13zHoVlP9OXyMQbN2px
	oH49SPB5g39xog1FSWTjYUCc5HhHVLlenRJh9Y3Lok3uQqgZ/afSke4ZjoyHRKGetCbjt1j1HFb
	rXKzAVDnBNqCLB6Sm6+t+fbiwvlmdghSoi5RCR0WCA4Pc37MVS7VQH2e8g11sO6ozcwZyLaZTBh
	OrNSooWfjbK/OI8B0Txd/pgS+NiPIEgR7x43KnWuat+frhyKuwG/IimqLlKW8XkqXbrXkAKaM0L
	SvyIGDBStTbFxGlCHkO6o0cPnpRLWKw90eVe+oHpJCs4JWqWplsStUgdY1BLr6Hf4CrHNNdEXDv
	lBNBUBIrXBWsIOptuwJVHoA/fIaEcfcOXjGsbEOs41/J8ampSrGaJkGZTNN7e7HFH71xzWpariO
	cLtjIW6ynyyyyrh3/mxABUm2EMmnHMqSljKmO1SRCu9quHhr/p+cMm446+3afVwD7GMRa0spIfF
	6ykpLWLWAJCnMpN2P0ktYFa+pVQg+AuB8QtyrN8Ku
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1553972866b.35.1798627396431;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:08 +0000
Subject: [PATCH v2 03/15] scsi: ufs: core: mask MCQ IAG interrupt with
 quirk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-3-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024318_445900_06F40FC5 
X-CRM114-Status: GOOD (  13.70  )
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
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
enabled on the legacy UFSHCI interrupt line.

Commit 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events") added
MCQ_IAG_EVENT_STATUS to UFSHCD_ENABLE_MCQ_INTRS without updating the
UFSHCD_QUIRK_MCQ_BROKEN_INTR mask. Because ufshcd_config_mcq() calls
ufshcd_mcq_make_queues_operational() after vops->config_esi(), hosts
that route completions to dedicated per-queue wired IAG interrupts have
IAGES re-enabled on the main interrupt line, causing duplicate handling
on both lines.

Mask MCQ_IAG_EVENT_STATUS alongside MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, and update the quirk comment.

Fixes: 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events")
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 2b3de774474b..fe203a948bd2 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -384,7 +384,7 @@ void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba)
 	/* Enable required interrupts */
 	intrs = UFSHCD_ENABLE_MCQ_INTRS;
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_INTR)
-		intrs &= ~MCQ_CQ_EVENT_STATUS;
+		intrs &= ~(MCQ_CQ_EVENT_STATUS | MCQ_IAG_EVENT_STATUS);
 	ufshcd_enable_intr(hba, intrs);
 
 	for (i = 0; i < hba->nr_hw_queues; i++) {
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index fda437491eaa..c0f99c08e072 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -764,8 +764,9 @@ enum ufshcd_quirks {
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
-	 * CQES (traditional) when ESI is disabled.
-	 * Enable this quirk will disable CQES and use per queue interrupt.
+	 * CQES/IAGES (traditional) when ESI is disabled.
+	 * Enabling this quirk disables CQES and IAGES and uses per-queue
+	 * interrupts.
 	 */
 	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
 

-- 
2.98.0.rc2.307.g244b56dba8-goog


