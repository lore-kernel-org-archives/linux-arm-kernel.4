Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CDE606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 13:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JOGbeHkY;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XUh3WIYh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Date:Subject:Cc:To:From:Message-ID:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+ohp0tnvGS0upu23E+zO5ASwbE3GpBMjScjLkXJZmBA=; b=JOGbeHkYpTHDVnvpx6qID7B6nD
	qcuA7i96c5VlvBzvo9OUl3eMJZDdikUI6CBZx4S1YtxA5D3swDN9sWsE7wdOuW108GtSa8eGDJy/M
	08gYU7tvwBtohZwpGKTkjixGxTpA/yqFb/syyW+5qLVzklsFLFo1YvuDTmPMiKxTcYOComsFQ8btD
	zhweGJ3duyG+0v2+/50+QrB8F3n4YLJjj+CZ7iiHEIQNGkV8vEO1qwRwW8vHNTL6fa6eZFxoAAosO
	VjitB/9Sv7SRlMbH0yp/4OE57/yNyddXmK+evctc7lZ5MH1A6dXS6KbB/hf+StMiFhi0KIyfWVAn3
	HKmKkMgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfD9-000000024J8-28R6;
	Sun, 29 Nov 2026 13:44:59 +0000
Received: from xmbghk7.mail.qq.com ([43.163.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXfD3-000000024He-0XEA
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 13:44:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795959889; bh=+ohp0tnvGS0upu23E+zO5ASwbE3GpBMjScjLkXJZmBA=;
	h=From:To:Cc:Subject:Date;
	b=XUh3WIYh+AlI4CyyMSEtpnm8A2q2S6oWGE5TUqXVN7WiUEWp7UyrD+1z7g5/LOmjd
	 /B/wI19Jml0nod+QwTR3UFamLbArKUTa2gEykmVehPM5UQp3rXAtrC3iNM4fc3QhDe
	 SWZBQC1ZY/gE+3D+R0tvE1mawRI9lndwzkeK9IYg=
Received: from ws006419.mbzu.ae ([5.195.0.150])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id B2F3A80E; Sun, 29 Nov 2026 21:44:47 +0800
X-QQ-mid: xmsmtpt1795959887tk6gjfwgo
Message-ID: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ7kDaCEARlm0uENVRVHdH6ZQuqRuXRdi/u8WNhUAQgK7JR67m4J
	 ZWnicsG8t+aEjETpmWiABuxu/MUB6p2EF+XYSRTLo6JG/Pw4DeAMIkhpIfEBuHaVLQgwYNa/Ljg5
	 iBUjZsn7a/ioe3x6fYhHioO/u/ds1bLtyJySnI6PJ/u0vrML18b3v8aUkXl4zB3aj8JnwUTeCSmU
	 v6ZXsoPRBungPAdrtdQhezx6GYr4KHp4WUhWGH+gEZOlpW5MeDrDhwY0t2mSKOkoPt9BySWz8EMk
	 nDnJU4Ue1YtRTvez+wzRWXWAJ6lA0/JxELMq2m0l+oo5LgfjhDD7QT4kiE75CpZ7qkbFmygs8xGN
	 Uc+Uu24IZYtYBXfu6os662GDhCdElwTrOudLamFPA/vlHj9gQa8MD9FvBMRuY2SasvkUDVFN6pxs
	 lRlCklraVybQ2/VNCyI1+Ako7TujQBTAFDp3qHjlg+AdhPzrZXElBujFBJGKeYvnPg5PJS8D0IvT
	 EVAiXTsm/KFr4eU1AcJr3Jm9Kui1wtdEz5QeRCCZ7M7jyJFKBHOjMlvuGJza12mykS1RfJEze7U+
	 MtYDVkrmXcsUPS0KTOzjl+01CwCFJDv3vKni6V/8oN2V2x3NGuAhgVWfA+cWog8h7NVgqtSZ53Wi
	 GEH7IKdb6O2w3ctVR+mR3XIDscJGmGCtO7RVoB9VF/7QpI0DcV3eOt1AyFruQoWVBNO4xJ9QcNCO
	 yXFHZXJQWhPEPpW3QnCV8nHD05kBnD9n7j2d+x3KJ3HODzlU5gTd1rO9IDIW2rOBi04hEjd1+mA2
	 HpCmbODf1QeuJqyRpUZGFE/8RuZdQ+t6IEQk1wpx8MhKsaICNJ79ln0IAKushpMIvDhp3BLfRDLX
	 0GM+vyIieJ8GreSszHFP6l+wQh6zQpIMHYISx6GLCpPn5qOOUKiINy2rV9Ho8PYN/IznyXHlTjy5
	 3CZKMEyba2r2hxSOmwNboTETSQdDUu/cUWAvI5LIOnl2GjK298hZ8Ol88rokMIBZx/A6nL3HbHOw
	 FOIzpS2P3mzC6TmUPM1Te5yjOtmOSEbl1C9ne4b2L8Wfu2/RA1ad3KAhnaDstQz73OjifFAK5aUA
	 Wy8aI1
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Jiawen Liu <1298662399@qq.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
Date: Sun, 29 Nov 2026 17:44:46 +0400
X-OQ-MSGID: <20261129134446.1603695-1-1298662399@qq.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_054456_015858_64F4E0E8 
X-CRM114-Status: GOOD (  12.81  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For an AutoOp Full frame, mhuv3_frame_init() asserts OP_REQ and then
registers a devres action that withdraws the request. If registering the
action fails, the reset helper clears OP_REQ immediately, but the ignored
error lets probe continue and publish the mailbox controller.

Propagate the registration failure so the controller is not registered
after the operational request has been withdrawn.

Fixes: ca1a8680b134 ("mailbox: arm_mhuv3: Add driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/mailbox/arm_mhuv3.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/mailbox/arm_mhuv3.c b/drivers/mailbox/arm_mhuv3.c
index e4140005a662e..5d101c6d7df37 100644
--- a/drivers/mailbox/arm_mhuv3.c
+++ b/drivers/mailbox/arm_mhuv3.c
@@ -813,7 +813,7 @@ static void mhu_frame_cleanup_actions(void *data)
 static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
 {
 	struct device *dev = mhu->mbox.dev;
-	int i;
+	int ret, i;
 
 	mhu->ctrl = regs;
 	mhu->frame = readl_relaxed_bitmask(&mhu->ctrl->blk_id, id);
@@ -838,7 +838,10 @@ static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
 	/* Request the PBX/MBX to remain operational */
 	if (mhu->auto_op_full) {
 		writel_relaxed_bitmask(0x1, &mhu->ctrl->x_ctrl, op_req);
-		devm_add_action_or_reset(dev, mhu_frame_cleanup_actions, mhu);
+		ret = devm_add_action_or_reset(dev, mhu_frame_cleanup_actions,
+					       mhu);
+		if (ret)
+			return ret;
 	}
 
 	dev_dbg(dev,
-- 
2.34.1


