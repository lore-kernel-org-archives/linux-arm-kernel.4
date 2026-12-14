Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B896082326
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FPIDNXo9;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FhJB6sdK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bHGlifxtOl0kXyOZwozk75p+OBZDsSBN83yvcsk+rZI=; b=FPIDNXo9acMyaE8I1xfPuuB4+t
	tlTKjKu2AWh9PJtYeslJSvxMJLUjbBhVK5rwQtOzMiZVhLDWVc+7YSggxZR6Ql2G21JeL5TunxkFw
	70l2QeNpKO61Yh8c9gUI4iVvuiH/zTirvWCGqBabA+LxVjM0/whCfW+yOK3N0D6lX2fhZNP7kTrcR
	FQA73JD8JAj9am6FyYIurZ5Ifiwpe+UiHBUUega58JIc6K5ki/h38rGQfqGZ/zCgOvcTR7dUlcToM
	CLomZbV+/mxiFpiTkzLiHrNAXTdywPxpxoz28AU370BT8DannzGTbPYeGaET0QmAJEf8G3N8E7Wle
	VylrPi3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22d-00000006oPc-3wE2;
	Mon, 14 Dec 2026 09:08:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22K-00000006np0-1MLH;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 877C960F9E;
	Mon, 14 Dec 2026 09:07:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C581F01801;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239279;
	bh=bHGlifxtOl0kXyOZwozk75p+OBZDsSBN83yvcsk+rZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FhJB6sdKLHVqszTe7I+prtL9powQ6fp2YlniDPC2eRl9SCFe+ZZpMriU76hoO8OAB
	 qnoDnUuiEVojij31X8AVEozO4RsQ66Fw6zUiJts72iN8pHWDB/znCWUmUNWgg0l5hn
	 6oJmzh9siiDgc8ZFIcX4xD2IhT+RaPIY3FxgnvdKnoLM25B/j8vzLTamrYYloYnLLE
	 LBpxKNq/7u6q6u/2H3QDM8QBGgvI8qC8ztkIcTO/Dy8WtSqQV8KDhGSXrPV5tqf8TD
	 DTY22O6HQ2D++fB0oESssnX+Q05iipqmyPYrqyOmqyxoPTt7mJslkYXQVZC3UQa7Po
	 xih/QdRTN52CQ==
Date: Mon, 14 Dec 2026 10:07:56 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: mripard@kernel.org, jonas@kwiboo.se, jbrunet@baylibre.com, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org, khilman@baylibre.com, 
	neil.armstrong@linaro.org, tzimmermann@suse.de, simona@ffwll.ch, 
	maarten.lankhorst@linux.intel.com, dri-devel@lists.freedesktop.org, 
	martin.blumenstingl@googlemail.com, linux-amlogic@lists.infradead.org, airlied@gmail.com
Subject: Re: [PATCH v2] drm/meson: dw-hdmi: fix NULL deref in HPD thread
 handler during bind
Message-ID: <20261214-industrious-muskox-of-warranty-afb5c7@quoll>
References: <20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn>
 <20261212-b149-v2-v2-1-e64335963b8e@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212-b149-v2-v2-1-e64335963b8e@stu.pku.edu.cn>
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 12 Dec 2026 21:53:44 +0800, Yuanfu Xie wrote:
> dw_hdmi_top_thread_irq() consumes meson_dw_hdmi->hdmi and
> meson_dw_hdmi->bridge without checking them, but the handler is
> runnable long before either is assigned: devm_request_threaded_irq()
> in meson_dw_hdmi_bind() publishes it, while ->hdmi is only set by
> dw_hdmi_probe() and ->bridge by of_drm_find_and_get_bridge() at the
> end of bind(). bridge->dev is set later still, by drm_bridge_attach()
> when the encoder attaches, so it is NULL even after ->bridge itself
> is valid.
> 
> An HPD event latched inside that window wakes the thread and it
> dereferences NULL. HPD interrupts are unmasked inside dw_hdmi_probe(),
> and the line is requested IRQF_SHARED, so any other device on the line
> can also raise it. dw_hdmi_setup_rx_sense() then takes a mutex at
> NULL + offsetof(struct dw_hdmi, mutex), and drm_helper_hpd_irq_event()
> reads dev->mode_config.poll_enabled at NULL + 0x870; both are oopses.
> 
> Seen on Linux 7.4-rc6 (KASAN + LOCKDEP) under QEMU, driver unmodified,
> after an interrupt raised inside the window:
> 
>   BUG: KASAN: user-memory-access in __mutex_lock+0x104/0x1510
>   Read of size 8 at addr 00000000000012a0 by task irq/4-dw_hdmi_t/84
> 
>   Call Trace:
>    <TASK>
>    __mutex_lock+0x104/0x1510
>    dw_hdmi_setup_rx_sense+0x37/0x130 [meson_b149]
>    dw_hdmi_top_thread_irq+0xba/0xf0 [meson_b149]
>    irq_thread_fn+0x45/0xb0
>    irq_thread+0x28f/0x4b0
>    kthread+0x1dc/0x220
>    ret_from_fork+0x3ca/0x530
>    </TASK>
> 
> Return early from dw_hdmi_top_thread_irq() until ->hdmi, ->bridge and
> ->bridge->dev are all in place. HPD edges arriving before bind
> completes are dropped, the same way the Synopsys driver keeps its own
> HPD handler out until hdmi->bridge.dev is set. A separately posted
> guard on ->bridge alone does not cover the bridge->dev == NULL crash.
> 
> The three pointers are loaded once into locals with READ_ONCE() and
> the handler works on those snapshots only. dw_hdmi_setup_rx_sense()
> sleeps, so re-reading ->bridge->dev afterwards could observe the NULL
> that drm_bridge_attach() stores when the attach callback returns
> -EPROBE_DEFER, and drm_helper_hpd_irq_event() would oops on it. The
> READ_ONCE() also marks the load side of the fields that
> meson_dw_hdmi_bind(), drm_bridge_attach() and drm_bridge_detach()
> update with plain stores.
> 
> Fixes: c32048d9e93a ("drm/bridge/synopsys: dw-hdmi: fix dw_hdmi_setup_rx_sense")
> Fixes: e67f6037ae1b ("drm/meson: split out encoder from meson_dw_hdmi")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Changes in v2:
> - Read dw_hdmi->hdmi and dw_hdmi->bridge once with READ_ONCE(), sample
>   bridge->dev before dw_hdmi_setup_rx_sense() and use only those snapshots
>   afterwards, so an attach rollback that clears bridge->dev cannot reach
>   drm_helper_hpd_irq_event().
> - Add the Fixes: tag for e67f6037ae1b, which introduced the bridge->dev
>   dereference in the handler.
> 
> Link to v1: https://lore.kernel.org/r/20261212073814.3134592-1-yuanfuxie@stu.pku.edu.cn
> 
> Testing: v1 was run on 7.4-rc6 (KASAN + LOCKDEP) with the driver built
> out-of-tree from unmodified sources and the window held open by a 3000 ms
> kretprobe right after devm_request_threaded_irq() in the bind path: the
> unmodified driver crashed in 3/3 widened runs, and two further runs crashed
> at drm_helper_hpd_irq_event() when ->bridge->dev was still NULL, one of
> them without widening; with only the v1 change applied the same procedure
> completed bind() with no report. v2 compile-tested with default and W=1;
> v2 runtime negative control was not rerun.
> 
> A reproducer is available privately on request.
> ---
>  drivers/gpu/drm/meson/meson_dw_hdmi.c | 19 +++++++++++++++----
>  1 file changed, 15 insertions(+), 4 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof





