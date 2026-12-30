Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1970606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yzC7YMvh;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zv4W+4rZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=; b=yzC7YMvhCGuPNm
	xEuZaFKWNQ8M2+B0SWK/sB4IOTxrjaVM7nZkHppaskoZROlsBqBHduwWh+eTm6qwqmccxJ9Vy4pYW
	0u4DVxKjgnAK2Pe/p3kr8gdkMIAeQG3p7iiC+qkM0/fLPyzSON/XufAufiDVT60gIfsYku3xWyc29
	6avmnckPAe/V6XRmmXRHAJwT19dF3GGloOzAU4ZAgW6VPyQvhjdxBatCuSTf3ryqQz56MVfQImaSB
	di8V6fl4UFDMrmcOBCHUZQJs9C/G7bx8+rXD3GV0mMjAT4BHcvtv7HHpqKAG18PV2MjY9FjyO+HvR
	ak7y6J7sVayqiTrkDsZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9p-00000005R7y-0Yd5;
	Wed, 30 Dec 2026 10:43:49 +0000
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9L-00000005Qm3-3btD
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:21 +0000
Received: by mail-ed1-x52e.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso11534348a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=zv4W+4rZ3A7tYq1kCDCe455rbF9mWqphx+QNCPuT8GyiaY522fpCpp+MdEBzkBoTUN
         yzscbVv320MJZkG4bhtHM2DY9qaAxTJrDODDYWfCUGynccN9QXy7GuEpQlmf6C0IcQ2N
         pZAEm+U2+mXz2QgVtfPEI5k8Y4Mb4wEB0y6nvYmbNe6KP6LRmqjM3VmOEK7dtDx0q+Gb
         dYUlvDK4othy848rxdkyHHEZxNJTCOvXxWJ/rN+3REbo6FMi/roQlNRfrH/BuIxdPLmK
         5J1U/jAX8t3DMSaMVQ93yoxfYzGuiX0wX93RSFglpYqxaV5CqaF4Zq7zRWWG1auvdexC
         9ZFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9zfghZ9cZoiaRsdXMn35wMmdksIKYUH7tG4PyUCun00=;
        b=H+lK3gcRRHf6R0CfpGoYxXMOUqLI/xufo4PxadtxmNCD7yRFuofnb/zkmJ+GSI2Uc4
         K6GxYlFHqgGCCakBCXwVyoqChMmp6pKkwQFpthtPnsXYKQZa24CTJZuCAPAbUIx7dTIe
         AIfOUjjYy6z02Jmz/RIdrzZwh3E4GQICy4JIUBn7IBqEjToDTZTJlsfcLcP+p8hOUJmt
         PYh/yaCShbOfBSGwomGlI555WpT/KP46ZtxyUHoUlZYse8NyVrB6vVwgBGCqq89qI7Mp
         YuIzIYqWcqQPo0mearWyHIGGn0jV4L+O4zsdBL9Xd6OoFfr0L4dO2Kr/ACHT5gGNYJqT
         aGAQ==
X-Forwarded-Encrypted: i=1; AL+hErFSBuvBUFPDYCYwigBDxDtFBqmRZj/ZkBqBkau96oBgXnNNqxGjy00ZuEHn2eGymfc/rcIptc9WY71RJZnih1R/@lists.infradead.org
X-Gm-Message-State: AB4q+uGIpaahJGVB+fi15u80/Hi/zpX4fPtGvEiizP6s4R8zc4gzqkz3
	dYR6gTgiI9vbGTqmYWRgJ6PQ/1ods5N6HE3JVODh01RN+GvDBnHbCKWOJMXHBvG7XmM=
X-Gm-Gg: AZFdTZf/5AbK11n+j2zlJd5jrAvAur8zKYXrmmmn5r5IEVcJM/i2RcGnKfXG3bKO8m2
	NDU89GJmP5YRQN19vzGjI4OyT+3++3F8ee7HojwwOpwZsqlomuGdXdoH77Ml1/5iHYMy9pxbjNi
	kEpKE2mkwNCe+YOQ/BRTE8hThfTWo4Y/FvvKgsqQV1eBAbM+oCySIX7Zfr4xvIFXt4xzv7xbGR8
	n5l9YrD6D1z5DSrw0rhq/agJH3zqfwnTdS+KvO335PjNaB9kZmuQhWcNh8jVA+Ls/48w9C4Tqam
	G+gBIBFfqfR0CuowQtizTk2j4hrgd7FPatmdPo2cROQBTtIhH5dM/bP8a6u7z0ns+PV4ffDJnsF
	E0lnCNIysh6R/OzODR4fWBO27XbsuoART53wvRD7Um+pkr4mBgKjTtwKdSFGxKkz8OMlV3O8xE2
	DyG/MJlGk+Jsr/idz72hZ8yB8VurQjj5arnsl0Mi7fxtOBX8Vtt78DkZ8JiAflIGsjkzDQ8c5Hu
	vgS4QVQWHYKYvCp3gHe8Lab+/NXkvn4g95XuLWl4ii6bL6fcLo+OCp1PJUi5vvRzCMJEteX2wIY
	uGt4T+ylqhCNAMeb1CyHWY2qCUtYww0XxyhPRAZV6rHWO78ddijWYGiWFp+aQPI3L+e8/1Hd96U
	B9TV8lkN6x5hPH3DWVHnTVG3ImLq1Kbv7AvVNfeg=
