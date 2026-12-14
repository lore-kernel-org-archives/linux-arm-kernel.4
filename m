Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1463B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 09:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21599DF7;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=AQqoKXzG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:Content-Type:
	Content-Transfer-Encoding:In-Reply-To:From:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Rvay0RXzLwsvEHRXN+TH3pKxPMyoMvXQd0qRqYX9C0Q=; b=21599DF7Rwgo+z
	Fdj8j1Vh73VqxehpPFhDr29KJVlVZrOZmgXWdHGjgpOPIZirzAiHn90IxYes0ky5hwfzAM8LkILYf
	djqe7WY0Hut3gLkp3nNMYYrRrtnrwbEgvSgd12yXwyKfuJvpj3wZ47kYMv4TDCB9Q9UTP7pJLoSes
	z5R9+8sqsyyS9sMKiis8G4J8ZaQ6Rl0TYHWfwlGra2ZsS/jA4IdXSHxC7JGAHP6ayJMNEzuudnT/E
	w7f6QB/PMlJ4ZJNlHKsT9wn3Tk3PSbjYOtFmlR+dP2A3lve+l2KpQMw4CYLP+TCBg+Xf9YZ9wG2ND
	/hjkB+5lt0dzJYCN2Mbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2NS-00000006v6L-2bZQ;
	Mon, 14 Dec 2026 09:29:50 +0000
Received: from mailout1.w1.samsung.com ([210.118.77.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd2NP-00000006v5U-10Tx
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 09:29:49 +0000
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261214092941euoutp0111abe95cf48366f566e02b93d5bdfdd4~xFMlVpLar0304803048euoutp01k
	for <linux-arm-kernel@lists.infradead.org>; Mon, 14 Dec 2026 09:29:41 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261214092941euoutp0111abe95cf48366f566e02b93d5bdfdd4~xFMlVpLar0304803048euoutp01k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797240581;
	bh=Rvay0RXzLwsvEHRXN+TH3pKxPMyoMvXQd0qRqYX9C0Q=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=AQqoKXzGHgQRWQXCCCLc4kodEWoBavZr3ggELEQcLvFKs7tBn/5eyOCsd9QWVj4Wd
	 axju6IK4h03mAzreqm2UPy0m0qNJY2lu4jr9OdjGNngaDE1IWMfkhjELQAPOm0uB+7
	 L3gr4cZyCrt64toVg0NJHG+NT7Ui55VGubsmDbq4=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261214092940eucas1p193fed3affdbd9280c6a5186705f6a90e~xFMlE9KDI0059200592eucas1p1r;
	Mon, 14 Dec 2026 09:29:40 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261214092939eusmtip2a0379b6777fe2fdee5a4278f1bb5bd9d~xFMju_l3I2463724637eusmtip2c;
	Mon, 14 Dec 2026 09:29:39 +0000 (GMT)
Message-ID: <07387397-ed88-42b5-bcbb-51d763a4839a@samsung.com>
Date: Mon, 14 Dec 2026 10:29:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [PATCH 0/7] media: s5p-mfc: fix seeking and some
 v4l2-compliance failures
To: Hans Verkuil <hverkuil+cisco@kernel.org>, y-asai.0816@docomonet.jp,
	Andrzej Hajda <andrzej.hajda@intel.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Kyngmin Park <kyungmin.park@samsung.com>, Kamil Debski
	<k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <81343316-a3d5-4210-838b-ea524f666c38@kernel.org>
Content-Transfer-Encoding: 7bit
X-CMS-MailID: 20261214092940eucas1p193fed3affdbd9280c6a5186705f6a90e
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04
X-EPHeader: CA
X-CMS-RootMailID: 20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
	<CGME20261201125352eucas1p2c232fd9a19b87f6919f9a5f1bf060b04@eucas1p2.samsung.com>
	<81343316-a3d5-4210-838b-ea524f666c38@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_012948_067005_EBEF64B0 
X-CRM114-Status: GOOD (  15.13  )
X-Spam-Score: -6.0 (------)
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01.12.2026 13:53, Hans Verkuil wrote:
> On 30/11/2026 14:02, Shigeaki Asai via B4 Relay wrote:
>> On the ODROID-XU4 (Exynos5422), MFC decoding stops after a seek in
>> Kodi on LibreELEC, which uses the FFmpeg v4l2m2m decoder.
>>
>> Patches 1, 2 and 4 fix seeking. FFmpeg drains the decoder with
>> V4L2_DEC_CMD_STOP before a seek and resumes it with V4L2_DEC_CMD_START,
>> but the driver did not handle this sequence correctly.
>> (FFmpeg also needs a fix to queue the empty capture buffer again after
>> a drain. I will send it to FFmpeg separately.)
>>
>> Patch 3 reports the supported H.264 profiles, so that applications can
>> use another decoder for profiles that the MFC cannot decode (e.g. High
>> 10).
>> (FFmpeg does not check this control yet. I will send a patch for it to
>> FFmpeg separately.)
>>
>> Patches 5, 6 and 7 fix failures found by v4l2-compliance.
>>
>> Tested on the ODROID-XU4 (Exynos5422, MFC v8) with a 7.3.4 kernel
>> (LibreELEC):
>>
>> - Kodi plays and seeks H.264 and MPEG-2 videos, with no errors or
>>   warnings in dmesg.
>> - fluster, JVT-AVC_V1 with FFmpeg-H.264-v4l2m2m: 122/135 passed. The
>>   other 13 use features that the MFC does not support (Extended
>>   profile, FMO), are decoded wrongly by the MFC itself, or hit a crop
>>   offset issue in FFmpeg.
>> - v4l2-compliance 1.32.0: 42/49 passed without this series, 44/49 with
>>   it. The remaining 5 failures come from reading controls and formats
>>   before the stream header is parsed, and from the limit on the number
>>   of instances.
>>
>> The analysis, the code and the changelogs were prepared with the help
>> of Claude (Anthropic), an AI assistant. I wrote this cover letter
>> myself, and Claude checked my English. I reviewed the code and tested
>> it on the hardware myself.
> Nice series! Thank you for working on this, I'll merge it.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland


