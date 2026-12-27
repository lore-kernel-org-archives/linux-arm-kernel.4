Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9057A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 20:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MTt4gtdk;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=eeyNjAob
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ide6YPwsPMrScDrLMPAspCGbSoni/MaIwLD9sqP/g0g=; b=MTt4gtdkphxfOzFJXVZMJUoBAr
	LKjJV2mjKrT/g3Rw7JZp+4+efAiA0uZX3eYgFnjoNWcX0SAyDCEwBxr9AA65jnzmXMw4TX+idE8qr
	rTN1NMeBxVxEulDnCGVHSxDpIKPjTLxHHSeWLGvoqXEcZIe1iIPjYgyEy5qkcSwwIyxDERqV9R1b2
	4ItJ4UlssO22jzT95ur7Md1tPxQzNTj1MvFVlepRBD6Bmc2kd+5y9q5RGFf95iNp31AxqIawkpqtS
	nyR0XBkdMydS6IrfsmBPuOlgHhhpLSCUBiTiwqnz4oLsQbZWdAg2+3dsy8fvi7XhFrV4VPpjXwvbt
	Qp8YxC3w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhupk-00000001H8N-3EpM;
	Sun, 27 Dec 2026 20:27:12 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhuph-00000001H83-3SOm
	for linux-arm-kernel@lists.infradead.org;
	Sun, 27 Dec 2026 20:27:11 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B12EC497;
	Sun, 27 Dec 2026 12:27:05 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DF7D93F85F;
	Sun, 27 Dec 2026 12:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798403228; bh=ykKnyFaElfDYCUj36fzBnOo0baMZyR2+EGxuvxdI1y0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=eeyNjAobmwy25y+1cJtgrYfQO4w0EXUCbPQ+XbtP8P4eCH1LIjoQyUYT9TDq/awWj
	 nNPh4ynL4kVOrNQFrGThvbks4nAv4OYJrqqUbr+YfG3ZXk+vopR/7sLNZX0K/L5Qdm
	 4KW9ZrI2mVMq9iMIEwvjQc2NWqQEq1+bMcoPP51U=
Date: Sun, 27 Dec 2026 20:26:59 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org
Cc: sudeep.holla@kernel.org, philip.radford@arm.com,
	Cristian Marussi <cristian.marussi@arm.com>,
	Liu Weibin <liuwb@xiaopeng.com>
Subject: Re: [PATCH] firmware: arm_scmi: Check reported parent IDs are
 plausible
Message-ID: <azF0k-lkyOXhGPaF@pluto>
References: <20261222141844.1440799-1-cristian.marussi@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222141844.1440799-1-cristian.marussi@arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_122710_004403_9FE607D5 
X-CRM114-Status: GOOD (  18.54  )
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:18:44PM +0000, Cristian Marussi wrote:
> Add a check to verify that the reported parent IDs are within the set
> of plausible clock IDs indexes.
> 
> Fixes: 77bbfe607b1d3 ("firmware: arm_scmi: Add support for clock parents")
> Reported-by: Liu Weibin <liuwb@xiaopeng.com>
> Signed-off-by: Cristian Marussi <cristian.marussi@arm.com>
> ---
> Based on sudeep/for-next/arm_fw/updates [1]:
> 
> 	commit 26bb8934b09e ("firmware: arm: scmi: Skip ACPI protocols absent from _DSD")
> 
> [1]: https://git.kernel.org/pub/scm/linux/kernel/git/sudeep.holla/linux.git/log/?h=for-next/arm_fw/updates

Reworked this one to avoid the failure instead.

> ---
>  drivers/firmware/arm/scmi/clock.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firmware/arm/scmi/clock.c b/drivers/firmware/arm/scmi/clock.c
> index fdeb3aa32981..7f1dd56a34bb 100644
> --- a/drivers/firmware/arm/scmi/clock.c
> +++ b/drivers/firmware/arm/scmi/clock.c
> @@ -238,6 +238,7 @@ scmi_clock_protocol_attributes_get(const struct scmi_protocol_handle *ph,
>  }
>  
>  struct scmi_clk_ipriv {
> +	struct clock_info *cinfo;
>  	struct device *dev;
>  	struct scmi_clock_desc *clkd;
>  };
> @@ -290,10 +291,15 @@ static int iter_clk_possible_parents_process_response(const struct scmi_protocol
>  						      void *priv)
>  {
>  	const struct scmi_msg_resp_clock_possible_parents *r = response;
> +	u32 parent = le32_to_cpu(r->possible_parents[st->loop_idx]);
>  	struct scmi_clk_ipriv *p = priv;
>  
> -	p->clkd->info.parents[st->desc_index + st->loop_idx] =
> -		le32_to_cpu(r->possible_parents[st->loop_idx]);
> +	if (parent >= p->cinfo->num_clocks) {
> +		dev_err(p->dev, "Discovered out of range parent with ID %u\n", parent);
> +		return -EPROTO;

Will just log the anomaly and return success skipping the anomalous
parent.

I will include this in an upcoming series extending a bit the quirk
framework and adding a bun ch of quirks.

Thanks,
Cristian