X-Received: by 2002:a17:907:8694:b0:c59:e8cb:8680 with SMTP id a640c23a62f3a-c59e8cb8944mr1515874166b.7.1798627397908;
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:17 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:11 +0000
Subject: [PATCH v2 06/15] scsi: ufs: core: add UFSHCD_QUIRK_SET_IID_TO_ONE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-6-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Konstantin Vyshetsky <vkon@google.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024319_959856_8CEC5277 
X-CRM114-Status: GOOD (  18.53  )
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

Co-developed-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: Konstantin Vyshetsky <vkon@google.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd-priv.h |  5 +++++
 drivers/ufs/core/ufshcd.c      | 27 ++++++++++++++++++++++-----
 include/ufs/ufshcd.h           |  8 ++++++++
 3 files changed, 35 insertions(+), 5 deletions(-)

diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index f94084f7c118..764d762a74a4 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -482,6 +482,11 @@ static inline void ufshcd_mcq_update_cq_head(struct ufs_hw_queue *q)
 	writel(q->cq_head_slot * sizeof(struct cq_entry), q->mcq_cq_head);
 }
 
+static inline u8 ufshcd_upiu_iid(const struct ufs_hba *hba)
+{
+	return hba->quirks & UFSHCD_QUIRK_SET_IID_TO_ONE ? 1 : 0;
+}
+
 static inline struct cq_entry *ufshcd_mcq_cur_cqe(struct ufs_hw_queue *q)
 {
 	struct cq_entry *cqe = q->cqe_base_addr;
diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index e228fa2f7a03..8a145c14a08e 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2840,10 +2840,12 @@ ufshcd_prepare_req_desc_hdr(struct ufs_hba *hba, struct ufshcd_lrb *lrbp,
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
@@ -2856,6 +2858,7 @@ static void ufshcd_prepare_utp_scsi_cmd_upiu(struct scsi_cmnd *cmd,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.command_set_type = UPIU_COMMAND_SET_TYPE_SCSI,
 	};
 
@@ -2890,6 +2893,7 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		.flags = upiu_flags,
 		.lun = lrbp->lun,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 		.query_function = query->request.query_func,
 		/* Data segment length only need for WRITE_DESC */
 		.data_segment_length =
@@ -2908,7 +2912,8 @@ static void ufshcd_prepare_utp_query_req_upiu(struct ufs_hba *hba,
 		memcpy(ucd_req_ptr + 1, query->descriptor, len);
 }
 
-static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
+static inline void ufshcd_prepare_utp_nop_upiu(struct ufs_hba *hba,
+					       struct scsi_cmnd *cmd)
 {
 	struct ufshcd_lrb *lrbp = scsi_cmd_priv(cmd);
 	struct utp_upiu_req *ucd_req_ptr = lrbp->ucd_req_ptr;
@@ -2919,6 +2924,7 @@ static inline void ufshcd_prepare_utp_nop_upiu(struct scsi_cmnd *cmd)
 	ucd_req_ptr->header = (struct utp_upiu_header){
 		.transaction_code = UPIU_TRANSACTION_NOP_OUT,
 		.task_tag = tag,
+		.iid = ufshcd_upiu_iid(hba),
 	};
 }
 
@@ -2942,7 +2948,7 @@ static int ufshcd_compose_devman_upiu(struct ufs_hba *hba,
 	if (hba->dev_cmd.type == DEV_CMD_TYPE_QUERY)
 		ufshcd_prepare_utp_query_req_upiu(hba, cmd, upiu_flags);
 	else if (hba->dev_cmd.type == DEV_CMD_TYPE_NOP)
-		ufshcd_prepare_utp_nop_upiu(cmd);
+		ufshcd_prepare_utp_nop_upiu(hba, cmd);
 	else
 		ret = -EINVAL;
 
@@ -2968,7 +2974,7 @@ static void ufshcd_comp_scsi_upiu(struct ufs_hba *hba, struct scsi_cmnd *cmd)
 				    cmd->sc_data_direction, 0);
 	if (ioprio_class == IOPRIO_CLASS_RT)
 		upiu_flags |= UPIU_CMD_FLAGS_CP;
-	ufshcd_prepare_utp_scsi_cmd_upiu(cmd, upiu_flags);
+	ufshcd_prepare_utp_scsi_cmd_upiu(hba, cmd, upiu_flags);
 }
 
 static void ufshcd_init_lrb(struct ufs_hba *hba, struct scsi_cmnd *cmd)
@@ -3014,7 +3020,7 @@ static void __ufshcd_setup_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd,
 	memset(lrbp->ucd_req_ptr, 0, sizeof(*lrbp->ucd_req_ptr));
 
 	lrbp->lun = lun;
-	lrbp->iid = 0;
+	lrbp->iid = ufshcd_upiu_iid(hba);
 	ufshcd_prepare_lrbp_crypto(ufshcd_is_scsi_cmd(cmd) ?
 				   scsi_cmd_to_rq(cmd) : NULL, lrbp);
 }
@@ -7645,6 +7651,13 @@ static int __ufshcd_issue_tm_cmd(struct ufs_hba *hba,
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
@@ -7780,6 +7793,8 @@ static int ufshcd_issue_devman_upiu_cmd(struct ufs_hba *hba,
 
 	/* update the task tag in the request upiu */
 	req_upiu->header.task_tag = tag;
+	if (!req_upiu->header.iid)
+		req_upiu->header.iid = ufshcd_upiu_iid(hba);
 	lrbp->iid = req_upiu->header.iid;
 
 	/* just copy the upiu request as it is */
@@ -7944,6 +7959,8 @@ int ufshcd_advanced_rpmb_req_handler(struct ufs_hba *hba, struct utp_upiu_req *r
 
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


