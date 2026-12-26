Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF9606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 08:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=btjfZ4Yd;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ruu6Y++a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=; b=btjfZ4YdtFT4MJ
	uAVlEwuJLBMKkdj9yaUIAEPdfV721YvlP7Z7i5eXAzVu/TEkPlTJscwbOQ30z1JLFfJgpwipaFInH
	FkWXWj6y6APfiWZ4PEmC0V9Ojipbe4weKKd2mAb6bDe5rcZfPz1DrizuKSwtgEIxdBer561tDvvid
	w1T+RhKKntfXjWExOdqeM8kRDpqOrFMHCCX9Xup9UL6/YpTxxZ8upjHVYJyNoVa9FXB9wo05ooU2z
	S0tQyU/7x2ul1H50EblQQdPtmPzviHnG1LC7tsLuTNIX8upxNwT6Cn4BNrrj0Pqg/XOi8eEGI55ng
	qNJ82fXtctrShRc4r2QA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhN0I-0000000H9bv-1wF3;
	Sat, 26 Dec 2026 08:19:50 +0000
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhMzs-0000000H9HX-076F
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 08:19:26 +0000
Received: by mail-ed1-x536.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so4784557a12.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273162; x=1798877962; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=Ruu6Y++anPDf9JEGJTXZJSJs2QaJ8mNqqjXBnoda+Cq+k7qmHBDf0+KMo4UsDQW0hG
         L83yvDfh4TSQgc0FOS2Aa8ZyNQi1lvvAAUaLo0zbhFa9a56DFY9zMlJZY6wfgHoxXg7E
         kG/pNvkGpg7Vd7liaccsYanKRNnP0auM+rwg+NoDICRKvP7YHyBt9Ua89qYmunWguMjN
         /dWKsVspX8aRKPCubdkbXSULQz4BIo7KkSWrT/zfujO+RtMlA68t9V9xwarWJ0EcvW6Y
         n3TtqIpWRUBh+cOOxpqHlAmzv121XWwOTjSk1pfjodXHLSw8NS2QF4gutm+zeFB7dbjT
         A+Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273162; x=1798877962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=c4Mtd5rdPxZ5oXzgJut6l1A+mhqzzlpCc05og2uM1gEkhzZKWeq5QsxijwQXpTtGSH
         2z2seVC9k/kNkFgID3VGai2HyovDZwGQ0e1OhjNR9tqz9CYHITA9yv5iuTVUmX2j7CU4
         2JXNlVkCleqTRQ3rCZ8Vmv6Fn0gBXF/s5C0e7/N8IaJmBeCbiS/kTip2rhB1WOa5h6KW
         +uLn5XxeqqSMZKLavM3FO91wKE7wxg8Wm3IuEZ25xh8+KDlquduYdi1w0k1RtjU9cXmZ
         pbRKUl1fCG4tvVRleFdto8DmV2Rmzv8tC8MZ6WisJGkoLeqttCqP36HXdQNvEv/dGyhu
         UpOQ==
X-Forwarded-Encrypted: i=1; AL+hErEA8XP2LIMBK3drmJOaQZR1Nv7NUwS+OlS4Fz9VtGDWY4r9c+XDKoMMH05gTABO1Gf8luitwvAIXKfAz4VOzHus@lists.infradead.org
X-Gm-Message-State: AB4q+uHsNQuYJE7cAg/Shu1I5CDdHlF/1nC5GKmC4dRLJdT9kRe0424G
	r7tdTal9LCkgOHVfjA7tUjDTJJf6cchlEdqGWkNwe70brGmtZgjvCWtdeTFONQmCguM=
X-Gm-Gg: AZFdTZdvPgCVuRNa6GThTheF/ATehES+QI+gKhro75N5NUk9gYxH5oF3IzAvFtkhCSv
	x13qXdaxBQbcQowOoTsDSSGTnba9Gl4EvxFzbtHqsoZ/L1XvAzecGHqB7ZMJzbvSLtJgHo7oZc+
	2oDjhY6C9103z8Ck0uvJmQ1hZ1Ek9q6IoSWfZDDYhlu4gihaeWzdTWaVvEyq/28FyilT7xmCnXm
	FlN9qQJ2+NLDqfWHJ/nU/DErxII0HrAduOU+3aLhAfx0eHoP53cY2zdPSUhN2IAbNA02wDBDTpD
	uNs9umFmj0YGNSnquT4Bu0iZFdub07YCNtj+wAU8MDau3jDxIgJHSZ2yzvqkQAxZcO4/yuCz+gf
	WTrFXeecoFYC9rZVJSfKYSnyMX96M9oa/75vAs/Sk0XkojB4PZAZ9DpFl7psem60FNgASS73nOs
	NMoCaq2H45BPccyBZwJ7FP6HXobYhhtkA0J+aX+ghAwPY8HrzNIAdnLhD3kMih1eS1afBFO1E1U
	jZrBYcVkHyfn1opjVASB6OWY/kE3x29T9FKHOIXDxBp3sdv/orxtA4FAM/z9xfTQXT4WgmRRjNb
	SPBz5B9rXhLihSWUuNUXt4rXYB1xFLE0ZNZHzfTKW/cSiy8W++VxyIhRnhSKcDneNJvZ+Vnn4C5
	4XWjebHiWRXnzuP/fzdfd4dJRkNiNS+gKFOee/lE=
X-Received: by 2002:a05:6402:5c9:b0:6d0:2a4c:e56a with SMTP id 4fb4d7f45d1cf-6d2ffabbd2amr7391237a12.26.1798273162125;
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:05 +0000
Subject: [PATCH 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-blazer-ufs-v1-7-b40144510d55@linaro.org>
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
X-CRM114-CacheID: sfid-20261226_001924_657339_3FF8728E 
X-CRM114-Status: GOOD (  13.90  )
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

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 28 ++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 0278d1f4de5a..fdf81a921e00 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -21,6 +21,7 @@
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2595,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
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
@@ -2612,16 +2626,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 		hba->active_uic_cmd = uic_cmd;
 	}
 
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


