Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC61606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 17:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GJ0eFKYK;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YJubd9JG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=; b=GJ0eFKYK4LV/po
	YLIqn1S2cuR1fClvorKIybOL7jXTdYxvk4X1bRpJfb6e9mO6xEC/h4wozxom8ZMW4rrpo+HCqfAIv
	JeqrxVRPdgL8TXklDC7QEjVY6oD8if99EZGKZX2ZfMsQ8M5+VadjFiKk2KiigXd6q71gBEa5ndrQg
	vy2buV9qN93RLPIiPJEnXDURigUHeAi9WAkKDtdrWE2je3Rd6dIKVs7cNoAHg0ZQuwSnViHTbeEK2
	vhNHm4txLZ1sxYzWYvOIlsGqcDDcrPDYeCeY1b3v9TnyRUmy2mIZYUlGf1La9W2LwTZ2N36EEzCrP
	/RaUFbIdLsK6LzTIBQNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTa-00000002hMT-3ofn;
	Sat, 05 Dec 2026 17:23:11 +0000
Received: from mail-pl1-x62e.google.com ([2607:f8b0:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZtTV-00000002hFP-18gY
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 17:23:09 +0000
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f03f3631b2so13260335ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 05 Dec 2026 09:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491384; x=1797096184; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=YJubd9JGhvR87AeR2oS7/JFqDchcF+qAHKMjge9VLF+I2lMmj1MS9LsH1YoP0nLhvh
         6OB0Dei1j0BRrWgZgoi5XSVa6xlIuIxTw3I/bertWxTspwQTXNGHx3L/7U4TnOLzHYEI
         aJKpKl+NUJO44F5AQX3mFvS849TnsZZ973zfCk+km4sZL/UuCIin1mAW1tmjcRQFFOoL
         wGJnx+AK6sQ4U+8SclQRnP8gOHBglrIOXGSbRFhfGRx5Qo1/wX2bumXU+se1S/WtBTAU
         hLdEWVaH3h9O5jLznTueEJRxPRknbppJVszHmQgfDGW27VWBPe5guxx9yh8yE7hahJwr
         flcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491384; x=1797096184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=dJOcYc94+LjDbKhl6oWHo9pfKBfaCQTC+5PFgkUSZN4l/bahzeGFbF4zEBbFgT9IwP
         LKuaHG1yhrG7xzeWpmxe46qtrMLs62FaXmo8dxe0HOhnNwqsDiHtaB/p6/WEdlonQrM2
         5TCQPkj5z7RNvkX/T4XfC49gPm+e8YLeNPs+nTNU9MpwFvoTinzz5TRP+TC3UuBGSfHa
         Ow6tIHRETx9fMzNniqN30gZXG4jwdk3NoOk6DH02OtIzNfcMxQxABdHNIqVQgQhsE7q9
         MfOjejzTz0uy0IWh8zC70dwR7yj1LhpcXEdC++81MTvfkq9gmX/J9AKJH1FkaS6T0IS3
         9ieQ==
X-Forwarded-Encrypted: i=1; AL+hErGNmnMujdmkXwxNQd10Y8+wsJ3gILpJ1rZg1rNfXjTK5OKvz3hxm8YeCPBUS4fIPzLhu5nBdnw05aHj9oW1zRYK@lists.infradead.org
X-Gm-Message-State: AB4q+uHjeoYWXrIw9RH2jAUogXlX1AHlrDskWwqGUzwoZWGX8WOZ78J8
	6wG7M5lET1WEJ8dtr7rLtC79HXMqosZFgIKSkZZaVxr6x2ZVZS45R8uW
X-Gm-Gg: AZFdTZd9+S/5kDG0mQnPIENNl9LMZmCUPSEsIN4MztzgkHGx3LveHV2rwSZxvgfxdgZ
	yoDUGbcWmkzThjyaMSIiGonLl2DN78bYUwbbaqVAqh/cTpipTKY5+uIMQ3xZo3xelYwS+xvKQS7
	lF+Au7v9ho8ELl1AtoI6sSzlqLRAoPhNprTjiYW++71zWI+VMOPYShA/b0vVqWzkKx0WXXdxXwR
	6DNu81K4a/3dJ8MYGGif/h2chN2f9VbFe6alkgocLorxU1MsEC+gz/A7hW/p58n/5TlDNzfpyDI
	w/CAl+G9h0VyKeWafL0RW4nUYPzpdFSs8o9Vrm9SzOiIAtnO7nAzmqQATcZQNHpUFEuVfiHx0/c
	Chhhq0Mh+/ZVtb0WZNYPH2cPwP6v7pXjLmqXE/etIYGEOW5rhSXSVXkBSzGpb6RlkfU/humlNN5
	vMLnM6iMz3br/FaokXVfwOFsDduy4C2pKVAF2bBm5MWMMFbkswPuxHpbNcmKd0ZsirJVqBFe4l+
	ai9M5ptU1r1Lj+wuENyDYRZw5wEhpnXV73NNoR8HbZK7AUXDA0RxAeeT5HzrNcz9EEvVwbbf+av
	4Ijt+wV3y1QwsWIsgQ8DM633xdv076D+yUR9qCNdIIRRtWLiV/vlZkCflY9YBZjR2KKrnsUSDYR
	l4bzRNJOLSBcQO7Kl7l7gPQaZAHNEuj1vAlNowLaeoCl6
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr3296345a91.44.1796491384317;
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
Date: Sun,  6 Dec 2026 01:21:48 +0800
Message-ID: <20261205172152.3142989-10-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_092305_319250_DF497114 
X-CRM114-Status: GOOD (  11.25  )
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
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The driver supports the RT5350 frame engine through ralink,rt5350-eth,
but NET_VENDOR_MEDIATEK can't be enabled for RT5350, which is under
SOC_RT305X, so the support is only reachable on MT7628.

Allow SOC_RT305X.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 0f9fd3659b..15a6468c57 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
-- 
2.53.0


