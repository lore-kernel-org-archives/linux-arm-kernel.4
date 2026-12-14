Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989A7606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 13:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ba2GqHJH;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=D5SaEjZq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Z3MmODtaxBZLDcSRp5G6lURiRiU+2WIZb0ApXjiMTkc=; b=Ba2GqHJHLnX7hswngd+YVLc150
	6mGKFaGQ9gHWE3RTzwlNKoHGLhC897/Gt8tqkDoBrWhmJwp3yqEFQ/FoU/wsgEIV+cikRdUGacTAR
	jB/9h2Xs9AhIoT4L0xlbLDHHocPz2vfLitfc/dMlSXuDxHm1+fYqoj0g7GpGP1KHKt03rBLtB3WIn
	DoKiRqgJcFjh0z5p1VyH9KOtYMH1YjMXeeyPqYYyLQWu6qFluLdeO8Y3tW40+XSfbTSe9/0wjwujT
	g8TojDyeAtu7yvjUfSkh2UVR4p4mqOThA7iC50gDmFqgAUuA20s9ZA4Si0J7C0HEfKLVokR5v+HMR
	oLjNFwqA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd649-00000007fbx-1ihu;
	Mon, 14 Dec 2026 13:26:09 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd645-00000007fao-1uRa
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 13:26:08 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Z3
	MmODtaxBZLDcSRp5G6lURiRiU+2WIZb0ApXjiMTkc=; b=D5SaEjZqXHjWwCDmCk
	g87W6LbnIzPh58kTDSP8cbcoMPaqpXE2E2epjZxja3Nffd/hhybc3lavGR48Zn9n
	3NrPW7cyERU70t2eOhy1mkBkbWmbFWpw0mLcVZZMLackfvnlKsuZrtA2jkxQ5DP8
	wN/b53aZmoMBp6ZpSRtVZ71us=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCXagpj7h9rZyNiLA--.28896S2;
	Mon, 14 Dec 2026 21:25:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Mon, 14 Dec 2026 21:25:54 +0800
Message-ID: <20261214132554.227855-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: PSgvCgCXagpj7h9rZyNiLA--.28896S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFW5uw13Kr1xWF1rCr4Durg_yoW8Gr45pF
	Wjk34Utw17Ar1ftryDZ3WfZFWSkws7JFW2g3W2k39av3W5tas7Aa9xA342grWUArWrGrWa
	yrZ8JF1kXa40yrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jZF4iUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QR3x2sf7mQR0QAA3n
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_052606_890206_3FAC206B 
X-CRM114-Status: GOOD (  11.72  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

nmk_gpio_dbg_show_one() duplicates the GPIO line label using
gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
never frees it on any return path. Repeatedly reading the debugfs GPIO
file leaks memory on every requested line.

Use __free(kfree) on label so the duplicated string is released on both
the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
already included and the kfree cleanup handler safely handles
IS_ERR_OR_NULL().

Compile-tested only on x86_64.

Fixes: caf7e135c297 ("pinctrl: nomadik: use gpiochip_dup_line_label()")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpio/gpio-nomadik.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index dfb74a05c965..ebc8a4fe77ee 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -417,7 +417,7 @@ void nmk_gpio_dbg_show_one(struct seq_file *s, struct pinctrl_dev *pctldev,
 		[NMK_GPIO_ALT_C + 4]	= "altC4",
 	};
 
-	char *label = gpiochip_dup_line_label(chip, offset);
+	char *label __free(kfree) = gpiochip_dup_line_label(chip, offset);
 	if (IS_ERR(label))
 		return;
 
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24


