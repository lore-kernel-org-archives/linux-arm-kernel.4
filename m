Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FF0606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 17:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ykmdye2S;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g9AC84MR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=; b=ykmdye2Ss6lqmsAECsAjK2ZDR9
	r3QVdyfZYeqiTrdyOHvtS/KGdk5Gfgn9UmpT7Vx0Z+X8NYKpPrC4PzWiEY+PXMmwrDKs20YDyyDx0
	cy/pI2ScKRZYNdWZpTu3kOZ9PE+WjIbUzcNqOEaBrF54zuL7kAvOMCBshaD9i+u8nNhI+KPl6VZDB
	48SEwW09a9sN6Fu7N/ZogTZ1qAxIvsowEZy5BBuPx/5slPQU7zSr0c5/mxL79p/437nFt6D9pb1t1
	kL6kwEvhkeD2WvTBGMOL6HtgCBIX9i72cd3x0lkTbHU+LmVhhLC3lJZMkRMrtV0NrPfiOLMK9EphH
	dmgVRuVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV7p-000000001FN-3e5U;
	Sat, 26 Dec 2026 17:00:09 +0000
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhV79-000000000ws-3rda
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 16:59:31 +0000
Received: by mail-dy1-x1332.google.com with SMTP id 5a478bee46e88-38aa42d64daso6840843eec.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 08:59:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304366; x=1798909166; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=g9AC84MRfe5saOp5+VFg45lnuAo2nn/U6vZEHgj2cVdmMglpEDPrG/qOASdaimIS3y
         Ylx1/Ub31B8t4xLy1wnTpN5k56Hl3PCSwRve8rnNK/K96tpxW8B4RxI4s1sAvCYdm+ct
         PuvYEXroQ2oLCJ5FSdl65yvfGw0XfMfDkwOv5iInYhKGLxk74NMAa+jdNCncuwQJZuA4
         TDquuN0gQca7PmHgEHusY0LTodBtEGk5Fj2Fc2NGSKiWa3MmxSlQmD789v18MNapJ6DZ
         xcD5cfs18qOh5/qbEnj7asO/MOrhCNifZ7fKtgxsppnMRD6LceRflISwg/kQWyfDO6KB
         ZgmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304366; x=1798909166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dmw3fr76LEO+sadKyAbaipgyHxIVb0Bnp+cLHUvy1XY=;
        b=rd0lbQs6oyVXh1u3Vh5ftg7m+tDUK2QGjTfV3gAXZBLYhrRYeFY9AboH/xb+CwszRu
         JtD6MSfEI07p9NbWQLMvkY7J/oEUJeF31RDej/WlObVrqHG1VuTqGxkBvsBqMJEWUzJ/
         3qvwG9trigLyYEjxjz1HyZqVpF2ZSrte2EDDLjGxo0/rLIg7czCrgkSA0IGEfxJdZrXP
         jEau7RCQket1SQoY/tLwY5J74Gp1nmXLWampSvFqu6n74e+K+T1pZ3smd4HykNgWHdDT
         m/py2M6eheSBky78d9Q7nKs3TJqxuURo7PYxlxzJiMcYb/tfu4SLr3sNNb4YknwwQybR
         TRrA==
X-Forwarded-Encrypted: i=1; AL+hErEQUt+OJOiqjokx/D5uTop0CBG/q+WBVqhT2dWlbbrgQY4hYpMMqLj/EAXL93I0yX4gG8moQNOFSQ8Mrfy241Hx@lists.infradead.org
X-Gm-Message-State: AB4q+uHF84CFlIeaM3JrzE4e9II68pDezQOmwifn6pL+E1Is5EEwskdS
	GPKYQCV3FI7MJ8y3OF8keWdriJagVbPTba/xJVrcrvWHANF7TzBcEh1x
