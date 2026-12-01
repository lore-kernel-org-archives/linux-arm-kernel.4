Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02911606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:54:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uBW+kyI/;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/1HVhFH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Ifa/x6HjY7VSDJLiRIi4Vnq79fhLKXJdRHRhLmjYna8=; b=uBW+kyI/DLxpuc
	vXZnEyi1V0iKy8l+91438CKOcKC0GoD/4IPOAUMvLqNQDaIi2vE0Qm00Vif50Yk1NgRsPDCA3iKiH
	Gbspx6ndZLdIuU+cgATcLGBdeSs8aD/xt0kxuiPX/OkvkIWH0hMii7QB6XDQmY0193oZpmi48QOHj
	YFfqPm0/99JAyBAiQ0Pc1+oeVTL5pJXIPlVYEbHxmgAzh7eBQpQEe0aerC+uxh1MbqxgySwctRg7M
	0B1Ii+sWKErqhXGLVmzgKsyjyXWh1SDUhyT4rWC2++Pqft0OY9rx+ikZ8zuBOFG6EBGq5fPd1BoKi
	8ToKksdowB+kxRhZwvhg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNMq-00000007qSa-3BVZ;
	Tue, 01 Dec 2026 12:53:56 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNMh-00000007qR1-40LL
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:53:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 73C8240965;
	Tue,  1 Dec 2026 12:53:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E61441F00893;
	Tue,  1 Dec 2026 12:53:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129627;
	bh=Ifa/x6HjY7VSDJLiRIi4Vnq79fhLKXJdRHRhLmjYna8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b/1HVhFH3UC4JeenHEFiQPirALKvXm5DFpgjHFNTcJ3KgJu8WFLZ4uXR+uTybZ+xf
	 OPsthddywX/79xMgso+nYuDPOTdHYz4slQP48xF5vNenFI+8Z/X+/QTI6ggofQ89tb
	 jziz5ol2cl1BbSdBXIbRaIRsgytPxHF9/STeY9yh5YFpB2HwsOTmGXndfdynYz7Zc7
	 G/hGiz1JntoGDNSiKAMIqp6tc1RataasYOYLdascEd0NHS/S4lsftO+AM+schzRHVl
	 LuKkbYwGkrtHB9H0IjdpaA8J1gAyqYfCdmu74QoY2DQTUcNTSdUCavCJLQ/eL5rVnh
	 lh445Ui78VqjA==
Message-ID: <81343316-a3d5-4210-838b-ea524f666c38@kernel.org>
Date: Tue, 1 Dec 2026 13:53:43 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/7] media: s5p-mfc: fix seeking and some v4l2-compliance
 failures
To: y-asai.0816@docomonet.jp, Marek Szyprowski <m.szyprowski@samsung.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Kyngmin Park <kyungmin.park@samsung.com>, Kamil Debski
 <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/2026 14:02, Shigeaki Asai via B4 Relay wrote:
> On the ODROID-XU4 (Exynos5422), MFC decoding stops after a seek in
> Kodi on LibreELEC, which uses the FFmpeg v4l2m2m decoder.
> 
> Patches 1, 2 and 4 fix seeking. FFmpeg drains the decoder with
> V4L2_DEC_CMD_STOP before a seek and resumes it with V4L2_DEC_CMD_START,
> but the driver did not handle this sequence correctly.
> (FFmpeg also needs a fix to queue the empty capture buffer again after
> a drain. I will send it to FFmpeg separately.)
> 
> Patch 3 reports the supported H.264 profiles, so that applications can
> use another decoder for profiles that the MFC cannot decode (e.g. High
> 10).
> (FFmpeg does not check this control yet. I will send a patch for it to
> FFmpeg separately.)
> 
> Patches 5, 6 and 7 fix failures found by v4l2-compliance.
> 
> Tested on the ODROID-XU4 (Exynos5422, MFC v8) with a 7.3.4 kernel
> (LibreELEC):
> 
> - Kodi plays and seeks H.264 and MPEG-2 videos, with no errors or
>   warnings in dmesg.
> - fluster, JVT-AVC_V1 with FFmpeg-H.264-v4l2m2m: 122/135 passed. The
>   other 13 use features that the MFC does not support (Extended
>   profile, FMO), are decoded wrongly by the MFC itself, or hit a crop
>   offset issue in FFmpeg.
> - v4l2-compliance 1.32.0: 42/49 passed without this series, 44/49 with
>   it. The remaining 5 failures come from reading controls and formats
>   before the stream header is parsed, and from the limit on the number
>   of instances.
> 
> The analysis, the code and the changelogs were prepared with the help
> of Claude (Anthropic), an AI assistant. I wrote this cover letter
> myself, and Claude checked my English. I reviewed the code and tested
> it on the hardware myself.

Nice series! Thank you for working on this, I'll merge it.

Regards,

	Hans

> 
> Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
> ---
> Shigeaki Asai (7):
>       media: s5p-mfc: clear the EOS flag when a buffer is queued
>       media: s5p-mfc: support V4L2_DEC_CMD_START
>       media: s5p-mfc: report the supported H.264 decoder profiles
>       media: s5p-mfc: keep the remaining capture buffers queued after a drain
>       media: s5p-mfc: support VIDIOC_TRY_DECODER_CMD
>       media: s5p-mfc: allow subscribing to control events
>       media: s5p-mfc: do not fail V4L2_DEC_CMD_STOP when not streaming
> 
>  drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c   | 17 ++++--
>  .../media/platform/samsung/s5p-mfc/s5p_mfc_dec.c   | 66 +++++++++++++++++++++-
>  2 files changed, 76 insertions(+), 7 deletions(-)
> ---
> base-commit: 0b19af378cd5004bdf6bfaf7b3809fbbb0711a9b
> change-id: 20261126-s5p-mfc-seek-10faff7c28e3
> 
> Best regards,
> --  
> Shigeaki Asai <y-asai.0816@docomonet.jp>
> 
> 
> 


