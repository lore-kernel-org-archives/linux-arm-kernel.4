Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23065606A33C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UrtyP5nO;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V14HsOzy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=; b=UrtyP5nONZ76d8
	diA5fxeaJCL8lysu/nWTsxdETNMgxrKqi6oMId2Vspz0SwUdX29yvkiyVFLq1NtepBSwEp+l7JJWs
	XFXEwcvHbf0XOc16LpqaiKAP6RWcaCU1HqT242weTnLWObnkfCg5AOlZgkOTZEHDsz4Sr3bpI+XsM
	3McS/e3WyieIbHUhCR1uMDFOLjX+OmtAnO98D0QNRKlIfoWFjKFQeKO/9sCW0zUDjtj2DAuh7T3KM
	14xRsXw3twVE54QZT9azGGeLOOUMbtmMfqpl4+HkoXDYKAN74/rknun+jPK0x+09JyzU49OWzkQrU
	vHkxRIaqvrWr4+Zwxauw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf38A-00000005OTz-0A8n;
	Sat, 19 Dec 2026 22:42:22 +0000
Received: from mail-oa1-x2b.google.com ([2001:4860:4864:20::2b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xf37n-00000005OCY-13aG
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 22:42:01 +0000
Received: by mail-oa1-x2b.google.com with SMTP id 586e51a60fabf-48ed188ee81so1877463fac.1
        for <linux-arm-kernel@lists.infradead.org>; Sat, 19 Dec 2026 14:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720118; x=1798324918; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=V14HsOzyKjGQ8wWekVnFc4IbHZyfQILxvlT1K2wXNwKcJ1JAVxSv4puEzbSW9N960Q
         ExzjgP9TrA1hOPoyutUGQj0oeljAVK7PfnmZVgaUTaYg2k70yOQ8fwSq0WtwpJ9ak8Nt
         72iHDwteekMbShVZhkKM0oREmi2LirD28Ate8+8YUPxTGUMzazxw4e4ltiSkbb/onwdh
         QtGwTNr8sNGzaIEtJX4P1C2d29M/tKM16Kf8xioAxkQzSQde0IcpWQPP6BiZKKT57AIw
         KiNaCS3mny2E4pofeZLCPK57FJwMmw6JQiSTRPfIJ4rQ454W8cQgCrB+cVCMBGXAKnki
         PaSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720118; x=1798324918;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6CXxydvQF3tSm+3SZdZlBwjlr68nTMxq2h/jhRw40gU=;
        b=WL/+LR4P1N6nT3/QFF0+bBurXAlCOM0OXtrrvdVVxyctpdPuLViZFPqlQLz3jvidOB
         MkW3Qh4HWDqCkgUfMKFxHkqiXEW4U4OUFtUyL0s7CEy2nee3cK+A4/OWLMgYnD8QozsZ
         Nsxm+tlkMAOdmZ3IWPua5G9t43Qvu2fcBJrgIOo7troO9J9bXg+doQNumpajuY5KbBPW
         gFTfLkpCD08rJwCJhJLOW7BCq3vR7ipqojozYNl0SMGtaQ/RWOrrF7Ee+VdziJAWelb8
         rQ3Vkxly1rnTsdIe9asVjJTXguGeHfK10SUCk5G7R1/3hJCIwxEhC0Klt35OVu1+xfyD
         eC6Q==
X-Forwarded-Encrypted: i=1; AL+hErEnZ7ShuEVW9ibazryOLStVe75qugK26gmZbfO448d+1r/0lnKD11yw4iMquYroKKtYCeYII3IMUpbry2lP2jJU@lists.infradead.org
X-Gm-Message-State: AB4q+uHNV4UEsAaQUpVXr/GmmsLlGouKjvefjIuQQdaVdnbL7GkIDHvg
	vJyTZFf+SlpZ0BsJXVdAsvJ1s1nz2F2yZqxRgLEMDUB4KmawUDaykjZi
X-Gm-Gg: AZFdTZcerK/lsKhcdZjxvJkKuR1TpE943CHuKQpwbipSr1rkWs1+cYRNwbAissKpMVH
	WyzTE78x6vRSPrpnzGrM2jwu54rHSDAC5bGRHpe3yWGQkIQk57x8z0vMLYT9f6tfDDry5gyIFfF
	wDwUYc31QuyNGTQ0JYSyyQyPKF3T8vVBS+RpQHwn24M6L+aMIyz7swAUjvN0HA/iDH2P3mZzIMv
	mLPNy8RIIr6qzBOQIzqAmhB1Fg3enz3sWHc0pFm90TE+JTB4IYs8k3z2TU93NFa2SOQkyHQo/8J
	D0flzhEEDBlp6KaI6zOpyQtbARbp6sT59omaf98Zj2SWTq+mqsvlaKTzY2iaTwOtje6DbcVopT6
	CERBdizoHk5/IW8aIAbETs5arFc4p0dPkvAiX43O5cza1HScD/nWLtSco1GtdcHgH0U8G832kIT
	D/XXVR7vSyWpoFCJEIKFecpnGpcmcZAuzjJ6QLeYCR+Nx29se9DpGWBaxI+V8KxWHURp/gkFGoF
	aawyxMbj4t9LjV6CZNwsUICntTqKj2ZxytrLfTDUNTAceLUsTKM/3YnxCjP0OLbjeeOz+rnY+Un
	oXZx6YnCMRxv7/cuGveYEgcsZPzfF6O/lmuvEBiuWXjDQlIg/TaGacPTw/kqdZy65sLuxBmYqqn
	JW/shN6ZESJ15eXBkHy8Kv/i5HGbp2cGGFjy+5VsLorTB3NhpSS0NpbAyjVaHy7/AtxiQ82ZUO/
	xZExeUVEJBYFMZd8BeuqqIx35K3lk4RHB3XheC0qwzwCiwmLfya3olwm9IK46bek8bnyk1jgQY/
	Jr8
X-Received: by 2002:a05:6870:208:b0:48f:e0f6:bd5c with SMTP id 586e51a60fabf-5121ba74cdemr2309596fac.45.1797720118239;
        Sat, 19 Dec 2026 14:41:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512792fa4dfsm2298937fac.2.2026.12.19.14.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:41:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:41:41 -0700
Subject: [PATCH v5 10/25] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-submit-clk-parent-abort-v1-v5-10-7134c0b13e45@gmail.com>
References: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
In-Reply-To: <20261219-submit-clk-parent-abort-v1-v5-0-7134c0b13e45@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_144159_360802_F9C9550B 
X-CRM114-Status: GOOD (  16.83  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If a peer vetoes a clock change before the mux notifier runs, the
abort handler can select parent zero or a parent saved for an earlier
change. A nested change can also overwrite the saved parent while the
mux is on its temporary bypass clock.

Reserve the saved parent for the change that selected bypass, after
checking that the current parent can be restored. Release that
reservation if selecting bypass fails, so a later change can still
prepare. Ignore completions that do not own the reservation. Report
a failed restore without stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 25 +++++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 21 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..594863adb945 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,33 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
 	struct clk_notifier_data *data = _data;
 	struct clk_hw *hw = __clk_get_hw(data->clk);
 	struct mtk_mux_nb *mux_nb = to_mtk_mux_nb(nb);
-	int ret = 0;
+	u8 index;
+	int ret;
 
 	switch (event) {
 	case PRE_RATE_CHANGE:
-		mux_nb->original_index = mux_nb->ops->get_parent(hw);
+		index = mux_nb->ops->get_parent(hw);
+		if (index >= clk_hw_get_num_parents(hw) ||
+		    !clk_notifier_prepare(&mux_nb->guard, data))
+			return NOTIFY_BAD;
+		mux_nb->original_index = index;
 		ret = mux_nb->ops->set_parent(hw, mux_nb->bypass_index);
-		break;
+		if (ret)
+			clk_notifier_complete(&mux_nb->guard, data);
+		return notifier_from_errno(ret);
 	case POST_RATE_CHANGE:
 	case ABORT_RATE_CHANGE:
+		if (!clk_notifier_complete(&mux_nb->guard, data))
+			return NOTIFY_DONE;
+
 		ret = mux_nb->ops->set_parent(hw, mux_nb->original_index);
-		break;
+		if (ret)
+			pr_err_ratelimited("%s: failed to restore clock parent: %d\n",
+					   clk_hw_get_name(hw), ret);
+		return NOTIFY_OK;
+	default:
+		return NOTIFY_DONE;
 	}
-
-	return notifier_from_errno(ret);
 }
 
 int devm_mtk_clk_mux_notifier_register(struct device *dev, struct clk *clk,
diff --git a/drivers/clk/mediatek/clk-mux.h b/drivers/clk/mediatek/clk-mux.h
index 1a9baf306b4a..e50f0c2e7c8d 100644
--- a/drivers/clk/mediatek/clk-mux.h
+++ b/drivers/clk/mediatek/clk-mux.h
@@ -7,6 +7,7 @@
 #ifndef __DRV_CLK_MTK_MUX_H
 #define __DRV_CLK_MTK_MUX_H
 
+#include <linux/clk.h>
 #include <linux/notifier.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
@@ -221,6 +222,7 @@ void mtk_clk_unregister_muxes(const struct mtk_mux *muxes, int num,
 
 struct mtk_mux_nb {
 	struct notifier_block	nb;
+	struct clk_notifier_guard guard;
 	const struct clk_ops	*ops;
 
 	u8	bypass_index;	/* Which parent to temporarily use */

-- 
2.53.0


