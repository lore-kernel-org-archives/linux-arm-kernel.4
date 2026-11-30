Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7974F606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 06:37:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JnUJdK2K;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0lsdyBm3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=; b=JnUJdK2K7Y4XH2
	9ovmwPGJg+aX52ZE8lOSdvyk9YXuRcZGJbKCFYYACmf9m+iNegIt6BOPIcuvomRAO5fgmPjc05PgO
	yM4zU/fHaN6BRYvSFiUocBYX82T7xgapu6hcHLahTUYwxu8kJ72K7F7zK0gGIWs15aKNvG78v+mW4
	c+oP4EcVm40vLE94okAKZ08sgzrilmLwVG6YfvvUFvL/9NjE+uyuiMRLuoN0OJkjP9YwP/0xWBz9J
	/Qu4EiTqNagfm5pGpHMFMk6BnDTUZzsPn7gRgEVPaO7xoIFONuj5YhSohacddF6rPkAs71vf8xa1l
	52VML5Pe2LtZKRX1T+9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0Q-00000003RZL-1XmO;
	Mon, 30 Nov 2026 06:36:54 +0000
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXv0C-00000003RPg-0dRj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 06:36:42 +0000
Received: by mail-pg1-x532.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4626493a12.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=0lsdyBm309vlO3JbsoViAcDZTObxjtciowYM+ScugjuzLF8dsblJRUtuakIfluBchc
         UOojFP2Q6xPGJ/rRmJalb2IYo9revimAyJrIVF4oaCKUbOx+oskIl3FOPZxY/fWeIPYU
         POYStEzJCd9psyKAnQ7yUQxE6iQu+fSF2PisTh2v0OVhWiiueP23QZkucJogXsBtek0W
         R4JaIy/ICgO8mSdJTssEkz3GQB1P4xDElyujuR4bor1iTBaB5cCNlCNbc91/y2QXHrVv
         EyICKgPofh6+jdOlpF3X0eKkgVIIeBQXAR+j8LJALfkFpAzwZ+L4vc19jDg4inmkDGgK
         81Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=H8X9w2UjCCY5MWfPNob5R1skrBnF030ig6TlrFMjRvJo5Uf/Xg44vIcMRMmLX2d4Up
         1nWtWjtdSwzzCkRlyQ4AZyHShS5+3M2FGgBjG5w2mu1JsDpT7ytUjFnISH9+HUpzOeVb
         6tvIALvQ096a8yj0GFdDnfZLoX2N3oSMoxp5hDQJ8e4DlWD2bVPso2Sx4jbcU2T2XPbf
         ARQL3Cg6O9hIE+jHBSLqrZ5rGWqdH3X73DndThPdcB9BsYsH2twS/aLpLwPWOOOWpH4p
         laRDlBJdpOKMuZyJuNttXu2t2JH9yp34EVnhrzdVstJ6BZXqNIuP97eN88+Ec5Ee+pjs
         jouA==
X-Forwarded-Encrypted: i=1; AL+hErH4kdpzWDGSS2JHENnoGW1KdEDj4Z42AFJ2gJd09T9vN6KvLOs7a8TIkiWt18wS7sGihCIl7ATuuB+XysUWrDi/@lists.infradead.org
X-Gm-Message-State: APuU4Z97TMdVtc9UJ3WzjPyY94BHHGTDYQsd5XDosxol1vEAE2iyLxab
	Ga1ZGJ2pWliKF3T9kqqHasqxiuzpWmgEbzJTnNkjmtGWu5s2oiHEvmTI
X-Gm-Gg: AZFdTZcXwa8Q2Ergu9b6aShB97m7aEgfdz2Y8IHGRgAM5Hv6R2Y55t77mdsprZtiGcH
	SBuhTWsbI5r3iwslot+wiDiyuwbSWVaR/fh9+IhIC1CL1Chj6weQEAzf625NWlH6M//P/pKqL5L
	CZu7vL6u3YrrsLoObETWpQUX5JxxxLejBKWbtIzFVbWrgQf57cfe6jdqIUUgsHSZHlmJc9HLK2m
	UCGkiALHyVWWyGZ356tJ4RXPLs0oEQ/eS4kPFM1C7O79lf1MQe+rMp11pBaqn70iDAfXMJhwzf6
	z45gBfuRzIIc1cPelP6dezEOTIQdzChgwQvtSnftmRXJwJrLYkAf2VKZ8w2LiwbKip7x9WceTv6
	Jnx0swbkkasQpw7bbAQWPGC8H5BL4C7BFge+1OVyx8ljt9wpDi/2knk6z3IYFyhW6L3zkYcs/tA
	O6sREq3De5VHOkp/vRUQk2y3L5mXRT5bK01G0HtXvjolTUb2PKBM1ULVlq1M7gnqze4RGVZevoU
	v/4za6Wx9Wr8TCjZ5vlOjADaH/4j+jt7zQYTud1YB1L213/qOYCuA/3awDAuboin4gRY5lRGgH+
	XhQURb45XpFShTLqB03zoKRNCuM=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_223640_406333_29C4CA9F 
X-CRM114-Status: GOOD (  11.10  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1


