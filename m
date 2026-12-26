Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FFAF606A321
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IzJDI6zq;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FZDa69U/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=; b=IzJDI6zqjniByT
	V4PmsI1FS5oDeymFAlZCtFq+qk08mNkyMhgOBuZULAbGQoMEabkeFmk5yLnq1D8C8xc2ABI0C3wpI
	fzGk6Wo52j5eaThhHmvWNogidstU8/Say0l0BBrPow0VOzX7+q8SC8J4tq6WHjcLxEZfo0jABc5Ti
	fG11ApOUE2hnj+z4KATcHByGc8wtz3oe8IPebO2DMmDwb6ra4GbvWD1hMfygj9n6GXoMjsiet98Ng
	1x2peq9x6l5FCT5TOW4XogaBy1WMqG/ucRbse8wVP1asDjLwI4inZmeyAyPdKR4F/kllkgjagTbh5
	DEJ8WBOMyUC94+bhR7kw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0F-0000000H9ZZ-05ad;
	Sat, 26 Dec 2026 08:19:47 +0000
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzm-0000000H9Cj-2iCG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:20 +0000
Received: by mail-ed1-x532.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso4449874a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273157; x=1798877957; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=FZDa69U/RLmcflAS2IGoldZHl8RGLH62rOju1+h0dF1Oq5go+nEQGbM+5eGiyJHgGP
         UZR+XIEjqOixTl+aHp7/QNC6S57jEYrv7Jglu80cXEoNMbQbH771OKAsEiXfBQqyDlQh
         7Lt67L9pkqsVHD0eVaeTQQ9hrG34gnus2y1zJbJVQISk8kyEXVfJ4JLGocBgtaAs1eG1
         G+b0DkmztEAqQWAzHjpt33G1TjoSPPjogweILKrR+mNPnsKzDzi4z3RMiTiqkUm12SQ1
         5gs9WSwF6aKznC5lC+VAFxD7ci2/KlProGiUvP3tq5Z+g1oKKy8gMuytV6Oz+m3MVxL3
         /x1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273157; x=1798877957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=Q3t8fWLNGMuG4ttNU56PnNoiEqOPkvUpMRbczmc1aBtrZvU1DuCtA74ru4T5shfwq6
         +ZIcEcgdd0pTqt0KXo1F9D7HRBmXy8oFkpeLWw47qHisfIQGxN728pvJrL967WjInvnX
         wq/cJhbPzewWEDXSCxBvIzfTBEIuieTKr3Lq5v5vIXeW1q7tC6DSLLNHJyUDo/jTlnTW
         uxogNpD22kPoILGunxukWIZMcifmRkuXtaJ/pt42mhrpXUx1f6JWfob6yKm0AY2Wdu8Q
         hTUKilLalE4kmwUom79MO2My2Bdp7zHXWHxNa2aHaIZ9UtP9nz7EmBbHXGs0nPpzM5sQ
         mLzw==
X-Forwarded-Encrypted: i=1; AL+hErFjWXTEEJLm34M6mNtQvMauDgbB/fjQ7PQDRaP8iWFnR62G6iMKQ7Q4PkFvFDni7HAX8f8el0uIRJSfXa9lnd8g@lists.infradead.org
X-Gm-Message-State: AB4q+uFAEpvJ53UW6S70qnqGnTYaUwfUPhygp95qs96GaUH+NBdtk4qJ
	18zyupbIC13Pih68xXHz7FrAvM3LHut+UnOaPZPbSwQtqquFQJAw/h8b7C69onEzn6w=
X-Gm-Gg: AZFdTZeFHDoRhqXCgOfs3SiR4/qHtGCZbOqc6wgVer+rdOszAYYRqJrJLEiLJjlGBC3
	gpZ7rWnQENo49WctB1m9KWXBLKir8k8db31dBovt+VgHGlUE2SLQUYdR14G5hcwFAY9KQdFxwka
	irc7LV0RguEdvR88rtoRM2fqJBXE0pKkshAkbm1eu6E19V08FflxBJpT8SR2AnmJHsOs0HMVCuP
	TNbpMCncA9NsDkTxTIa1P99YH5KryzLna4Ekqel69/smNp774HGMe335jDWqCaKsMnlJXVW4mPf
	xU6IqSq+iZguxQg7+4L39a5fMSzNIBT/jeV/PASc88I/xc6M7j6pzLzz/kHxrHi+D/DNCaILbpE
	IROPXFw2iw/uKAuxTBqA2PHM4XyZji3NegWXqqrQDGJjYL/Z+JKKACsc1fVDjxpyAVFe3uJMbBP
	QwxGaIBHCl6Um8hXWzvcmuQOBERu8bToHG3YbEKh/nCOxnLSN31yurwMzmhyuOp+8zvETrLwAnL
	+mH7M+8AGUn3xdj65ojpDW5IIDlxI5KYEc1H4kaT1ktlmDXJviieW+p4ttKUqewhjXsGGnI8Z86
	y105v25+PJ6qcLxCqI8ks0nQGsFBDQlA7y4HvK1n/hcwKbur5sPTvRw+/alr8h9gUZc0yOThuXo
	4iqpPjrBgkIBIBjsTIkNE+dh4lIqmOH9HLfjoC4A=
X-Received: by 2002:a05:6402:4518:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6d2ff20be1emr7236061a12.14.1798273156790;
        Sat, 26 Dec 2026 00:19:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:02 +0000
Subject: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_001918_768956_DBC908F6 
X-CRM114-Status: GOOD (  11.04  )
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0cabb07a1259..9cc8664baf42 100644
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


