Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D40606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VU0M/erx;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P01Vpgeg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=; b=VU0M/erxZzOtF8
	r0iZW6VgVJSyrYSBJsH3IEliKTRzFdB5CD+ulnr7yFlB/U96EJ3M4JLY86gvgl2kJ4dAslNTl4bb1
	9//9IaveTNDEPve/lhCzAzrQIXPbWxHbNP7bNNj/u4yVqCWtU+93+Hr0HEI+CHqLYXtJl4VB0ORwu
	ONJQfuIFqF9XFNNrzKXBmblgNZcAdlYuMT9mKIaeVsPP2Jve0pRWK6bp2hBn4q0RberHVO9d4m4og
	3M+hWannFRPnZ1pPrlFtEpD8kB9H8V/NqdIf2auEyPemOupbfDwc8YgwqLYgLXWBDs6L7okI5QDoo
	uWjDuTvy/NfcOHBsxBcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr5-00000004jU1-2gIb;
	Sun, 13 Dec 2026 11:35:03 +0000
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchqk-00000004j93-3uvX
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 11:34:46 +0000
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so396448466b.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 03:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797161681; x=1797766481; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=P01VpgegTGyD2GMtwrnLNxngwEWbmK5EO2LRAWtj0odoqDJ5oJ7Cv0RKLp1SJUOChC
         RKrWF1P+PXaUbDoCRSh3hAdbKGl5z5c6CT6J4uLvlsiGCjegB9rWkf+VtrIq+fJBCequ
         X7UKBopEKe7V8IPaYyIOzxlEMIOsOrdXX2UkGemobZUn1rgzfyrsRBzr0AmlW+u5xlPm
         yCeZ+Wp5bHT09bsySY6zc8lcz7s9gCAJB2IspoAwuueSkXSCS4VoqrQdDJbcgyXP1oc/
         MY2LuPAvL3svaNoIJui+H04HHF+6S3nhCpPbX6QONiGhPZnVLAJfhfm6amQvkKC7WHgj
         N50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161681; x=1797766481;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=P4UNtG8hLrLpEc8wJPdOcJEMFSqTv8g+d9gs7JZ4Aa4=;
        b=CgN7vjxqY4PFsZ0JUYteEHDa4znYWUpMKgWZMrx/OWB3wQv/ZRagXZIigviX+C0Jt+
         kAmCB1Gyyee48T0gKeEGJSa6CEBY6HjOJi+ctB6CRDCdXhSFLHyA6BNhDCIovqsdlHfT
         8N+gYRkTWusnNz5D0bh2wFn8k68ZnH/q9jf9+EdtEEkA/03gsFh8yTDM+8hg00H8WuVc
         tqk9TBylTvAopHRhaD3BXd2+p6A7P7zAgVYbTvS13fGr0EfhgUGBcRc6lpoViHIv/R2p
         yPC5tKDXSK0AcXsFUQJNgkD3OMPEQ3iRbVE/ZyxlZtSuDyFXtJawpGYjzbsjtwuA3Qta
         5XaA==
X-Forwarded-Encrypted: i=1; AL+hErHQg9RJr64iI1bXHwgB0vXbPCaZJ1RoStxFrky/HRjFfiYeko8Byj0C5OY7UIwQr7l8+v0uZEHb1PKYn+QstuIp@lists.infradead.org
X-Gm-Message-State: AB4q+uEt1jh0YhT+Gy9t24HO/UCujt4MntQwRNFb3+FPzpg/tIvDMp7j
	VZpHAKBrUaITb6WlbTBw369z4TDbE83EmBeIszB3Duouf2I71P7Cbel2
X-Gm-Gg: AZFdTZfBUoMmQAKqFEEHbqvfLWhxlGJ0wNeIvIBUnV0wXJskMaM8w0FzqLage+psTdb
	FZfRjnPTjaiS1SCTgcizGzGLcLCjjcFJzVEN+7SRs3Ln0nLtJpRVCPIoTRlEFMvHisz8z0fk9Mw
	MAQeMTrHCOtjErkjzlKkw7BPlnsxKBxPxQz0GVkPo/ldsLq/+MH3+aDVCixOE7P5UDPwIVmMWKy
	HXUCi1iXucQTtz1B7hbUClquNIqLEChigkTw9aAeTkhTeWKvs6mZnoqNFO3VQCtP19c5Gzih737
	LTp7NuIyDSmAiGlA++WCEVpstr80EnpT4sPrTw+NVJlg4mluIvAxK94GTrTzOU/3yuXIhAl846I
	TWn/L+6JRsy6wpAUWhULaxEW1Uldlx3FantdCsRd8YSaHXTme8RAa4iXxoLMuzixWk0fs9y19ah
	k4DFvyk3UjxHG+NsXznKAhyk1nYNIhbUfx00gBdHwLpsLO5VdNfAZbEqvcWkNzfG3wdiiLTxUij
	6jb/3wceqv90ATwsI5buRrpQWQY1szoRhfjiWjBjcZXd4wm5c8m7uCUYperb7laiACnP6ErQaNG
	c5OXRxO2ZLSJkPFYpP7m2tppj92+f1T1OzJf/Of1a5wiOqBI
X-Received: by 2002:a17:907:d8e:b0:c50:d92b:6f40 with SMTP id a640c23a62f3a-c55edda78c8mr221303166b.20.1797161681064;
        Sun, 13 Dec 2026 03:34:41 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560181bb60sm56431466b.87.2026.12.13.03.34.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:34:40 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Ulf Hansson <ulfh@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [RFC PATCH 13/25] bcma: host_soc: Add BCM47622 WLAN bus
Date: Sun, 13 Dec 2026 12:33:48 +0100
Message-ID: <20261213113411.2139181-14-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213113411.2139181-1-wafgo01@gmail.com>
References: <20261213113411.2139181-1-wafgo01@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_033443_021214_858EB501 
X-CRM114-Status: GOOD (  13.58  )
X-Spam-Score: -1.9 (-)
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the brcm,bcm47622-wlan-axi compatible. It needs the ranges
translation, the fixes for the core revision and the zero address, the
chip ID and the reset changes from the earlier patches. Without them the
scan of the bus fails or reads the wrong addresses, so this patch comes
last.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index d42777b7df8f..069e5417e10c 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -170,6 +170,10 @@ struct bcma_host_soc_data {
 	bool embedded_wlan;
 };
 
+static const struct bcma_host_soc_data bcma_host_soc_bcm47622_wlan = {
+	.embedded_wlan = true,
+};
+
 int __init bcma_host_soc_register(struct bcma_soc *soc)
 {
 	struct bcma_bus *bus = &soc->bus;
@@ -296,6 +300,7 @@ static void bcma_host_soc_remove(struct platform_device *pdev)
 
 static const struct of_device_id bcma_host_soc_of_match[] = {
 	{ .compatible = "brcm,bus-axi", },
+	{ .compatible = "brcm,bcm47622-wlan-axi", .data = &bcma_host_soc_bcm47622_wlan, },
 	{},
 };
 MODULE_DEVICE_TABLE(of, bcma_host_soc_of_match);
-- 
2.56.1


