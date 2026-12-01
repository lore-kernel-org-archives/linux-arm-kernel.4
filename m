Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1138606A325
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 08:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2WU9L/s3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZ7/osBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Cc:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Type:MIME-Version:References:Message-ID:Subject:To:From:Date:Reply-To
	:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mVL8bUl55PCTEKBTKs2cyNHmkmR5yKFOwE+jnTHtvOk=; b=2WU9L/s3aUbXQf9Ds4vkIsDYYk
	MD7CpqaIBsg7MHcdXYkUSxAZDx3cBDYlh8JWh3XYcP85/a6RuSuwgl/PKLnA1dtQjh7MV8I95o1L4
	UZca78+ADf0bgA8y9EzMztSYLoJymuab/5v0DNRIEPEkPiPmU9TxRcMgGjKvMbPymB/ybG8z42gbN
	7DZPbNobxtPVwESNhjoz0d/kuJRq5Izg/mPuyn61hqiiL4D1jBL9S7tu1EnhITSPHK5V+OEW6l9Jf
	IgjBFw4ncmtqOTbXyogTG14UZ7/HRmhTUgjYzk4ReagzNzjlR+sOJjOF5bxw3DTLA5s5ai7Pq8tKk
	mcK7z15g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJIs-000000071ny-05un;
	Tue, 01 Dec 2026 08:33:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJIq-000000071n5-0Paa
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 08:33:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B194623A5;
	Tue,  1 Dec 2026 08:33:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E49071F000C1;
	Tue,  1 Dec 2026 08:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114011;
	bh=mVL8bUl55PCTEKBTKs2cyNHmkmR5yKFOwE+jnTHtvOk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UZ7/osBkI9Gv7LZjpt/6UTIAJlYMcJ8pSv3VFMXD6Xd3v7mUyuWCqAmw5CNaUJB1H
	 pUMwr/eh0u57MfYm1cnAQyuLK2W+pmt2uSCx2qIfzvyU7v4htwwC2UGY7rSoRiliIp
	 jaeXQPSPX98upP4nrTHzfcSkGc0epfPhSYNfl9ekqHBQW5Zg7B1auQet2CAwQ3X+Dy
	 kPhQbY8ONSq8gg02AaNFmDzgvmrB5zovXdyULefZM3pm/BlpBT6brKEVeBKniC50l6
	 d5sP/wnDrBaP8xXIKz3ONtipbiHFsLjRc4ftNiIcxWd5fpxdisKFjYB459okUkSatU
	 deDNIny6PebIA==
Date: Tue, 1 Dec 2026 09:33:27 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Subject: Re: [PATCH v4 01/14] dt-bindings: remoteproc: k3-dsp: Add the L2
 auxiliary and DRU regions
Message-ID: <20261201-translucent-tasteful-dragonfly-a9d59f@quoll>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
 <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129-thames-v4-1-003b1e3365bf@tomeuvizoso.net>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Cc: Nishanth Menon <nm@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, linux-doc@vger.kernel.org, Kees Cook <kees@kernel.org>, Bjorn Andersson <andersson@kernel.org>, linux-remoteproc@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org, Andrei Aldea <a-aldea@ti.com>, David Airlie <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>, Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, linaro-mm-sig@lists.linaro.org, Chirag Shilwant <c-shilwant@ti.com>, Beleswar Padhi <b-padhi@ti.com>, Jani Nikula <jani.nikula@linux.intel.com>, Shuah Khan <skhan@linuxfoundation.org>, Robert Nelson <robertcnelson@gmail.com>, Randolph Sapp <rs@ti.com>, Philipp Stanner <phasta@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, Tero Kristo <kristo@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, Randy Dunlap <rdunlap@infradead.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "Andrew F. Davis" <afd@ti.com>, Thomas Zimmermann <tzimmermann@suse.de>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 12:35:34PM +0100, Tomeu Vizoso wrote:
> Besides the existing L2 SRAM region, at least some C7x DSPs in K3 SoCs
> have an additional region called in the documentation "AUX L2 SRAM".
> This is just some more SRAM that is accessed separately.
> 
> Also add the memory region for the control registers of the DRU (Data
> Routing Unit), which allow starting DMA transactions and polling for
> their completion.
> 
> The two entries are optional, so existing device trees still validate,
> and are allowed only for the ti,am62a-c7xv-dsp compatible, the C7x
> generation that has them.
> 
> Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
> 
> ---
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof


