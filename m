Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8FD606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 14:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n2OulKdu;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Pka+0pKy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:
	Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender
	:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=; b=n2OulKdujVshBo8ZMHp9IM6yp8
	ZH/GhkRw0OVHqNl+iv9B0Lwa/c+cIBP1SaqNOlNEWXgqHGV0cZLp3iIwp2DEzak9cAQU/sNUnaXhw
	Nai+JwhlpnHJwQXKTBrDaXtBDdq9ATPcTn2LL5ZkODKFUPGO0zz11CcQpIvA7sC2tpQ/5xZk0AIfl
	l1kPG7IhfMDx0EQUdNHJPvpEc9hzB/Xu/4OvzYgbRlUBGnlE76ipUKb8XhjdOpq5eKqMMUQFeoOWm
	0Hxb+VYjJm5Z4gMZPcAsZMvVaS9JFip/+BTi340n8E+lbrm1sl2w/8zuvQdFZt0WN7ADOBj86lI2X
	OlgjVn4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiY7y-000000044In-25Yy;
	Tue, 29 Dec 2026 14:24:38 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiY7w-000000044Hy-2cwO
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 14:24:37 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1a3c08d6928so7233094c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 06:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798554275; x=1799159075; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=Pka+0pKyDznRK4Nv4nFLz5AbaGccNa/VtP3uDktlRFUbooLel6lsRvL1/jrfZDegVT
         RHoGohKIGav9U1aIBCkjjtpQuVB12DF9XdPeiXv1y3aqHHewah4bxn2LvJt60jdd7L1l
         rV4J+1kK5b0dx3hmd0i7YGFGoBY/7G8yjn7XU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554275; x=1799159075;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LRbjIhL3jDrfhNThO4dRzZJipMlWWL7XdpjHzafp+94=;
        b=YrkR69Brjqnp+fA0qGLGY44A1PLJ+A2o9SNggv5/xnX+Roco7wY4vYKdWg+yoiVqTb
         b3wx8VDvCysBIyDMWs/n6iVl2UX12lvKkTxc12MbGHVEOvBgpLhdcTu2gxTOgtJv1+qj
         v8LtsBQz69W1VY8lGTmXtRQlrCnnvJZvn3Hkw5AIQBrJ+F27WFKsUYVy5JvkGIwC8miL
         diL9xZEjmGi9lLhuTjCr37Nf3BHXepsmNQPTPYTutQtk5WqOYxGwDm/DbDXKh/fyBiNJ
         IfbX3IpxfOWabPqWt7CiZxfu1awmCm1nRVFhYmStLk7vl40CNZ0CXjv45BCWwtzfP7ZP
         fWzw==
X-Forwarded-Encrypted: i=1; AL+hErE6oExiTtQlRVERZe+m7Qaim0hN1QnI7Glsa55UAHca6rui78iPhSO2SK8/zLlcK4wXqIvQ2oj0xCVeFEuTyGUM@lists.infradead.org
X-Gm-Message-State: AB4q+uGeDrxwZaFLD7zYl5F53WJmFaIpt3oJjY3epi07tYtgSt8G368+
	yqsnt+gTdVgMbL5x3xTl7Bh/RJb9N8ojKZc8bZ88uGJ1UixtGG/6CfMEV7O1/t/W/Q==
X-Gm-Gg: AZFdTZdDi9UcIBST/lusH46bQ8a0zNZGDdz1+fSSkHoRwaxb72MwGS31SkESysmpbVj
	Oc6D/pEhXd5dk8DftMbKgME0xL9sY/rIHQn7SH8acxVYuQyK72JqZkgqbeNUqVBbypAQhHXm9Gs
	1ZjREH3T79pFGLcuxuv2Z2EXyLdWV3Ye/IAYygmTOEBmkSs8iKiRj+6EcSt/1mOfkZuZHAJN665
	dOyjStFA01u3opBrEzCfrlzRo7ZIQrRzed17QKye7aZRsarJpTIOsrDJkjdcAOMh6H6tkM3DthR
	QJnNH69fWOFnWVaSE9JlXtNX0VpGFMTXttzXRzgvv/it1SebqQr1KSETqgq4F1stigpxIbz4Gvp
	NLE58II2H+jXWZ/DCKDVHii7EqU/w0Y+/MSqsOxg4urR2RnEjXGNiT6qF/Y2a0nJdz2wVZBkLOc
	hdsYfd+dWrIlzgd894Ok/ai5jahT1Fc0QGQ6/X0IehVnPdPxQd1Lx1Zv7eHlVD6gh8mfrmUcUEl
	5YUgPQtPEqpihPRnECnv/nnrX52pgASvF66rCMwa11fFj+HMTEJ+L8bpIw3qzem29MpAV1tBhUZ
	7FVDFRS80S/R0tRxtYoyyPGqpMkzVisxDP6zOoSDjkIoBxkocvqHyJGc7CgfcMbip1Y1RD/JbRa
	1dfNNZaPFdD4GyPbbs45/r05XgYv/CFb34oz7kaB8
