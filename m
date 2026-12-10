Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C3E606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 05:49:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=08WoISAp;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VkSJHwYu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:From:
	Subject:Message-ID:References:Mime-Version:In-Reply-To:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=; b=08WoISAp1MGTABju9VqmYc9GaP
	ermjnyDiSVuG6d2/eET/+1lo5tCx6FIeKVDxgL7PYLxjgxFqFeFP0owa9H5HpMloZTaXu4DHIbIGP
	QdFn3aKINzHQ1DnURwiIJiNCY0RtvLXtAhoF1Pp0+52vNJRoMCTB1K7u0znXbDzA9s6FQzM+9VPoK
	D2A/zKbRzdIzn5ZmUJsjX+u91snt69z/mvzCVfgzF06AtLy03Fb9DqWr4Qgr1TbUZli5poHmZt7y0
	ltCqfaqkLToDAAmifFUtL+wGq86kHyPTbS9Sv5Ed7otCzJ9xEl0hqMryoaXMIw/Y0pN7ixE/Zl1EO
	5xYJA7fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1Y-0000000Dv3P-0v5w;
	Thu, 10 Dec 2026 05:49:00 +0000
Received: from mail-oi1-x248.google.com ([2607:f8b0:4864:20::248])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbX1W-0000000Dv1Y-2d1A
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 05:48:59 +0000
Received: by mail-oi1-x248.google.com with SMTP id 5614622812f47-4e937c5bd4fso1524403b6e.2
        for <linux-arm-kernel@lists.infradead.org>; Wed, 09 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796881737; x=1797486537; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=VkSJHwYu/uLuE+FvBwz47hPT9jEjCx4dCSKNFUUgzaX7UhpxIlxH5tEBIq56McgE4I
         TMZIpVwZXX8GN+ldoDH8FMfFNXVA2+SPUDx0omgJzxAxvTXPw0gebuqqoPdSad7iIebW
         IbjvdBsMksvfpXLP+2aun4oAxLs0Po4I0/Pj9H0r0qT7EKqtn7we4NaVaKxvJGJf8ltu
         BeZL9++tac6xol3chPcTUbwUZbHowBME0Qv9rMHwup8T/nvABzKvNa8HIU+8WaaQJHFK
         Km758FxAjxRKyp0vpNzdskA8yfZpKMFTVlxp9YMCZg7K83/HGGdZE+dXEfVbkCsJlF+f
         FLKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881737; x=1797486537;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VqWAXQXsiLNg5jwi9B7jFb+dRB0BSqG3ijsAt4ypWxk=;
        b=kE8gPkXrDstmISVVAB9mkESvAHM1+ttwDOkJflq7+n8Sl8zVo6NmEoib2VF6eqh3h/
         IADhaCkiuvFJZooX+9GOoBGoKuDmE61ye2Uv19MJZ0WXwclpVFUNNFZYETzsFs3r1Qpr
         weWzY9OXB3PTr/XdKngZ6djsuY+8TB/VsSUXQBxG8ZSMxvQnYBpwRskubklNiOdHQ5ET
         0pnGmPL9P4uJHnxPcjQzNQ19/OpDDU3nBqcgltHlxipTnYDL69SJ7j52tijRLwWRXWfM
         Sd1NHggK0y7a1aYLUDz5Jojo13QTOoYtcvDQmTjCXYzb9C8Zkfl2D3cPMbSxSgtmYQ2m
         N2RA==
X-Forwarded-Encrypted: i=1; AL+hErHwuaaOCpUT2TwbAp3WY8vUKjz5jmO8WbqVB44tmIs9v3oi8AWlCOyJdMNRdBg1eZ4e9MWT1naaRqNMVA4+5qj5@lists.infradead.org
X-Gm-Message-State: APuU4Z96bpdmj39mun/DLJovWZIRIGzo+XBHZnB5AlRb+DR2cfbOx75P
	3TIhNy7lfZWDyHc7XTOO6jyaaT0VGxTvG9jB45GAUTNa59cBqSS4TFj1+aYnfv+Fi9C4gL8RESF
	HN7SfvrvFVQ==
