Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043AE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 16:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iK8OaKve;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=re5ZYl2w;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Yd2EfFtR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NSQsX6+Tzr66mUJPCs8JtwKfDP9GXhEjRuj9bPQ5qzM=; b=iK8OaKveKYx6TC
	6tLQzcgmB1LjICCR9CNaSUTdAybAgthW/1irrTnfV07wKIWPbUMpnjqXDXfDSKhcxc/fAgev57Md8
	fZeLeGMsczqtaIgb4wkFTyhVsKRw0DIAzMqoBh0blF4Bw7ADPm33A3CFEeiOzQtnpTZKcqJfLxbm6
	PYjWOJVncP5HICDhl/PqpA9ZPtk6Npm76OWStKUp7+P9eqVxlO6Bgm3dESNm86MMNAtO4IrJ8uTal
	LS2esPBRDa1VmasC72j6ACWfS84ev9gqhky15CE4uOx19UfMEyaVCfCW8MhzYJCr1N/668QEw8gJV
	dxUVy52YtfPoG8NoLasQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW9v-00000000vtQ-0RWJ;
	Fri, 04 Dec 2026 16:29:19 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW9d-00000000vqU-30VP
	for linux-arm-kernel@bombadil.infradead.org;
	Fri, 04 Dec 2026 16:29:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:Content-Type
	:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:Message-ID:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=NSQsX6+Tzr66mUJPCs8JtwKfDP9GXhEjRuj9bPQ5qzM=; b=re5ZYl2wK72XsK6lENfzhsbObt
	HTtFsyeDDLGP7ao1hvsUGOSDKqZ+k5wvy1aFcHsP7plf1mSrKs/Os3cQ0yYyH65X4f2Z9FJq1dgIC
	9k+sc4WDGK1ZGl8tl4kfFms+/d2Q92WxMF/Xq8iXYZ/nC6dnAdS8R9/M4EdG6HFOAIyVe/yuW24ZV
	c1asdepcZhirloZw1lf9bwCaEsqvlDk/ruh5keNa1WQB4KQC/9f1pX8NMr6Vks5gNUtP2bX2XuM5d
	bieSglwZ/E1adQhnr6SLprs9F13RPlfA5efcDaTGut1iwB65De6qx+lW69AXe8k977PmEHhb4PMjP
	bDt7wqOw==;
Received: from foss.arm.com ([217.140.110.172])
	by desiato.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZW9a-0000000EaG9-2Vnb
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 16:29:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E79D214BF;
	Fri,  4 Dec 2026 08:28:52 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4630D3F632;
	Fri,  4 Dec 2026 08:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796401735; bh=p8WRs+bkDuVUN0BKj0VL0HYBWRus2NEv/lJkPIWYrj4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Yd2EfFtRTBLSR6M8n48OQYhX1D68GZMRYOQOpJ3Yc6EfVBoGPNZu9ozISNZjVXwBp
	 hwZ7p7nAjvWr11Le8h4tY5w5e5eW36lGMMbTleWDKP7ippHxuHnSxGBwfK5EJI5E62
	 VH1zw4VZ9/ljQIaiLSCx8zhgKYwBoxgHMWXxwZf8=
Message-ID: <10933bc1-067f-409c-b9f6-1573e778a612@arm.com>
Date: Fri, 4 Dec 2026 16:28:38 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] perf/arm-cmn: Terminate the discovered node array
To: Leo Yan <leo.yan@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org
References: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261204-b4-arm_cmn_fix_node_sentinel-v1-1-021075ebdcd7@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_162858_873688_93ACAD1B 
X-CRM114-Status: GOOD (  16.75  )
X-Spam-Score: -2.5 (--)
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 04/12/2026 3:47 pm, Leo Yan wrote:
> Discovery writes a child's type into the next free entry before deciding
> whether to keep it. If the last type written belongs to a skipped child,
> the entry retains a nonzero type, so node walks can run past the end of
> the array.

Oooh, subtle... :(

> Reset the type to CMN_TYPE_INVALID when discarding a child without
> supported PMU events. This restores the zero type that terminates the
> array.

I think I'd rather just explicitly clear the sentinel element after the 
realloc "adds" it, that seems even more robust and obvious.

Thanks,
Robin.

> Fixes: da5f7d2c8019 ("perf/arm-cmn: Streamline node iteration")
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> ---
>   drivers/perf/arm-cmn.c | 2 ++
>   1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/perf/arm-cmn.c b/drivers/perf/arm-cmn.c
> index 68a096c1fe6b0be793fba9a9461905e67d2d7703..5fe31310c5feb0b4b96022e7ec1d478720db792c 100644
> --- a/drivers/perf/arm-cmn.c
> +++ b/drivers/perf/arm-cmn.c
> @@ -2751,6 +2751,8 @@ static int arm_cmn_discover(struct arm_cmn *cmn, unsigned int rgn_offset)
>   			case CMN_TYPE_HNS_MPAM_S:
>   			case CMN_TYPE_HNS_MPAM_NS:
>   			case CMN_TYPE_APB:
> +				/* This entry may be the array terminator */
> +				dn->type = CMN_TYPE_INVALID;
>   				break;
>   			/*
>   			 * Split "optimised" combination nodes into separate
> 
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-arm_cmn_fix_node_sentinel-40b54e3a9ff0
> 
> Best regards,


