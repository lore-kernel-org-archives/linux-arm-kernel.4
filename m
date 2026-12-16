Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47531606A331
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 06:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dnetGqCO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N5U32lp6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:To:From:Reply-To:
	Cc:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=; b=dnetGqCODmY6Sz
	ChccNyp8UvgFvSqz/69S+kYgX5V+3dWRr2EQGXWZNF/DqIHe9HGldwpNh+4PM8QW4aghE4hcsVIwc
	KjL1nmDZqc6n1CQAO+k0LKJI8ye2/Zv0+2Di7LG7xWIn+aEbCFAb4b/cvxJ84U8PFCu/dtxaEbvhN
	GgMJ3rVSgM93eqxFN0+5wWLXyNC7vN1dMxGOGYMUKzVn5iiOrRgKLctbbbiLlPo41jnVp/ytEMHnj
	EU8EWK3PS7H2/lJFbcU/G2KyP6vKYwJP6bkHtcDbkUYKIzpXeC8K8FX0qOH+0VS0NTS1CiNSh0YuS
	qQqRtGt+H4Z5aEbiWVEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiyX-0000000Clna-0OYk;
	Wed, 16 Dec 2026 06:58:57 +0000
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdiy9-0000000ClTZ-3Tof
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 06:58:36 +0000
Received: by mail-wm1-x333.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so9244785e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 22:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404312; x=1798009112; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=N5U32lp64EcSoLRD20V+RLCYVQus5zVvcQByMmBdGOUOTUE7EnRD6vIc8t0SGyqegm
         nwAD3xM4/HfnZTZwXQ3PpHBQpV6hNTIeGSgNxESHVY2xuKHL4MPrptNc+2ha5zU41cLJ
         n7Z5iZYPEoupaZ25DYOpIhAOPt/SI0FwxXsiZI9O7S4cMaM9kTg3YDi+iCVEQOy3QAXz
         RoajFJrQDKUopo7XOY1GAhVnxLpba7sMJVzcwli+p3TAaD16nzWxCtKe/MmR8acQx1kw
         1DRHd0g9G61kMH7VtBvtajrfxN61lObaOTj454eXguFAGubY7YIAlbJkA9Jl96cCwqu9
         ZO9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404312; x=1798009112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=kjaGJ56GeHv95dC+DtYzUIw6odyh3qui1pEt4uJ/oos=;
        b=JFwhxCgcVvOQGJafjvzFpWJP6m9ZmBUEV0z7nPARZryWaRT/voJi9lmMfY+Zx4EK1s
         xfp1lkUVaOFFJd8iQRVpEzVHlK3EEVXZ9h86AYyEpUy7U4WIlEMd+pMTLWJsn0XrhrYl
         hd0S4oi5DMAQDp2rWCEatnntpqQsVjP9ofA6Uku5yP15XDv0iOE+Ml5atYlNDS8AR6gj
         K2rCg01ecdAMGIK83rO8qdFAl0V+rchaw5WVV5os+RUMQY+Rs8luNJit2lJD90sTBrlO
         5QUCb0r8DZ6GafNJD79CnxBe9R87aepg9V82GJCFYNv4Usvpj5k5HEFMOmd2TzYfmPzf
         Askg==
X-Forwarded-Encrypted: i=1; AL+hErHiOP8FPHHlXfyAjkigOAfak6ueFox58ZtbkHT8+eyawH0my3nGd1wpuLWCKJ4jKMkTNQlDC1WT6lqM9EcAg+4S@lists.infradead.org
X-Gm-Message-State: AB4q+uEWhBXuq07YsE8VwzAoXhI7OrnwZIElGONSLF6ap7rUBoUmIRo0
	drkp+faez7u2iFt+mX2Gsku15rLvU5MrVRELiOFiZ5ZVKY/2zhD9E81y
X-Gm-Gg: AZFdTZfN2WIY7tLW9qOU7XiefxS33km9r9oWjrJ87f95RNKANGWSNACTxmNpUR+GffW
	qDH8CBBjyA4sr3lnaCfLOMuwQW18nMtnhTPsJ09LgJ8kDfiqUJO2uD24cgfs01G8P1WfJAujeND
	IPcvCp8r5oY1H3sr9aQJrHE8tXgrOWNKnQac2UdkDi9HW3BWOguh6LlgwlcqkspfPzkIg5BhiFW
	DG508HxAxYof8f8nfBe7k6mM8LQVYD5MYi3p9Lti3wV8q5O/Sjs5zlRWY4YybGUDWuVzgcIGBzG
	2oMZKSJ+hXQacGX9szYf8VWQP1t8C+5b6PIUTIJrvDJcbJZAVL+nEoIbOO3YKx+V9RRyCQ8LmkT
	bQsnr4etezoZZILuQXhPcI8QipFukufcuhgpML8eu8dYmiAAp7/PG1xDKC4T3DAN3zsf1aUfgCo
	s2JyC5ZmTF9WR4zk1zUvv5dSPz28iq19j8A6/z6x/r5qE1QFZkq9xnYOWIye71q3i0gprX0u3is
	7x6b2lwbXm/g6zP4/Tc8mg5XMW3s7gU0FNFbnuFiSsOkWAcjGmss7nm2sEi9nI+Inr3pnTaICh8
	dNUHlCw/CRe5xkpYm35PhnqNkeH+tTUDcvzHDZcUMo/umGx6kSjdnDOdrHNPGf9X+WvuRKMBTc9
	+jH+vwlC5MC+/pzOe8MQgjsSxUt779Tltqkc3zZk1q2TFPnVsKhZQYDI=
X-Received: by 2002:a05:600c:3b87:b0:4bd:9564:39bd with SMTP id 5b1f17b1804b1-4bd95643f03mr7696085e9.29.1797404311988;
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
Received: from Ansuel-XPS24.localdomain (93-34-92-103.ip49.fastwebnet.it. [93.34.92.103])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm177643475e9.15.2026.12.15.22.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:58:31 -0800 (PST)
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
Subject: [PATCH net-next v8 5/7] net: dsa: mt7530: mmio: Impl AIROHA_GE_SOC_PHY for Airoha SoC
Date: Wed, 16 Dec 2026 07:58:09 +0100
Message-ID: <20261216065812.1788737-6-ansuelsmth@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216065812.1788737-1-ansuelsmth@gmail.com>
References: <20261216065812.1788737-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_225833_886756_581A45CE 
X-CRM114-Status: GOOD (  12.00  )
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


