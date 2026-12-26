Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A7F1606A320
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U/oTACGJ;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CbNQHsEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=; b=U/oTACGJPDmBjp
	BCbYDXTLRgwB3598nEJh0enVOORhbjYM8YUmhuKW7ARN5+PqV0icZ1///AmoD2feCmva+RimMWaWP
	wFFcRcuvqW7ZKmK495Zgmde7S6o2cN7SkwC3DfEIswO3Nqw9I97sunMQrkC9J0UqXc+B5gjzR5n+j
	ohAyAFLeGZMc9Wm5OhmDg2EGozYGG3Q4cmZaxOgLdmuLFNo8yzWl1sgI2GvLcD/pMl2dMOSQoXh+G
	I7gk8AR39Z0mOQ1+U8PDdFUlJX+8c+JOAsOicRE7j5AAYgJ4GTl2mktLTDavYJ2BrUO287MXX5kmN
	SqiCDGMWu6vXARpMRqXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0G-0000000H9aq-0ort;
	Sat, 26 Dec 2026 08:19:48 +0000
Received: from mail-ed1-x52f.google.com ([2a00:1450:4864:20::52f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzq-0000000H9FW-0lXN
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:23 +0000
Received: by mail-ed1-x52f.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so4161210a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273160; x=1798877960; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=CbNQHsEIzHD4HL+A57ROM4LIDjT9eXEirvzo7mM8LyPD+B32dh3fPGNb25ZAykQEZj
         50VDv5FB7j1+xLdMLN6JMYL7wE++Manw2x8H9mctFl1bYobF906ws77q4us1JmG6hLs8
         qcwI7KZ1/n9OTpdE8Dt5A61//uUcEKl+JhXXQS2S+RGgD27L8EZBk8IJ55jjl9n2vG3K
         F1V3hLduF1xA8LTW+L6x7ecEDU+IL7Ht64VXO79tJYbpnxX8zovNesmApvdu3vPuZyY4
         fqM8gJVsAhjtp4vaDYpFk27B+Yj1YiIHqlcmEDqzjEgewolXSbw2kdpMucQkffU16Fi3
         h/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273160; x=1798877960;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BCWPl49qFYcW0Md2E1C99ScZMMqlVL0gkw4NJkfFkng=;
        b=lda41FuLrve++t/1qCNpI+JGGEzTHEDMALrtI37cqsHpqhyDCIdM5wt9t+NkgKhpZX
         f+FCCwBnY9v91TpNA5XsZ3NkctpDN1SAPEPPBHX4eXE9+68Jy1eC07J+zpy1xjZSb3C/
         6e+0/5tP6dUko0Udcue1A9wBSznRcE6N6ZBCj8K8JUwm8nEizpmg4WNhkcGbxfFB5lPr
         TvPn9PoddQRYc7dT2J78dsoaFaEdOIWtCvtNnIh8F8ovM0nHkz6pC1TJ00iTJqtfgbVc
         Zk3KoGRwr8cZ1OMuCPDbiaSzBmG1cAGI0IWN3JmoQFFUdegUDRR/CQXCuB3m78dc2bE+
         jI6g==
X-Forwarded-Encrypted: i=1; AL+hErHfhFc6adTPffhUcSwtDgxR3D4nJU9BDuLQ8oeoslCGTEoQugQslJSQc5Ge/+7q35nVlqkabh4QJIAgf8n/Lirq@lists.infradead.org
X-Gm-Message-State: AB4q+uGl4BQ6RAWHQsvrkeWG7r+fmRg/T86qr8oEO9/5ocHO170JKQSs
	ue9V4A86Ulyg/iKom9PSE94eAgqoiWdHkybH2Fz0jpi65etOTuU42+A/cDSa62WEnR4=
X-Gm-Gg: AZFdTZfDNwqLFokcDjVv2nJu7BFZ7bMpkctu+b1Jb/nYAnSAASgdTw12Atm+C7J+ZdL
	BNc3GN+nKwV0Bat2qB2HUkXMvkBSgBSZU0JUE0ZaEQQwrf+M3By1TbKw/f+1eBRV2wV8wSLb/65
	htq8QzNz5RPsQaPKDpNycP7bYbkw5HaZN7G4V1hIq5hXQ1/YNZQbS5I6/+4lXYY+pD+ZGHcP9M3
	UoaDw/GhX7DjMNtWHOVFrtRMTyuBmQTFFqwbQ8RtV3nM1hAV50Oc+ntOaoGACOxpWF0+e77Yotm
	vur0MZLlKhXNzgiuUuSlDecNLa9TxxqWBj0dy7qBGHcKyMEQtOGavwyg1R2raIeFRkWtW2jtM25
	h+WJG+NgAhSdy9+mHiKdkcYwLTtkutJgSVItcmc0jT5iVzqAm/rvoK4RotRc/hwrBJpjY+3NQTc
	ajHPHn2UZXsXaEcHMxcL2bxs1F4sGhl8/ckf3X/MzLvF0L460Pj7wX54URmjqmfAziWhwAJSlob
	dGfVfOWGq4Y2BS0bjXNdaiPqY4KPQIogZdN2O7T4/OxiQ0nEU0d36wSvHOv7VgKUZjyCbAOrl3G
	wHKyVU5O+NioWjzidiFVTjqAkQs+ikMc1Ny6SzWS6VDPKZIuGOJ32tPlNi49xBx5g2fpw5dinSw
	vqg81GnAL3+YmF7fxx3NIu1LgcGjnOty8newgTJc=
X-Received: by 2002:a05:6402:5106:b0:6b7:8ace:4be0 with SMTP id 4fb4d7f45d1cf-6d2fed37720mr7088956a12.15.1798273160331;
        Sat, 26 Dec 2026 00:19:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:04 +0000
Subject: [PATCH 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-6-b40144510d55@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_001922_305934_5D9385D3 
X-CRM114-Status: GOOD (  17.91  )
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

Some UFS host controllers mishandle requests whose UPIU has task tag,
LUN, and initiator ID all zero. In MCQ mode, the initial NOP OUT on
reserved tag 0 with LUN 0 hits this combination.

Add UFSHCD_QUIRK_SET_IID_TO_ONE so SCSI, query, NOP OUT, and task
management UPIUs built by the core use initiator ID 1 instead of 0. On
task management request UPIUs, update input_param3 alongside the basic
header IID field when both are zero, as JESD220 requires both fields to
indicate the same initiator ID and matches tasks by IID for QUERY TASK
and ABORT TASK.

Also replace a zero initiator ID with 1 on raw BSG and RPMB UPIUs, and
store the effective initiator ID in lrbp->iid so ufshcd_mcq_sq_cleanup()
programs the matching IID into REG_SQCTI.

Hosts that do not set the quirk continue using initiator ID 0 with no
functional change.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..8352c0dbda2e 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return (hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE) ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 81bdc7f66f57..0278d1f4de5a 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2843,10 +2843,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
 /**
  * ufshcd_prepare_utp_scsi_cmd_upiu() - fills the utp_transfer_req_desc,
  * for scsi commands
+ * @hba: per adapter instance
  * @cmd: SCSI command
  * @upiu_flags: flags
  */
-static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
+static void ufshcd_prepare_utp_scsi_cmd_upiu(struct ufs_hba *hba,
+					     struct scsi_cmnd *cmd,
 					     u8 upiu_flags)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
@@ -2859,6 +2861,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2893,6 +2896,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2911,7 +2915,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2922,6 +2927,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2945,7 +2951,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2971,7 +2977,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3017,7 +3023,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7646,6 +7652,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
 	task_tag = req->tag;
 	hba->tmf_rqs[req->tag] = req;
 	treq->upiu_req.req_header.task_tag = task_tag;
+	if (!treq->upiu_req.req_header.iid) {
+		u8 iid = ufshcd_upiu_iid(hba);
+
+		treq->upiu_req.req_header.iid = iid;
+		if (!treq->upiu_req.input_param3)
+			treq->upiu_req.input_param3 = cpu_to_be32(iid);
+	}
 
 	memcpy(hba->utmrdl_base_addr + task_tag, treq, sizeof(*treq));
 	ufshcd_vops_setup_task_mgmt(hba, task_tag, tm_function);
@@ -7781,6 +7794,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7945,6 +7960,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
 	/* update the task tag */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* copy the UPIU(contains CDB) request as it is */
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index b5327dc1d021..63b79ebd1ea1 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -828,6 +828,14 @@ enum ufshcd_quirks {
 	 * allowed by M-PHY spec ver 6.0.
 	 */
 	UFSHCD_QUIRK_EXTENDED_TX_EQTR_ADAPT_LENGTH_L0L1L2L3	= BIT_ULL(28),
+
+	/*
+	 * This quirk indicates that the host controller mishandles requests
+	 * whose UPIU has task tag, LUN, and initiator ID all zero, so
+	 * initiator ID 1 is used when the UPIU initiator ID would otherwise
+	 * be zero.
+	 */
+	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog


