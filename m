Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34388606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 00:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sA361jm7;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RUU+S8lI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I7cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=; b=sA361jm7iYJZDpD2PXUSX6QahQ
	tVauu+FLoNehXuwtxW3G2BZSrpN1NFS2dqkSVIoyB7S97+exlg3ee7CWeJ46QGLAFzevjMM1qCsf6
	ivf96nSgszuh90bEBWRFuYfuqaR35Xf5YucQcJ31CED+sWgO5oJEqmsGNS9PpSuimfG+u8iDne+le
	zEaAU+nQZ5l+DDwOdTZaCFpH9QRWJDhdOpNcHtdQ8bV5fxMNXSwnopNEZiF6kIEO4rgwVYQ6mZuse
	XoXy8iV5/g98b5fXOty/AJBy6ui0CSZz/vzMxb15w1Qmm7mIXLgl2ghE/vDFokQUNrL4/n24OrolQ
	GdOnQCMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgAC1-0000000Br5k-3ODw;
	Wed, 23 Dec 2026 00:26:57 +0000
Received: from m16.mail.163.com ([117.135.210.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgABr-0000000Br5D-1OtC;
	Wed, 23 Dec 2026 00:26:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=I7
	cIYjSMt6drHVY/eNGt2cC7Uy8Yv6H1nqNE49umDwQ=; b=RUU+S8lIxgXSyQnjL2
	TYMKwd9XqlrLZkfFd+tqbRm6t+s+ulvVUtK70iWuhqnL/hVPfBVLCnHFASgkntY0
	k7V7GSEZzW4D84GS4aACMPuZ/Px6KwaS2HzpSS2cwoJTE0n3lPhcsDcKbG6Vf2Me
	hJfLkKnw/fPM8E8HBEbOS+Ivo=
Received: from SYPC (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1gyFStriynuRg--.46555S2;
	Wed, 23 Dec 2026 08:26:27 +0800 (CST)
From: Yang Siyuan <hsyysy@163.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] phy: sun4i-usb: use dev_err_probe for reset and vbus regulator
Date: Wed, 23 Dec 2026 08:26:18 +0800
Message-ID: <20261223002618.1899012-1-hsyysy@163.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: _____wD3H1gyFStriynuRg--.46555S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7trW3XF4UWr48uw48uFy7Awb_yoW8Ar15pF
	4DKF12yF9ayrySqrW7J347Z3WrKw1DKF4xKr48Gwn3XF1DXFsrur43Ka1j9FZ0kr1kGFZ5
	JFZ3Xa4jkFZYqrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j0WlkUUUUU=
X-CM-SenderInfo: 5kv152r16rljoofrz/xtbC7hP2K2srFTNzhwAA3y
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_162650_509690_0BB7270D 
X-CRM114-Status: UNSURE (   8.79  )
X-CRM114-Notice: Please train this message.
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
	UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Suppress misleading "failed to get reset usb0_reset" and "Couldn't get
regulator usbN_vbus" error messages during deferred probe. The PHY
driver correctly defers and succeeds on retry, but the bare dev_err()
prints an error at KERN_ERR level even for EPROBE_DEFER.

Switch to dev_err_probe() which demotes EPROBE_DEFER to debug level
while preserving error messages for real failures.

AI assistance: the code change and commit message were drafted with
the help of an AI coding assistant (Claude), then reviewed and edited
by the submitter.  Compile-tested for arm64 (phy-sun4i-usb.o) with GCC.

Signed-off-by: Yang Siyuan <hsyysy@163.com>
---
diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index f26eed0..dc69e6d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -791,19 +791,16 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 		if (IS_ERR(phy->reset)) {
 			if (PTR_ERR(phy->reset) == -ENOENT)
 				break;
-			dev_err(dev, "failed to get reset %s\n", name);
-			return PTR_ERR(phy->reset);
+			return dev_err_probe(dev, PTR_ERR(phy->reset),
+					     "failed to get reset %s\n", name);
 		}
 
 		snprintf(name, sizeof(name), "usb%d_vbus", i);
 		phy->vbus = devm_regulator_get_optional(dev, name);
 		if (IS_ERR(phy->vbus)) {
-			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER) {
-				dev_err(dev,
-					"Couldn't get regulator %s... Deferring probe\n",
-					name);
-				return -EPROBE_DEFER;
-			}
+			if (PTR_ERR(phy->vbus) == -EPROBE_DEFER)
+				return dev_err_probe(dev, -EPROBE_DEFER,
+					"Couldn't get regulator %s\n", name);
 
 			phy->vbus = NULL;
 		}

-- 
2.56.1


