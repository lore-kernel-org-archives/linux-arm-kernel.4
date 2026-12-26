Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9543606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iCFWkUHQ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=i/5aW56N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=; b=iCFWkUHQjpmXF0
	m0wOWjZLBEt8ubcYh2PhdsO/9qGsDKtyAajotr3jWyWcXUCXg60WP5/uiLEFzdGhY5Erq5e8Nd1Eb
	5ITNwtD7RhZeC9dO52yMZ+shK9zr/eKm1ZLW9GRJqDemlXRlNrjwHM75lYWPhsV3OxwnT5/LimAwc
	5to9kXFxOzy1GD332bb0gA3J61+mByWlcqSnBfmmmVyzNBvCrO+F0WkWzujtPck6ysJnXbwKIzh+F
	EAYzMURelDErKYCTbPR2Css/SVALzk0SMVdUJHzan/UOvDVtX45rfDMQU68Pq2mZpHLy4YWnhPn6D
	lAMXer7TCfjbd12TQEmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0D-0000000H9Yv-2Zd1;
	Sat, 26 Dec 2026 08:19:45 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzk-0000000H9BW-29B7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:17 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so4550628a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273155; x=1798877955; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=i/5aW56NrKYgR72BroGE9x0K5VTuoaI8r3YUyCf+lsf3l4LPQ/diDtDwW1FsG7/dqF
         31dLWL9K8g0pGEGzuJLjP133lZ8c46+p6ya2KfFW9TsQVxy9IB584S2Lt6l+esIDULa1
         +usdpe+d7hdaBlie8iBL4jwGfEl/mEUOZCPXFbkulNwchyfuu1j+XAepHB5hUrMAa2pF
         RJddzQz+orYl3R2Mvd+awvBgEDvv4H68z9mBJsLXXqVbE1TwGN6lfbh+8yxPmnf4s3cB
         5vuLymK+44JscXd5+W72mwJZfkcnEBPeHD80Y2hhYx5MoY8PtSG6R1pPBOF339s20IDI
         xNHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273155; x=1798877955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=DmCrgJiWZHdraflkOwTme/D/OsAKVdeKzqQZiE2DBisEhU0bq+OUEdnsqbUEhc03lh
         cJjYCySBI6Jk/XfWy3fv2AXk50pLMIvEqbFhiCbilvWH6AJpR99z6fcklaLt45IPQPZT
         4hqVNLMYhM7trOWHWG1tZkDeJk25hmLUnwWSnszCk5RdLRNOduG1FfDxGpOuV8ohucnT
         2c4Xpgc/NThrs2p1ItAANypqJjZnMAD92nfwJ6U19oPdcd9uhwFAz5msEv3vopR3NB0y
         uOELKAQT7MhBqFFz33AZvAL3G0hCwB63a+vw1zoUwwSiJ/tdVUPZd5B1uRh6u8mL4+/N
         UNMA==
X-Forwarded-Encrypted: i=1; AL+hErFLRvRC2+E1ckMoiq8Hl6cymlnZfemasEvYeLjGy4gIuOPBNo5FbJcuhqw2meLjADH+RVifmbywxrP1OOG2ut8Y@lists.infradead.org
X-Gm-Message-State: AB4q+uFbIWQIta+EV6cpChBIU/MbzKzja6BzHu5Ct5jIH4GTMKa6ghjV
	EEJQ5tbDP7/6gL5ZlbHpAjpfMf4VbynXfejyoEblYqCwNNZhQVYMRVgGTCffAdy6DfM=
X-Gm-Gg: AZFdTZd2R+1aK9eA/4IfFpQ+rnWrtdmNEGSJVXONT3Xda657pe4BbSZF8VM2Pl45MqG
	tRjKv4f6LmCJbdCw+ntumrcG5rs96ZruVZ0vBPvrzaxEgOrbjHb5hAGDMZ+opsgXE7gG8/5n1hs
	VRwN2S02jl3+R1vC0NYBfMR0LZo+T6AuSqEjGTnPnKquZY/2sjV6fcqtAc9VcmQZts5mLGrOCoW
	K3y+nUTMuwXnYC0B9EtRSc2SUv54ItFGVfUl3ePUADd4TCKwZt0PSfn7UDcRNFw5YqfQDVummP8
	dGNPuDsMfd1jwnL5vc95ScCztcwhFa8psjKRpLL2PGmiJvsDCfQIkRZqDiGA+ByK44lni4hJBga
	onukVz3xF33nphVXiPHFVQHq7SbL1z55AWe7Qq/j69Xxrjzi8c5yqMKxOvcUU0vzaAAnZ+RxpV9
	OFRg9DQK8MBPhpotkkCBGicFeIeajnEWIN5ZMKY3TuuUpVMleYTlpMbGSdbkecD3grEbWxo70jx
	zLlLAhUyeRHRYhZpxrKj8v2M+vzbgYc0ys0JK3nZZFoLl0c+6+PUfqsCTI8vxm6z4QdlKv4aKLk
	ln75G4aa3taPilBtMK8ogPanS1eAWCgRSpwKOW4+7eSZcQ5hU98v162J7oSd3SwKugbbifcaZ7P
	SeQOnrl0GkTXtSP01PiZftr8vENTjzXRojE+kTQs=
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr5560664a12.2.1798273154965;
        Sat, 26 Dec 2026 00:19:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:01 +0000
Subject: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_001916_788370_406C5811 
X-CRM114-Status: GOOD (  13.08  )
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 5d3b30a30b6d..0cabb07a1259 100644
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