X-Received: by 2002:a05:701a:cc94:20b0:1b7:8093:dd0b with SMTP id a92af1059eb24-1c9b2109cbamr19987769c88.1.1798554275323;
        Tue, 29 Dec 2026 06:24:35 -0800 (PST)
Received: from fshao-cloudtop.c.googlers.com (244.140.236.35.bc.googleusercontent.com. [35.236.140.244])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm80935728c88.2.2026.12.29.06.24.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:24:34 -0800 (PST)
From: Fei Shao <fshao@chromium.org>
Date: Tue, 29 Dec 2026 22:24:10 +0800
Subject: [PATCH] usb: xhci-mtk: re-enable host on suspend failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-b4-xhci-mtk-rollback-port-power-v1-1-5e2dd1d8af9b@chromium.org>
X-B4-Tracking: v=1; b=H4sIAInCM2sC/yXNQQ6CMBCF4auQWTuJTImNXsW4aMsgI0jJtCgJ4
 e5W3bzk2/xvg8QqnOBSbaD8kiRxKqgPFYTeTXdGaYuBjnSqiQh9g2sfBJ95QI3j6F0YcI6ay7x
 ZsTG2tfZsvHEdlMqs3Mn6e7je/k6Lf3DI3yzs+wcRvMupgwAAAA==
X-Change-ID: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Mathias Nyman <mathias.nyman@intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Fei Shao <fshao@chromium.org>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_062436_702836_03E634EE 
X-CRM114-Status: GOOD (  12.57  )
X-Spam-Score: -3.0 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If xhci_mtk_host_disable() fails, it returns an error without unwinding
the host controller and port power-down. Because xhci_mtk_suspend()
aborts on that error, the PM core skips xhci_mtk_resume() and leaves
them powered down, causing subsequent xHCI commands to time out and
attached USB devices to be lost.

Explicitly call xhci_mtk_host_enable() in the suspend error path to
restore the host state before restarting root-hub polling, and skip
restarting polling if re-enabling fails.

Fixes: 82dad9fb68fb ("usb: xhci-mtk: check return value in suspend/resume hooks")
Cc: stable@vger.kernel.org
Signed-off-by: Fei Shao <fshao@chromium.org>
---
 drivers/usb/host/xhci-mtk.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-mtk.c b/drivers/usb/host/xhci-mtk.c
index 45ec1e98c287..37a19c4a4a8f 100644
--- a/drivers/usb/host/xhci-mtk.c
+++ b/drivers/usb/host/xhci-mtk.c
@@ -763,13 +763,15 @@ static int __maybe_unused xhci_mtk_suspend(struct device *dev)
 
 	ret = xhci_mtk_host_disable(mtk);
 	if (ret)
-		goto restart_poll_rh;
+		goto enable_host;
 
 	clk_bulk_disable_unprepare(BULK_CLKS_NUM, mtk->clks);
 	usb_wakeup_set(mtk, true);
 	return 0;
 
-restart_poll_rh:
+enable_host:
+	if (xhci_mtk_host_enable(mtk))
+		return ret;
 	xhci_dbg(xhci, "%s: restart port polling\n", __func__);
 	if (shared_hcd) {
 		set_bit(HCD_FLAG_POLL_RH, &shared_hcd->flags);

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261222-b4-xhci-mtk-rollback-port-power-437d7793b3af


