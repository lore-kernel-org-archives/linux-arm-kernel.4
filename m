Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F91606A68A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZAiaiIq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AGPdhDpu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GwPH6cxQHaFq64FkPfQU6/oM4T/X4N99MSzM0ZkA22g=; b=1ZAiaiIqB/SMlZeFdtgoX6PgZx
	PvWzpjIZAiFT8apoZb3Ww91bpw+SELEA0zF2qiLyDVbhmO1q7Z56Ybqct3Qq7zQi8gJSLeUguz0h6
	0kqi7m89GHyXzS9JmmKmiGUz+E5XO2ehYX2j+3iUzFbG9rVJUfzU47H1L2Qeo+nS/7cdBQRb/dp6e
	59nOxzjps6TE13um0wsITYaW9nb11frrwZRJRJF/Mz/90uNYKT0Yn/59moT8LlGa6kbbYUgXT1Tqr
	hKTUoz69B1xb0lPkYrznf6m92OkBXV4vrO3uJKCP/Mc8RNB56EVhMhtQmybTSyqxY8MsAVya31cb/
	j2Zp5WVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22K-00000006npH-1fuz;
	Mon, 14 Dec 2026 09:08:00 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd22C-00000006nkh-3zf9
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:07:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 66E0745276;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E0F51F0156B;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239272;
	bh=GwPH6cxQHaFq64FkPfQU6/oM4T/X4N99MSzM0ZkA22g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AGPdhDpuzmyPbUDt20ce/7mqRIB/MTEZi8KRN7hJn8ik8umoXGraWbkTfeGDmPZys
	 6AYW2ZpUGgP3fB1NEOmlinpadoWptob0C/leRZVxij9Qt0MlxTxJLMiSqE1xmI1DUE
	 V/u89dAxJVNxzFjlVQnm5cMIqsogwYu3UNw8H7JNg7Bixh5b7kiZQA2qMR09srX5bi
	 /EDrotMZDErwkctURzsSsOmQas5sHIUhfZtsVsPolKpCQaH+LBvkbDbkONrPqpHPG4
	 k1jnOsMpmBa3WppvrY/4mY2NbidmSJBp4RLnGMeOSjgSfcI97iHW30bgMZWyp8Fl35
	 j5EhjoRUHnPDQ==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org, 
	Thomas Zimmermann <tzimmermann@suse.de>, linux-arm-kernel@lists.infradead.org, 
	dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>, stable@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Maxime Ripard <mripard@kernel.org>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, 
	Michal Simek <michal.simek@amd.com>
Subject: Re: [PATCH] drm: xlnx: zynqmp_dpsub: fix the audio drvdata lookup
Message-ID: <20261214-pragmatic-black-eagle-baaaac@quoll>
References: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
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


On Mon, 14 Dec 2026 16:29:22 +0800, Yuanfu Xie wrote:
> snd_soc_register_card() overwrites the DP device's driver data with the
> snd_soc_card while it exposes the ALSA control and PCM devices, so the
> volume read/write callbacks and dp_dai_hw_params()/hw_free(), which
> fetch the zynqmp_dpsub pointer with dev_get_drvdata(), operate on the
> wrong object while the card is being registered.
> 
> Store the dpsub backpointer in the card's private data and read it back
> from component->card and rtd->card in the callbacks instead.
> 
> Fixes: 3ec5c1579305 ("drm: xlnx: zynqmp_dpsub: Add DP audio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d), with the required ASoC and clock options enabled; no
> new warnings.  The patch applies to v7.4-rc6 (292ac9b693fa) and to the
> master snapshot b3b75d4f18c4.  Runtime testing was not possible: the
> shared test kernel cannot link the module, and reaching
> zynqmp_audio_init() needs a ZynqMP DP device with clocks, resets and
> DMA.  checkpatch --strict is clean.
> 
>  drivers/gpu/drm/xlnx/zynqmp_dp_audio.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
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





