Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D4F606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TDU38qIy;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YkO7zfJQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=; b=TDU38qIyr+ZYbh
	zfOur0Rgsv/C/dKqVpBT1YKFYfZyzvWVXWfqnJR/UF5l/NeR6uHuwBQ9dFqpq0CJh7qcAPzBAvbiq
	Qt70u9rXKnEp6YuEoo+N897HaHeu5fZ/pzB8Z2YvE6IaPKfaTnr3Le7OjZSZstD0PtY7EV9Ah3FKj
	00KqPsmCH50YqiYuJvzxOMeeyy2d75/H6fEUW98VLbm/1rr1yE293NvQGRywYpmGedCmE28pDa4QB
	5pdt9mT97Zftop/d+LSPOQ5hWObXoOSHQMbz4/VNN8JABMKqNzS1KHl2ER+mopLvN42lzLBR+ipFo
	rMOrZBHG/38HWyuaT++g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdX5Q-0000000BMMi-27cg;
	Tue, 15 Dec 2026 18:17:16 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdX5L-0000000BMMH-45MJ
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:17:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6360244532;
	Tue, 15 Dec 2026 18:17:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37091F00936;
	Tue, 15 Dec 2026 18:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358631;
	bh=BsCUBoMA+6FAtpSgdTlPwOvJG13WmNE2lsFCpTuoZD8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YkO7zfJQu3B67WeWK3TTlXQB8FV+F9pSpS4jjxz2V3KdnPKjYv47fls3YqSKWqtqq
	 af+auDoCLvrNhHDAbt56Pz3Og8KygKICjaK584A5YldhOpDM1+hEe0i75mZL+cxV84
	 Tl2fRqFO7wUto6+oM3/7iVV8J2kzLyhL/8k1BS3sqoA/B7F4u/wPxfBrMy4W9ADLDS
	 J5J5YoW1nnSxZaNup2REDJV8f11WDNfW74uBLubRDpWl+PValv7fQ8wpUFXI4PnLih
	 o0HpI5tc2p1JHii0X2GML/X1UjKAXjXWWkUQz328cDaaOvYx3Zx905r3sMPIwMYhyJ
	 RwJo7FGgREmsQ==
Message-ID: <8f0537dd-b1fa-4b91-aa7d-3cbbe32f42ad@kernel.org>
Date: Tue, 15 Dec 2026 19:17:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] soc: fsl: dpio: Unlink the notification context on
 registration failure
To: Ioana Ciornei <ioana.ciornei@nxp.com>, Josua Mayer <josua@solid-run.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Haiying Wang <haiying.wang@nxp.com>, Stuart Yoder <stuart.yoder@nxp.com>,
 Roy Pledge <Roy.Pledge@nxp.com>, linux-kernel@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org
References: <20261214-dpio-notify-ctx-unlink-v1-1-7290298d033b@solid-run.com>
 <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <zkwxokeuu7ggjohospgavaq43lprnvcruzwmh5vyf6d2etca3a@xhrulmducwzc>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 15/12/2026 à 17:36, Ioana Ciornei a écrit :
> On Mon, Dec 14, 2026 at 12:41:56PM +0100, Josua Mayer wrote:
>> dpaa2_io_service_register() adds the notification context to the DPIO's
>> list before enabling CDAN generation. If enabling fails, the error is
>> returned with the context still on the list. Callers such as
>> dpaa2_eth_setup_dpio() then free the channel that embeds the context,
>> leaving a dangling list entry that later list operations write through.
>>
>> Remove the context from the list when enabling CDAN generation fails.
>>
>> Fixes: 780b626323d7 ("bus: fsl-mc: dpio: add the DPAA2 DPIO service interface")
>> Assisted-by: LLM

This is outdated, see commit 1e035297ffda ("docs: remove Assisted-by 
references")

I will remove it while applying.

>> Signed-off-by: Josua Mayer <josua@solid-run.com>
> 
> Reviewed-by: Ioana Ciornei <ioana.ciornei@nxp.com>
> 


