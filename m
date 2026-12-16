Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05DC8606A337
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 01:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GRm2Jkca;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfKVBGUT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References
	:Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=; b=GRm2JkcacrEr/p
	AE7xLXZyE5og18ry6CauRIocwDYQX35gofh3TSCNQtWdPraJuIVOUmj3KPj2D8Ao97t2RtgWa8+cm
	IlyrDAH6UOPbiGcXwedxS4+Uppy3Xp9o+5ThPBF3H1TihFXvpkSybkQkg5X4EqqemGBYxJwQR/8WF
	dFlpk4c2fN/ykG3cRRbofboj1OW4/SjN1pUbKdca38b+CZmQUTq8zA4d/N+6ZySC6ytrGh5GKkHCn
	e35E1DyDP8k4XnxtXERxtAv+rwTUMXGwYrw7jggf0Mi82XUFZvA8rMXP8/5rJnIzt9f1lw6rrdpYf
	kt/Pq+0ACmrsVAa6HzvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZN-0000000C15w-41dc;
	Wed, 16 Dec 2026 01:12:37 +0000
Received: from mail-oo1-xc32.google.com ([2607:f8b0:4864:20::c32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xddZM-0000000C13O-0mwq
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 01:12:37 +0000
Received: by mail-oo1-xc32.google.com with SMTP id 006d021491bc7-71e0105c82aso552354eaf.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 17:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797383555; x=1797988355; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=rfKVBGUTCX+wbaROt++SHBtMRC2ntz8lBBvwI/YtpnWdE4ZW1UK3ixqQce4RD4hlr6
         NwBeYyzrgziI3P/wr1oe+zGcjvcqkJvDHQqZ2aeHmcuyk8PDIBO/ms9K87OP8S7Y7Yoc
         IMmNKXC86tvFQr26YvV1HbG6MpMsbP0OMar3dxjENA1wiH4OsGjEF2TNOM6vY9zsLOt5
         Xo5X+nb5asqs2pDXa+FC+RMEiqrl1d/T28/RWLM6kmo/ia8nV5/4qyj/SucC/zW614ui
         p49HrcKZv5rUXh1qNxFJ6NmgpSe8uTiMyS7i8ILXyJfT6TvhsgVA0qsSshJbvzDEm1Mk
         evCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797383555; x=1797988355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rz2KRAfplw5IYzLjkmwebVzIK0eYue7dTiQgIyq/FAk=;
        b=hziqMX8yiUryePIfhwwfLjxoLYga1pjeCyejPD4N2i+hP0B5fkvwBH7dDsPuRa57sK
         82yFPNdwKGmZ1QLr69o+NoFRvl2CZ3H9Jb9D8u9xSrcoEhRlPu4XAWZSU/abttt3d5yU
         POdgl9rGttdJZixOydfR0GzdvjG14pMtfm+r4iIZSJCvGyT8z858b26kIc52GBwVTPfa
         J1pACxb6HvH8pBFFdxVPJIe51NQbCgyQYoz/NRAwR+nm53IC69FXMdT0xQkFq+CbJeVz
         fTxc0pDkHYgbshEpdQlJ3nirIEvMKih58p91RixQRpYHMGeTlpglV3T5kN1n9+4hfGjx
         k4Aw==
X-Forwarded-Encrypted: i=1; AL+hErG/SPHAUZCenkpusaU1OXnDkooeXiIQAUhpY/jWwkgPMsv7xoIke780C5yhQH3KzS9zFglHu2kwf0HrU59z2L92@lists.infradead.org
X-Gm-Message-State: AB4q+uFW/JCR9jUOmLD40t5mMkmn04J4fzLJdkXPRsngnndSarN9tmec
	OlDDG1FxRYRVJDBTtpXh+B6rSwwu6cZdxyEPYOOu/DaRKCcj2HXQQTRU
X-Gm-Gg: AZFdTZeTc60mcOBlpJdfa1U+O8OUZpwm4DBiutAFnhaAzul9TyTPBCLK7YhVVS8wpV3
	askFrzjiBLC9pwxxdvOxcfOx74Nr195NC4jY+HGcvw5bQdZNRxWWN5UxJvpH8ybb8wFU8cLooa7
	FNJP+Uj1wOuSgYSi7rI/zY72n8vQJmRWie10Zegvicv6Ioyc5ygJ3RcKksOe/461NpSLYu3FpL4
	DgbmLbjDrKS4u4f7N9ujA+OFIicF8TJVR5fmaoFtFaSoQNqD4mHpiXqCO9QI9o+a6uWL8aZ1b47
	FPNsLRyA8/syaG5l8Y8yr/0S38v56gSSvLAdDAQ/sai8f4fv4RDqfNfWy2VAndBuIp5MubPa40U
	AudmOrDbCAOFRiX1RrHtgNqJejGw7IpL2XMX5PGpNYc20auRk1kI17SJhPbvqpun+yCByKkC6AK
	WivbTb+/I/l+07dCnpF/gbuffUqxbZJ25vb4wGYL2Sw4suipUR1Un09aTvisucuYurXaXq1I0IU
	wBTOikcaUtA+Jxh/RrJfJ1LapF1gOGT/tUbnxfSp2kgP+58dUjlTNDerAoq7ZVDXMQrLkVgkAp0
	Md+3lLwlEaFiE9GpIfdhLiQbbrKw+eH4XGBaGY5hCJyq3mx+E8SM9I5j02VpxMuZSCeA16CbW0a
	SF2zpTJgiamrJixz/ODO2lo//hDIJFPP+GPrTjYG6Oju55NjNLBrIp+f1ptRkLeKav0wtIxsqPt
	ZpQFCHQWx/ZnDqxM5TLp3iizGBMH5M1wXXrWoGLn6hDMXz1h/8bbuuS2ABoGThqFC68Q34W/Kk7
	rNA8kuWD1+iTU/L3unECOiK
X-Received: by 2002:a05:6820:1691:b0:71d:fb90:4b04 with SMTP id 006d021491bc7-71ff81a6b29mr499568eaf.90.1797383555373;
        Tue, 15 Dec 2026 17:12:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506b5d06f1esm3074160fac.2.2026.12.15.17.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 17:12:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 18:12:16 -0700
Subject: [PATCH v4 05/20] clocksource/drivers/arm_global_timer: Restore
 only a prepared prescaler
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-submit-clk-parent-abort-v1-v4-5-fbef37de800e@gmail.com>
References: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
In-Reply-To: <20261215-submit-clk-parent-abort-v1-v4-0-fbef37de800e@gmail.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Thomas Gleixner <tglx@kernel.org>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Andrea Merello <andrea.merello@gmail.com>, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_171236_238752_265D591D 
X-CRM114-Status: GOOD (  16.86  )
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When a proposed rate is rejected before the timer saves its divider,
ABORT can write a value left over from an earlier change. That changes
the frequency of the running clocksource although the clock stayed at
its old rate.

Reserve the notifier state after validating the divider. Remember
whether PRE wrote it, and undo that write only for the same change.
Apply a deferred divider only on its matching POST.

Fixes: 171b45a4a70e ("clocksource/drivers/arm_global_timer: Implement rate compensation whenever source clock changes")
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Andrea Merello <andrea.merello@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..80ddd8856359 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -50,6 +50,8 @@
  */
 static void __iomem *gt_base;
 static struct notifier_block gt_clk_rate_change_nb;
+static struct clk_notifier_guard gt_clk_guard;
+static bool gt_prescaler_changed;
 static u32 gt_psv_new, gt_psv_bck;
 static unsigned long gt_target_rate;
 static int gt_ppi;
@@ -299,14 +301,18 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 		if (!FIELD_FIT(GT_CONTROL_PRESCALER_MASK, psv))
 			return NOTIFY_BAD;
 
+		if (!clk_notifier_prepare(&gt_clk_guard, ndata))
+			return NOTIFY_BAD;
+
 		/*
 		 * store timer clock ctrl register so we can restore it in case
 		 * of an abort.
 		 */
 		gt_psv_bck = gt_read_presc();
 		gt_psv_new = psv;
+		gt_prescaler_changed = ndata->new_rate >= ndata->old_rate;
 		/* scale down: adjust divider in post-change notification */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!gt_prescaler_changed)
 			return NOTIFY_DONE;
 
 		/* scale up: adjust divider now - before frequency change */
@@ -315,7 +321,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 	}
 	case POST_RATE_CHANGE:
 		/* scale up: pre-change notification did the adjustment */
-		if (ndata->new_rate > ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* scale down: adjust divider now - after frequency change */
@@ -324,7 +330,7 @@ static int gt_clk_rate_change_cb(struct notifier_block *nb,
 
 	case ABORT_RATE_CHANGE:
 		/* we have to undo the adjustment in case we scale up */
-		if (ndata->new_rate < ndata->old_rate)
+		if (!clk_notifier_complete(&gt_clk_guard, ndata) || !gt_prescaler_changed)
 			return NOTIFY_OK;
 
 		/* restore original register value */

-- 
2.53.0


