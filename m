Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D86C606A6A5
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 10:06:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GN4W6C/h;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=FtkQyTHW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=XaY5gPtDB/X9jaqhykQLfI/d/GPS7TIPqmzRxZeuZ/Q=; b=GN4W6C/hj/KdpJpjl+Bm6f1CkU
	BvUI2knKAJ6R+kV0gnc7oXhEIVEaV2RbHWq7xCD4+D2Djp2RdO/jrplz00/1vhO9ujjChLu2xhXQD
	gmIqc/ameDqP+aErWXn1wzB3Q3Pr0mTpkoMsQf5fQUMtntjgPq5FFCS8o+gZR5nZMI8h3hZbXejjI
	AxqDUfUfxsl5eu1Le5vXanRPMCpWusUas+0ZDJ/i38QeusXgkv4ffjEdkTXWu2uP7jmtWtJL8A6Fh
	T53n6PfJUkZDQ12aEsrWuzN4Rv9xOv/srdsENx9c4wteS6G0HUwR5aEv0kqbVBto/BZbVG5UHEP8P
	rxvI4p3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb34-0000000EVb6-2dUv;
	Thu, 10 Dec 2026 10:06:50 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbb2z-0000000EVZP-3IPo;
	Thu, 10 Dec 2026 10:06:48 +0000
Received: from [127.0.1.1] (91-158-153-178.elisa-laajakaista.fi [91.158.153.178])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 7D4CB270;
	Thu, 10 Dec 2026 11:03:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796897038;
	bh=jPKP2lTZ8VFhxG8QinvZAT86FpVHRZIM7myPbMb0xHU=;
	h=From:Date:Subject:To:Cc:From;
	b=FtkQyTHW8O4hdqucwS8Xagvt224a7d5fu8+7naAdcxbdLCWnp5LTwVkcrq7FidIsv
	 VCmdjIBvXD4Hkabe2p+qLKRhogdhJqxnvzMpxJe0lfT/a3wpXuuirzBrUjqaVd1wYr
	 sYsJTeDDYHUvhsBUvARxwrZ70LzFoXpDn7Bm2Pcg=
From: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Date: Thu, 10 Dec 2026 12:06:18 +0200
Subject: [PATCH] media: raspberrypi: cfe: Fix the compression control
 register value
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWZukrcvCq4hFjcFI0LSIRLy7Y
 vnl5PwXBPbCAarkAs+HBFmXCJ0mQKNdBkbposEoU2qjFXonSD1jLyfSOjss2ObKdllpKIN4c57
 j9iXr5nfY24lpeztw3w/z8E/XdAAAAA==
X-Change-ID: 20261210-rpi-cfe-fix-comp-5ea40ad362c3
To: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Naushir Patuck <naush@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 Alen Karnil <alen.karnil@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1657;
 i=tomi.valkeinen@ideasonboard.com; h=from:subject:message-id;
 bh=jPKP2lTZ8VFhxG8QinvZAT86FpVHRZIM7myPbMb0xHU=;
 b=owEBbQKS/ZANAwAIAfo9qoy8lh71AcsmYgBrGnmuYrOzgt4mYcziLO4NgSXSBkCaf/4Oglvd3
 v0OWxrnh2WJAjMEAAEIAB0WIQTEOAw+ll79gQef86f6PaqMvJYe9QUCaxp5rgAKCRD6PaqMvJYe
 9UCOD/oD5B3yD/cDWxFmvnkrFAfXEORr5x7x53Pxgr4jEtsMd02Djd2geR4qVAw85woK8P49gZn
 Al4278GJ99OPMaTZ7gUTQv4vUyH9zZLzO2fwF7otmL278giU+yakSJZzctSw5pFPZA4JwaOBdND
 //y5uEe59fifCGuxjU9XIRAlqwRRFYeJn8hQ90EKyOB/Y5ZGKekctxwnHvTBISmaKJTpDBItsBb
 08fkm1mIP9zKmKbB7qGXGmYLRSdi4srKefZKbnHSN5xF8KoVdMYCbB7fTinQ4LuASkkPIthkS9w
 FETe19z9MrwiYd1VodNoMWuJKu7K2m8ZjLnQHAZny8bfAXztI0maU3NH8t3VpPCe17/ENXZ6hgF
 Qr7+PkF1AXbcQwgtDi+krwydwUOlBX93aAVlGSme9oezk7XddjjWYh/ohivF1sfMuHWjbQk6DEr
 xiPuQt+gu6V9fHj/yIKC1bLOqW6Uak7N3nNauBe9S8SJRszl2DDz98Ct5oXSvfgUbIbbXu/2tr0
 zjWARqZaYvOH1rVuL3cTWquMKMHibz0B8CUsLdBXeC7k4dUxlahFO5UZhSTJTCoCi56mtC7Rt9B
 znOseXlRJRMSOvR0s7AqZWXxZ5cx1Ds+H5d5ak4Q9Y+ibXePaDzb7wIusV5HbZVG9QAv2+lJEeZ
 x2ay0miihvLU3fA==
X-Developer-Key: i=tomi.valkeinen@ideasonboard.com; a=openpgp;
 fpr=C4380C3E965EFD81079FF3A7FA3DAA8CBC961EF5
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_020645_985750_618EB2C2 
X-CRM114-Status: GOOD (  10.47  )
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

Capturing compressed frames from the CSI nodes (i.e. not via FE) does
not work, and the frames are received uncompressed.

The issue is in csi2_set_compression(), where the driver writes to the
register with the aid of set_field(), but has the value and mask
parameters swapped.

Pass the arguments in the right order.

Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
Cc: stable@vger.kernel.org
Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
---
 drivers/media/platform/raspberrypi/rp1-cfe/csi2.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
index 66d0dde6d840..9138a5769fb9 100644
--- a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
+++ b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
@@ -304,9 +304,9 @@ void csi2_set_compression(struct csi2_device *csi2, unsigned int channel,
 {
 	u32 compression = 0;
 
-	set_field(&compression, CSI2_CH_COMP_CTRL_OFFSET_MASK, offset);
-	set_field(&compression, CSI2_CH_COMP_CTRL_SHIFT_MASK, shift);
-	set_field(&compression, CSI2_CH_COMP_CTRL_MODE_MASK, mode);
+	set_field(&compression, offset, CSI2_CH_COMP_CTRL_OFFSET_MASK);
+	set_field(&compression, shift, CSI2_CH_COMP_CTRL_SHIFT_MASK);
+	set_field(&compression, mode, CSI2_CH_COMP_CTRL_MODE_MASK);
 	csi2_reg_write(csi2, CSI2_CH_COMP_CTRL(channel), compression);
 }
 

---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261210-rpi-cfe-fix-comp-5ea40ad362c3

Best regards,
--  
Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>