X-Received: from oiya19-n1.prod.google.com ([2002:a05:6809:2013:10b0:56d:b7b4:fabf])
 (user=yidilin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c3ea:b0:4cb:ae51:5971
 with SMTP id 5614622812f47-57f93edf345mr4734357b6e.32.1796881736786; Wed, 09
 Dec 2026 21:48:56 -0800 (PST)
Date: Thu, 10 Dec 2026 13:48:44 +0800
In-Reply-To: <20261112061736.4014993-1-yidilin@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261112061736.4014993-1-yidilin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210054845.1646409-2-yidilin@google.com>
Subject: [PATCH v2 1/2] drm/mediatek: dp: Handle I2C-over-AUX NACK replies
From: Yidi Lin <yidilin@google.com>
To: Chun-Kuang Hu <chunkuang.hu@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: CK Hu <ck.hu@mediatek.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Fei Shao <fshao@chromium.org>, 
	dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Yidi Lin <yidilin@google.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_214858_683052_154280B9 
X-CRM114-Status: GOOD (  15.46  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-27.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIMWL_WL_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtk_dp_aux_wait_for_completion() only takes AUX_RX_AUX_RECV_COMPLETE as
the sign that the reply has been received. For an I2C-over-AUX reply
with I2C_NACK, the controller raises AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE, and the 400 us timeout status is not raised
either. The driver then waits until its retry loop runs out and returns
-ETIMEDOUT, so the NACK is reported as a timeout several milliseconds
later, e.g. when an I2C address without a device behind the sink is
accessed through the DP AUX DDC adapter. I2C_DEFER replies raise the
same status as I2C_NACK.

Which receive-complete status is raised depends on the reply code.
AUX_NACK and AUX_DEFER replies only raise AUX_RX_AUX_RECV_COMPLETE.
I2C_NACK and I2C_DEFER replies raise AUX_RX_EDID_RECV_COMPLETE but not
AUX_RX_AUX_RECV_COMPLETE. ACK replies raise both, and also
AUX_RX_MCCS_RECV_COMPLETE. Accept any of the three. In our tests the
MCCS status was always raised together with the EDID one, including for
transactions to the MCCS I2C address, but it is accepted as well in case
a reply only raises it.

Fixes: f70ac097a2cf ("drm/mediatek: Add MT8195 Embedded DisplayPort driver")
Signed-off-by: Yidi Lin <yidilin@google.com>
---
New in v2.

 drivers/gpu/drm/mediatek/mtk_dp.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/mediatek/mtk_dp.c b/drivers/gpu/drm/mediatek/mtk_dp.c
index f656b85b84212..bb1c323a6ad3c 100644
--- a/drivers/gpu/drm/mediatek/mtk_dp.c
+++ b/drivers/gpu/drm/mediatek/mtk_dp.c
@@ -46,6 +46,9 @@
 #define MTK_DP_HDE 2
 #define MTK_DP_PIX_PER_ADDR 2
 #define MTK_DP_AUX_WAIT_REPLY_COUNT 20
+#define MTK_DP_AUX_RECV_DONE (AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_EDID_RECV_COMPLETE_IRQ_AUX_TX_P0 | \
+			      AUX_RX_MCCS_RECV_COMPLETE_IRQ_AUX_TX_P0)
 #define MTK_DP_TBC_BUF_READ_START_ADDR 0x8
 #define MTK_DP_TRAIN_VOLTAGE_LEVEL_RETRY 5
 #define MTK_DP_TRAIN_DOWNSCALE_RETRY 10
@@ -882,7 +885,13 @@ static int mtk_dp_aux_wait_for_completion(struct mtk_dp *mtk_dp, bool is_read)
 		}
 
 		aux_irq_status = mtk_dp_read(mtk_dp, MTK_DP_AUX_P0_3640);
-		if (aux_irq_status & AUX_RX_AUX_RECV_COMPLETE_IRQ_AUX_TX_P0)
+		/*
+		 * Which receive-complete status is raised depends on the reply code:
+		 * AUX_NACK and AUX_DEFER replies only raise the AUX one, I2C_NACK and
+		 * I2C_DEFER replies do not raise it, and ACK replies raise all of them.
+		 * Accept any of them.
+		 */
+		if (aux_irq_status & MTK_DP_AUX_RECV_DONE)
 			return 0;
 
 		if (aux_irq_status & AUX_400US_TIMEOUT_IRQ_AUX_TX_P0)
-- 
2.56.1.987.g2ec0ab4260-goog