X-Gm-Gg: AZFdTZffjQVlTVcG8ADhCFUfMxi6TncC9fzKpgHcMmEf2d+6d2K8WIzsDmeXOFT59jO
	sFfQcxn9cgFgGhh2WCv9cpDUKq19TJthSA07LjxqdsgK6lFxmaj0268mds2vxds3pM0J08+TY9R
	7XH2aJbqpQ0A8oT+r7a376d7/8pTiC+l9usiaNE9fWTlRa8rEYU/Z0frlRI8P+BW+oa+I7At3q0
	A9ufvGDCR6cL8kqy+G/kmtOm/pQk/OY9+0BS/DshuchtYQeyW7JilPn67ZCquvGE8X62t7Yl2KN
	G8aWxYloA8lgJEA7xPrkWhd2Z79Slp6v5Ar0WGPZw/NAQunaMV/hH7GnxHZXLVnMBvqc4+pmmN1
	qcU7C7cIb7IaPXAyG6A8r9LgGqYc5z2bWwOegaslE1rv2fgOHc7ke7anlTbTp2zwI6P278od9m4
	ocpsNR9lFswLknrDQqkhup0j9tVWgWLajj57cOv5bnJXv7LWlcs5d/+V6NiJbeuxIFA+LLpWh9o
	Vck+N7Q7kbbPHVjx2eRx5+iXYvNv1MZ+w012T1H6wRjpwnwNixi1vK3z+yTnXrg1M/j7xsNhdge
	gQtkUJfSHvMlgWCsEysiqjpW26N6AsUtmStTdikE60haJ2MlHZZttanxxguh+vvUNuuWYpE8c/B
	gPnyF1tVKObSmcTLj5crMvgF5t0Te5oGfqPb88CvvijsSqGYwA3ZmpTu/ttK6SN49q1MoKw==
X-Received: by 2002:a05:7022:b151:20b0:1c1:56af:d37a with SMTP id a92af1059eb24-1c9b75ff024mr12959126c88.11.1798304366326;
        Sat, 26 Dec 2026 08:59:26 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:550c:e6fd:8f14:e269])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm69912860c88.5.2026.12.26.08.59.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 08:59:25 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: linux-usb@vger.kernel.org
Cc: Aryan Sinha <sinha.aryan03@gmail.com>,
	Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH] usb: mtu3: Fix unterminated strings in debugfs writes
Date: Sat, 26 Dec 2026 22:27:09 +0530
Message-ID: <20261226165919.2901-1-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_085928_032263_C7FC1411 
X-CRM114-Status: GOOD (  13.99  )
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

mtu3_probe_write() and ssusb_vbus_write() funnctions copy the user data to a buffer
on the stack and then parses it as an string, but nothing adds the NUL
terminator. Depending on what is it on the stack, a valid value can get
rejected or read wrong.

hence to fix this issue, lets zero the buffers, the copy already leaves the last byte alone.

Fixes: ae07809255d3 ("usb: mtu3: add debugfs interface files")
Fixes: 4aab6ad24a10 ("usb: mtu3: move vbus and mode debugfs interfaces into mtu3_debugfs.c")
Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/usb/mtu3/mtu3_debugfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/mtu3/mtu3_debugfs.c b/drivers/usb/mtu3/mtu3_debugfs.c
index 165161423..def1b7dc6 100644
--- a/drivers/usb/mtu3/mtu3_debugfs.c
+++ b/drivers/usb/mtu3/mtu3_debugfs.c
@@ -300,7 +300,7 @@ static ssize_t mtu3_probe_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct mtu3 *mtu = sf->private;
 	const struct debugfs_reg32 *regs = debugfs_get_aux(file);
-	char buf[32];
+	char buf[32] = {};
 	u32 val;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
@@ -470,7 +470,7 @@ static ssize_t ssusb_vbus_write(struct file *file, const char __user *ubuf,
 	struct seq_file *sf = file->private_data;
 	struct ssusb_mtk *ssusb = sf->private;
 	struct otg_switch_mtk *otg_sx = &ssusb->otg_switch;
-	char buf[16];
+	char buf[16] = {};
 	bool enable;
 
 	if (copy_from_user(&buf, ubuf, min_t(size_t, sizeof(buf) - 1, count)))
-- 
2.46.0


