Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D433E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=F6O8RZmD;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kX7Zp5rr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=; b=F6O8RZmD7qmYj8
	a1y7HguibNXDKSRuiTsxsINm+K3ZYM+xMjLD52H9hpbsGGmmHwV5Cst5p4uJKGfFPFt0lHAPZAqOe
	SzyDNJOnZ21W4JCDvF0Ce94FGiMmdsQ/yMuA8x8vDgIIQSDD1KyCs6IE2rKfyRyLqK6NoKvyD0DW9
	zVO0EKWfChS8mS8xj5MZDuAi+u4lLYcap6uZkg3GobbptCMZflC1lAZW+twQnWeEk5Z6iru9HpIK9
	a7KK9qItJWU486YzMLYQQDErvP/lmqw4OsDTbq2w0/pP8BXr1q4WxI3G4U8dDicFLT1xnv99DzKXZ
	eZzZrTX3lPus+5WXUXQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9W-00000005QuO-1Nus;
	Wed, 30 Dec 2026 10:43:30 +0000
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9K-00000005Ql9-3j9S
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:20 +0000
Received: by mail-ej1-x631.google.com with SMTP id a640c23a62f3a-c56ac34384bso999043066b.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627397; x=1799232197; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=kX7Zp5rrDO4rJoHbMNvynxz20QVI5m6rrgTGDphmDXII9zJ5ESjyR4l8jiyhHNDc9b
         pBJ8j4xNWQLK1SKIb9gyR1QmhDPYe681L4Mtt6qGIaaUR5a4IIgU1pE7AqkToquBS/Jf
         faVhxfMaUr7Gxi0kIyaE6oqRugSUTmjOZomWP0lhIsAOpGA6yKSgJgCDXQz59Vdgc4zi
         6aFkzf+tEexgNE8iiItc5H1nlilopkTiaVEdzQ3llDsPsrGNxqXoroRTjvwhPlEmgPr/
         RGme/vKqLzolFfYLuTPy+DRw8oVI79eIQUqJEsCu94GofMYfrvRaAjQi9g6Esd/u1847
         V5Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627397; x=1799232197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=fXS9TMDyb2SEUKDJb2aj2RFSpHTFwMqnJLszTSVahPlFdCzF4t87qNT9wWcDtIC3Y9
         9YqOe27ZYLT8uAuSLm3eAuL9wKqIJ3/A4z3ExUljaVnT2DwEsoQiFpAXmCGSHFpL9Yo0
         B3IvVYcor5S1+P0g+X3DuzObtX6S9QDh4CQ9FxslyIJBWC7rybu8xqr+IsqmNIkbq2pH
         AQZPRD0Q76ytxKzrrElNEmA19efSeAI5q/qPfAUMjqovHG6IvEPtWyZx48v8DkUupoHz
         h/6boIOwwWDthFVOMyJyYFpbp5gJ/JeyJJRNvArIfq7mClLuHdR4fDmekM3Cwqu1Nov1
         cm3A==
X-Forwarded-Encrypted: i=1; AL+hErFFPOrP1gj8Z65DT3fd6oR564NCjJJ9rmutS9wFh7oFvbsFO6zFvcGnHsF4XzeXCEiQSahkbjoFZPiAFwdB2CWE@lists.infradead.org
X-Gm-Message-State: AB4q+uF+7tFk0YPQqBNZgubxpkoNe2fyrX1uDZPT4lxzWHjrzmbQRo2/
	gd29zMW/cH5Kp7fUYexoNSuUrziwLMT1LI+hKM1EuZ1ZbJvkodzu3Df6LDorUwW7mJc=
