Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6FE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 18:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DcazZBr;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=jsc72sTc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KtbY2vRFIFpBKAgrG1gu57OHERNcUQOy6Gd4y2eK/5U=; b=2DcazZBr0tlB9M
	Nqzy2fV7cpYeLZcq1RR7//CaWu+bIi68ZfeJCQWeY0dWSDOoBMW3KUOL+tBEuYVI6B9XkChPbZWDk
	mefKQYSSvwDTwINkuGbaHheJhrVRpcjo/61yteC3NLSpBkDNWlhz0hdCSfBASeQCeCK7W8qANL+LD
	5IhHEHG8i7FKbkKODyyYiNU4VJ23Diu3Zhp9lfP3ZalSiNKRTHp0epuu6KdcqMQp8Q66FqETsbf85
	TTkacszDbmwiI7MD6MCSVkfiKZMT3XHT+ur9Kfmlz7msQJY/+icOlNvmqgxvD99rHw835qYKUkU/j
	yrJfUtOXoKewZtplecew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhW8X-000000003xh-0WFP;
	Sat, 26 Dec 2026 18:04:57 +0000
Received: from out203-205-221-240.mail.qq.com ([203.205.221.240])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhW8L-000000003tw-2PUL;
	Sat, 26 Dec 2026 18:04:47 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798308282;
	bh=KtbY2vRFIFpBKAgrG1gu57OHERNcUQOy6Gd4y2eK/5U=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jsc72sTcocd71g7DSFo5bZAwLket6hHA8vRtll0xhiXQ8QBIo5LH0yTdH+LJAkLfn
	 8iKxErqvbnzh8KUNndG/rLSeEbU/SeFqcVVin2QzE0P0g7lrssCcyKHMfFJtRxOIuX
	 mRuKM6PE+BiNI0brAhDd9Ihgs7rpDEzqs/Y/IL9U=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 1270FE1B; Sun, 27 Dec 2026 02:04:39 +0800
X-QQ-mid: xmsmtpt1798308279tgznuueg3
Message-ID: <tencent_EAB2C2B5B07B9D4EF34D2E115911624A4708@qq.com>
X-QQ-XMAILINFO: NGbyafB8LluuMsOUsih0ln49quFVLKsMnezssAfJTlpRi2dFaK95Rq7LB6wLo2
	 KwuhW+sAOKa0o6zdrFuzs4jxIszmYh++zQ8Bx46NXhJ60gesbyG6O7Pzcb7lxFukGklp6VIgNziY
	 SiFi2yfci8lwTDvzNpOdU8HG9desAQXTtP7+q/Ct4Lf3ozJMX+6VDMxlhX391dvti+k73QH81QN1
	 F5/EehIwlQBOCqa2cJwcUxVuKcM2PAKZnTgnyfO7+9ifw3Kps31uB2VWJ8+Wk7ACLyrJSUJXhief
	 0OYO65PWe3yBZqAoH94PbzQnJgaFzJT308wNNdA+IHNjUu33r8MqryD0Wtr5xLtSG3xsb/tAhQ3m
	 6GoZ+I0CqsN8JXknjcGDleVa7U/ce7PaJ652uu0aKtAgcCCdOOIVgZAGfEYfXLWDQdztX/FWmHRq
	 l1gg/6mtrKWBmfPR/uDMfdlB46t0Xz27NJo5VDv+9etbozAHNAq9IY3U+tuFzls0HcHIjhdhCI5V
	 jxIDdECu2rjDjQ5kfqZ4IyCVXa8EIfT2aSpMXEUccjyhN48JTcvFYddDBxUA9RgwDB6OwlPUTzxo
	 3vChgUDA07Ez7RJSwe9w8cEmUfe43M019x3zaFgRJehxUu2f+kca3vvz8KX3BRLubFutGtYgqPa0
	 hVIaiXlEKirJoDypYPGeQR9lgLrZx71/agri/nxGZlEajV7rDmZUmhu0jJ+bIF7y3h0jIh3t9Naf
	 3JpBQ3teiIgLBGebYSpqbnHt0Ky2wMQN5F77SSTL8mf6ep4qmgSEY+EfbiaqkXIjuG7Z/OQF6UPz
	 ZsFQs48zgrOslcd4LSpgr0tsvVrZPUrsnNzz7qPsnJ77zlvwDBhdGFu/8IpbGxu08RbKAy6MkWVy
	 1p5wN5qKDpgcG32rOGoJbXmCXHq/u8Syh/sspKgBNTkbXcQs5BY0NXkCerUthKnPHhKxJKcs77VO
	 wDhwoY4hjhVDrKjl5CCsw1mnkcvEXlK8scSaWBYadAR/Gb5+nOXY8mO74Db6Jv7jzVnGvfbsnp5J
	 1CXYs7GGNa7DHF8QqHQD5WhLaZVyxWwtKFlqnUUw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Date: Sun, 27 Dec 2026 02:04:39 +0800
X-OQ-MSGID: <9d4788e1e3ff59feda5836cdc8cabc5d@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: sashiko-reviews@lists.linux.dev
Cc: Sandy Huang <hjc@rock-chips.com>,
    Heiko Stuebner <heiko@sntech.de>,
    Andy Yan <andyshrk@163.com>,
    Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>,
    David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Chaoyi Chen <chaoyi.chen@rock-chips.com>,
    Damon Ding <damon.ding@rock-chips.com>,
    Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
    dri-devel@lists.freedesktop.org,
    linux-rockchip@lists.infradead.org,
    linux-arm-kernel@lists.infradead.org,
    linux-kernel@vger.kernel.org,
    stable@vger.kernel.org
Subject: Re: [PATCH] drm/rockchip: vop2: Preserve LAYERSEL_REGDONE_SEL on unchanged VPs
In-Reply-To: <sashiko-outbox-288376@kernel.org>
References: <20261226-b4-vop2-layersel-regdone-sel-v1-1-da94304db9cb@vip.qq.com> <sashiko-outbox-288376@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_100446_173207_13B05813 
X-CRM114-Status: UNSURE (   8.33  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Can widening this check to ovl_sel_changed cause a guaranteed 50 ms
> busy-wait timeout on port_sel-only updates when three or more VPs are
> active?

Yes. I reproduced the extra wait in v1 with mocked register reads.
VP0 changed only the layer mapping (0x76542130 to 0x76543120), so it
had not set CFG_DONE yet. VP1 then changed only the Esmart1 route.
With only BIT(2) pending, VP1 entered the layer poll. The same commit
thread cannot reach VP0's atomic_flush() until that poll returns,
so it can burn the full 50 ms. I haven't observed this on hardware.

For v2 I propose reading the previous LAYERSEL_REGDONE_SEL from
ovl_ctrl before updating it. After excluding the current VP, I would
wait only for the previous owner's CFG_DONE bit. With this change the
replay skips the wait and a pending update on another owning VP still
waits.

On RK3566/RK3568 the two-bit selector can encode 3, but there are
only three VPs. I'd check prev_vp < nr_vps and keep the old check of
all other valid VPs for an out-of-range value.

Would the maintainers be comfortable with this fallback before I send
v2?

Thanks,
Ruiqi


