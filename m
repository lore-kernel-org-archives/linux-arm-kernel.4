Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A60606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YEfDYE7g;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hqHcEp70
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=skNs+MTSnW18XpmuByVr+/DZDB9cS2eJcVjqEakIzdY=; b=YEfDYE7gLCW+N8w4VUuECv5aLT
	DykTaxo404uubD/Iti0ykE37a3rHNCy27w6TNqnSV1Zi5D8VRWwIspIQUbbEwstoabBL8Qjg5bbBA
	DpNhWfqRb/9GayracmbYiFPDD5QP/rc45RUHliIPe8J7bKL8yyv+G+blUHFBUyg/xCNhjo55KBEjp
	jGEtjsYDaeTrrYQLt1Y6xWu7R2M78guqo46aZx1LXoMu28M8rcjNVYMQGpLajDlR9Qkng75yNbLLh
	GwaEcVL2YJsA/PyxUgV7MZ4oWuTFoZNL8FAFyu7vjpRXfnlzIPof7kAfyx1G3VAYsNRBaGYn1H15U
	35Aq6Mrg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawHG-00000009FHL-0brA;
	Tue, 08 Dec 2026 14:34:46 +0000
Received: from m16.mail.163.com ([117.135.210.3])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawHC-00000009FGD-15vQ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:34:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=sk
	Ns+MTSnW18XpmuByVr+/DZDB9cS2eJcVjqEakIzdY=; b=hqHcEp70Jh8fj7srxy
	Y5skOgBWm1KtRIj9vRhyTHwTTPebQooEDHo8TBo2i6j2imeIhWKn1QM/Pka3hY9K
	QXMg8vyqIFfzgdWsppKK25EVd3NTaSbuHKsYoVtV5uJkslLjXYanskLpwIZpBacJ
	RqGGHSICzUs+FbVFtfH7shD3w=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3l09hFRhrRlmoOA--.36186S2;
	Tue, 08 Dec 2026 22:34:09 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Adrian Hunter <adrian.hunter@intel.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-mmc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mmc: sdhci-of-ma35d1: check pins_default before pinctrl_select_state()
Date: Tue,  8 Dec 2026 22:34:08 +0800
Message-ID: <20261208143408.2157112-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3l09hFRhrRlmoOA--.36186S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJF1rGryUXw1xWr15ury5CFg_yoW8WFyfpa
	9xAr93KF47Zr4FvFyDJ34DZay5Wa1xXryjka45Kw4xAFW3uryjvrsrKa4UKryUGrWfXr45
	J3Z8A34kuFs2q3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jMWl9UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC9wI+0WsYFWIQuwAA31
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_063442_717760_41DCB796 
X-CRM114-Status: GOOD (  10.04  )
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

In ma35_probe(), pinctrl_lookup_state() returns an ERR_PTR() if the
"default" pinctrl state is missing, which is then passed unchecked to
pinctrl_select_state(), causing an invalid pointer dereference inside
pinctrl_commit_state(). ma35_start_signal_voltage_switch() already
guards both pins_default and pins_uhs with !IS_ERR().

Check !IS_ERR(priv->pins_default) before calling pinctrl_select_state()
in ma35_probe().

LLM assistance was used for code review.
Compile-tested on x86_64; runtime testing was not performed due to lack
of the required hardware.

Fixes: addc9ecb9ddb ("mmc: sdhci-of-ma35d1: Add Nuvoton MA35D1 SDHCI driver")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/mmc/host/sdhci-of-ma35d1.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/mmc/host/sdhci-of-ma35d1.c b/drivers/mmc/host/sdhci-of-ma35d1.c
index 2a826de97..1c4507918 100644
--- a/drivers/mmc/host/sdhci-of-ma35d1.c
+++ b/drivers/mmc/host/sdhci-of-ma35d1.c
@@ -229,7 +229,8 @@ static int ma35_probe(struct platform_device *pdev)
 	if (!IS_ERR(priv->pinctrl)) {
 		priv->pins_default = pinctrl_lookup_state(priv->pinctrl, "default");
 		priv->pins_uhs = pinctrl_lookup_state(priv->pinctrl, "state_uhs");
-		pinctrl_select_state(priv->pinctrl, priv->pins_default);
+		if (!IS_ERR(priv->pins_default))
+			pinctrl_select_state(priv->pinctrl, priv->pins_default);
 	}
 
 	if (!(host->quirks2 & SDHCI_QUIRK2_NO_1_8_V)) {

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0