X-Gm-Gg: AZFdTZfAPQx6uoexkfvRveLh8T00OA13myw3KzJKV9p33jV8eFO7jtAvz0iuIsJpl69
	8+i38JTxmPaq22sNxu7NLqLJEy9xaHNIazkEW8Li54/OFN7ohzewwajby0uWz8YwtuUNmZHJKjH
	YnOGShvUCLbnQ06WNsyooRaOY3XYp/cy2x81JNCA0yC0dqFnYhR8y0YVWzctLJ8mP0s9vS6hPJ8
	1x9d1ruonySR7Frp9tcYMIWOiScI443CxnKxnFlV2Np+6hFArrcMoO4Rej0HTQgY3yTWq+KXszN
	rHm7nyxuucsj7wPL0T23QjRzl+s4Iit3LRdWg92rZA3KDYgGI0FH2VaZRcCklwQxrv65s2s9kaT
	8xsSsnx5KMPJPr4VFc10BxB6OBOnjzTAz1gcWYQiuYykRoYPV02vTVKmCFPCMfOKEvsb9HppWR0
	aFKp/BAg7R+pzuSCUsvYv/gx6RTocDi9Lyeconqj8/GIfA5kxWT/FQfxg/Iy2tlUS9RgSzt7/CI
	ItfSo99jsdOErqCzwyq99WweYT40Ox35pzuvQ/qjYM1lHodd/+itTQdJYfRcd6eibNGHhPm64/z
	6ViFTDLoN4KCF5APjxuwEEW3GLIO8l3INPHcnD1xFOGRd79O4fMHlR8soMRirpUiNmN/4sw+FKS
	bTmNbdlHqzLD6GcEsQ/zrW55LsQ+jjmqvpCEWjYQ=
X-Received: by 2002:a17:907:c613:10b0:c5a:965e:915a with SMTP id a640c23a62f3a-c5a965e92admr14458566b.40.1798627396899;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:09 +0000
Subject: [PATCH v2 04/15] scsi: ufs: core: export MCQ IAG register helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-4-e7a333deffb9@linaro.org>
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
X-CRM114-CacheID: sfid-20261230_024318_949550_D4B7BFB1 
X-CRM114-Status: GOOD (  11.61  )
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index fe203a948bd2..7b9cf420a6b9 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -277,11 +277,13 @@ u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i)
 {
 	return readl(mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_read_mcqiacr);
 
 void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i)
 {
 	writel(val, mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_write_mcqiacr);
 
 /*
  * UFSHCI 4.0 MCQ specification doesn't provide a Task Tag or its equivalent in
diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035..f94084f7c118 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -78,8 +78,6 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd);
 int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag);
 int ufshcd_mcq_abort(struct scsi_cmnd *cmd);
-u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
-void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 int ufshcd_try_to_abort_task(struct ufs_hba *hba, int tag);
 void ufshcd_release_scsi_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd);
 int ufshcd_pause_command_processing(struct ufs_hba *hba, u64 timeout_us);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0f99c08e072..41431b4c690e 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1524,6 +1524,8 @@ void ufshcd_mcq_config_mac(struct ufs_hba *hba, u32 max_active_cmds);
 unsigned int ufshcd_mcq_queue_cfg_addr(struct ufs_hba *hba);
 u32 ufshcd_mcq_read_cqis(struct ufs_hba *hba, int i);
 void ufshcd_mcq_write_cqis(struct ufs_hba *hba, u32 val, int i);
+u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
+void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 					 struct ufs_hw_queue *hwq);
 void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba);
diff --git a/include/ufs/ufshci.h b/include/ufs/ufshci.h
index c3537bb544ae..c3d6c3961e61 100644
--- a/include/ufs/ufshci.h
+++ b/include/ufs/ufshci.h
@@ -11,6 +11,7 @@
 #ifndef _UFSHCI_H
 #define _UFSHCI_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
 #include <ufs/ufs.h>
 
@@ -98,8 +99,13 @@ enum {
 	REG_CQUBA		= 0x28,
 	REG_CQDAO		= 0x2C,
 	REG_CQISAO		= 0x30,
+	REG_CQCFG		= 0x34,
 };
 
+/* CQxCFG - Completion Queue Configuration Register */
+#define CQCFG_IAG_MASK		GENMASK(4, 0)
+#define CQCFG_IAGVLD		BIT(8)
+
 /* Operation and Runtime Registers - Submission Queues and Completion Queues */
 enum {
 	REG_SQHP		= 0x0,

-- 
2.98.0.rc2.307.g244b56dba8-goog


