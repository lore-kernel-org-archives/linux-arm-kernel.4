Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76519606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:44:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O8qzwLDk;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=VkX6WIxh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gxhULxPIWUn4wVS8g5k1A5H2h/ucc4F/xRQbreOJmOg=; b=O8qzwLDknLrKDp
	5n/gWkNvAGf5oAn3g1k3S6gmjz6085LJyD3bQFEZUX0O7zQaf+oROsrK2ie6EOoxQ1uWZJuKuJzcE
	n0P3jZPsz5XX2jQ1Jikki+DWJJBOV/UVpDpwqPVnyvdUF462Elw7XbY+6SxrjWMjvYGW6bHsuc3yd
	MVa1Xw2qFoHs+DZI3p/wZ/juwDQn/ppOG1nmOtoWQEDQqanGJwXS6B6s27z/o1W2GXhRdmxaOcd7l
	v673dUoHtXoiK9uE76L31aAhxIBZiY0kNexb4NyF4PITLCb8Ee/AnJIjj5sZ5e19a5N6UTms+MCbo
	xIKYol1p1JFcw4yR4AIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJHC-00000000THr-12lL;
	Thu, 17 Dec 2026 21:44:38 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJES-00000000Rbb-35sx;
	Thu, 17 Dec 2026 21:41:55 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 9E6971F1A;
	Thu, 17 Dec 2026 22:38:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543534;
	bh=t5DI/4copH5egKxWe6X2WZhpWpBJPWbomxbbSpHp+gE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VkX6WIxhOrW4ARHbsaRTZtI+cN3YEY8yEj353Gkukfj822+mBNkaqmE9u0GF4dwp5
	 1dPit6JW7KXQA+mF0RFjMGWVuHMjiW4dkuHrt3hUVz17TxNmd9+I7urqRYPzzfAbgV
	 bgFiUeXjIJxZW0nIFUjQ1ofMvCupgbNY1TyOUHgU=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:31 +0000
Subject: [PATCH v2 07/16] media: rkisp1: Power down after subdev
 initialisation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-7-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1463;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=t5DI/4copH5egKxWe6X2WZhpWpBJPWbomxbbSpHp+gE=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcRXk1ywYFMKIPnycHuAsEaimbH3fy1lOfJy
 l27WYqd4KSJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEQAKCRDISVd6bEV1
 Mu7EEAC5+6y+tSU4OqAsYBy32nY9Gaqk+JRjMXB3s2L27iyHXprdIp+dL4yI5VTRcVUmbuVP01a
 AoGZKs7P7zJ8kxHr6QJXAuKp7x8YK2Y4MgVYWXwhbX1F9/8QF9YlvfRHxTUQNTnkUELpeponB4/
 hqLz3G/Dk02+/5ZzCUrTI+vTa8vOmUsCKiSzWqM/PhvDpsmPm/e+8Qzba5xm4BUXlJaL1PcnD3L
 ejITyJDdKDP/1n81vRWOOAPr/AfoUan3VY+93Tjy/JLexhtsh//1snfLDzMIr0dSHDCWizNV54N
 wBVtdC70I3mVEVF9MkOHWEhj/a88yd9yQXME9hwUP09E2n2yqXhahQmKz9fEWHw8FrilFDJKnEJ
 gmGkQMP7B7g3ppeAEIluHNPR98/sTgz0bwxrCmiz4JemlTGo1zrdSujbNzBf/osftCRkULRB4Zg
 sOcYvixvgwhrinzmN7K+8IDXDlH9W+XBgq9tmAJZ1T0jboOqGGwmRsJg1dTUp8egfpyL1MSMWNv
 YAmCDhrAq9zyGMIONGJjQGCm0mwxR02Q+scct2+niuVYMfxNoSfHP+vYQ3gg09pYpiNWk+zN+L8
 sxxT9QufdRtzjIMVetPbk3Zp2n+En1CeD85cDNtMQAH/kz443N7r1v/aRLNTxlCfbk/FpMS839u
 flV9cj6P99oQhHA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134148_985034_BAD28E8F 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We will shortly need to reference the ISP's subdevice in the PM
.runtime_suspend() callback - make sure we don't call it until
after the subdevice has been registered.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
index e31be143d6db5397c2b19dd8a91f409b0c3ed531..2b1430d057bb17fa34167034ae0cea6e008837de 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-dev.c
@@ -728,11 +728,6 @@ static int rkisp1_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_pm_runtime_disable;
 
-	cif_id = rkisp1_read(rkisp1, RKISP1_CIF_VI_ID);
-	dev_dbg(rkisp1->dev, "CIF_ID 0x%08x\n", cif_id);
-
-	pm_runtime_put(&pdev->dev);
-
 	rkisp1->media_dev.hw_revision = info->isp_ver;
 	strscpy(rkisp1->media_dev.model, RKISP1_DRIVER_NAME,
 		sizeof(rkisp1->media_dev.model));
@@ -769,6 +764,11 @@ static int rkisp1_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_unreg_entities;
 
+	cif_id = rkisp1_read(rkisp1, RKISP1_CIF_VI_ID);
+	dev_dbg(rkisp1->dev, "CIF_ID 0x%08x\n", cif_id);
+
+	pm_runtime_put(&pdev->dev);
+
 	rkisp1_debug_init(rkisp1);
 
 	return 0;

-- 
2.43.0


