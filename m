Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D407606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 01:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zUFC61x/;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeqGhx/P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=zUFC61x/Q2Idwm
	nxDcdXnekSbjRBBw9iyCyS996k9D2l3JrpGJ2Lan9kFEf6I/Md4WSroWbN3DqBrPoFGhr1aW+7x4n
	32CjXgFO8b1syZ4/HzM/EqzVMN8+vS8hNiQ2pRAv2+l5sdq1oW9gOAF10QOmFae55ZE6eQgMraoQ2
	xe4OGtamxiPpkNPg1GLX9aGYRCxFBxRl0m4owwIAWa06QUD5zOx3qbTZsSwSSGSvM0V7unLi/zwme
	7DuF2nxQqkk4lG+kbgw0+2GMNiin8VeKVfCl2unuqjrrC18vPG/cdCeelUYbcAEPX1K84K3JnuHNf
	au0evQn2m19MJNyqiD9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNea-00000004LE6-1DbE;
	Mon, 07 Dec 2026 01:36:32 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaNeL-00000004KwM-0FbJ
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 01:36:21 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1769518f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sun, 06 Dec 2026 17:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796607375; x=1797212175; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=xeqGhx/PNGNPRjzwQHPRqhRPqMmF9LYPd7jvyBfPz8evQhqFk46pS+TW2n7k0ddnku
         VVSLjBUA5UkxmFZ4FXATf72i5uCe4i3JU8Od3JrbkSswCRUjHWZLfAtFcdyOYcAohiV9
         ChiD38sZayEcghAG1rMr8HL0PXxj5xlBZGn+/6rtDc079VW/4jahN1TQPC9ENYVDz+K3
         xpkQobG4u3x5HTcdjjqYoXJiNHQCORw1Y6PJNt4fI+t1iBcFylCndvMJ9Y3fkbw39dz9
         0WDafoOKhjsR0bBLt4IVGd/r4xO44KScB2+aX6v7OR/bEZeNRuCxSHHSyefIau5PXZvK
         aDsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796607375; x=1797212175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=xrnsiNj8kDG7+j5dnZso2uulNCEmcxNQODidl/2+gPghxCLewY0RcuFVyU9mZnyPOR
         iOIVJnWKCnstxCBj0SUU9fxAkECQ6RbScrzKgW/++rDmnRJ1VCQBbya8CZdy+1HGOXhM
         ME12gbgCxnXzkPWmmBNkDTE7NAiuYV8tQNqaT3/2ECNHWKyw7h6WybVAjDKbQ6vGfI9Q
         r2qtE7/lwglkIRlETvw5Zihl9/p/gHgGw4dIs4neaDa9mBgjDQ1ywo8PK9LfNTbIoL57
         wXS+jlPghqqgmN3TJ37azc6ZpH7UvelkRCflEdp3Ke5SzbNDeNsABLJ4IJ9+NbyiuseI
         fYiA==
X-Forwarded-Encrypted: i=1; AL+hErHSuHrnWQiXzLWHwlp6U3zdpDqapcERaiPXHPtvoj0qkhSfOcGGl54TYOTsSZVSx4NdS2pXTjcMAfMxPCGY4PzH@lists.infradead.org
X-Gm-Message-State: AB4q+uFidJupbcYl+6Id7pVaUOH7Rk9djR0RMFj8hAYcdSuDAisbL/Yp
	3HG1P1ilwjMBdzvf41iDHrXPq4CEi5iPxzhziJLjjT1UaSw9LA+ayZsF
X-Gm-Gg: AZFdTZe0ilOjMkidSMlPFqJMMOS0lZuGGbdpNvRabQxAkKR/SHS7CPGTTR0kYFT3QoI
	BrDjCZ2egaNnRSbBQdXbsVS2zfhEvK0oH2ofKjxq5omrRCp7Rgel35tEUZLprIiJapVxi1zbIu3
	Cdz2GuawsyfIgdRuVI+0Zdm50PFr2HXWFVPWgHbAj4RtDv0/zSFCvrk+W2WZa8vP+v9rofiCjf2
	n1T7zMt9im3oMV6JpCWZezBrwppELueKVKSy25SD84+gd4Bp5n+BqjCY7TTg1+pRKMb6u5BvySR
	qNIHfCtNVbozu42pSe6LHUkL4bmKNfsYQppuyQYHE6M+jjQ0vSzXsk2n5GnKIs4pkRxLjLih6iz
	9TK2O+AXEsYlC3E9VErcF0yFSCjlCnHc7JspLzwUhelLBY3YhpGm+U6zv/CNVt8Z2zRzylamYzj
	u749me+trGbWFTOsZ/HykPYqI+9RQkR1XW+q++1GmxuoKsnE6knnd8Z1dVvQytN/npc9gOus8jZ
	xI86smF0JEqGm7kHDA/oXyKaapz7+oGMToeDssp0GkiUZCCbDvOjnuGVg1/YthzEam9ZYFfZLht
	WPt4DxbnCuD7C5Jonm5KSeAgR+3MDT5YuYfAi38RTXfbvw2uJDi2i8ZAm7MO69V2b7mln76aiC0
	CplmQIGDwHPq+np3wkg==
X-Received: by 2002:a05:6000:4b1e:b0:4bb:ac0e:51df with SMTP id ffacd0b85a97d-4d1e9c1551emr16173295f8f.43.1796607374603;
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
Received: from Ansuel-XPS24 (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm20367225f8f.19.2026.12.06.17.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:36:14 -0800 (PST)
From: Christian Marangi <ansuelsmth@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Christian Marangi <ansuelsmth@gmail.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Qingfang Deng <dqfext@gmail.com>,
	SkyLake Huang <SkyLake.Huang@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joris Vaisvila <joey@tinyisr.com>,
	Ahmed Naseef <naseefkm@gmail.com>,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH net-next v7 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Mon,  7 Dec 2026 02:35:33 +0100
Message-ID: <20261207013537.329845-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207013537.329845-1-ansuelsmth@gmail.com>
References: <20261207013537.329845-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_173617_135110_B1046FEB 
X-CRM114-Status: GOOD (  11.44  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the Mediatek GE SoC PHY are split to their dedicated config for
Mediatek and Airoha, we need to imply also for this new Kernel config.

The correct config will be selected automatically based on the GE PHY SoC
depends rule.

Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
---
 drivers/net/dsa/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/Kconfig b/drivers/net/dsa/Kconfig
index d62f0cccf13d..0283bbbb77d7 100644
--- a/drivers/net/dsa/Kconfig
+++ b/drivers/net/dsa/Kconfig
@@ -56,6 +56,7 @@ config NET_DSA_MT7530_MMIO
 	depends on NET_DSA_MT7530
 	depends on HAS_IOMEM
 	imply MEDIATEK_GE_SOC_PHY
+	imply AIROHA_GE_SOC_PHY
 	help
 	  This enables support for the built-in Ethernet switch found
 	  in the MediaTek MT7988 SoC.
-- 
2.55.0


