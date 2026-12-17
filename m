Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5004E606A337
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 21:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QuinSTYJ;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=dD+U8wQw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Gyzeo1uGL1rouBL5M+7ZvpcYor60dGyV3JLLDPsTZZM=; b=QuinSTYJnRkuOx
	6O18h/CvapPHfkA9CLZBo5y53lnkJngEuzDn2+4PUvQCtNTD4zSAHt+XjDV/yZRM8EGP2bIYGlKA3
	4SkhhzwZwGzdy10eRrptNJhS0VVgecL9L1KuInNL6NnbqLm6jWB/TxHvg0nq7Hw5tXXlX4CHZD01A
	ZoC0BPbsPXlCXOwA4vAnPlQpnkgYvVLWaMBeSXgEv33KAczJo5iBantgZzF3XSlldK0lC8fVLbGPj
	4MYEYt4X8/nPkqr/mONG/kVCYuar5ba9RTHDm659Ygfp21vYGlbl+5zzHr47dqYrPeNL71RYryUST
	85c0myc04U3Z4yOTiqRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJES-00000000RcA-1YUo;
	Thu, 17 Dec 2026 21:41:48 +0000
Received: from perceval.ideasonboard.com ([213.167.242.64])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeJEO-00000000Ra3-3z5H;
	Thu, 17 Dec 2026 21:41:46 +0000
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 446DBC59;
	Thu, 17 Dec 2026 22:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543530;
	bh=lE9L83Sv/V/wUxv9aKENWrjC2qw4eWbedo8cB+60MaQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=dD+U8wQwHZFV17d0uq4tKk0+V29BjTG7F1hwexc2vdNUb/TMOPl+4GatyoCNIOq/c
	 yrVjUbWcWO1GYJnTW19ge1D67zTWgjbmIexF89BlPSeMVZ19mPfJ7xhDwiLxxEu7Bg
	 dB0u/D0ZR7Az4q52xZC+Z8vxqSjzf885ja6/wK2Q=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:25 +0000
Subject: [PATCH v2 01/16] media: videobuf2: Set start_streaming_called
 after it's called
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-1-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1548;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=lE9L83Sv/V/wUxv9aKENWrjC2qw4eWbedo8cB+60MaQ=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcPPlZEGm6PcVlkmgGGCObvN5nDPfDCZzx9M
 5mGz5ITq52JAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXDwAKCRDISVd6bEV1
 MlYEEACbLWb0cKWpaTulKoHGUp4DMms3/IlKEDe2y37XXsjst21Rfxnmb2o0IByabIACjIZAviY
 1v6zH6EU32nOuSu7ANxAyr05Qmci/HTmSBwyyLy1gi4O+/DOwJMj66DErkoR/j8PVGeGcwEo22Z
 PBauOqCUblm9XmAyvvBS3VZ/kPBBJLko05OoZdfCzqAFHxIqik55L3mDcUyy7FnlFFJpaBcaY1L
 SfXg6NQweyJJH9w7NnPGbAf8FpHO0NVByijO6q9dFCaE0w77BYCixB2okZEDix34Zl/VYdhxSwy
 HgCowvWEK8lBmSBWcAw1QqaNAtWSV8QXDel6Ar7/G/HWBm8eoHlPMIhas2ni3QE/m+jON0iKw9J
 ErfCpxLqDxmd2lfvc5Aym58iEZfi/arU9SAaIMT4vOstQ4DkTma2iqX2VyXp/xiDWE+AyylV6nb
 4Mi/ZrA9usOSivlAul1OPOwb9ggenH1eKvLfsrcKKV5F/5H9eHNgGqjGm8JB1q2UiL7gaLqbyLX
 B3yW5jcUddkvUCnGLstorkHChHYtV9OWbWbcvaCEq7aLDfvtsHtIWMon8njkQD7ECc1b4YNBIW7
 2N8hGrJ8V/FZ0m5OUjIUEAEyjikNj8oQlqJ9dCJU3nny0Xl+xCH1nLqYlBAus5ecUocWID0/NG1
 eTa5UwOS9VmznIQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_134145_146312_73D9C870 
X-CRM114-Status: GOOD (  13.83  )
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

Currently videobuf2 sets start_streaming_called immediately before it
actually calls that operation in the queue's driver. We want to be
able to check in a runtime_resume callback whether a queue is already
streaming or not, but most .start_streaming() operations will call
pm_runtime_resume() themselves to guarantee that the hardware is
active. Setting start_streaming_called before it is actually called
therefore means we can't use vb2_start_streaming_called() to make
that check.

Instead, set start_streaming_called = 1 after actually calling the
operation, and only if it's successful.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

	- None
---
 drivers/media/common/videobuf2/videobuf2-core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index b0a6084f175733ddd0d8d399538f949266c8966d..cb4b5e818553a8007d000147843778e72d3753e7 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -1779,11 +1779,12 @@ static int vb2_start_streaming(struct vb2_queue *q)
 		__enqueue_in_driver(vb);
 
 	/* Tell the driver to start streaming */
-	q->start_streaming_called = 1;
 	ret = call_qop(q, start_streaming, q,
 		       atomic_read(&q->owned_by_drv_count));
-	if (!ret)
+	if (!ret) {
+		q->start_streaming_called = 1;
 		return 0;
+	}
 
 	q->start_streaming_called = 0;
 

-- 
2.43.0


