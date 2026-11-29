Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A09606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 19:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RAoXMzIP;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=KkppSg+s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wq5e4cSFdl0F0xnud7cXR5P4jhvZzGonqMYQhhUl6vE=; b=RAoXMzIPOI66TJc2N3GwwnRR7J
	019YUUo/Ksi4c7QKrw+XZkz6iOz+LtU4Sm5oqL8QXPgwLZndHGg/dLmASBA4SXbQvWd1m4Ri2IQBu
	UYOveAwJA/6aKep564Y7hhtTBFiEAoKejMytOpagpFgR9W0ZRHouOg51b8OyenqwR5HB/IhFHGYtG
	elB6SsFlJAa7W+zHnbcrDSnzzOvT3ZZSYP0zrSGuqmdQnpH2L1zhLS0d9u4fzBjwmKX0swuMdG43a
	qjetEWvpFFpuBBfyzNfr4LkRnIjVSXM7QR57lR3KhrQFlQmyfQiUuVUtRkpzwcccCXCB5ygr1wwY+
	qm3X7/Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdN-00000002OZU-0ksT;
	Sun, 29 Nov 2026 19:32:25 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdK-00000002OYZ-2vTr
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 19:32:23 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 86A581575;
	Sun, 29 Nov 2026 11:32:18 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8EB1E3F86F;
	Sun, 29 Nov 2026 11:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795980741; bh=cn028FxGQ8xh9Eq6WDmg9sJMXNNOtzMcfQTNUiF6xhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KkppSg+s5N3Pv3Gs/lXsnGhmelRL+EjqJ8I9LfgQwgrIEAkWTwdFESlW09e1uOnhX
	 p1PLLBxA/YYaP6xW0n3hORzD0soN4URkBvJ6ltkqLxkhbEUXcEEyWoXRMWOz1zmkIa
	 kbFIlFqrWvzQeSi/0wMb7dllWoAJOrpumD9Lecd4=
Date: Sun, 29 Nov 2026 19:32:15 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jassi Brar <jassisinghbrar@gmail.com>, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be
 registered
Message-ID: <awx9v_uEWKpYZ7Cp@pluto>
References: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113222_775885_F4546E6A 
X-CRM114-Status: GOOD (  20.73  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 05:44:46PM +0400, Jiawen Liu wrote:
> For an AutoOp Full frame, mhuv3_frame_init() asserts OP_REQ and then
> registers a devres action that withdraws the request. If registering the
> action fails, the reset helper clears OP_REQ immediately, but the ignored
> error lets probe continue and publish the mailbox controller.

Hi,

> 
> Propagate the registration failure so the controller is not registered
> after the operational request has been withdrawn.
> 
> Fixes: ca1a8680b134 ("mailbox: arm_mhuv3: Add driver")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/mailbox/arm_mhuv3.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/mailbox/arm_mhuv3.c b/drivers/mailbox/arm_mhuv3.c
> index e4140005a662e..5d101c6d7df37 100644
> --- a/drivers/mailbox/arm_mhuv3.c
> +++ b/drivers/mailbox/arm_mhuv3.c
> @@ -813,7 +813,7 @@ static void mhu_frame_cleanup_actions(void *data)
>  static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
>  {
>  	struct device *dev = mhu->mbox.dev;
> -	int i;
> +	int ret, i;
>  
>  	mhu->ctrl = regs;
>  	mhu->frame = readl_relaxed_bitmask(&mhu->ctrl->blk_id, id);
> @@ -838,7 +838,10 @@ static int mhuv3_frame_init(struct mhuv3 *mhu, void __iomem *regs)
>  	/* Request the PBX/MBX to remain operational */
>  	if (mhu->auto_op_full) {
>  		writel_relaxed_bitmask(0x1, &mhu->ctrl->x_ctrl, op_req);
> -		devm_add_action_or_reset(dev, mhu_frame_cleanup_actions, mhu);
> +		ret = devm_add_action_or_reset(dev, mhu_frame_cleanup_actions,
> +					       mhu);
> +		if (ret)
> +			return ret;

That is certainly a good point...on one side the operational mode is no
more asserted as desired on error, BUT also the devm_ failure can only
be due to memory exhaustion AFAICS, so we are probably doomed anyway
at this point.

I would add a noisy dev_err to flag this error more easily.

Thanks,
Cristian

