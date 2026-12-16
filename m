Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDE6606A681
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:13:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k73biVuI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ty4sa6bB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=; b=k73biVuI2Qcjcm
	ObBncAngFtLBYW0lK9r6JDZ4sD+Z7XueF1E5yTg9dlYnbIEQxnnoZTbNVA0rgnQ85YuPI75tAMFBk
	MOsFxILOtX/xCcQ3cYUhuPyM+XTQED48achePTyYk1ufCzlnler8rEWkAagqkwzP9tbVmx5OHcjwv
	PunVubVpjsak4hwNuxt7lcCSSUKmOvKPtUj+Y14nirFL8nvuJjmu5zprZa7i/NMYHZGMEJx4CXFKd
	2TsvAGdSR+Qsv7bZBoAF+wydNNVH44tjbC5RSymLQpTuaraB+sBJdUfzYd5I8SkVeSwukAE2lvFh6
	w85xtDSBZgwsGEnlLymQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZk-0000000C1Ma-2Hwu;
	Wed, 16 Dec 2026 01:13:00 +0000
Received: from mail-ot1-x335.google.com ([2607:f8b0:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZW-0000000C1BD-1uGZ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:50 +0000
Received: by mail-ot1-x335.google.com with SMTP id 46e09a7af769-8649a16b503so752994a34.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383565; x=1797988365; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=Ty4sa6bBPkz7+6A4CAZ9GxVGr2H9YqMPRuATRRoFHBfo+1QIuShhj5Ra1K31d/oOQb
         +ofPVafsyZLPpH0niHdGZ+7/Qctp1/J4gfH3Ss0R8nZ4EucEGG+V+8gwV7xjjZkqScbI
         +0aDYZS9Ami9bzA5tm1PI9t5Mz9hipQqobtkCkBAkgILrGna7bVVWSNZyeNu/2Nm9MGJ
         e3rDWhjLV5m0xGrVdmG/pnTwMBSws6RXoQF0By9XgmDLl8gC8I+etPYnUQPiKjsl/3Hy
         qido+zx0/ZIdKh1t+oIYLHP5bm0063WHPZ7aCVmNsd4ZWQEpOI/tH3RMC+waTMvdgxKS
         5QLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383565; x=1797988365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TtUkuWeF7SKW2aXTftl3fo5bJ6DzRPLRJtMyrbnbizI=;
        b=jGka9gHk3d0bqIXYOIBkQppGuhuFoZGMun2Ahxji218yF2ctL2Q4nwwXCseix7DX5N
         nOfz4Or5dhUvjHAfpvNGGVxba1/f8NHtN0ev26yR6mtZEpn402RyNE+i/MQDNtslagqJ
         iz3yH53QyzU/Xy8bqX8PgDeuYH9J3MFMC5lU4/LK6LSf3qOnqlofbB5aHt7S6opMfSi6
         K+YZ2VBpqU3k4oG5cW9NOaSq3Lvbae4E++8r6JlbuGg7A1cJyPiNX7ELLUF7JB4E/hoi
         zFoWvNmCIGYIaGAKNMKSM3orPyUKk1bM8hrwmukGsu5vh3jEBsoJPg0P+WXQ8mZbrZEO
         OFAA==
X-Forwarded-Encrypted: i=1; AL+hErG/0IaKtdbrC+oyyCmraKzTGRNw5geJfYt+IKfN5h41lh0d5jYdXSy+TpPWxQAEz855vt/q/vXNcHRPYNQlTANm@lists.infradead.org
X-Gm-Message-State: AB4q+uFwnxPCx1GjyTMW8I81kLMPuudyPsJQE+BHYWDhgrQOy1SHq0PI
	nKFjZErZgSPAO6beh722yvbvtaw0qtN76cVs3vf7mQ4gtiCR0liHCd3i
X-Gm-Gg: AZFdTZd8sHKf/rpTmKJLZVNHVjgtdogPAL6XJVAOHsgIeckPW/WbHQ29+OWOCxDAlPz
	+d6hS0Xjubt7GlW/Mc4cDCVt+TtvmNcUdwMEOqKkctCQYDCqS7KGTWHsNda65M0v6j7kvxo4crY
	HS6TMfo1tzylStAA6MOJYXQ4NXF30UfQXfS+W7xZFb9kwu+MBa+eRkiBZq1z+OFpTY6OABbDy3j
	YZJSlCQgfhyyxT1jriAl9YHcRJM5hZ/W4/mdhH/yLGykStAPs2R+IeXkXgKZRK3HT1rPUif6qLL
	cOsKZGgUMXx31bE3P58v3eOshjalrZJaLGgbqR6j8OyxWzGAu/x4JkfUhM7ZcE0lpL/RY2t6dBQ
	ws1RUUVWHFsWtBwpM/fk4kv8vFr8MIJ6x5DrTBcij8xU2Vn4hkdLtSQ9CeG196XAFJxPP0+Q16m
	Nm2lLvY/wk2TrakybUUnX0RSvcumub94r7xYsNDF1ShUjR5lvrs4wOgxVEm4AgoQdwJpyQr1KSO
	G3f/hQabB613CgJ7BA/EXJhUelZcOFUYFhy0izCbt3RqnagtyFNCdeZeghWkeFkSKejFrGPM3+m
	y2r0u8eRWIZByAgYdMB6osMspolwO8kc9/iAVC7zBafJoZC3XlY89fkZUgoP9edn5KczO79zhfs
	eruz1CHAUPnFjA3cvWjG8/EKxZ0ro3smhRrvvkr3jJ78vCjMg2stqRQT1onOrUg/4uFnXljhWqT
	FR/Efw9ySzQ3YbDNaWCr+aCSrOsPl3symQUOrLUrKkgjh+Ze7PMdOGgUuHP1dr2jgzbg/DK660b
	ko=
X-Received: by 2002:a4a:e907:0:b0:71c:5dc6:e375 with SMTP id 006d021491bc7-71ff1a5eb8dmr508682eaf.16.1797383565414;
        Tue, 15 Dec 2026 17:12:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:21 -0700
Subject: [PATCH v4 10/20] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-10-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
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
X-CRM114-CacheID: sfid-20261215_171248_813845_B5A1AD62 
X-CRM114-Status: GOOD (  16.84  )
X-Spam-Score: -0.8 (/)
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


