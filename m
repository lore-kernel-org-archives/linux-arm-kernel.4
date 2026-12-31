Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7694260A383B
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 00:54:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iBaPp9Ha;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMzfbg+B
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=; b=iBaPp9HagZbE6A
	GX54hQPosqeSGT9peXeBCG2sJyYNYYMCpFvchLeQDlm0fIFM8NqxBXxEudYEiDE4Ptg9XyFYwriCb
	D7X+7gTjMBJGQkB3FkjhW3BiRYNA2kQ3HqOTASlsJ2ldqpR9u+grtqUx7FXOQK1yVx8QqtX2n0L+X
	Nnt4cBeMctcZG32lwsQxP6asAYUT7TP8fpOgtFuQzdord6suenuxRdJdzWyLcsknU+9kuknNN/nso
	Ndg6QTBO0UNh1M6b+eQsUYhSKEZk+o8A6mqzkd4bCjePpZgsGcdsZg1gcSwTa+M72IEUNFKK7jvQq
	CFq+nZlEGzR/xE5TB4pQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qw-00000006iBm-0rQZ;
	Thu, 31 Dec 2026 00:54:22 +0000
Received: from mail-oi1-x229.google.com ([2607:f8b0:4864:20::229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj4Qp-00000006i5g-1Vj6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 00:54:16 +0000
Received: by mail-oi1-x229.google.com with SMTP id 5614622812f47-4af81963f35so3986543b6e.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 16:54:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798678454; x=1799283254; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=VMzfbg+BVnQkbvD+4vh0uSqzobNI7rEUw4h+bOhLzOHKZ/FozILIIJ8Nb0WLNYhmGM
         K2LrvbNZAMQqior3mgWdvjdvZGV7+5oJZR2E7imFg9TkOSziv2CbiKIixB4T0AJ5toGd
         NfcAMjPmx14CaG0LRHiGpJaPvvGCSlRy0clkoPMwZtUrp9IEhwe6aIsB12tHJYUxJ2WU
         3/latUsbGm5eM9hgJrrWUaAgXZUZV3wQF1S8hAmONr3GTslLY9CnD/C+jqc6wbKPB+S3
         c+y09iOyBhEajOJDqZmFwgDqyCygaQNpl+16XUa49TGsyJAI/60BcAToieCBGZ6br2SK
         hLLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798678454; x=1799283254;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yse9tUvn6ZPghPPhd0N8obFKLKdZdKEUEndsrXOKLvE=;
        b=MwdfWpWSXaNS0A6Ulk2k+GSNMlLgNqo2zwIBoDOsl2RlbZIz5YKGdh6yjL/+F6K1FC
         l+9Y2WTye+LHJ2ll0gIJX5l0FsK151oh4ELQ5FXqxPIHuYhLYVRVM5mv3D20ttaGNBVV
         l6u7RRWDXiMSnzLsS31ai4xm/Kkcr2RGhL0HaKbJWZbNe5ani6l6TttcikIM29L8LLVh
         HIOQq1XNsPBYmZGjkaoXgkIrJCq3NsmM4e3R5D7p/olEN8Bqqh5VnJvpPPkwGQRc5xc8
         cNJl7YfSLIGF2qzi/O/fSbTTxoCOBmD9LyMM6w76BAxn+BH2JHGL8OQXlGiTBmnZAPkB
         0Ckw==
X-Forwarded-Encrypted: i=1; AL+hErHBeprYjq6wiSHydy62MS9ZFGW7dXk1snlpPRhZlCLpvqG6s8cC31OlxIdVAdZiDUxu73q+P4v5lsxtQGmkFRk3@lists.infradead.org
X-Gm-Message-State: AB4q+uHEoGagypN/U8OlCP6g9vQF5xt821bFJ4FmFvktXKQYBPRG4BlA
	+rppH93ZE/ZATWoAvseWAzVgPkED1O/xHw/dAbSXC/hacotyci2pJ/rl
X-Gm-Gg: AZFdTZfnApL9lmj+D2dldE40p/0UPU0hHNIC/J+PKuDNmQH4YuMi2lIp23h/j/qtQ1R
	qo7vloZyrUXoOM2STvCin6QwCu33jQe+xAfGVki7E126LRO4+0Ii1geYxf3YrhAnG0Kl1Du9kbt
	3fqcaJ+BkwEmyWnQCi8nt6tpcph4PO/ODdEPh6MF8AkL0A4vB8GIoLyL4HwESGx6icB9Xx2KRTn
	b0JZzWi698Z6bTkIkLEMM2CWooNYb4jZYo0EtdQ2ifBi4MIf5Bm7NDIjrGORm2rPjWybhppWPBx
	HN0evQUTFa8kUoQKYLNgR3mqdlGoXf0KThchFf4w3TSyAEaSIbpPDMEM1jmzZDPmHammyzd9VSg
	+k/rm7hwn7vlb3wfC+OQbd1AR/XH0T2Uru/kmKoQY2ZGxIzSTEvrovV6yBfPb0oqodCZRA13CnC
	UY4qPGnnpfDhN5UyvFhJvBnKaqV0PSP6zcdNP579q4xFH2efLTKYC+MNTkjU0BT+hMQ7JGsUh86
	hdlZ0c/RykgexM3ClzB8tVh96RLk93QwSbr6SwCYKyk8+bIzWv8J3lpgNccacbII0otp89U++/s
	HEqRv+kuYLmTG2a3+HMth7KgemqprGf8LBD4TWTNrZJbYUfHBOyxH3x7n/fgs/IllPYe8NoZXVr
	+RmfVeOb+66FuUSUCtqnph+9UyvHLu+/hQVaQUNQWtF+1dnHYZEKNWgiTOTusnH8kJfAaMPKaHq
	CCBVMIokZotg1IhlBsE9VvJx6fa/L9t/XadEBzfRU3m95BAuoAhGh65zebz6vfxYbQ0qnPBHp/W
	9A=
X-Received: by 2002:a05:6808:191c:b0:4dc:1374:99ae with SMTP id 5614622812f47-589a4f94570mr22889674b6e.56.1798678454582;
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587d1da5a05sm22769339b6e.1.2026.12.30.16.54.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 16:54:14 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 30 Dec 2026 17:53:37 -0700
Subject: [PATCH v7 10/25] clk: mediatek: Restore the bypassed mux parent
 only for its clock change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-submit-clk-parent-abort-v1-v7-10-6d602ab83f8d@gmail.com>
References: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
In-Reply-To: <20261230-submit-clk-parent-abort-v1-v7-0-6d602ab83f8d@gmail.com>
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
X-CRM114-CacheID: sfid-20261230_165415_404298_1AC8891E 
X-CRM114-Status: GOOD (  16.09  )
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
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


