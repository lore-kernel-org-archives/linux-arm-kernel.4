Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D72606A6BE
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 02:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EVAMQTwg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mygdYUdM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=; b=EVAMQTwgMb8Hz0
	EjmlSWEtD8BD7tzYwVOO65PpnfMhKdk6ASnbJZr59Xd+GqCDebRUn3cUCMIRYx7emqQm6f4aJMNnd
	8g8K/6EAcpk1tjD813/EFRNLd6cEJ06G8+FHnObvhGRw8kF2L+p+DJWCXeoJW9AUo3KymlyLkDEy9
	whn3SGfhAupwsAC9n/XVV4nbW2QhFVYhTrsP/FuNQ1ygpbAAYt1OQoCmg87E0ADttLQEIs3IGtMrG
	We14AN3zXWwOuUDZvmPqXPfHVxagfnZJKUa+noXTj8lmpKsau6g1VeQ2GlTr+1x7lgzuZfAWjC300
	lx8GcT0wF5TUeeZ6k6FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdT-00000006120-3saz;
	Mon, 14 Dec 2026 02:17:55 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcvdF-000000060oC-0pgO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 02:17:42 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1572620fac.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 18:17:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214660; x=1797819460; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=mygdYUdM3HpiQ4/cjXs+Y70lHG64MtdR+lWaefo8kkmAv7ysi4gU9i1ov9rWVExiM2
         hg1UA6A9uJ5qdRV9ijBkHsBm2h2LlT6oBHxvKp4Q8tJvWt/hNdn7plh0iv3cuh6qrgyK
         6psra00ICzNJ7v26b4//3h6I1AcNsD+IyLP7ByEw8ZWUCJFcSQpj2CzBBELBobvUuK7S
         nnXPa7M/yPg6nghdxUrlS96ugXSOPVq+cnMEVmv2udoB5JW33PFF+PMBmpnt7LMaRUxp
         CtRVE0RiMFGihTrSgayDMNTIeklgXQxEvSgWWPRQCTu97xTCXIWQCvHXJK9g5xnrRGqp
         gI+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214660; x=1797819460;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=tQ0KXzONs789rIJzySc6G3ObJNXvmIFOhD7R+X4Eegve/Oxr09Hh7zepbUmgzZUaTu
         hGu2Tdgkrh60dzWsQcLket3Z+IFj/zwUxTpvRrQbQg7bIudcKB9spzAtkPK6474JxEcq
         PnMl2FOeMVkxjjFz57hatI3Pmv7FTND5sFVoTvUZnOz/wxG0w/2nrNKPE+ZyFPBJWSuW
         8fRO10YrM5bzyQnWiUR6MkDHMM//IbPFybsvEZFxmP7vd90aZWxb2e7euClKDaze/GlO
         Lhskg3rpgA8XMEDxlzbejHGr4LgSF/vpFaafIM0ysaokNu10yFx5g6NGnz67hQReuHnd
         JNZg==
X-Forwarded-Encrypted: i=1; AL+hErHl4LyjJ6k1JoD5G1IUI08ytnIfy17jwAD7xglTdcDU6rE/nQEkOSrEgCUMLNb61yS0ksr/Xzt799a5BIPVzcDr@lists.infradead.org
X-Gm-Message-State: AB4q+uG6VB7ZChWqmho2RBhLeOt8yKd1nX2/XI+nysidq8L76Un1Ci+R
	yQdonn+bYCQYO+Vr49fEEUffccKe0NzXoV+fSmPMGfLVAPJ2mTks8lO0
X-Gm-Gg: AZFdTZeLcEKrdOMPFwLokHs0u0w7w4fYTWOOTKNkOET40zCAVggolLWj1edYX7gOvZT
	YBHCO+h+jn4GycwtMh4bU9LDR9wUav24FBKZhXOEOPMH9E5QjOKilWFUgSqPfVFMmL/APj5cNS/
	mKFSKaMRUEak+VhpdB3drRtkSeoijH9U9t/D88gWtBizHbEIt+kG9OpN3uknUgPhBrqmQcmLGuY
	YN1c3B3eRqXzorjHIheWS+rW6cfaVf6LKAoY7LisuNyhOA13RZAVenomVveVTmAbPBGzTavkhGP
	uwPw++jn31ja4B/0OKq1EHtBDRxLDNHwM+s2l94SdqOE9ck4e7qFq8FrP4muqJCHe4yL3S2P0T/
	b217jShETY825Zn5DlIPQ1sjMEPmOSKHB7ACHU3/1zyQFicJmHIf7bqzvU8//ApTzC2ftTPQAA2
	jBAo7WszvXy8DhYJ6zjaY33Yj/UrLBF9sAAewL0gbVYTKJ36GeAGTzaxoGyO0TtdA3fWq3UdSYs
	dBqJYTb3mGAy6PQ3W/f+er5gX5oKnl7bIPHiPNXB/e0mxHoYWfG7Fwy+l1uhha8HYR/QBIlq8pC
	5I6ER8+8g4GfeS4PQDaDvEMkRxwzjjLZCLMaxa0N7kIsKP5KpjV3dUSiN6Y1v2NiYBkSiTERCH4
	BeUKU+MxqdUCGL8GZSD3lBajpo1MP4nNU+zkgQOJ+M/zCTKaaebMDqZ54Pg5bCuZEyCyLUzQ2WC
	hxc5jBKNF00fDTqwCZhmhskdoronnR5kQvBXG3iBTOnoN0Z+P/7gSwreCB4Tjc4R97b6yri6Dz/
	SE=
X-Received: by 2002:a05:6870:2f14:b0:49e:45d7:f3c with SMTP id 586e51a60fabf-4fef44cd8f7mr4700537fac.28.1797214660040;
        Sun, 13 Dec 2026 18:17:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca8c2sm3954068fac.9.2026.12.13.18.17.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:17:39 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 13 Dec 2026 19:17:09 -0700
Subject: [PATCH v3 10/19] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-submit-clk-parent-abort-v1-v3-10-c1028917ac0d@gmail.com>
References: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
In-Reply-To: <20261213-submit-clk-parent-abort-v1-v3-0-c1028917ac0d@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Miles Chen <miles.chen@mediatek.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_181741_268869_29699CE5 
X-CRM114-Status: GOOD (  16.06  )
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
checking that the current parent can be restored. Ignore completions
that do not own that reservation. Report a failed restore without
stopping the remaining completion callbacks.

Fixes: b66add7a74e8 ("clk: mediatek: mux: add clk notifier functions")
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: Miles Chen <miles.chen@mediatek.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clk/mediatek/clk-mux.c | 23 +++++++++++++++++------
 drivers/clk/mediatek/clk-mux.h |  2 ++
 2 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mux.c b/drivers/clk/mediatek/clk-mux.c
index 5f4b07e7c757..a1a49a835213 100644
--- a/drivers/clk/mediatek/clk-mux.c
+++ b/drivers/clk/mediatek/clk-mux.c
@@ -414,20 +414,31 @@ static int mtk_clk_mux_notifier_cb(struct notifier_block *nb,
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


