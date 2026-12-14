Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076916080BAD
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h1x3FnHt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SVYXwrN7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5gZMoq5BZHNpdMFiqBtgONzpdT9omBJ3ucXrV45XMg8=; b=h1x3FnHtXhzARX61UaCcqpN2Zi
	EhYuYbMxBBDiSqRCPUyZg/B+YWm2I37Ihjn0rFueh1PmQfPn7VftAiMmUeg3rcyH0F9v42SDNTlvc
	+f+ozOZ5b3Qw8HcYP/Htl4qvE7NyO3uae3bAPizywH8OPxrs9ugmvrPYzwaA1bOwN/SL0+8PjRSh2
	rWt9sF3pm8XxViySEgcU2u2PzkAv2/X6JYWvZKONh97ZLJ7cDgWF/m4mjUMrw3ySwiAypUXnhkvhy
	D2Grh20wnwzmOyiKqvxBdbEhsk9VHPkHBavQQjfqjIMkoYqlgnX0aNMpu5dg5sDNw68WVOZIJt1aJ
	Z3zaQndg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22c-00000006oN6-1sRK;
	Mon, 14 Dec 2026 09:08:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22J-00000006nnu-40VG;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0E0614531B;
	Mon, 14 Dec 2026 09:07:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326C21F01823;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239277;
	bh=5gZMoq5BZHNpdMFiqBtgONzpdT9omBJ3ucXrV45XMg8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SVYXwrN7Aj+ymkylpYz/TZMhtW00glgQH6Ix/VmUf+a0Gl4mESaYoQ1xhkIAzpbNs
	 GIQb+nWBdE7Y56T+ZKnbm+8KPsxRIxodabiQ++Fp/BOgcb3Hhy0irpHAnZatpRtbjL
	 S9SU6JJiBBfIVy8cQaiaVjbsC4bd+w843lxWgvSE250V7XXK7js13ThHLeC7x9oIdo
	 XXdPKGbVSLgtQyPaIMCJ6OzA2BhE4oHKDxZ1ucslO27JWM+6du2Lc+hkUFllCFU+6Y
	 1y8ysmO1QV5S3Q9Rd05eTM2g/0YlufHLxcdqXPr3o6f6oVmPPEmVWgQaO6uzs4KUMs
	 Aw05btaFXZa9A==
Date: Mon, 14 Dec 2026 10:07:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Maxime Ripard <mripard@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
	Kevin Hilman <khilman@baylibre.com>, dri-devel@lists.freedesktop.org, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Subject: Re: [PATCH] drm/meson: encoder_cvbs: assign priv before
 drm_bridge_add()
Message-ID: <20261214-powerful-axolotl-of-energy-2bab08@quoll>
References: <20261212150541.3853719-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261212150541.3853719-1-yuanfuxie@stu.pku.edu.cn>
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


On Sat, 12 Dec 2026 23:05:41 +0800, Yuanfu Xie wrote:
> meson_encoder_cvbs_probe() publishes the CVBS bridge before storing the
> driver private data: drm_bridge_add() runs at
> drivers/gpu/drm/meson/meson_encoder_cvbs.c:255 and the assignment
> "meson_encoder_cvbs->priv = priv" follows at :257 on v7.3 (both are at
> :259 and :261 on master b3b75d4f18c4).  The bridge comes from
> devm_drm_bridge_alloc(), which zero-initializes the whole container, so
> ->priv is NULL until the assignment.
> 
> drm_bridge_add() links the bridge into the global bridge_list and
> releases bridge_lock before it returns, so from that point a concurrent
> of_drm_find_and_get_bridge() can obtain the bridge and call its ops.
> meson_encoder_cvbs_get_modes() loads ->priv and then dereferences
> priv->drm with no check in between; an atomic_disable() would likewise
> read priv->compat.  A callback that runs while ->priv is still NULL
> reads NULL + 56 (offsetof(struct meson_drm, drm)) and the calling task
> dies in the oops.
> 
> A v7.3 KASAN kernel with the unmodified driver, with a test module
> looking the bridge up from another CPU and calling get_modes() inside
> the window held open by a kretprobe for 1000 ms:
> 
>  BUG: KASAN: null-ptr-deref in meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>  Read of size 8 at addr 0000000000000038 by task repro/81
>  CPU: 1 UID: 0 PID: 81 Comm: repro Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
>  Call Trace:
>   <TASK>
>   meson_encoder_cvbs_get_modes+0x32/0xb0 [meson_drm]
>   b84_kicker_thread+0x13d/0x1c0 [b84_kick]
>   kthread+0x1dc/0x220
>   ret_from_fork+0x3ca/0x530
>   ret_from_fork_asm+0x1a/0x30
>   </TASK>
>  BUG: kernel NULL pointer dereference, address: 0000000000000038
>  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> 
> No in-tree caller reaches this bridge inside the window: the CVBS
> bridge's consumers are created later in the same probe
> (drm_bridge_attach() and drm_bridge_connector_init()), and the bridge
> becomes reachable through atomic commit paths only after
> drm_dev_register().  The window itself is two statements of probe
> time; the report above was produced by an out-of-tree, root-loadable
> test module that looks the bridge up and calls get_modes(), with a
> kretprobe widening the window for testing.
> 
> Assign ->priv before drm_bridge_add() so that the bridge is only
> published once its private pointer is set.
> 
> Fixes: 318ba02cd8a8 ("drm/meson: encoder_cvbs: switch to bridge with ATTACH_NO_CONNECTOR")
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
> the meson modules built from the unmodified v7.3 sources and bound to
> stub platform devices (no Meson hardware in the guest): a test module
> looked the bridge up with of_drm_find_and_get_bridge() from another CPU
> and called .get_modes inside the window held open by a kretprobe for
> 1000 ms after drm_bridge_add(), producing the report above in 3/3
> runs.  With this patch applied, the same flow gave no report in 1/1
> run and the callback returned normally.  The probe order is the same
> on master b3b75d4f18c4, where this patch applies; checkpatch --strict
> is clean once the submitter's Signed-off-by line is added.
> 
> A reproducer is available privately on request.
> 
>  drivers/gpu/drm/meson/meson_encoder_cvbs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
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





