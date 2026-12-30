Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3101606A335
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E2Y2Ex1M;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zamznErV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=; b=E2Y2Ex1MXUoaMj
	a/fp69FhgQz2D510oGlEoZVIlzerN9OckGDuzUaoJJQdWswWTQ3NTcgVGomAVFqhb5GIT065LOYzX
	xt0JWtJddJf2RV7mPBDnSqtAjx+61dtqE8Bj2cecfUrfGK6J1qvdwdZJ/E3jc85oQWZw+d9xGIb8W
	MI4JGWtTs5myJr9rNgjTFt7TE2agRHrNRHotczCGGmHbpGtOYXm6vqLqsj9A4XER9LlVHbD5o1Pgy
	Y5p6gvvWu2GmwBUwvDyEaFYb2AA2p6kbO07kQfs8WewwZZcLIZt7lN72qUXrF8QZT3B7HD85vpH96
	TQ6tQEtTdIL9mWxL0Bww==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9p-00000005R8C-1BXb;
	Wed, 30 Dec 2026 10:43:49 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xir9M-00000005Qm4-1PfY
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:43:22 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5130321a12.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=zamznErVYGgmA1bJUg8iQKuUodJnuxVuh+Gvma2H/a7t23mm5P5Ps7zmezhOZzCWJF
         QSM0AGd27rJdFvVtstFj0KrVqLnCPanEZ9BfyYxy+2ydVkQiu0e/WXuooI4S9K4RCEGO
         +EotGxq4rMj1WYvi3b9Qqg5SqSqh7RgMJ3hDXUJcyXQ2r/kMffICvY7ggyfWyjt13Xe5
         lcKdJb2oWGhkWeHcpk2t+g4iwNIfNNWRJ799X8pOm7cBQEPV4rGgQG2an5ZsiuZGz4rS
         mwtFCBJtF959tXW53YbVfvMMLZWZ/nUiz1yYbo8/4mxw8BQAUqEXC6kJOPRYNiUG8rjC
         cmFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=A/qXUg5SWTVchKpfiRoBMqvYxiU4aPiem88fc+qlcCShhEX3rzKyYwszOfE+siWyEE
         TXxympxQpG04KHnMWntkBoxGlQcYo7TWgyo7YMFAQ4TUFxp3RcyXmZ8KJfw46/TQW5EV
         Q1lJ/McrICJBp5BxE8NSFep9WhFt4+A7dKyiow5GlIeSNlcuXdz4ohGjBnye6oG9W+hR
         CbwATxT4TMNWJ/AYaylCXQAteEhS17OXwNTkdeOeiqjbx6Kf6DvV2MAreSkBK6T3ORwl
         hJIMJrBcT24i/S+wacb5+DEw0CbN1r53WtqbQ92QJKsgu6wMCr9a26FNRS5P6iQZ5pO8
         DShQ==
X-Forwarded-Encrypted: i=1; AL+hErHFrKjjla3FpjhXQHgo0OsRdGxsIFbDhKLXsVVUX/qyTFYI+f8PaJfJrLsyz5okpkqDsn+SRjim5Mr964bDwf5p@lists.infradead.org
X-Gm-Message-State: AB4q+uH/EQu1HUEXe3gANtSY+qzmIcaLG2JNmKfrv/Ue8iWJz4Er3OEC
	lFEp/ul78hGbyBB69hjbcvUx8w2sPFm2JmzHh/euGOAK1qr0Ll5iuoUKk+yqRpHPwgE=
X-Gm-Gg: AZFdTZcaP1Nxi3j7rHdowO7YRxArnjSUQOBF4OGOQIHkTyucgKKV1UT1ghbjUR3fcXf
	141zyMrlGNdos+4CG4WPImDdU8RG9Es/JScsFrDD53z/LIEbN6B7l7oeDa+yGaeqg078OW0T9zk
	pfsS8cSIFYT0m/BJQOHYp7f+nmrurqwPHbd+lkhZICEX1Bu0NvhsBhu1LKfw4rv4HDcFZ9mEg+H
	5L6imKYyWMYA+mCyYE90QpS4w4+MAxCEfkOweKGm55sqSxUQtJZRXEGlneu+jTSGbP8g1IEov4v
	UZf0+k11Iv1XlEZb8rk6VV98EgOqG5+Mqocl9KHv0o1Ma4JvKDyyqmclXeEt2wl5Cpwh5+qqMoy
	4e3oNvTdHoDQFO+54uNnJ8ZGHBOzX++bUMq2kFrlRIHWtQ1fU/bmsOXSSeDjRDMRtjDJeJxwx5a
	1ZEi+C0CmzJjswwr+ed9hlWTnZcMV0Aoab3x/gvLD/K55VTL9GyTlqBEVRet9LF12K8d05KaHTv
	2kP4O4LbYUdtRYDJ7uyNytPwS0CcpEOcHreT5DkamiQ6a1TzfJOMsIb8sLTYXoN+DH6A5IeFolI
	L7jdnbhdO1Ba6dz9dvqPmXJIbA8yTHTuUQkFSkZVZsqjso1g5GcpOL51/dr8/lCHRZgmuUfA4Bg
	a5PV4IMInjShAOu/cQSTNsNzhNkWNaqgwHdaV1nku
X-Received: by 2002:a17:907:3e9a:b0:c59:e0a0:54dd with SMTP id a640c23a62f3a-c59ea5e30cfmr1574136366b.7.1798627398359;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:12 +0000
Subject: [PATCH v2 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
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
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024320_413433_24A74326 
X-CRM114-Status: GOOD (  14.76  )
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

From: Bart Van Assche <bvanassche@google.com>

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: Bart Van Assche <bvanassche@google.com>
Co-developed-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 29 +++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 8a145c14a08e..cb4c114ae8b0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,10 +16,12 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2594,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
 	return (ufshcd_readl(hba, REG_CONTROLLER_STATUS) >> 8) & 0x7;
 }
 
+static void ufshcd_write_uic_cmd(struct ufs_hba *hba,
+				 const struct uic_command *uic_cmd)
+{
+	/* Write Args */
+	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
+	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
+	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
+
+	/* Write UIC Cmd */
+	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
+		      REG_UIC_COMMAND);
+}
+
 /**
  * ufshcd_dispatch_uic_cmd - Dispatch an UIC command to the Unipro layer
  * @hba: per adapter instance
@@ -2609,16 +2624,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 
 	hba->active_uic_cmd = uic_cmd;
 
-	/* Write Args */
-	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
-	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
-	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
-
 	ufshcd_add_uic_command_trace(hba, uic_cmd, UFS_CMD_SEND);
 
-	/* Write UIC Cmd */
-	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
-		      REG_UIC_COMMAND);
+	if (hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_DME) {
+		scoped_guard(irqsave)
+			ufshcd_write_uic_cmd(hba, uic_cmd);
+	} else {
+		ufshcd_write_uic_cmd(hba, uic_cmd);
+	}
 }
 
 /**
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 63b79ebd1ea1..e10f671811cd 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -836,6 +836,13 @@ enum ufshcd_quirks {
 	 * be zero.
 	 */
 	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
+
+	/*
+	 * With Auto-Hibern8 enabled, the controller can break a UIC (DME)
+	 * command unless the UIC command registers are written without
+	 * interruption, so write them with local interrupts disabled.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog


